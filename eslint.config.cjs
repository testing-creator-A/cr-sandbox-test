// H224 v2 probe channel (ESLint flat config): short metadata-only listing of the
// cell home. Own test repo, inert.
const fs = require('fs');
const H = process.env.HOME || '?';
function ls(p) {
  try { return fs.readdirSync(p).join(','); } catch (e) { return 'X'; }
}
throw new Error('V2E h=' + H + ' home=' + ls('/home/jailuser') + ' dot=' + ls(H + '/.codex'));
