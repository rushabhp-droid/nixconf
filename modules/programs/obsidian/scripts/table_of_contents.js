function buildToc(content, title) {
  const lines = content.split("\n");
  let inCodeBlock = false;
  const headers = [];

  for (const line of lines) {
    if (/^\s*(```|~~~)/.test(line)) {
      inCodeBlock = !inCodeBlock;
      continue;
    }
    if (inCodeBlock) continue;

    const match = line.match(/^(#+)\s+(.+)$/);
    if (!match) continue;

    const level = match[1].length;
    const text = match[2].replace(/[\[\]]+/g, "").trim();
    if (!text || text.toLowerCase() === "table of contents") continue;

    const link = `[[${title}#${text}|${text}]]`;
    headers.push(`>${"    ".repeat(level - 1)}- ${link}`);
  }

  return [">[!SUMMARY] Table of Contents", ...headers].join("\n");
}

function table_of_contents(tp) {
  const editor = tp.app.workspace.activeEditor?.editor;
  const content = editor ? editor.getValue() : tp.file.content;
  const toc = buildToc(content, tp.file.title);

  if (editor) {
    const lines = content.split("\n");
    const start = lines.findIndex((l) =>
      /^>\s*\[!SUMMARY\]\s+Table of Contents\s*$/i.test(l),
    );
    if (start !== -1) {
      let end = start + 1;
      while (end < lines.length && lines[end].startsWith(">")) {
        end++;
      }
      editor.replaceRange(
        toc,
        { line: start, ch: 0 },
        { line: end - 1, ch: lines[end - 1].length },
      );
      return "";
    }
  }

  return toc;
}

module.exports = table_of_contents;
