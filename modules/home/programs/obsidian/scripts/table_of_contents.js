function table_of_contents(tp) {
  const lines = tp.file.content.split("\n");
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

    const link = `[[${tp.file.title}#${text}|${text}]]`;
    headers.push(`>${"    ".repeat(level - 1)}- ${link}`);
  }

  return [">[!SUMMARY] Table of Contents", ...headers].join("\n");
}

module.exports = table_of_contents;
