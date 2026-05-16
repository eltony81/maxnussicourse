import postcss from 'postcss';
import tailwindcss from '@tailwindcss/postcss';
import autoprefixer from 'autoprefixer';

export default function postcssPlugin(context) {
  const processor = postcss([tailwindcss(), autoprefixer()]);

  return async (content, args) => {
    if (!args.path.endsWith('.css')) return content;

    const result = await processor.process(content, {
      from: args.path,
      to: args.path,
    });

    return result.css;
  };
}
