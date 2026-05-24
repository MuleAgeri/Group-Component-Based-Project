export const unique = <T>(arr: T[]): T[] => [...new Set(arr)];
export const groupBy = <T>(arr: T[], key: keyof T) => arr.reduce((acc, item) => {
  const group = String(item[key]);
  acc[group] = acc[group] || [];
  acc[group].push(item);
  return acc;
}, {} as Record<string, T[]>);
