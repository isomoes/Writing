// 依赖：Typst 和 pptxgenjs 4。可在仓库根目录用临时目录安装并导出：
// npm install --prefix /tmp/opencode/agent-slides pptxgenjs@4.0.1
// NODE_PATH=/tmp/opencode/agent-slides/node_modules node slide/ai-agent-symmetric-cryptanalysis/export.cjs
const { execFileSync } = require('node:child_process')
const PptxGenJS = require('pptxgenjs')

const base = `${__dirname}/../ai-agent-symmetric-cryptanalysis`
const objects = JSON.parse(execFileSync('typst', [
  'eval', 'query(metadata).map(it => it.value)', '--in', `${base}.typ`,
], { encoding: 'utf8' }))

const ppt = new PptxGenJS()
ppt.layout = 'LAYOUT_WIDE'
ppt.author = ''
ppt.title = 'AI Agent 把密码分析推进到了哪一步？'
let slide
for (const o of objects) {
  if (o.kind === 'slide') {
    slide = ppt.addSlide()
    slide.background = { color: o.bg }
    slide.addNotes(`${o.time}\n\n${o.notes}`)
  } else if (o.kind === 'rect') {
    slide.addShape(ppt.ShapeType.rect, {
      x: o.x / 72, y: o.y / 72, w: o.w / 72, h: o.h / 72,
      fill: { color: o.color }, line: { transparency: 100 },
    })
  } else if (o.kind === 'text') {
    // Office 使用微软雅黑；按行中心定位，为不同平台的字宽留出余量。
    const height = o.size * 1.35
    slide.addText(o.s, {
      x: o.x / 72, y: (o.y - height / 2) / 72,
      w: Math.min(960 - o.x, o.w * 1.08 + 5) / 72, h: height / 72,
      fontFace: o.font === 'Source Han Sans' ? 'Microsoft YaHei' : o.font,
      fontSize: o.size, bold: o.bold, color: o.color, lang: 'zh-CN',
      margin: 0, align: 'left', valign: 'middle', wrap: false,
      paraSpaceAfter: 0, paraSpaceBefore: 0,
      hyperlink: o.url ? { url: o.url } : undefined,
    })
  }
}
ppt.writeFile({ fileName: `${__dirname}/../${ppt.title}.pptx`, compression: true })
