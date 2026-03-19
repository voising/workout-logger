import type { Metadata } from "next";
import Link from "next/link";

export const metadata: Metadata = {
  title: "VoxLift Blog — Workout Logging Tips & Guides",
  description:
    "Workout tracking tips, voice logging guides, and app comparisons from VoxLift. Learn how to log workouts faster and build better training habits.",
};

export default function BlogLayout({
  children,
}: Readonly<{
  children: React.ReactNode;
}>) {
  return (
    <div className="min-h-screen bg-[#0A0A0A] text-white">
      <header className="border-b border-white/10">
        <div className="mx-auto flex max-w-4xl items-center justify-between px-6 py-5">
          <Link
            href="/blog"
            className="text-xl font-bold tracking-tight text-white"
          >
            <span className="text-[#FF5722]">VoxLift</span> Blog
          </Link>
          <Link
            href="/"
            className="text-sm text-white/60 transition-colors hover:text-white"
          >
            &larr; Back to Home
          </Link>
        </div>
      </header>
      <main>{children}</main>
    </div>
  );
}
