import { ReactNode } from 'react';

interface ContactLinkProps {
  href: string;
  icon: ReactNode;
  label: string;
  hoverColor?: string;
  external?: boolean;
}

export function ContactLink({ href, icon, label, hoverColor, external = true }: ContactLinkProps) {
  return (
    <a
      href={href}
      target={external ? '_blank' : undefined}
      rel={external ? 'noopener noreferrer' : undefined}
      className={`group flex items-center gap-1.5 text-sm text-zinc-400 transition-colors ${hoverColor ?? 'hover:text-white'}`}
    >
      {icon}
      {label}
    </a>
  );
}
