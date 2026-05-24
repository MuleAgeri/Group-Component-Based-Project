export const TransactionSearch = ({ onSearch }: { onSearch: (query: string) => void }) => {
  return (
    <div className="relative">
      <input
        type="text"
        placeholder="Search transactions..."
        onChange={(e) => onSearch(e.target.value)}
        className="w-full px-4 py-2 border rounded-lg pl-10"
      />
      <span className="absolute left-3 top-2.5">🔍</span>
    </div>
  );
};
