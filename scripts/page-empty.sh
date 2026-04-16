#!/bin/bash
# Replaces page.tsx with empty template and removes landing components

set -e

WEB_DIR="apps/web/src"

# Replace page with empty template
cat > "$WEB_DIR/app/page.tsx" << 'EOF'
export default function Home() {
  return (
    <div className="flex min-h-screen items-center justify-center bg-zinc-950">
      <p className="text-lg text-zinc-400">empty</p>
    </div>
  );
}
EOF

# Remove landing components
rm -f "$WEB_DIR/components/header.tsx"
rm -f "$WEB_DIR/components/action-button.tsx"
rm -f "$WEB_DIR/components/contact-link.tsx"
rm -f "$WEB_DIR/components/tech-badge.tsx"
rm -f "$WEB_DIR/components/icons/tech-icons.tsx"
rm -f "$WEB_DIR/components/icons/contact-icons.tsx"
rm -f "$WEB_DIR/components/icons/logo-icon.tsx"

# Remove dirs if empty
rmdir "$WEB_DIR/components/icons" 2>/dev/null || true
rmdir "$WEB_DIR/components" 2>/dev/null || true

echo "✓ Page set to empty. Landing components removed."
