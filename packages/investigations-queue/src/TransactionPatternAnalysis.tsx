export const TransactionPatternAnalysis = ({ patterns }: { patterns: any[] }) => {
  return (
    <div className="bg-white rounded-lg shadow p-6">
      <h3 className="font-bold text-lg mb-4">Pattern Analysis</h3>
      <div className="space-y-3">
        {patterns.map((pattern, i) => (
          <div key={i} className="border-l-4 border-orange-500 pl-3">
            <p className="font-medium">{pattern.type}</p>
            <p className="text-sm text-gray-600">{pattern.description}</p>
            <p className="text-sm font-semibold text-orange-600">Confidence: {pattern.confidence}%</p>
          </div>
        ))}
      </div>
    </div>
  );
};
