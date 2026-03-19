"use client";

import { useEffect, useRef, useState } from "react";

export function WaveformVisual() {
  const ref = useRef<HTMLDivElement>(null);
  const [visible, setVisible] = useState(false);

  useEffect(() => {
    const el = ref.current;
    if (!el) return;

    const observer = new IntersectionObserver(
      ([entry]) => {
        if (entry.isIntersecting) {
          setVisible(true);
          observer.unobserve(el);
        }
      },
      { threshold: 0.3 }
    );

    observer.observe(el);
    return () => observer.disconnect();
  }, []);

  const bars = [0.4, 0.7, 1, 0.6, 0.9, 0.5, 0.8, 1, 0.3, 0.7, 0.6, 0.9, 0.4, 0.8, 0.5];

  return (
    <div ref={ref} className="relative flex items-center justify-center">
      {/* Pulsing glow */}
      <div className="absolute h-48 w-48 rounded-full bg-brand opacity-10 animate-pulse-ring" />

      {/* Mic circle */}
      <div className={`relative flex h-32 w-32 items-center justify-center rounded-full bg-brand shadow-xl shadow-brand/30 ${visible ? "animate-pulse-mic" : ""}`}>
        <svg className="h-12 w-12 text-white" viewBox="0 0 24 24" fill="currentColor">
          <path d="M12 14c1.66 0 3-1.34 3-3V5c0-1.66-1.34-3-3-3S9 3.34 9 5v6c0 1.66 1.34 3 3 3z" />
          <path d="M17 11c0 2.76-2.24 5-5 5s-5-2.24-5-5H5c0 3.53 2.61 6.43 6 6.92V21h2v-3.08c3.39-.49 6-3.39 6-6.92h-2z" />
        </svg>
      </div>

      {/* Waveform bars */}
      {visible && (
        <div className="absolute flex items-center gap-1">
          {bars.map((scale, i) => (
            <div
              key={i}
              className="waveform-bar"
              style={{
                height: `${scale * 48}px`,
                animationDelay: `${i * 0.08}s`,
                opacity: Math.abs(i - 7) < 4 ? 0 : 0.6,
              }}
            />
          ))}
        </div>
      )}
    </div>
  );
}
