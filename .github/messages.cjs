const fs = require('node:fs')
require('node:module').registerHooks({
  resolve(spec, ctx, next) {
    return next(spec.startsWith('./') && !spec.endsWith('.ts') ? spec + '.ts' : spec, ctx)
  }
})
const { dict: en } = require('../upstream/packages/ui/src/lib/i18n/messages/en.ts')
const { dict: ru } = require('../i18n/messages/ru.ts')
const tokens = s => (s.match(/\{[\w.]+\}|<\/?[a-zA-Z][^>]*>/g) || []).sort().join('|')
const keys = Object.keys(en)
if (!keys.length) throw Error('Пустой английский словарь')
const missing = keys.filter(k => !ru[k]?.trim())
const invalid = keys.filter(k => ru[k] && tokens(en[k]) !== tokens(ru[k]))
const report = [
  'Ключей в оригинале: ' + keys.length,
  'Нет перевода: ' + missing.length,
  'Ошибки подстановок или тегов: ' + invalid.length
].join('\n\n')
console.log(report, ...missing, ...invalid)
fs.appendFileSync(process.env.GITHUB_STEP_SUMMARY, report + '\n')
if (missing.length || invalid.length) process.exitCode = 1
