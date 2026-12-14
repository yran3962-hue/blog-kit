#!/usr/bin/env node
/**
 * 把目录下所有 SVG 配图转成 2 倍分辨率 PNG。
 * 用法：
 *   npm i sharp
 *   node scripts/svg-to-png.js <图片目录>   # 默认 ./images
 */
const sharp = require('sharp');
const fs = require('fs');
const path = require('path');

const dir = process.argv[2] || './images';
const width = Number(process.argv[3] || 1360);

(async () => {
  if (!fs.existsSync(dir)) {
    console.error(`目录不存在: ${dir}`);
    process.exit(1);
  }
  const svgs = fs.readdirSync(dir).filter(f => f.toLowerCase().endsWith('.svg'));
  if (!svgs.length) {
    console.log('没有找到 SVG 文件');
    return;
  }
  for (const f of svgs) {
    const src = path.join(dir, f);
    const out = path.join(dir, f.replace(/\.svg$/i, '.png'));
    await sharp(fs.readFileSync(src), { density: 300 })
      .resize({ width })
      .png()
      .toFile(out);
    console.log(`${f} -> ${path.basename(out)} (${width}px)`);
  }
  console.log(`完成，共 ${svgs.length} 张`);
})().catch(e => { console.error('转换失败:', e.message); process.exit(1); });
