export const AccountList = ({ accounts }: { accounts: any[] }) => {
  return (
    <div className="bg-white rounded-lg shadow">
      <div className="p-4 border-b">
        <h3 className="font-bold text-lg">Accounts</h3>
      </div>
      <div className="divide-y">
        {accounts.map((acc, i) => (
          <div key={i} className="p-4 flex justify-between hover:bg-gray-50">
            <div>
              <p className="font-semibold">{acc.name}</p>
              <p className="text-sm text-gray-600">{acc.type}</p>
            </div>
            <p className="font-bold">${acc.balance.toLocaleString()}</p>
          </div>
        ))}
      </div>
    </div>
  );
};
