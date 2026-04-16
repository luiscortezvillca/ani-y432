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
