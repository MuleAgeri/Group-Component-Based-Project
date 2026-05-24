export const NotesTimeline = ({ notes }: { notes: any[] }) => {
  return (
    <div className="bg-white rounded-lg shadow p-6">
      <h3 className="font-bold text-lg mb-4">Advisor Notes</h3>
      <div className="space-y-4">
        {notes.map((note, i) => (
          <div key={i} className="border-l-2 border-blue-500 pl-4">
            <p className="text-sm text-gray-600">{note.date} - {note.advisor}</p>
            <p className="mt-1">{note.content}</p>
          </div>
        ))}
      </div>
    </div>
  );
};
