export const Tooltip = ({ children, text }: { children: React.ReactNode; text: string }) => {
  return <div className="relative group">{children}<span className="hidden group-hover:block absolute">{text}</span></div>;
};
