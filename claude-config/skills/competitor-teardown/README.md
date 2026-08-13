# 竞争对手像素级深扒 Skill — 安装与使用

## 这是什么

一个让 Claude Code 按你的"像素级逆向工程方法论"自动调研任何一家公司的 skill。三段式：整体跑完 → 分模块深挖 → 你补料后重新进化分析。

## 怎么装进 Claude Code

Claude Code 从项目的 `.claude/skills/` 目录读取 skill。两步：

1. 把整个 `competitor-teardown` 文件夹放到你项目根目录的 `.claude/skills/` 下：
   ```
   你的项目/
   └── .claude/
       └── skills/
           └── competitor-teardown/
               ├── SKILL.md
               └── README.md
   ```

2. 重启 Claude Code（或新开一个会话）。它会自动加载 SKILL.md 里的 description，之后你一说"扒一下XX公司"就会触发。

> 如果想全局可用（所有项目都能调），放到用户级目录 `~/.claude/skills/competitor-teardown/` 即可。

## 怎么用

**第一次扒一家公司（整体跑完）：**
```
扒一下 Fora Travel 这家公司
```
Claude 会跑完九个模块，生成一份完整报告文件。

**分模块深挖：**
```
把变现那块再挖深一点
M1 机会分析我想看更细的
```

**你补料后让它进化：**
```
我访谈到了，传统host服务一个新手一年成本大概是2万美元，你更新一下分析
SimilarWeb 显示 Fora 流量 60% 来自自然搜索，回填并重算增长判断
```
这时 Claude 不会只是贴数字，而会重新验算、告诉你之前猜得对不对、连锁更新受影响的结论。

## 关于飞书

本版先不依赖飞书，生成的是标准 Markdown 文件，你可以直接导入飞书文档（飞书支持 Markdown 粘贴/导入）。
以后如果想一键直连飞书、在飞书里改，需要配飞书开放平台的 API 凭证，届时可以再扩展 skill。

## 需要的工具

- Claude Code 需开启 WebSearch（联网检索）——这是 skill 的主要数据来源
- 三样 Claude 拿不到、需要你手动的：真实成交价（神秘顾客）、内部真相（前员工/客户访谈）、产品手感（亲自试用）。报告里会用【得你去查】标出来。
