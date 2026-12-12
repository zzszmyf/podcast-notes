# Podcast Notes

把自己听过的播客整理成可检索、可引用的笔记库。每期播客一个目录，固定「四件套」：

| 文件 | 内容 |
|---|---|
| `README.md` | 元信息、飞书链接、三到五条要点、相关文件索引 |
| `transcript.md` | 逐字稿（原文；非中文节目附中文自动翻译） |
| `notes.md` | 飞书整理文档导出的 Markdown |
| `source.md` | 原始地址、嘉宾、发布信息、字幕质量与抓取说明 |

## 播客索引

| 日期 | 播客 | 单集 | 整理 |
|---|---|---|---|
| 2026-12-02 | Latent Space | How Gemini 4 Put Google DeepMind Back at the Frontier | [目录](podcasts/2026-12-02-gemini-4-deepmind-post-training/) · [飞书](https://my.feishu.cn/docx/ESKedwsZLohVawxs1EDcu70fnIu) |

## 目录约定

```
podcasts/
└── YYYY-MM-DD-slug/
    ├── README.md
    ├── transcript.md
    ├── notes.md
    └── source.md
```

- 目录名：`发布日期-slug`，slug 用英文小写连字符，优先体现节目与核心主题。
- `transcript.md` 保留时间戳，中英对照；自动字幕的识别错误不逐条修正，统一记录在 `source.md` 的「字幕纠错」一节。
- `notes.md` 是**整理稿**，允许加入外部论文、自己的判断；与逐字稿严格区分，避免把解读当成原话。
- 新增一期时复制 `templates/podcast/` 下的模板。

## 维护脚本

```bash
# 把飞书文档导出为 Markdown 并清理容器标签
./scripts/export-feishu.sh <doc_token_or_url> <output.md>
```

依赖：`lark-cli`（已登录）、`python3`。

## 版权与使用

- 逐字稿版权归原节目与嘉宾所有，本仓库仅用于个人学习与研究记录。
- 整理稿（`notes.md`、`README.md`）为本仓库作者撰写，采用 [MIT](LICENSE) 许可。
- 如权利人要求，可删除对应逐字稿，仅保留摘要与链接。
