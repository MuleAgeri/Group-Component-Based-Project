export const EvidenceAttachments = ({ attachments }: { attachments: any[] }) => {
  return (
    <div className="bg-white rounded-lg shadow p-6">
      <h3 className="font-bold text-lg mb-4">Evidence & Attachments</h3>
      <div className="grid grid-cols-2 gap-3">
        {attachments.map((file, i) => (
          <div key={i} className="border rounded p-3 hover:bg-gray-50 cursor-pointer">
            <div className="flex items-center gap-2">
              <span className="text-2xl">📎</span>
              <div className="flex-1 min-w-0">
                <p className="font-medium truncate">{file.name}</p>
                <p className="text-xs text-gray-600">{file.size} • {file.date}</p>
              </div>
            </div>
          </div>
        ))}
      </div>
    </div>
  );
};
