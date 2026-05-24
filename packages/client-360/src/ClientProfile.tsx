export const ClientProfile = ({ client }: { client: any }) => {
  return (
    <div className="bg-white rounded-lg shadow p-6">
      <div className="flex items-center gap-4">
        <div className="w-16 h-16 bg-blue-500 rounded-full flex items-center justify-center text-white text-2xl">
          {client.initials}
        </div>
        <div>
          <h2 className="text-2xl font-bold">{client.name}</h2>
          <p className="text-gray-600">{client.email}</p>
        </div>
      </div>
    </div>
  );
};
