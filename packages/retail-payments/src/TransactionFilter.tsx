export const TransactionFilter = ({ onFilter }: { onFilter: (filter: string) => void }) => {
  return (
    <div className="flex gap-2 p-4">
      <button onClick={() => onFilter('all')} className="px-4 py-2 rounded">All</button>
      <button onClick={() => onFilter('pending')} className="px-4 py-2 rounded">Pending</button>
      <button onClick={() => onFilter('posted')} className="px-4 py-2 rounded">Posted</button>
    </div>
  );
};
