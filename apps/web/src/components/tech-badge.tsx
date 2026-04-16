import { ReactNode } from 'react';

interface TechBadgeProps {
  icon: ReactNode;
  label: string;
}

export function TechBadge({ icon, label }: TechBadgeProps) {
  return (
    <span className="group flex items-center gap-1.5 text-sm text-zinc-500 transition-colors hover:text-white">
      {icon}
      {label}
    </span>
  );
}
