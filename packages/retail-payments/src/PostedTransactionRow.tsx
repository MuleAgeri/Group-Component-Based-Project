import { Button } from "@repo/ui";
import { formatDate } from "@repo/utils";

export type PostedTransactionRowProps = {
  merchantDescriptor: string;
  amountUsd: number;
  postedOn: Date | string | number;
};

export function PostedTransactionRow({
  merchantDescriptor,
  amountUsd,
  postedOn,
}: PostedTransactionRowProps) {
  return (
    <div className="flex flex-wrap items-center gap-4 rounded-lg border border-slate-200 bg-white p-4 shadow-sm">
      <div className="min-w-0 flex-1">
        <p className="font-medium text-slate-900">{merchantDescriptor}</p>
        <p className="text-sm text-slate-500">
          Posted {formatDate(postedOn)}
        </p>
      </div>
      <Button variant="secondary">${amountUsd.toFixed(2)}</Button>
    </div>
  );
}
