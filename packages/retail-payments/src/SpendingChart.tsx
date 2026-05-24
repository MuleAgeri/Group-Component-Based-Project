export const SpendingChart = ({ data }: { data: any[] }) => {
  return (
    <div className="bg-white rounded-lg shadow p-6">
      <h3 className="text-lg font-bold mb-4">Spending Overview</h3>
      <div className="space-y-2">
        {data.map((item, i) => (
          <div key={i} className="flex items-center gap-2">
            <span className="w-24 text-sm">{item.category}</span>
            <div className="flex-1 bg-gray-200 rounded h-6">
              <div className="bg-blue-500 h-6 rounded" style={{width: `${item.percentage}%`}}></div>
            </div>
            <span className="w-16 text-right">${item.amount}</span>
          </div>
        ))}
      </div>
    </div>
  );
};
