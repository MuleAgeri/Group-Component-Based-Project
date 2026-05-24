export const RiskAssessment = ({ assessment }: { assessment: any }) => {
  return (
    <div className="bg-white rounded-lg shadow p-6">
      <h3 className="font-bold text-lg mb-4">Risk Assessment</h3>
      <div className="space-y-3">
        <div className="flex justify-between">
          <span>Risk Tolerance:</span>
          <span className="font-semibold">{assessment.tolerance}</span>
        </div>
        <div className="flex justify-between">
          <span>Time Horizon:</span>
          <span className="font-semibold">{assessment.timeHorizon} years</span>
        </div>
        <div className="flex justify-between">
          <span>Investment Style:</span>
          <span className="font-semibold">{assessment.style}</span>
        </div>
      </div>
    </div>
  );
};
