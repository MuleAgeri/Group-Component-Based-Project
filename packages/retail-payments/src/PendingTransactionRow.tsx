export const PendingTransactionRow = ({ transaction }: { transaction: any }) => {
  return (
    <div className="flex justify-between p-3 border-b hover:bg-gray-50">
      <span className="font-medium">{transaction.merchant}</span>
      <span className="text-gray-600">${transaction.amount}</span>
    </div>
  );
};
