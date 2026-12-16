// Generate inst/COPYRIGHTS from the modules included in the webpack bundle.
// Usage: npm run copyrights
const fs = require("fs");
const path = require("path");

const statsFile = process.argv[2];
const outFile = process.argv[3];
const stats = JSON.parse(fs.readFileSync(statsFile, "utf8"));

// collect package directories of bundled modules
const packages = new Map();
function walk(modules) {
  for (const m of modules) {
    if (m.modules) {
      walk(m.modules);
      continue;
    }
    const name = (m.name || "").split("!").pop();
    const re = /node_modules\/((@[^/]+\/)?[^/]+)/g;
    let match, last = null;
    while ((match = re.exec(name)) !== null) last = match;
    if (!last) continue;
    const dir = name.slice(0, last.index + last[0].length).replace(/^\.\//, "");
    if (!packages.has(dir)) packages.set(dir, 0);
    packages.set(dir, packages.get(dir) + (m.size || 0));
  }
}
walk(stats.modules);

// build tools injected in the bundle are not distributed as libraries
const ignore = new Set(["style-loader", "css-loader"]);

function licenseText(dir) {
  const files = fs.readdirSync(dir).filter(f => /^(license|licence|copying)/i.test(f));
  return files.length > 0 ? fs.readFileSync(path.join(dir, files[0]), "utf8").trim() : null;
}

const entries = [];
for (const dir of packages.keys()) {
  const pkg = JSON.parse(fs.readFileSync(path.join(dir, "package.json"), "utf8"));
  if (ignore.has(pkg.name)) continue;
  let author = pkg.author;
  if (author && typeof author === "object") author = author.name;
  entries.push({
    name: pkg.name,
    version: pkg.version,
    license: typeof pkg.license === "string" ? pkg.license : JSON.stringify(pkg.license),
    author: author || "",
    url: (pkg.homepage || (pkg.repository && (pkg.repository.url || pkg.repository)) || "").toString()
      .replace(/^git\+/, "").replace(/\.git$/, ""),
    text: licenseText(dir)
  });
}
entries.sort((a, b) => a.name.localeCompare(b.name));

// VisActor packages don't ship a LICENSE file: use the one from the VChart repository
const VISACTOR_LICENSE = `MIT License

Copyright (c) 2023 Bytedance, Inc. and its affiliates.

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.`;

// Standard license texts, for packages without a license file
const TEMPLATES = {
  "ISC": holder => `ISC License

Copyright (c) ${holder}

Permission to use, copy, modify, and/or distribute this software for any
purpose with or without fee is hereby granted, provided that the above
copyright notice and this permission notice appear in all copies.

THE SOFTWARE IS PROVIDED "AS IS" AND THE AUTHOR DISCLAIMS ALL WARRANTIES WITH
REGARD TO THIS SOFTWARE INCLUDING ALL IMPLIED WARRANTIES OF MERCHANTABILITY
AND FITNESS. IN NO EVENT SHALL THE AUTHOR BE LIABLE FOR ANY SPECIAL, DIRECT,
INDIRECT, OR CONSEQUENTIAL DAMAGES OR ANY DAMAGES WHATSOEVER RESULTING FROM
LOSS OF USE, DATA OR PROFITS, WHETHER IN AN ACTION OF CONTRACT, NEGLIGENCE OR
OTHER TORTIOUS ACTION, ARISING OUT OF OR IN CONNECTION WITH THE USE OR
PERFORMANCE OF THIS SOFTWARE.`,
  "BSD-2-Clause": holder => `BSD 2-Clause License

Copyright (c) ${holder}

Redistribution and use in source and binary forms, with or without
modification, are permitted provided that the following conditions are met:

1. Redistributions of source code must retain the above copyright notice, this
   list of conditions and the following disclaimer.

2. Redistributions in binary form must reproduce the above copyright notice,
   this list of conditions and the following disclaimer in the documentation
   and/or other materials provided with the distribution.

THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE
DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE
FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL
DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR
SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER
CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY,
OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE
OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.`
};

let out = `vchartr bundles the following JavaScript libraries in
inst/htmlwidgets/vchart.js. Their copyright and license notices are reproduced
below. Notices of code adapted by these libraries from other projects
(d3, fmin, vega, venn.js, wordcloud2.js) are in
inst/htmlwidgets/vchart.js.LICENSE.txt.

Files in inst/d3-format-locale are locale definitions from d3-format
(ISC license, Copyright 2010-2021 Mike Bostock).

This file is generated with 'npm run copyrights', do not edit by hand.

Summary
=======

`;
for (const e of entries) {
  out += `${e.name} ${e.version} (${e.license})${e.author ? ", " + e.author : ""}${e.url ? "\n  " + e.url : ""}\n`;
}
out += "\n\nLicenses\n========\n";
for (const e of entries) {
  let text = e.text;
  if (!text && e.name.startsWith("@visactor/")) text = VISACTOR_LICENSE;
  out += `\n------------------------------------------------------------------------------\n${e.name} ${e.version}\n------------------------------------------------------------------------------\n\n`;
  if (!text && TEMPLATES[e.license] && e.author) text = TEMPLATES[e.license](e.author.replace(/\s*<[^>]*>/, ""));
  if (!text) throw new Error(`No license text for ${e.name} (${e.license}): add a template`);
  out += text + "\n";
}
fs.writeFileSync(outFile, out);
console.log(`${outFile}: ${entries.length} packages`);
