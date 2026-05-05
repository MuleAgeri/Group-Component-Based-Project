import { AdvisorHouseholdSnapshot } from "@repo/client-360";

export default function BookOfBusinessPage() {
  return (
    <main className="mx-auto flex max-w-lg flex-col gap-6 p-8">
      <header>
        <h1 className="text-2xl font-bold text-slate-900">
          Book of business · household
        </h1>
        <p className="mt-1 text-slate-600">
          Snapshot is imported only from{" "}
          <code className="rounded bg-slate-200 px-1 py-0.5 text-sm">
            @repo/client-360
          </code>
          ; routing and chrome would live in this app.
        </p>
      </header>
      <AdvisorHouseholdSnapshot
        householdName="Rivera · joint with M. Rivera"
        investableAssetsUsd={742000}
        openDepositAndLendingAccounts={5}
      />
    </main>
  );
}
