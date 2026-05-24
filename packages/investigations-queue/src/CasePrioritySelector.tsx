export const CasePrioritySelector = ({ priority, onChange }: { priority: string; onChange: (p: string) => void }) => {
  const priorities = ['Low', 'Medium', 'High', 'Critical'];
  const colors = {
    Low: 'bg-gray-200 text-gray-800',
    Medium: 'bg-yellow-200 text-yellow-800',
    High: 'bg-orange-200 text-orange-800',
    Critical: 'bg-red-200 text-red-800'
  };
  return (
    <div className="flex gap-2">
      {priorities.map(p => (
        <button
          key={p}
          onClick={() => onChange(p)}
          className={`px-3 py-1 rounded ${priority === p ? colors[p as keyof typeof colors] : 'bg-gray-100'}`}
        >
          {p}
        </button>
      ))}
    </div>
  );
};
