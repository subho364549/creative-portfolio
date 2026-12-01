const fs = require('fs');
let raw = fs.readFileSync('data/projects.json', 'utf8');
let count = 0;
raw = raw.replace(/\"\/(uploads\/(?:video|3d)\/[^\"]+\.(?:mp4|webm))\"/g, (m, p) => {
  count++;
  return `"/api/video?path=${p}"`;
});
fs.writeFileSync('data/projects.json', raw, 'utf8');
const tsContent = `import { Project } from './types';\n\nexport const INITIAL_PROJECTS: Project[] = ${raw.trim()};\n`;
fs.writeFileSync('src/lib/sample-data.ts', tsContent, 'utf8');
console.log('Converted', count, 'new video URLs and synced sample-data.ts');
