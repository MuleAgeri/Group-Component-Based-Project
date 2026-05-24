export const Badge = ({ children, variant = "default" }: { children: React.ReactNode; variant?: string }) => {
  return <span className="px-2 py-1 rounded text-sm">{children}</span>;
};
