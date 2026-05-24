export const addDays = (date: Date, days: number): Date => {
  const result = new Date(date);
  result.setDate(result.getDate() + days);
  return result;
};
export const diffDays = (date1: Date, date2: Date): number => Math.floor((date2.getTime() - date1.getTime()) / (1000 * 60 * 60 * 24));
