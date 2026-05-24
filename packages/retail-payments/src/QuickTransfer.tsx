export const QuickTransfer = ({ onTransfer }: { onTransfer: (amount: number) => void }) => {
  const amounts = [10, 25, 50, 100];
  return (
    <div className="flex gap-2">
      {amounts.map(amt => (
        <button key={amt} onClick={() => onTransfer(amt)} className="px-4 py-2 bg-blue-500 text-white rounded">
          ${amt}
        </button>
      ))}
    </div>
  );
};
