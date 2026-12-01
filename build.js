// Wraps daily-color-challenge.html into a standalone index.html for static hosting.
const fs = require('fs'), path = require('path');
const src = fs.readFileSync(path.join(__dirname, 'daily-color-challenge.html'), 'utf8');
const cut = src.indexOf('<main');
const desc = 'A two-minute daily game: find the color of five everyday things on one honeycomb wheel.';
fs.writeFileSync(path.join(__dirname, 'index.html'), `<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1,viewport-fit=cover">
<meta name="description" content="${desc}">
<meta property="og:title" content="Daily Color Challenge">
<meta property="og:description" content="${desc}">
<style>:root{color-scheme:light;padding-top:env(safe-area-inset-top,0px);padding-bottom:env(safe-area-inset-bottom,0px);box-sizing:border-box}body{margin:0}[hidden]{display:none!important}</style>
${src.slice(0, cut)}</head>
<body>
${src.slice(cut)}</body>
</html>
`);
