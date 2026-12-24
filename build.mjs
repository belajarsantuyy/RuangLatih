import { build } from 'esbuild'
await build({
  entryPoints: ['src/main.jsx'],
  outfile: 'public/app.js',
  bundle: true,
  minify: true,
  jsx: 'automatic',
  external: ['/*.ttf', '/*.png', '/*.svg'],
  define: { 'process.env.NODE_ENV': '"production"' },
  legalComments: 'eof',
})
