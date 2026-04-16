#!/bin/bash
# Generates the full landing page and all components from scratch

set -e

WEB_DIR="apps/web/src"

# Create directories
mkdir -p "$WEB_DIR/components/icons"

# --- page.tsx ---
cat > "$WEB_DIR/app/page.tsx" << 'ENDFILE'
import { ActionButton } from '@/components/action-button';
import { ContactLink } from '@/components/contact-link';
import {
  DiscordIcon,
  EmailIcon,
  GlobeIcon,
  LinkedInIcon,
  TelegramIcon,
  WhatsAppIcon,
} from '@/components/icons/contact-icons';
import { Header } from '@/components/header';
import {
  GraphqlIcon,
  NestjsIcon,
  NextjsIcon,
  PrismaIcon,
  TurborepoIcon,
} from '@/components/icons/tech-icons';
import { TechBadge } from '@/components/tech-badge';
import { ComponentProps, ReactNode } from 'react';

const API_URL = process.env.NEXT_PUBLIC_API_URL ?? 'http://localhost:4000';

const header = {
  title: 'GitConnections',
  description: 'Startup template — Next.js + NestJS monorepo. Ready to build.',
} as const;

const actions: ComponentProps<typeof ActionButton>[] = [
  { href: `${API_URL}/docs`, label: 'REST API Docs', variant: 'primary' },
  { href: `${API_URL}/graphql`, label: 'GraphQL Playground', variant: 'secondary' },
];

const techStack: { icon: ReactNode; label: string }[] = [
  { icon: <NextjsIcon />, label: 'Next.js' },
  { icon: <NestjsIcon />, label: 'NestJS' },
  { icon: <PrismaIcon />, label: 'Prisma' },
  { icon: <GraphqlIcon />, label: 'GraphQL' },
  { icon: <TurborepoIcon />, label: 'Turborepo' },
];

const contacts: ComponentProps<typeof ContactLink>[] = [
  { href: 'mailto:oscarkortez@gmail.com', icon: <EmailIcon />, label: 'Email', external: false },
  { href: 'https://gitconnections.dev', icon: <GlobeIcon />, label: 'Web' },
  {
    href: 'https://wa.me/0000000000',
    icon: <WhatsAppIcon />,
    label: 'WhatsApp',
    hoverColor: 'hover:text-[#25D366]',
  },
  {
    href: 'https://linkedin.com/in/oscarkortez',
    icon: <LinkedInIcon />,
    label: 'LinkedIn',
    hoverColor: 'hover:text-[#0A66C2]',
  },
  {
    href: 'https://discord.gg/gitconnections',
    icon: <DiscordIcon />,
    label: 'Discord',
    hoverColor: 'hover:text-[#5865F2]',
  },
  {
    href: 'https://t.me/oscarkortez',
    icon: <TelegramIcon />,
    label: 'Telegram',
    hoverColor: 'hover:text-[#26A5E4]',
  },
];

export default function Home() {
  return (
    <div className="flex min-h-screen items-center justify-center bg-zinc-950">
      <main className="flex flex-col items-center gap-8 text-center">
        <Header {...header} />

        <div className="flex gap-4">
          {actions.map((action) => (
            <ActionButton key={action.label} {...action} />
          ))}
        </div>

        <div className="mt-8 flex gap-6">
          {techStack.map((tech) => (
            <TechBadge key={tech.label} icon={tech.icon} label={tech.label} />
          ))}
        </div>

        <footer className="mt-12 flex flex-col items-center gap-4 border-t border-zinc-800 pt-8">
          <p className="text-sm text-zinc-500">Built by Oscar Cortez</p>
          <div className="flex gap-5">
            {contacts.map((contact) => (
              <ContactLink key={contact.label} {...contact} />
            ))}
          </div>
        </footer>
      </main>
    </div>
  );
}
ENDFILE

# --- header.tsx ---
cat > "$WEB_DIR/components/header.tsx" << 'ENDFILE'
import { LogoIcon } from '@/components/icons/logo-icon';

interface HeaderProps {
  title: string;
  description: string;
}

export function Header({ title, description }: HeaderProps) {
  return (
    <>
      <div className="flex items-center gap-3">
        <LogoIcon className="h-10 w-10" />
        <h1 className="text-4xl font-bold tracking-tight text-white">{title}</h1>
      </div>
      <p className="max-w-md text-lg text-zinc-400">{description}</p>
    </>
  );
}
ENDFILE

# --- action-button.tsx ---
cat > "$WEB_DIR/components/action-button.tsx" << 'ENDFILE'
interface ActionButtonProps {
  href: string;
  label: string;
  variant?: 'primary' | 'secondary';
}

export function ActionButton({ href, label, variant = 'primary' }: ActionButtonProps) {
  const styles = {
    primary:
      'rounded-full bg-white px-6 py-3 text-sm font-medium text-zinc-950 transition-colors hover:bg-zinc-200',
    secondary:
      'rounded-full border border-zinc-700 px-6 py-3 text-sm font-medium text-white transition-colors hover:border-zinc-500 hover:bg-zinc-800',
  };

  return (
    <a href={href} target="_blank" rel="noopener noreferrer" className={styles[variant]}>
      {label}
    </a>
  );
}
ENDFILE

# --- contact-link.tsx ---
cat > "$WEB_DIR/components/contact-link.tsx" << 'ENDFILE'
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
ENDFILE

# --- tech-badge.tsx ---
cat > "$WEB_DIR/components/tech-badge.tsx" << 'ENDFILE'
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
ENDFILE

# --- logo-icon.tsx ---
cat > "$WEB_DIR/components/icons/logo-icon.tsx" << 'ENDFILE'
export function LogoIcon({ className }: { className?: string }) {
  return (
    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 32 32" className={className}>
      <g transform="rotate(30 16 16)">
        <line x1="8" y1="8" x2="24" y2="8" stroke="#999" strokeWidth="1.5" />
        <line x1="8" y1="8" x2="16" y2="22" stroke="#999" strokeWidth="1.5" />
        <circle cx="8" cy="8" r="3.5" fill="#00FFFF" />
        <circle cx="24" cy="8" r="3.5" fill="#0000FF" />
        <circle cx="16" cy="22" r="3.5" fill="#FF00FF" />
      </g>
    </svg>
  );
}
ENDFILE

# --- contact-icons.tsx ---
cat > "$WEB_DIR/components/icons/contact-icons.tsx" << 'ENDFILE'
const iconClass = 'h-5 w-5 transition-all duration-300';

export function EmailIcon() {
  return (
    <svg className={iconClass} viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round">
      <rect width="20" height="16" x="2" y="4" rx="2" />
      <path d="m22 7-8.97 5.7a1.94 1.94 0 01-2.06 0L2 7" />
    </svg>
  );
}

export function GlobeIcon() {
  return (
    <svg className={iconClass} viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round">
      <circle cx="12" cy="12" r="10" />
      <path d="M12 2a14.5 14.5 0 000 20 14.5 14.5 0 000-20" />
      <path d="M2 12h20" />
    </svg>
  );
}

export function WhatsAppIcon() {
  return (
    <svg className={iconClass} viewBox="0 0 24 24" fill="currentColor">
      <path d="M17.472 14.382c-.297-.149-1.758-.867-2.03-.967-.273-.099-.471-.148-.67.15-.197.297-.767.966-.94 1.164-.173.199-.347.223-.644.075-.297-.15-1.255-.463-2.39-1.475-.883-.788-1.48-1.761-1.653-2.059-.173-.297-.018-.458.13-.606.134-.133.298-.347.446-.52.149-.174.198-.298.298-.497.099-.198.05-.371-.025-.52-.075-.149-.669-1.612-.916-2.207-.242-.579-.487-.5-.669-.51-.173-.008-.371-.01-.57-.01-.198 0-.52.074-.792.372-.272.297-1.04 1.016-1.04 2.479 0 1.462 1.065 2.875 1.213 3.074.149.198 2.096 3.2 5.077 4.487.709.306 1.262.489 1.694.625.712.227 1.36.195 1.871.118.571-.085 1.758-.719 2.006-1.413.248-.694.248-1.289.173-1.413-.074-.124-.272-.198-.57-.347m-5.421 7.403h-.004a9.87 9.87 0 01-5.031-1.378l-.361-.214-3.741.982.998-3.648-.235-.374a9.86 9.86 0 01-1.51-5.26c.001-5.45 4.436-9.884 9.888-9.884 2.64 0 5.122 1.03 6.988 2.898a9.825 9.825 0 012.893 6.994c-.003 5.45-4.437 9.884-9.885 9.884m8.413-18.297A11.815 11.815 0 0012.05 0C5.495 0 .16 5.335.157 11.892c0 2.096.547 4.142 1.588 5.945L.057 24l6.305-1.654a11.882 11.882 0 005.683 1.448h.005c6.554 0 11.89-5.335 11.893-11.893a11.821 11.821 0 00-3.48-8.413z" />
    </svg>
  );
}

export function LinkedInIcon() {
  return (
    <svg className={iconClass} viewBox="0 0 24 24" fill="currentColor">
      <path d="M20.447 20.452h-3.554v-5.569c0-1.328-.027-3.037-1.852-3.037-1.853 0-2.136 1.445-2.136 2.939v5.667H9.351V9h3.414v1.561h.046c.477-.9 1.637-1.85 3.37-1.85 3.601 0 4.267 2.37 4.267 5.455v6.286zM5.337 7.433a2.062 2.062 0 01-2.063-2.065 2.064 2.064 0 112.063 2.065zm1.782 13.019H3.555V9h3.564v11.452zM22.225 0H1.771C.792 0 0 .774 0 1.729v20.542C0 23.227.792 24 1.771 24h20.451C23.2 24 24 23.227 24 22.271V1.729C24 .774 23.2 0 22.222 0h.003z" />
    </svg>
  );
}

export function DiscordIcon() {
  return (
    <svg className={iconClass} viewBox="0 0 24 24" fill="currentColor">
      <path d="M20.317 4.3698a19.7913 19.7913 0 00-4.8851-1.5152.0741.0741 0 00-.0785.0371c-.211.3753-.4447.8648-.6083 1.2495-1.8447-.2762-3.68-.2762-5.4868 0-.1636-.3933-.4058-.8742-.6177-1.2495a.077.077 0 00-.0785-.037 19.7363 19.7363 0 00-4.8852 1.515.0699.0699 0 00-.0321.0277C.5334 9.0458-.319 13.5799.0992 18.0578a.0824.0824 0 00.0312.0561c2.0528 1.5076 4.0413 2.4228 5.9929 3.0294a.0777.0777 0 00.0842-.0276c.4616-.6304.8731-1.2952 1.226-1.9942a.076.076 0 00-.0416-.1057c-.6528-.2476-1.2743-.5495-1.8722-.8923a.077.077 0 01-.0076-.1277c.1258-.0943.2517-.1923.3718-.2914a.0743.0743 0 01.0776-.0105c3.9278 1.7933 8.18 1.7933 12.0614 0a.0739.0739 0 01.0785.0095c.1202.099.246.1981.3728.2924a.077.077 0 01-.0066.1276 12.2986 12.2986 0 01-1.873.8914.0766.0766 0 00-.0407.1067c.3604.698.7719 1.3628 1.225 1.9932a.076.076 0 00.0842.0286c1.961-.6067 3.9495-1.5219 6.0023-3.0294a.077.077 0 00.0313-.0552c.5004-5.177-.8382-9.6739-3.5485-13.6604a.061.061 0 00-.0312-.0286zM8.02 15.3312c-1.1825 0-2.1569-1.0857-2.1569-2.419 0-1.3332.9555-2.4189 2.157-2.4189 1.2108 0 2.1757 1.0952 2.1568 2.419 0 1.3332-.9555 2.4189-2.1569 2.4189zm7.9748 0c-1.1825 0-2.1569-1.0857-2.1569-2.419 0-1.3332.9554-2.4189 2.1569-2.4189 1.2108 0 2.1757 1.0952 2.1568 2.419 0 1.3332-.946 2.4189-2.1568 2.4189z" />
    </svg>
  );
}

export function TelegramIcon() {
  return (
    <svg className={iconClass} viewBox="0 0 24 24" fill="currentColor">
      <path d="M11.944 0A12 12 0 000 12a12 12 0 0012 12 12 12 0 0012-12A12 12 0 0012 0a12 12 0 00-.056 0zm4.962 7.224c.1-.002.321.023.465.14a.506.506 0 01.171.325c.016.093.036.306.02.472-.18 1.898-.962 6.502-1.36 8.627-.168.9-.499 1.201-.82 1.23-.696.065-1.225-.46-1.9-.902-1.056-.693-1.653-1.124-2.678-1.8-1.185-.78-.417-1.21.258-1.91.177-.184 3.247-2.977 3.307-3.23.007-.032.014-.15-.056-.212s-.174-.041-.249-.024c-.106.024-1.793 1.14-5.061 3.345-.479.33-.913.49-1.302.48-.428-.008-1.252-.241-1.865-.44-.752-.245-1.349-.374-1.297-.789.027-.216.325-.437.893-.663 3.498-1.524 5.83-2.529 6.998-3.014 3.332-1.386 4.025-1.627 4.476-1.635z" />
    </svg>
  );
}
ENDFILE

# --- tech-icons.tsx ---
cat > "$WEB_DIR/components/icons/tech-icons.tsx" << 'ENDFILE'
const iconClass = 'h-5 w-5 transition-all duration-300 grayscale opacity-50 group-hover:grayscale-0 group-hover:opacity-100';

export function NextjsIcon() {
  return (
    <svg className={iconClass} viewBox="0 0 180 180" fill="none">
      <mask id="next-mask" style={{ maskType: 'alpha' }} maskUnits="userSpaceOnUse" x="0" y="0" width="180" height="180">
        <circle cx="90" cy="90" r="90" fill="black" />
      </mask>
      <g mask="url(#next-mask)">
        <circle cx="90" cy="90" r="90" fill="black" />
        <path d="M149.508 157.52L69.142 54H54v71.97h12.114V69.384l73.885 95.461a90.304 90.304 0 009.509-7.325z" fill="url(#next-a)" />
        <rect x="115" y="54" width="12" height="72" fill="url(#next-b)" />
      </g>
      <circle cx="90" cy="90" r="88" stroke="white" strokeOpacity="0.25" strokeWidth="4" />
      <defs>
        <linearGradient id="next-a" x1="109" y1="116.5" x2="144.5" y2="160.5" gradientUnits="userSpaceOnUse">
          <stop stopColor="white" />
          <stop offset="1" stopColor="white" stopOpacity="0" />
        </linearGradient>
        <linearGradient id="next-b" x1="121" y1="54" x2="120.799" y2="106.875" gradientUnits="userSpaceOnUse">
          <stop stopColor="white" />
          <stop offset="1" stopColor="white" stopOpacity="0" />
        </linearGradient>
      </defs>
    </svg>
  );
}

export function NestjsIcon() {
  return (
    <svg className={iconClass} viewBox="0 0 256 255" fill="none">
      <path
        d="M153.3 0c-4.5 0-8.7 2-11.5 5.3 8 2.8 13 9.5 14 17 .1 1.2.2 2.4.1 3.5.1 1-.1 2-.2 3-2.6-1-5.2-1.4-8-1.4-1.7 0-3.4.2-5 .6-1.3.3-2.5.7-3.7 1.2l-1.8 1c-.6.3-1.2.7-1.8 1.1-.9.6-1.7 1.2-2.5 1.9-2.7-3.3-7.1-7.5-12.4-9.6-3.1-1.3-6.5-1.9-9.8-1.4 2.4 2.4 4 4.8 5 7.4 1.2 3 1.6 6.2 1.6 9.4 0 2.1-.3 4.2-.8 6.2-.3 1.3-.7 2.5-1.2 3.7-.4 1-.9 2-1.5 2.9l-.3.6c-6-3.7-13.8-5.8-20.3-5.8h-1l-1.3.1c-.5.6-.9 1.3-1.3 2-1.8 3.1-2.8 6.5-3 10.1-.2 3.5.5 7 2 10.2.4.9.8 1.7 1.3 2.5-1.8 1.2-3.5 2.7-5 4.4-3.6 4-5.9 9-6.8 14.3-.9 5.4-.3 10.9 1.5 16-3.6 2.5-6.6 5.9-8.5 9.9-2 4.1-3 8.6-2.7 13.1.3 4.5 1.7 8.9 4.2 12.7 2.5 3.8 5.9 7 9.8 9.1-1 6.3 0 12.8 3 18.4 3 5.6 7.8 10 13.6 12.7 1 .5 2 .9 3.1 1.2.4 2.2 1 4.4 1.8 6.5 3 7.4 8.6 13.5 15.6 17.3 7 3.8 15.1 5.2 23 4l.4-.1c5.2 5 12 8.2 19.4 9 7.4.8 14.9-1 21.1-5.1 2.2 3.5 5.3 6.3 9 8.2 3.8 1.9 8 2.7 12.2 2.5 4.2-.3 8.3-1.7 11.8-4 3.5-2.4 6.3-5.7 8-9.5 4.3.5 8.6 0 12.6-1.7 4-1.6 7.5-4.3 10.2-7.7 2.7-3.5 4.4-7.6 5-11.9.5-4.3 0-8.6-1.7-12.6 4-3 7.1-7.1 9-11.8 1.8-4.8 2.3-10 1.4-15-.9-5.1-3.2-9.8-6.6-13.6-3.3-3.8-7.7-6.6-12.5-8 .2-2.7 0-5.5-.7-8.1-1.5-5.6-5-10.5-9.8-13.7-4.8-3.3-10.6-4.7-16.3-4l-.5.1c-2.7-4.7-7.2-8.1-12.4-9.5-5.2-1.4-10.8-.7-15.5 2-2.2-2.4-4.9-4.3-7.8-5.6-3-1.3-6.2-2-9.5-2.1h-.1c-4.3-3-9-5.3-14-6.8l-.2-.4c-2.3-4-5.6-7.4-9.5-9.8C164.2 1.4 159 0 153.3 0z"
        fill="#E0234E"
      />
    </svg>
  );
}

export function PrismaIcon() {
  return (
    <svg className={iconClass} viewBox="0 0 256 310" fill="none">
      <path
        d="M254.313 235.519L148.871 9.218c-4.8-10.3-19.4-11.7-26.1-2.5L2.09 173.521c-5.2 7.1-3.4 17.1 3.9 22l118.4 80c3.5 2.4 7.9 3 12 1.7l112.8-36.6c7.1-2.3 10.9-10 8.5-17.1l-3.4-8z"
        fill="#2D3748"
      />
      <path
        d="M233.6 228.9L140 15.4c-3-7-13-8.4-17.8-2.4L18.9 170.2c-3.4 4.2-2.6 10.3 1.6 13.6l100.7 78.1c2.6 2 6 2.7 9.1 1.7l98.7-27.5c5.5-1.5 8.5-7.4 6.4-12.8l-1.8-4.4z"
        fill="white"
      />
    </svg>
  );
}

export function GraphqlIcon() {
  return (
    <svg className={iconClass} viewBox="0 0 256 288" fill="none">
      <path
        d="M152.576 32.963l59.146 34.15a25.819 25.819 0 0044.723 25.818 25.819 25.819 0 00-18.88-43.139l-1.873.109-59.147-34.15a25.819 25.819 0 00-45.058-17.2 25.819 25.819 0 0021.089 34.412zM103.424 255.014l-59.146-34.15A25.819 25.819 0 000 195.046a25.819 25.819 0 0044.278 17.321l1.873-.109 59.147 34.15a25.819 25.819 0 0045.058 17.2 25.819 25.819 0 00-46.932-8.594zM236.678 187.373V119.07a25.819 25.819 0 0019.16-31.237 25.819 25.819 0 00-44.724 19.553v68.303a25.819 25.819 0 00-19.16 31.237 25.819 25.819 0 0044.724-19.553zM19.322 100.604v68.303a25.819 25.819 0 00-19.16 31.237 25.819 25.819 0 0044.724-19.553V112.29a25.819 25.819 0 0019.16-31.237 25.819 25.819 0 00-44.724 19.553z"
        fill="#E535AB"
      />
      <path d="M152.576 32.963L103.424 255.014" stroke="#E535AB" strokeWidth="10" />
      <path d="M236.678 187.373L19.322 100.604" stroke="#E535AB" strokeWidth="10" />
      <path d="M236.678 100.604L19.322 187.373" stroke="#E535AB" strokeWidth="10" />
    </svg>
  );
}

export function TurborepoIcon() {
  return (
    <svg className={iconClass} viewBox="0 0 256 256" fill="none">
      <circle cx="128" cy="128" r="128" fill="#0F0F0F" />
      <path
        d="M128 40c-48.6 0-88 39.4-88 88s39.4 88 88 88 88-39.4 88-88-39.4-88-88-88zm0 144c-30.9 0-56-25.1-56-56s25.1-56 56-56 56 25.1 56 56-25.1 56-56 56z"
        fill="white"
      />
      <path d="M128 96c-17.7 0-32 14.3-32 32s14.3 32 32 32 32-14.3 32-32-14.3-32-32-32z" fill="white" />
    </svg>
  );
}
ENDFILE

echo "✓ Landing page restored with all components."
