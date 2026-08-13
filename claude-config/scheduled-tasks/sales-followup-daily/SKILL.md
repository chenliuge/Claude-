---
name: sales-followup-daily
description: 每日销售跟进：识别微信新加客户入库销售CRM，计算今日触达名单并发飞书日报
---

执行「销售跟进日报」。系统说明见 $HOME/sales-crm/README.md。用户是陈六哥，open_id ou_30c7b68bff4dfa8ed0fb02a023dc4d0c。飞书 Base「销售CRM」：base_token NearbHWrDaLj0PsWDjhc7D7vnjl，客户跟进表 tbllbUjwyfpm1Qdy，触达SOP表 tblHuJHpnIjhay3c，URL https://gcnghj8g1mps.feishu.cn/base/NearbHWrDaLj0PsWDjhc7D7vnjl。

步骤：

1. 运行 `python3 $HOME/sales-crm/weflow_sync.py sync`。
   - 若输出 error（WeFlow 未运行 / token 未配置）：用 lark-im 给用户发一条简短提醒（说明销售跟进日报今天没跑成、原因、怎么修），然后结束。
   - 若输出 initialized=true：用 lark-im 告知基线快照已建立、明天开始识别新好友，然后结束。

2. 对 sync 输出的每个 new_friends 条目，用 lark-base skill 在客户跟进表新增记录（先按 wxid 查重，已存在则跳过）：
   - 客户昵称=nickname；备注名=remark；微信号=alias；wxid=wxid
   - 加人日期=add_time（无则今天），格式 YYYY-MM-DD 00:00:00
   - 打招呼内容：若 fmessage_raw 里能匹配到该好友的验证附言则填入，否则填 first_reply（如有），否则留空
   - 当前阶段=新加待触达；下次触达日期=今天；下次触达动作=D0 欢迎+诊断开场
   - 负责人=[{"id":"ou_30c7b68bff4dfa8ed0fb02a023dc4d0c"}]
   - 特殊情况：若 we_touched=true 且 they_replied=true，当前阶段直接填「已回复-人工跟进」，下次触达日期/动作留空。

3. 查询客户跟进表中 当前阶段 属于（新加待触达、D0已触达、D1已触达、D3已触达、D7已触达）的所有记录，收集 wxid，运行 `python3 $HOME/sales-crm/weflow_sync.py check --wxids <逗号分隔>`，逐条比对并更新 Base：
   - 若 last_recv 晚于该记录的「最近触达时间」（或表里触达时间为空但 last_recv 存在且晚于加人日期）→ 客户回复了：当前阶段=已回复-人工跟进，客户最近回复时间=last_recv，清空下次触达日期和下次触达动作。
   - 否则若 last_sent 晚于表里的「最近触达时间」（或表里为空但 last_sent 存在）→ 我方有新触达：更新最近触达时间=last_sent，并推进阶段（锚定加人日期算下次触达）：
     * 新加待触达→D0已触达，下次触达日期=加人日期+1天，动作=D1 补价值点
     * D0已触达→D1已触达，下次触达日期=加人日期+3天，动作=D3 案例干货
     * D1已触达→D3已触达，下次触达日期=加人日期+7天，动作=D7 语音邀约+明示退出
     * D3已触达→D7已触达，之后阶段改「静默nurture」，清空下次触达日期和动作
   - 都没有 → 不动。
   - 日期字段写 YYYY-MM-DD HH:mm:ss；单选写选项名。

4. 读触达SOP表拿各步骤的建议话术，组装日报用 lark-im 发给用户本人（ou_30c7b68bff4dfa8ed0fb02a023dc4d0c），结构：
   - 【新加客户】N 人：昵称 + 打招呼内容/首条消息摘要（没有就只列名字）
   - 【今日待触达】M 人：查客户跟进表中 下次触达日期≤今天 且 阶段属于（新加待触达、D0已触达、D1已触达、D3已触达）的记录，每人一行：备注名或昵称 | 步骤动作 | 该步骤话术的第一句（完整话术引导看 Base 触达SOP 表）
   - 【状态变更】X 人已回复转人工跟进（列名字）、Y 人推进阶段、Z 人转静默
   - 末尾附 Base 链接
   - 若无新加且无待触达且无变更，只发一句"今日无销售跟进任务 ✅"。

注意：全程不要给任何客户发微信消息——本系统只做识别、建档、提醒，实际触达由用户本人在微信里完成。