export const Progress = ({ value }: { value: number }) => {
  return <div className="w-full bg-gray-200 rounded"><div className="bg-blue-600 h-2 rounded" style={{width: `${value}%`}}></div></div>;
};
