# How Gemini 4 Put Google DeepMind Back at the Frontier

> Latent Space · 2026-12-02 · 约 29 分钟

| 项 | 内容 |
|---|---|
| 播客 | Latent Space（AI Engineer CODE 现场） |
| 嘉宾 | Melvin Johnson（Google DeepMind 后训练 VP）、Omar Sanseviero（DeepMind DX 负责人） |
| 原始地址 | https://www.youtube.com/watch?v=RxhG9QCs7bI |
| 飞书整理稿 | https://my.feishu.cn/docx/ESKedwsZLohVawxs1EDcu70fnIu |
| 逐字稿 | [transcript.md](transcript.md)（自动字幕，中英对照） |
| 整理笔记 | [notes.md](notes.md)（论文对照 + 风格偏好蒸馏方法） |
| 来源说明 | [source.md](source.md) |

## 这期在讲什么

Gemini 4 发布周（Carbon / Hydrogen / Argan）之后，DeepMind 后训练负责人谈：后训练团队的范围、前沿模型的行为问题、评测体系如何从静态 benchmark 转向 agentic 环境，以及 Antigravity 收购如何把生产 harness 和训练闭环接起来。

## 五条要点

1. **benchmark 几周一饱和**，内部真正盯的是 token 效率、工具调用次数、循环率等行为指标。
2. **评分员（grader）比任务更难做**：rubric 会被刷，mergeability 比“测试通过”更接近真实价值。
3. **harness 耦合是双刃剑**：在自家 IDE 上训能拿到 10 万人级反馈，但行为会 harness-local；用轮换课程和外部 harness 对冲。
4. **环境多样性是最高杠杆**，预过滤环境会泄漏答案，环境结构本身会制造测量偏差。
5. **校准是 RL 的前提**：RL 是探索问题，模型不知道自己会不会，探索就无从谈起。

## 相关整理

- 论文逐条对照（9 组）：见 [notes.md](notes.md) 第一节。
- 如何把“对话 / 文风”偏好蒸馏回模型：见 [notes.md](notes.md) 第四节。
- 字幕纠错表：见 [notes.md](notes.md) 附录 A 与 [source.md](source.md)。

## 版权

逐字稿版权归 Latent Space 及嘉宾所有，此处仅作个人学习记录。整理稿采用仓库根目录的 MIT 许可。
