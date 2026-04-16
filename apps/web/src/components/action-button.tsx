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
