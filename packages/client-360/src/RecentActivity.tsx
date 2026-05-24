export const RecentActivity = ({ activities }: { activities: any[] }) => {
  return (
    <div className="bg-white rounded-lg shadow p-6">
      <h3 className="font-bold text-lg mb-4">Recent Activity</h3>
      <div className="space-y-3">
        {activities.map((activity, i) => (
          <div key={i} className="flex items-start gap-3">
            <div className="w-2 h-2 bg-blue-500 rounded-full mt-2"></div>
            <div className="flex-1">
              <p className="font-medium">{activity.description}</p>
              <p className="text-sm text-gray-600">{activity.date}</p>
            </div>
          </div>
        ))}
      </div>
    </div>
  );
};
