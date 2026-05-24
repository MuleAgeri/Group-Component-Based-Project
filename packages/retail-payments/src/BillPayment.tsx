export const BillPayment = ({ bill }: { bill: any }) => {
  return (
    <div className="border rounded-lg p-4 hover:shadow transition">
      <div className="flex justify-between items-start">
        <div>
          <p className="font-semibold">{bill.payee}</p>
          <p className="text-sm text-gray-600">Due: {bill.dueDate}</p>
        </div>
        <div className="text-right">
          <p className="font-bold text-lg">${bill.amount}</p>
          <button className="text-sm text-blue-600 hover:underline">Pay Now</button>
        </div>
      </div>
    </div>
  );
};
