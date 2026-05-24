export const CaseNotes = ({ notes, onAddNote }: { notes: any[]; onAddNote: (note: string) => void }) => {
  return (
    <div className="bg-white rounded-lg shadow p-6">
      <h3 className="font-bold text-lg mb-4">Investigation Notes</h3>
      <div className="space-y-3 mb-4">
        {notes.map((note, i) => (
          <div key={i} className="bg-gray-50 rounded p-3">
            <p className="text-sm text-gray-600 mb-1">{note.timestamp} - {note.author}</p>
            <p>{note.content}</p>
          </div>
        ))}
      </div>
      <button onClick={() => onAddNote('')} className="w-full px-4 py-2 bg-blue-500 text-white rounded hover:bg-blue-600">
        Add Note
      </button>
    </div>
  );
};
