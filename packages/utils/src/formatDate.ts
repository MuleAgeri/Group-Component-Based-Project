export function formatDate(
  date: Date | string | number,
  locale: string = "en-US",
): string {
  const d =
    typeof date === "string" || typeof date === "number"
      ? new Date(date)
      : date;
  return new Intl.DateTimeFormat(locale, { dateStyle: "medium" }).format(d);
}
