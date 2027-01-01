const youtubeId = (url) => url.match(/(?:youtu\.be\/|youtube\.com\/(?:watch\?(?:.*&)?v=|shorts\/|embed\/))([\w-]{11})/)?.[1];

export default function Video({ url, title }) {
  const yt = youtubeId(url);
  if (yt) return <iframe src={`https://www.youtube-nocookie.com/embed/${yt}`} title={title} allow="fullscreen; encrypted-media" allowFullScreen loading="lazy" />;
  if (/\.(mp4|webm)(\?|$)/i.test(url)) return <video src={url} controls playsInline preload="metadata" />;
  return <p><a href={url} target="_blank" rel="noopener noreferrer">▶ Abrir vídeo</a></p>;
}
