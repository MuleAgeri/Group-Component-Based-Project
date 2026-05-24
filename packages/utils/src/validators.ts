export const isEmail = (email: string): boolean => /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email);
export const isPhone = (phone: string): boolean => /^\d{10}$/.test(phone.replace(/\D/g, ''));
export const isSSN = (ssn: string): boolean => /^\d{3}-\d{2}-\d{4}$/.test(ssn);
