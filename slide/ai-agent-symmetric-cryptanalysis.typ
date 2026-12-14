// 原文：blog/data/blog/zh/tools/ai-agent-symmetric-cryptanalysis.mdx（2026-12-13）
// 投影：typst compile slide/ai-agent-symmetric-cryptanalysis.typ "slide/AI Agent 把密码分析推进到了哪一步？.pdf"
// 讲者：typst compile --input notes=true slide/ai-agent-symmetric-cryptanalysis.typ presenter.pdf
// PowerPoint：见同名目录中的 export.cjs。五页合计 4 分 25 秒。
#import "ai-agent-symmetric-cryptanalysis/style.typ": *
#set document(title: "AI Agent 把密码分析推进到了哪一步？")
#set page(width: if presenter { 1440pt } else { 960pt }, height: 540pt, margin: 0pt)
#set text(font: sans, lang: "zh", region: "cn", cjk-latin-spacing: none)

#slide(1, "密码分析", "0:00–0:40",
  "2019 年，Gohr 用深度学习训练区分器，识别密文对里的统计规律。人设计分析流程，网络负责其中一步。到 2025 年，GPT-4o 能写搜索程序，人还得修正数学约束。\n"
  + "2026 年下半年，给定目标和算力，Agent 开始自己决定下一步试什么。面对成熟算法，它能自主发现比以往最佳方案更强的新方法吗？我们在用的商用密码算法还安全吗？",
  dark: true,
)[
  #title(51, 127, 43, "AI Agent 把密码分析", color: white)
  #title(49, 197, 50, "推进到了哪一步？", color: mint)
  #txt(53, 275, 22, "它能自主发现更强的攻击方法吗？商用密码还安全吗？", color: white)
  #question-mark()

  #tile(52, 377, 856, 1.2, dark-rule)
  #for (x, year, role, ref, url) in (
    (52, "2019", "神经网络充当区分器", "Gohr  ·  减轮 SPECK",
      "https://doi.org/10.1007/978-3-030-26951-7_6"),
    (332, "2025", "大模型编写搜索程序", "Sugio  ·  GPT-4o",
      "https://doi.org/10.2197/ipsjjip.33.552"),
    (611, "2026 年下半年", "Agent 自选路线、验证猜想", "CryptanalysisBench",
      "https://arxiv.org/abs/2607.18538v2"),
  ) {
    let color = if x == 611 { amber } else { mint }
    title(x, 349, 18, year, color: color)
    tile(x, 372, 11, 11, color)
    title(x, 413, 21, role, color: white)
    txt(x, 454, 15, ref, color: dim, url: url)
  }
]

#slide(2, "已经做到的事   /   新方案评估", "0:40–1:35",
  "在新一代商用密码算法征集中，中科院的八个 Agent 用约三十六小时评估了首轮全部候选方案。119 是评估数，不是破解数。比如，它们在 MEGASCON 的一份实现中找到了碰撞，结论只适用于那份实现。\n"
  + "右边是另一项跨类别评测。十四个方案里，十个是代码写错，两个是规范没说清，只有两个是设计缺陷。对其中的 SpoC-128，两个模型各自找到了同一种新解法。我的判断是，当 Agent 能批量筛查时，只换个算法套用旧方法，就越来越难体现论文的新意。",
)[
  #title(51, 97, 34, "Agent 已能用现有方法批量筛查新方案")
  #tile(52, 141, 856, 1, rule)
  #tile(447, 167, 1, 209, rule)

  #title(52, 178, 20, "MechCrypto  ·  2026 年 11 月", color: teal)
  #title(49, 247, 78, "119", color: teal, font: digits)
  #title(201, 259, 22, "项 NGCC 候选方案")
  #txt(52, 317, 18, "8 个 Agent 并行评估，累计约 36 小时。")
  #txt(52, 350, 18, "它们看不到 NGCC 已有的分析报告。")

  #title(478, 178, 20, "CryptanalysisBench  ·  2026 年 7 月", color: teal)
  #txt(478, 218, 17, "原参数下，5 个模型合计在 14 个方案中找到弱点。")
  #for (y, count, label, color) in (
    (261, 10, "参考实现错误", "627F91"),
    (306, 2, "规范表述不清", "B48A43"),
    (351, 2, "算法设计缺陷", teal),
  ) {
    for i in range(count) { tile(478 + 22 * i, y - 8, 17, 17, color) }
    title(720, y, 21, str(count), color: color, font: digits)
    txt(766, y, 18, label)
  }

  #tile(52, 402, 856, 1, rule)
  #title(52, 441, 21, "SpoC-128", color: teal)
  #txt(177, 441, 18, "据论文报告，两个模型独立发现同一设计缺陷，给出了此前未见报道的密钥恢复方法。")
  #sources(
    (101, "中科院数学与系统科学研究院：MechCrypto 评估公告", "https://amss.cas.cn/zhxw/XW2026/202612/t20261203_8319575.html"),
    (458, "CryptanalysisBench §4.2（主实验，跨密码类别统计）", "https://arxiv.org/html/2607.18538v2#S4.SS2"),
  )
]

#slide(3, "问题一   /   方法创新", "1:35–2:35",
  "发现了新弱点，就意味着发现了新的分析方法吗？先看 Keccak 竞赛。Agent 几次失败后想停，研究者让它再试，却没告诉它怎么做。Agent 改变了对输入的假设，最后找到两条不同的消息，六轮之后输出相同。碰撞可以复算。没人提醒，它还会不会继续？这就很难说了。\n"
  + "ARADI 则反过来。Claude 先提出积分分析路线，研究者再和模型一起改进，做到了完整十六轮。模型确实能先出主意，但积分分析早已存在。这里的新意在于怎么把它用到 ARADI 上。",
)[
  #title(51, 97, 34, "谁先想到了关键的一步？")
  #tile(52, 141, 856, 1, rule)

  #for (x, name, date, first, second, result) in (
    (52, "Keccak 竞赛", "2026 年 11 月  ·  800 位状态，6 轮",
      ("研究者", "鼓励准备放弃的 Agent 继续试。"),
      ("Agent", "放弃“输入必须对称”的假设。"),
      "碰撞结果可复算，已获竞赛方确认。"),
    (493, "ARADI 分组密码", "2026 年 12 月  ·  完整 16 轮",
      ("Agent", "Claude 先提出积分分析路线。"),
      ("研究者", "与模型一起降低理论计算成本。"),
      "理论上能恢复密钥，但代价过高。"),
  ) {
    title(x, 182, 26, name)
    txt(x, 219, 16, date, color: muted)
    tile(x + 5, 269, 1, 49, rule)
    for (y, (role, action)) in ((269, first), (318, second)) {
      let color = if role == "Agent" { teal } else { rust }
      tile(x, y - 5, 11, 11, color)
      title(x + 23, y, 17, role, color: color)
      txt(x + 93, y, 17.5, action)
    }
    title(x, 377, 19, result, color: teal)
  }
  #tile(52, 412, 856, 54, "E3F2EF")
  #title(71, 439, 20, "Agent 能率先提出分析路线。能否自主发现超越现有最佳方案的新方法，仍待验证。")
  #sources(
    (101, "Keccak 竞赛提交信", "https://keccak.team/crunchy_mails/coll-r6-w800-20261113.txt"),
    (265, "《许愿式密码分析》§4.1", "https://arxiv.org/html/2611.27729v1#S4.SS1"),
    (461, "Beyne & Verbauwhede，ePrint 2026/3214，§6", "https://opencryptology.org/2026/3214.pdf#page=6"),
  )
]

#slide(4, "问题二   /   商用标准", "2:35–3:30",
  "再看商用标准。Claude 改进了七轮 AES 的分析方法。两百到八百倍，是相对 2013 年方法的估算提速。真正跑完密钥恢复实验的，是密钥只有二十四位的缩小版。标准 AES-128 有十轮。\n"
  + "右边是研究者和 Claude 找到的一对消息。SHA-256 每次压缩只做三十八步时，两个完整摘要相同。把这对消息多算一步，碰撞就消失了。标准要算六十四步。这个对照只说明这一对消息失效，不排除还有别的解。",
)[
  #title(51, 97, 34, "把轮数和步数换回标准值，结果还成立吗？")
  #tile(52, 141, 856, 1, rule)
  #tile(432, 167, 1, 214, rule)
  #title(52, 177, 23, "AES-128  ·  密钥恢复")
  #title(50, 237, 49, "200–800 倍", color: teal)
  #txt(52, 285, 16.5, "同等数据量下，相对 2013 年方法的估算提速")
  #for i in range(10) {
    tile(52 + i * 34, 312, 29, 17, if i < 7 { teal } else { "C9D8DD" })
  }
  #title(52, 352, 16, "研究对象：7 轮", color: teal)
  #txt(292, 352, 16, "标准：10 轮", color: muted)
  #txt(52, 383, 15, "端到端实验用的是 24 位密钥的缩小版。", color: muted)

  #title(465, 177, 23, "SHA-256  ·  同一对消息")
  #for (x, label) in ((465, "压缩步数"), (578, "摘要 A"), (707, "摘要 B"), (860, "碰撞")) {
    txt(x, 223, 15, label, color: muted)
  }
  #for (y, n, a, b, outcome) in (
    (262, "38", "5b61bad3", "5b61bad3", "是"),
    (303, "39", "b0474083", "fdca3138", "否"),
    (344, "64（标准）", "4c42ae94", "879f2967", "否"),
  ) {
    let color = if outcome == "是" { teal } else { ink }
    tile(465, y - 21, 443, .8, rule)
    title(465, y, 17, n, color: color)
    txt(578, y, 19, a, color: color, font: mono)
    txt(707, y, 19, b, color: color, font: mono)
    title(865, y, 18, outcome, color: if outcome == "是" { teal } else { rust })
  }
  #txt(465, 383, 14, "表中仅列前 8 个十六进制字符，碰撞按完整摘要判断。", color: muted)

  #tile(52, 412, 856, 54, "E3F2EF")
  #title(71, 439, 20, "这两项工作都没有给出针对完整 AES-128 或 SHA-256 的实用攻击。")
  #sources(
    (101, "Anthropic 研究公告", "https://www.anthropic.com/research/discovering-cryptographic-weaknesses"),
    (262, "AES 报告 §4.1.1、附录 D", "https://anthropic.com/document/aes_mobius_bridge.pdf"),
    (457, "Goldzweig，ePrint 2026/2913 表 5", "https://opencryptology.org/2026/2913.pdf#page=11"),
    (734, "FIPS 197", "https://nvlpubs.nist.gov/nistpubs/FIPS/NIST.FIPS.197-upd1.pdf"),
    (828, "FIPS 180-4", "https://nvlpubs.nist.gov/nistpubs/FIPS/NIST.FIPS.180-4.pdf"),
  )
]

#slide(5, "总结", "3:30–4:25",
  "总结一下，Agent 已经能用已有方法批量评估新方案，发现实现错误和设计缺陷。在人机协作中，它有时还能率先提出分析路线。\n"
  + "我们最关心的还有两个问题。第一，对一个研究了很多年的成熟算法，Agent 能否自主发现一种新攻击方法，在相同条件下超过此前所有已知方案？\n"
  + "第二，像 AES 这样广泛使用的商用密码算法还安全吗？有没有人已经掌握了未公开的实用攻击工具？十二月的联合声明提到了数学弱点，却没有点名具体算法。仅凭声明和使用限制，我们无法判断是否已有这样的工具。",
  dark: true,
)[
  #title(51, 94, 33, "AI Agent 现在能做什么？", color: white)
  #for (x, ability, example) in (
    (52, "用已有方法筛查新方案", "8 个 Agent 并行评估 119 项候选方案"),
    (344, "发现实现错误和设计缺陷", "两个模型独立发现 SpoC-128 的弱点"),
    (642, "率先提出分析路线", "Claude 提出 ARADI 积分分析思路"),
  ) {
    title(x, 157, 21, ability, color: mint)
    txt(x, 194, 15, example, color: dim)
  }

  #tile(52, 231, 856, 1, dark-rule)
  #title(52, 269, 23, "仍待回答的两个问题", color: amber)
  #title(52, 321, 24, "01", color: amber, font: mono)
  #title(108, 321, 21, "面对成熟算法，Agent 能否自主发现优于此前所有已知方案的新攻击方法？", color: white)
  #txt(108, 357, 17, "比较时要固定算法参数和攻击目标，同时考虑计算量、数据量和内存开销。", color: dim)
  #title(52, 411, 24, "02", color: amber, font: mono)
  #title(108, 411, 21, "AES 等商用密码算法还安全吗？是否已有未公开的实用攻击工具？", color: white)
  #txt(108, 447, 17, "12 月的联合声明未披露具体算法或攻击成本，无法据此判断全轮 AES 是否受到威胁。", color: dim)
  #sources(
    (101, "OpenAI 与 Anthropic 联合声明（2026-12-05）", "https://openai.com/index/joint-statement-recent-advances-cryptography/"),
    (451, "Anthropic 使用政策更新（2026-12-08）", "https://claude.com/changelog/cyber-safeguards-cryptanalysis"),
    dark: true,
  )
]
