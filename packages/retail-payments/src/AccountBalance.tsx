export const AccountBalance = ({ balance, available }: { balance: number; available: number }) => {
  return (
    <div className="bg-gradient-to-r from-blue-500 to-blue-700 text-white rounded-lg p-6">
      <p className="text-sm opacity-90">Current Balance</p>
      <p className="text-4xl font-bold">${balance.toFixed(2)}</p>
      <p className="text-sm mt-2">Available: ${available.toFixed(2)}</p>
    </div>
  );
};
