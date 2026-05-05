import type { HTMLAttributes, ReactNode } from "react";
import { cn } from "@repo/utils";

export type CardProps = HTMLAttributes<HTMLDivElement> & {
  title?: string;
  children: ReactNode;
};

export function Card({ className, title, children, ...props }: CardProps) {
  return (
    <div
      className={cn(
        "overflow-hidden rounded-xl border border-slate-200 bg-white shadow-sm",
        className,
      )}
      {...props}
    >
      {title ? (
        <div className="border-b border-slate-100 bg-slate-50 px-6 py-3">
          <h3 className="text-sm font-semibold text-slate-900">{title}</h3>
        </div>
      ) : null}
      <div className="p-6">{children}</div>
    </div>
  );
}
