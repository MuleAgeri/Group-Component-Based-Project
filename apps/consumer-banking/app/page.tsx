import { PostedTransactionRow } from "@repo/retail-payments";

export default function AccountsActivityPage() {
  return (
    <main className="mx-auto flex max-w-lg flex-col gap-6 p-8">
      <header>
        <h1 className="text-2xl font-bold text-slate-900">
          Checking · recent activity
        </h1>
        <p className="mt-1 text-slate-600">
          Rows below are composed only from{" "}
          <code className="rounded bg-slate-200 px-1 py-0.5 text-sm">
            @repo/retail-payments
          </code>
          ; this app is an assembly shell.
        </p>
      </header>
      <PostedTransactionRow
        merchantDescriptor="Whole Foods Market #4412"
        amountUsd={87.43}
        postedOn={new Date()}
      />
      <PostedTransactionRow
        merchantDescriptor="Payroll deposit · ACME Corp"
        amountUsd={3250.0}
        postedOn="2026-04-30T09:00:00.000Z"
      />
    </main>
  );
}
