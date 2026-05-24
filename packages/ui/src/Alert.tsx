export const Alert = ({ children, type = "info" }: { children: React.ReactNode; type?: string }) => {
  return <div className="p-4 rounded border">{children}</div>;
};
