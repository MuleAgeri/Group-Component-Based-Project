export const GoalsTracker = ({ goals }: { goals: any[] }) => {
  return (
    <div className="bg-white rounded-lg shadow p-6">
      <h3 className="font-bold text-lg mb-4">Financial Goals</h3>
      <div className="space-y-4">
        {goals.map((goal, i) => (
          <div key={i}>
            <div className="flex justify-between mb-1">
              <span className="font-medium">{goal.name}</span>
              <span className="text-sm text-gray-600">{goal.progress}%</span>
            </div>
            <div className="w-full bg-gray-200 rounded-full h-2">
              <div className="bg-green-500 h-2 rounded-full" style={{width: `${goal.progress}%`}}></div>
            </div>
          </div>
        ))}
      </div>
    </div>
  );
};
