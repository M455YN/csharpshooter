// What several features read of a project file alike. Plain node loads it (no vscode), as the tests do.
const fs = require('fs');
const path = require('path');

/** A project file's text, its XML comments left out. */
const readProjectText = (file) => fs.readFileSync(file, 'utf8').replace(/<!--[\s\S]*?-->/g, '');

/** The target frameworks a project's text names. */
const frameworksIn = (text) => (/<TargetFrameworks?>([^<]+)</.exec(text)?.[1] || '').split(';').map((f) => f.trim()).filter(Boolean);

/** Whether a project can be started: a web SDK or an Exe output. */
const isRunnableText = (text) => /Sdk="Microsoft\.NET\.Sdk\.Web"/.test(text) || /<OutputType>\s*(Win)?Exe\s*</i.test(text);

/** Whether two paths name the same file, as Windows compares them. */
const samePath = (a, b) => path.resolve(a).toLowerCase() === path.resolve(b).toLowerCase();

module.exports = { readProjectText, frameworksIn, isRunnableText, samePath };
