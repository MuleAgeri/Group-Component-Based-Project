export const FraudScoreIndicator = ({ score }: { score: number }) => {
  const getColor = () => {
    if (score >= 80) return 'text-red-600';
    if (score >= 50) return 'text-orange-600';
    return 'text-yellow-600';
  };
  return (
    <div className="flex items-center gap-2">
      <div className="text-2xl font-bold {getColor()}">{score}</div>
      <div className="text-sm text-gray-600">Risk Score</div>
    </div>
  );
};
