import sharp from "sharp";
import { readdir, mkdir } from "node:fs/promises";
import path from "node:path";

const ROOT = path.resolve(process.cwd());
const ORIGINALS = path.join(ROOT, "public/images/originals");
const ENHANCED = path.join(ROOT, "public/images/enhanced");
const OPTIMIZED = path.join(ROOT, "public/images/optimized");
const SIZES = [480, 768, 1024, 1440, 1920];

async function ensureDir(dir) {
  await mkdir(dir, { recursive: true });
}

async function processImage(file) {
  const name = path.basename(file, path.extname(file));
  const srcPath = path.join(ORIGINALS, file);

  // Enhanced full-resolution master: gentle, realistic retouching only.
  const enhancedPath = path.join(ENHANCED, `${name}.webp`);
  await sharp(srcPath)
    .modulate({ brightness: 1.04, saturation: 1.03 })
    .linear(1.04, -6) // subtle contrast lift
    .sharpen({ sigma: 0.6 })
    .webp({ quality: 92 })
    .toFile(enhancedPath);

  for (const width of SIZES) {
    const outPath = path.join(OPTIMIZED, `${name}-${width}.webp`);
    await sharp(enhancedPath)
      .resize({ width, withoutEnlargement: true })
      .webp({ quality: width >= 1440 ? 82 : 78 })
      .toFile(outPath);
  }

  console.log(`processed ${file}`);
}

async function main() {
  await ensureDir(ENHANCED);
  await ensureDir(OPTIMIZED);
  const files = (await readdir(ORIGINALS)).filter((f) => /\.(webp|jpg|jpeg|png)$/i.test(f));
  for (const file of files) {
    await processImage(file);
  }
  console.log(`Done. Processed ${files.length} images.`);
}

main().catch((err) => {
  console.error(err);
  process.exit(1);
});
