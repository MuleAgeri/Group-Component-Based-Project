export const Avatar = ({ src, alt }: { src: string; alt: string }) => {
  return <img src={src} alt={alt} className="rounded-full w-10 h-10" />;
};
