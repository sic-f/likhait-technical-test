export function formatCategoryName(name: string): string {
  var trimmedString = name.trim();

  return String(trimmedString).charAt(0).toUpperCase() + String(trimmedString).slice(1);
}
