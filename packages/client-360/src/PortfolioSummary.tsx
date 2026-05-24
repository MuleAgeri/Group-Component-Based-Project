export const PortfolioSummary = ({ portfolio }: { portfolio: any }) => {
  return (
    <div className="grid grid-cols-3 gap-4">
      <div className="bg-white rounded-lg shadow p-4">
        <p className="text-sm text-gray-600">Total Assets</p>
        <p className="text-2xl font-bold">${portfolio.totalAssets.toLocaleString()}</p>
      </div>
      <div className="bg-white rounded-lg shadow p-4">
        <p className="text-sm text-gray-600">YTD Return</p>
        <p className="text-2xl font-bold text-green-600">+{portfolio.ytdReturn}%</p>
      </div>
      <div className="bg-white rounded-lg shadow p-4">
        <p className="text-sm text-gray-600">Risk Score</p>
        <p className="text-2xl font-bold">{portfolio.riskScore}/10</p>
      </div>
    </div>
  );
};
