export const RelatedCases = ({ cases }: { cases: any[] }) => {
  return (
    <div className="bg-white rounded-lg shadow p-6">
      <h3 className="font-bold text-lg mb-4">Related Cases</h3>
      <div className="space-y-2">
        {cases.map((relatedCase, i) => (
          <div key={i} className="flex justify-between items-center p-3 border rounded hover:bg-gray-50">
            <div>
              <p className="font-medium">Case #{relatedCase.id}</p>
              <p className="text-sm text-gray-600">{relatedCase.type}</p>
            </div>
            <span className="text-sm text-blue-600 hover:underline cursor-pointer">View</span>
          </div>
        ))}
      </div>
    </div>
  );
};
