// What is read of a project file: node test/project-file.js
const assert = require('assert');
const fs = require('fs');
const os = require('os');
const path = require('path');
const { readProjectText, frameworksIn, isRunnableText } = require('../project-file');

const file = path.join(fs.mkdtempSync(path.join(os.tmpdir(), 'project-file-')), 'A.csproj');
fs.writeFileSync(file, '<Project Sdk="Microsoft.NET.Sdk"><!-- <OutputType>Exe</OutputType> --><TargetFrameworks> net8.0; net10.0;</TargetFrameworks></Project>');
const text = readProjectText(file);
assert.strictEqual(isRunnableText(text), false, 'a commented-out Exe does not make it runnable');
assert.deepStrictEqual(frameworksIn(text), ['net8.0', 'net10.0']);
assert.strictEqual(isRunnableText('<OutputType>WinExe</OutputType>'), true);
assert.strictEqual(isRunnableText('<Project Sdk="Microsoft.NET.Sdk.Web">'), true);
fs.rmSync(path.dirname(file), { recursive: true });
console.log('project-file: ok');
