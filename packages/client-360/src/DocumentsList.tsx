export const DocumentsList = ({ documents }: { documents: any[] }) => {
  return (
    <div className="bg-white rounded-lg shadow p-6">
      <h3 className="font-bold text-lg mb-4">Documents</h3>
      <div className="space-y-2">
        {documents.map((doc, i) => (
          <div key={i} className="flex items-center justify-between p-3 hover:bg-gray-50 rounded">
            <div className="flex items-center gap-3">
              <span className="text-2xl">📄</span>
              <div>
                <p className="font-medium">{doc.name}</p>
                <p className="text-sm text-gray-600">{doc.date}</p>
              </div>
            </div>
            <button className="text-blue-600 hover:underline">View</button>
          </div>
        ))}
      </div>
    </div>
  );
};
