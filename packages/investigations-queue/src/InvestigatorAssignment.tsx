export const InvestigatorAssignment = ({ investigator, onAssign }: { investigator: any; onAssign: (id: string) => void }) => {
  return (
    <div className="border rounded-lg p-4">
      <h4 className="font-semibold mb-2">Assigned Investigator</h4>
      {investigator ? (
        <div className="flex items-center gap-3">
          <div className="w-10 h-10 bg-blue-500 rounded-full flex items-center justify-center text-white">
            {investigator.initials}
          </div>
          <div>
            <p className="font-medium">{investigator.name}</p>
            <p className="text-sm text-gray-600">{investigator.caseload} active cases</p>
          </div>
        </div>
      ) : (
        <button onClick={() => onAssign('')} className="text-blue-600 hover:underline">Assign Investigator</button>
      )}
    </div>
  );
};
