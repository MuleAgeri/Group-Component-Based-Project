"use client";

import { Button, Card } from "@repo/ui";
import { formatDate } from "@repo/utils";

export type EscalatedCaseCardProps = {
  caseReference: string;
  customerDisplayName: string;
  riskTier: "low" | "medium" | "high";
  queuedAt: Date | string | number;
  onOpenCase?: () => void;
};

const tierStyles: Record<EscalatedCaseCardProps["riskTier"], string> = {
  low: "bg-emerald-100 text-emerald-900",
  medium: "bg-amber-100 text-amber-900",
  high: "bg-rose-100 text-rose-900",
};

export function EscalatedCaseCard({
  caseReference,
  customerDisplayName,
  riskTier,
  queuedAt,
  onOpenCase,
}: EscalatedCaseCardProps) {
  return (
    <Card title={`Case ${caseReference}`}>
      <div className="flex flex-col gap-3 sm:flex-row sm:items-start sm:justify-between">
        <div>
          <p className="font-medium text-slate-900">{customerDisplayName}</p>
          <p className="mt-1 text-sm text-slate-500">
            Queued {formatDate(queuedAt)}
          </p>
          <span
            className={`mt-3 inline-block rounded-full px-2.5 py-0.5 text-xs font-medium capitalize ${tierStyles[riskTier]}`}
          >
            {riskTier} risk
          </span>
        </div>
        <Button variant="default" type="button" onClick={onOpenCase}>
          Open in queue
        </Button>
      </div>
    </Card>
  );
}
