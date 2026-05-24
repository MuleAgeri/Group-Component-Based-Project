export const Tabs = ({ tabs }: { tabs: Array<{ label: string; content: React.ReactNode }> }) => {
  return <div className="border rounded">{tabs.map(tab => <div key={tab.label}>{tab.label}</div>)}</div>;
};
