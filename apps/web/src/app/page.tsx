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
import {
  GraphqlIcon,
  NestjsIcon,
  NextjsIcon,
  PrismaIcon,
  TurborepoIcon,
} from '@/components/icons/tech-icons';
import { TechBadge } from '@/components/tech-badge';
import Image from 'next/image';
import { ComponentProps, ReactNode } from 'react';

const API_URL = process.env.NEXT_PUBLIC_API_URL ?? 'http://localhost:4000';
const isLocal = API_URL.includes('localhost');

const actions: ComponentProps<typeof ActionButton>[] = [
  {
    href: isLocal ? `${API_URL}/docs` : `api.${API_URL}/docs`,
    label: 'REST API Docs',
    variant: 'primary',
  },
  {
    href: isLocal ? `${API_URL}/graphql` : `api.${API_URL}/graphql`,
    label: 'GraphQL Playground',
    variant: 'secondary',
  },
  {
    href: '/ai-cost-analysis.md',
    label: 'AI Cost Analysis',
    variant: 'secondary',
  },
];

const techStack: { icon: ReactNode; label: string }[] = [
  { icon: <NextjsIcon />, label: 'Next.js' },
  { icon: <NestjsIcon />, label: 'NestJS' },
  { icon: <PrismaIcon />, label: 'Prisma' },
  { icon: <GraphqlIcon />, label: 'GraphQL' },
  { icon: <TurborepoIcon />, label: 'Turborepo' },
];

const sponsors = [
  {
    href: 'https://faztdeploy.com',
    src: '/ignition.png',
    alt: 'Ignition',
    width: 160,
    height: 120,
  },
  {
    href: 'https://gitconnections.com',
    src: '/gitconnections-dark.png',
    alt: 'GitConnections',
    width: 170,
    height: 170,
  },
];

const contacts: ComponentProps<typeof ContactLink>[] = [
  { href: 'mailto:oscarkortez@gmail.com', icon: <EmailIcon />, label: 'Email', external: false },
  { href: 'https://gitconnections.com', icon: <GlobeIcon />, label: 'Web' },
  {
    href: 'https://wa.me/59177703364',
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
      <main className="flex flex-col items-center gap-10 px-6 text-center">
        {/* Hero — LaunchKit */}
        <div className="flex flex-col items-center gap-4">
          <Image
            src="/launchkit.png"
            alt="LaunchKit"
            width={120}
            height={120}
            priority
            unoptimized={isLocal}
          />
          <h1 className="font-heading text-5xl font-bold tracking-tight text-white">LaunchKit</h1>
          <p className="max-w-lg text-lg text-zinc-400">
            From zero to production in minutes. Full-stack template with CI/CD included — ready to
            build with AI or without it.
          </p>
        </div>

        {/* Actions */}
        <div className="flex items-center gap-6">
          {actions.map((action, i) => (
            <div key={action.label} className="flex items-center gap-6">
              {i > 0 && <span className="text-zinc-700">|</span>}
              <a
                href={action.href}
                target="_blank"
                rel="noopener noreferrer"
                className="text-sm text-zinc-500 underline underline-offset-4 transition-colors hover:text-white"
              >
                {action.label}
              </a>
            </div>
          ))}
        </div>

        {/* Tech stack */}
        <div className="flex gap-6">
          {techStack.map((tech) => (
            <TechBadge key={tech.label} icon={tech.icon} label={tech.label} />
          ))}
        </div>

        {/* Powered by chain */}
        <div className="mt-4 flex flex-col items-center gap-6">
          <p className="text-sm tracking-widest text-zinc-600 uppercase">Powered by</p>
          <div className="flex items-center gap-12">
            {sponsors.map((s, i) => (
              <div key={s.alt} className="flex items-center gap-12">
                {i > 0 && <span className="text-zinc-700">/</span>}
                <a
                  href={s.href}
                  target="_blank"
                  rel="noopener noreferrer"
                  className="opacity-60 transition-opacity hover:opacity-100"
                >
                  <Image src={s.src} alt={s.alt} width={s.width} height={s.height} />
                </a>
              </div>
            ))}
          </div>
        </div>

        {/* Footer */}
        <footer className="mt-8 flex flex-col items-center gap-4 border-t border-zinc-800 pt-8">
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
