import type { ButtonHTMLAttributes } from "react";
import { cva, type VariantProps } from "@repo/utils";

const buttonVariants = cva(
  "inline-flex items-center justify-center rounded-md px-4 py-2 text-sm font-medium transition-colors focus-visible:outline focus-visible:outline-2 focus-visible:outline-offset-2 disabled:pointer-events-none disabled:opacity-50",
  {
    variants: {
      variant: {
        default:
          "bg-slate-900 text-white hover:bg-slate-800 focus-visible:outline-slate-900",
        secondary:
          "bg-slate-100 text-slate-900 hover:bg-slate-200 focus-visible:outline-slate-400",
        outline:
          "border border-slate-300 bg-transparent hover:bg-slate-50 focus-visible:outline-slate-400",
      },
    },
    defaultVariants: {
      variant: "default",
    },
  },
);

export type ButtonProps = ButtonHTMLAttributes<HTMLButtonElement> &
  VariantProps<typeof buttonVariants>;

export function Button({ className, variant, ...props }: ButtonProps) {
  return (
    <button
      type="button"
      className={buttonVariants({ variant, className })}
      {...props}
    />
  );
}
