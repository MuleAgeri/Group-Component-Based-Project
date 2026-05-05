import { Card } from "@repo/ui";

export type AdvisorHouseholdSnapshotProps = {
  householdName: string;
  investableAssetsUsd: number;
  openDepositAndLendingAccounts: number;
};

export function AdvisorHouseholdSnapshot({
  householdName,
  investableAssetsUsd,
  openDepositAndLendingAccounts,
}: AdvisorHouseholdSnapshotProps) {
  const formattedAssets = new Intl.NumberFormat("en-US", {
    style: "currency",
    currency: "USD",
    maximumFractionDigits: 0,
  }).format(investableAssetsUsd);

  return (
    <Card title="Household overview">
      <p className="text-lg font-semibold text-slate-900">{householdName}</p>
      <dl className="mt-4 grid grid-cols-1 gap-4 text-sm sm:grid-cols-2">
        <div>
          <dt className="text-slate-500">Investable assets</dt>
          <dd className="font-medium text-slate-900">{formattedAssets}</dd>
        </div>
        <div>
          <dt className="text-slate-500">Open DDA &amp; lending accounts</dt>
          <dd className="font-medium text-slate-900">
            {openDepositAndLendingAccounts}
          </dd>
        </div>
      </dl>
    </Card>
  );
}
