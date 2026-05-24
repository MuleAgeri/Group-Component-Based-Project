export const Dropdown = ({ options }: { options: string[] }) => {
  return <select className="border rounded px-3 py-2">{options.map(opt => <option key={opt}>{opt}</option>)}</select>;
};
