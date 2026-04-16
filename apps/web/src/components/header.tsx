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
        <h1 className="font-heading text-4xl font-bold tracking-tight text-white">{title}</h1>
      </div>
      <p className="max-w-md text-lg text-zinc-400">{description}</p>
    </>
  );
}
