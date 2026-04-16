import type { MDXComponents } from 'mdx/types';
import type { ComponentPropsWithoutRef } from 'react';

type HeadingProps = ComponentPropsWithoutRef<'h1'>;
type PProps = ComponentPropsWithoutRef<'p'>;
type ListProps = ComponentPropsWithoutRef<'ul'>;
type ListItemProps = ComponentPropsWithoutRef<'li'>;
type StrongProps = ComponentPropsWithoutRef<'strong'>;

const fontSyne = { fontFamily: 'var(--font-syne)' };
const fontDM = { fontFamily: 'var(--font-dm-sans)' };

export function useMDXComponents(components: MDXComponents): MDXComponents {
  return {
    h1: ({ children }: HeadingProps) => (
      <h1 className="text-foreground mt-8 mb-4 text-3xl font-black" style={fontSyne}>
        {children}
      </h1>
    ),
    h2: ({ children }: HeadingProps) => (
      <h2 className="text-foreground mt-10 mb-3 text-xl font-black" style={fontSyne}>
        {children}
      </h2>
    ),
    h3: ({ children }: HeadingProps) => (
      <h3 className="text-foreground mt-6 mb-2 text-base font-bold" style={fontSyne}>
        {children}
      </h3>
    ),
    p: ({ children }: PProps) => (
      <p className="text-muted-foreground mb-4 leading-relaxed" style={fontDM}>
        {children}
      </p>
    ),
    ul: ({ children }: ListProps) => (
      <ul className="text-muted-foreground mb-4 list-disc space-y-1 pl-5" style={fontDM}>
        {children}
      </ul>
    ),
    ol: ({ children }: ListProps) => (
      <ol className="text-muted-foreground mb-4 list-decimal space-y-1 pl-5" style={fontDM}>
        {children}
      </ol>
    ),
    li: ({ children }: ListItemProps) => (
      <li className="text-muted-foreground" style={fontDM}>
        {children}
      </li>
    ),
    strong: ({ children }: StrongProps) => (
      <strong className="text-foreground font-bold">{children}</strong>
    ),
    hr: () => <hr className="my-8 border-[#8c25f4]/20" />,
    ...components,
  };
}
