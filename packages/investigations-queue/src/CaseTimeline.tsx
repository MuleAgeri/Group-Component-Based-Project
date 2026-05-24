export const CaseTimeline = ({ events }: { events: any[] }) => {
  return (
    <div className="space-y-4">
      {events.map((event, i) => (
        <div key={i} className="flex gap-3">
          <div className="w-3 h-3 bg-blue-500 rounded-full mt-1"></div>
          <div className="flex-1">
            <p className="font-medium">{event.action}</p>
            <p className="text-sm text-gray-600">{event.timestamp} by {event.user}</p>
            {event.notes && <p className="text-sm mt-1">{event.notes}</p>}
          </div>
        </div>
      ))}
    </div>
  );
};
