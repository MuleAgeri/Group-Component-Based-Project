import { EscalatedCaseCard } from "@repo/investigations-queue";

export default function InvestigationsInboxPage() {
  return (
    <main className="mx-auto flex max-w-lg flex-col gap-6 p-8">
      <header>
        <h1 className="text-2xl font-bold text-slate-900">
          AML investigations · escalated
        </h1>
        <p className="mt-1 text-slate-600">
          Case cards ship from{" "}
          <code className="rounded bg-slate-200 px-1 py-0.5 text-sm">
            @repo/investigations-queue
          </code>
          ; this channel only wires data and navigation.
        </p>
      </header>
      <EscalatedCaseCard
        caseReference="INV-2026-08912"
        customerDisplayName="Alex Rivera (personal)"
        riskTier="high"
        queuedAt="2026-05-01T14:22:00.000Z"
      />
    </main>
  );
}
