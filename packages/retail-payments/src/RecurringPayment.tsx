export const RecurringPayment = ({ payment }: { payment: any }) => {
  return (
    <div className="border rounded p-4 flex justify-between items-center">
      <div>
        <p className="font-semibold">{payment.name}</p>
        <p className="text-sm text-gray-600">{payment.frequency}</p>
      </div>
      <p className="font-bold">${payment.amount}</p>
    </div>
  );
};
