import katex from "katex";

// Solo interpreta $...$ como fórmula si hay comandos LaTeX (así "$480" sigue siendo dinero)
export default function Rich({ text }) {
  if (!/\\[a-zA-Z]/.test(text)) return <span className="pre">{text}</span>;
  return <span className="pre">{text.split(/(\$\$[^$]+\$\$|\$[^$\n]+\$)/).map((part, i) => {
    if (!/^\$.*\$$/s.test(part)) return part;
    const html = katex.renderToString(part.replace(/^\$+|\$+$/g, ""), { throwOnError: false, output: "mathml" });
    return <span key={i} dangerouslySetInnerHTML={{ __html: html }} />;
  })}</span>;
}
