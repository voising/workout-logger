"use client";

import { useEffect, useRef, type ReactNode } from "react";

type RevealType = "up" | "scale" | "left" | "right";

export function ScrollReveal({
  children,
  type = "up",
  delay = 0,
  className = "",
}: {
  children: ReactNode;
  type?: RevealType;
  delay?: number;
  className?: string;
}) {
  const ref = useRef<HTMLDivElement>(null);

  useEffect(() => {
    const el = ref.current;
    if (!el) return;

    const observer = new IntersectionObserver(
      ([entry]) => {
        if (entry.isIntersecting) {
          el.classList.add("visible");
          observer.unobserve(el);
        }
      },
      { threshold: 0.15, rootMargin: "0px 0px -40px 0px" }
    );

    observer.observe(el);
    return () => observer.disconnect();
  }, []);

  const revealClass = {
    up: "reveal",
    scale: "reveal-scale",
    left: "reveal-left",
    right: "reveal-right",
  }[type];

  return (
    <div
      ref={ref}
      className={`${revealClass} ${className}`}
      style={{ transitionDelay: `${delay}ms` }}
    >
      {children}
    </div>
  );
}
