export const clamp = (num: number, min: number, max: number): number => Math.min(Math.max(num, min), max);
export const randomInt = (min: number, max: number): number => Math.floor(Math.random() * (max - min + 1)) + min;
export const percentage = (value: number, total: number): number => (value / total) * 100;
