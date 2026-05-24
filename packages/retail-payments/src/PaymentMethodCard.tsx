export const PaymentMethodCard = ({ method }: { method: any }) => {
  return (
    <div className="border rounded-lg p-4 hover:shadow-md transition">
      <div className="flex items-center gap-3">
        <div className="text-2xl">{method.type === 'card' ? '💳' : '🏦'}</div>
        <div>
          <p className="font-semibold">{method.name}</p>
          <p className="text-sm text-gray-600">****{method.last4}</p>
        </div>
      </div>
    </div>
  );
};
