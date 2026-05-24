export const AssetAllocation = ({ allocation }: { allocation: any[] }) => {
  return (
    <div className="bg-white rounded-lg shadow p-6">
      <h3 className="font-bold text-lg mb-4">Asset Allocation</h3>
      <div className="space-y-3">
        {allocation.map((asset, i) => (
          <div key={i}>
            <div className="flex justify-between mb-1">
              <span>{asset.type}</span>
              <span className="font-semibold">{asset.percentage}%</span>
            </div>
            <div className="w-full bg-gray-200 rounded-full h-2">
              <div className="bg-blue-500 h-2 rounded-full" style={{width: `${asset.percentage}%`}}></div>
            </div>
          </div>
        ))}
      </div>
    </div>
  );
};
