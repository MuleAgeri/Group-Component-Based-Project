export const TransactionDetails = ({ transaction }: { transaction: any }) => {
  return (
    <div className="bg-white rounded-lg shadow p-6">
      <h3 className="text-xl font-bold mb-4">Transaction Details</h3>
      <div className="space-y-2">
        <div className="flex justify-between"><span>Merchant:</span><span>{transaction.merchant}</span></div>
        <div className="flex justify-between"><span>Amount:</span><span>${transaction.amount}</span></div>
        <div className="flex justify-between"><span>Date:</span><span>{transaction.date}</span></div>
        <div className="flex justify-between"><span>Status:</span><span>{transaction.status}</span></div>
      </div>
    </div>
  );
};
