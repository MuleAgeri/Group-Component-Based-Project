export const AlertRuleCard = ({ rule }: { rule: any }) => {
  return (
    <div className="border rounded-lg p-4 hover:shadow-md transition">
      <div className="flex justify-between items-start mb-2">
        <h4 className="font-semibold">{rule.name}</h4>
        <span className={`px-2 py-1 rounded text-xs ${rule.enabled ? 'bg-green-100 text-green-800' : 'bg-gray-100 text-gray-800'}`}>
          {rule.enabled ? 'Active' : 'Inactive'}
        </span>
      </div>
      <p className="text-sm text-gray-600 mb-2">{rule.description}</p>
      <div className="flex gap-4 text-sm">
        <span>Triggers: {rule.triggerCount}</span>
        <span>Threshold: {rule.threshold}</span>
      </div>
    </div>
  );
};
