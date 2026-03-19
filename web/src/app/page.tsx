import Link from "next/link";
import { ScrollReveal } from "@/components/ScrollReveal";
import { AnimatedCounter } from "@/components/AnimatedCounter";
import { WaveformVisual } from "@/components/WaveformVisual";

/* ───── Data ───── */

const problems = [
  {
    pain: "Too many taps to log a set",
    detail:
      "Strong, Hevy, and JEFIT require 5-10 taps to log a single set. By the third exercise, you've stopped logging entirely.",
    icon: "taps",
  },
  {
    pain: "Your hands are sweaty",
    detail:
      "You just finished a set of deadlifts. Your hands are chalked, sweaty, or wrapped. The last thing you want is to navigate a complex app UI.",
    icon: "sweat",
  },
  {
    pain: "You forget to log",
    detail:
      "Friction kills habits. If logging takes effort, you skip it. Then you have no data, no progress tracking, no motivation feedback loop.",
    icon: "forget",
  },
];

const features = [
  {
    icon: "mic",
    title: "Voice-first logging",
    description:
      'Say "50 reps of pushups" or "3 sets of 12 bench press at 80kg" and it\'s logged. One sentence replaces 5-10 taps.',
    color: "from-orange-500/10 to-red-500/10",
  },
  {
    icon: "brain",
    title: "On-device speech recognition",
    description:
      "All voice processing happens on your iPhone. No cloud, no internet required. Works in airplane mode, in the gym basement, everywhere.",
    color: "from-blue-500/10 to-cyan-500/10",
  },
  {
    icon: "zap",
    title: "Smart exercise matching",
    description:
      '"Bench", "bench press", "barbell bench press" — VoxLift understands them all. 50+ exercises with fuzzy matching built in.',
    color: "from-violet-500/10 to-purple-500/10",
  },
  {
    icon: "chart",
    title: "Progress you can see",
    description:
      "Weekly volume charts, personal records, workout heatmaps, and muscle group breakdowns. Your stats, beautifully visualized.",
    color: "from-emerald-500/10 to-teal-500/10",
  },
];

const steps = [
  {
    num: "01",
    title: "Start a session",
    desc: 'Tap the mic and say "Upper body, bench press and curls." Your session is created with exercises ready to go.',
  },
  {
    num: "02",
    title: "Log with your voice",
    desc: 'Between sets, tap the mic: "12 reps at 80 kg." Done. The set appears on your exercise card instantly.',
  },
  {
    num: "03",
    title: "Track your progress",
    desc: "End the session. See your stats build over time — volume trends, personal records, workout streaks.",
  },
];

const freeFeatures = [
  "Unlimited voice logging",
  "Session creation by voice",
  "Active session view",
  "Last 7 days history",
  "Home screen widget",
  "50+ exercise dictionary",
];

const proFeatures = [
  "Everything in Free",
  "Full workout history",
  "Progress charts & stats",
  "Personal records tracking",
  "Search & filter sessions",
  "Data export",
];

const quotes = [
  {
    text: "I want to track my progress but I always forget to log by the third exercise.",
    source: "Gym regular",
    platform: "r/fitness",
  },
  {
    text: "Is there a workout app where I can just say what I did? My hands are too sweaty to type mid-set.",
    source: "User",
    platform: "r/bodybuilding",
  },
  {
    text: "I use Apple Notes to track workouts because every app has too many taps. There has to be a better way.",
    source: "User",
    platform: "r/GymMotivation",
  },
];

/* ───── Apple Icon SVG ───── */

function AppleIcon({ className = "h-5 w-5" }: { className?: string }) {
  return (
    <svg className={className} viewBox="0 0 24 24" fill="currentColor">
      <path d="M18.71 19.5C17.88 20.74 17 21.95 15.66 21.97C14.32 21.99 13.89 21.18 12.37 21.18C10.84 21.18 10.37 21.95 9.09997 21.99C7.78997 22.03 6.79997 20.68 5.95997 19.47C4.24997 17 2.93997 12.45 4.69997 9.39C5.56997 7.87 7.12997 6.91 8.81997 6.88C10.1 6.86 11.32 7.75 12.11 7.75C12.89 7.75 14.37 6.68 15.92 6.84C16.57 6.87 18.39 7.1 19.56 8.82C19.47 8.88 17.39 10.1 17.41 12.63C17.44 15.65 20.06 16.66 20.09 16.67C20.06 16.74 19.67 18.11 18.71 19.5ZM13 3.5C13.73 2.67 14.94 2.04 15.94 2C16.07 3.17 15.6 4.35 14.9 5.19C14.21 6.04 13.07 6.7 11.95 6.61C11.8 5.46 12.36 4.26 13 3.5Z" />
    </svg>
  );
}

/* ───── Page ───── */

export default function Home() {
  return (
    <div className="min-h-screen bg-bg-primary overflow-x-hidden">
      {/* ── Nav ── */}
      <nav className="sticky top-0 z-50 border-b border-text-tertiary/10 bg-bg-primary/80 backdrop-blur-xl">
        <div className="mx-auto flex max-w-6xl items-center justify-between px-6 py-4">
          <Link href="/" className="flex items-center gap-3 group">
            <div className="h-9 w-9 rounded-xl bg-brand flex items-center justify-center transition-transform group-hover:scale-110">
              <svg className="h-5 w-5 text-white" viewBox="0 0 24 24" fill="currentColor">
                <path d="M12 14c1.66 0 3-1.34 3-3V5c0-1.66-1.34-3-3-3S9 3.34 9 5v6c0 1.66 1.34 3 3 3z" />
                <path d="M17 11c0 2.76-2.24 5-5 5s-5-2.24-5-5H5c0 3.53 2.61 6.43 6 6.92V21h2v-3.08c3.39-.49 6-3.39 6-6.92h-2z" />
              </svg>
            </div>
            <span className="text-lg font-bold text-text-primary">VoxLift</span>
          </Link>
          <div className="flex items-center gap-6">
            <Link href="/blog" className="hidden text-sm font-medium text-text-secondary transition-colors hover:text-text-primary sm:block">
              Blog
            </Link>
            <Link href="/support" className="hidden text-sm font-medium text-text-secondary transition-colors hover:text-text-primary sm:block">
              Support
            </Link>
            <a href="#download" className="cta-glow inline-flex items-center gap-2 rounded-full bg-brand px-5 py-2.5 text-sm font-semibold text-white transition-all hover:brightness-110">
              <AppleIcon className="h-4 w-4" />
              Download
            </a>
          </div>
        </div>
      </nav>

      {/* ── Hero ── */}
      <section className="relative mx-auto max-w-6xl px-6 pb-24 pt-16 md:pt-24">
        <div className="orb orb-brand -right-32 -top-32 h-96 w-96 animate-float-slow" />
        <div className="orb orb-secondary -left-24 top-48 h-72 w-72 animate-float" />

        <div className="relative flex flex-col items-center gap-16 md:flex-row md:gap-20">
          <div className="flex-1 text-center md:text-left">
            <div className="animate-fade-in-up">
              <div className="inline-flex items-center gap-2 rounded-full border border-text-tertiary/15 bg-bg-secondary/80 px-4 py-1.5 text-sm text-text-secondary backdrop-blur-sm">
                <span className="inline-block h-2 w-2 rounded-full bg-success" style={{ animation: "pulse-ring 1s ease-in-out infinite" }} />
                Free on the App Store
              </div>
            </div>

            <h1 className="mt-8 text-5xl font-extrabold tracking-tight text-text-primary animate-fade-in-up delay-100 md:text-7xl md:leading-[1.05]">
              Log workouts{" "}
              <span className="bg-gradient-to-r from-brand to-amber-500 bg-clip-text text-transparent">
                with your voice.
              </span>
            </h1>

            <p className="mt-6 max-w-xl text-lg leading-relaxed text-text-secondary animate-fade-in-up delay-200 md:text-xl">
              Say your sets, see them logged. No tapping through exercise lists,
              no typing reps. Just speak between sets and keep lifting.
            </p>

            <div className="mt-10 flex flex-col items-center gap-4 animate-fade-in-up delay-300 sm:flex-row md:justify-start">
              <a href="#download" className="cta-glow inline-flex items-center gap-2.5 rounded-full bg-brand px-8 py-4 text-base font-semibold text-white shadow-lg shadow-brand/25 transition-all hover:brightness-110 hover:shadow-xl hover:shadow-brand/30">
                <AppleIcon />
                Download for iPhone
              </a>
              <span className="text-sm text-text-tertiary">
                Free &middot; iOS 18+
              </span>
            </div>
          </div>

          <div className="flex-1 flex justify-center animate-fade-in-scale delay-300">
            <WaveformVisual />
          </div>
        </div>

        <div className="mt-16 flex justify-center animate-bounce-subtle md:mt-24">
          <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" className="text-text-tertiary">
            <path d="M7 13l5 5 5-5M7 6l5 5 5-5" />
          </svg>
        </div>
      </section>

      {/* ── Problem ── */}
      <section className="relative border-y border-text-tertiary/10 bg-bg-tertiary/40 py-24">
        <div className="mx-auto max-w-6xl px-6">
          <ScrollReveal>
            <h2 className="text-center text-3xl font-bold text-text-primary md:text-4xl">
              Logging workouts is{" "}
              <span className="text-error">broken.</span>
            </h2>
            <p className="mx-auto mt-4 max-w-2xl text-center text-lg text-text-secondary">
              Your hands are busy, your phone is sweaty, and every workout app wants you to tap through menus mid-set.
            </p>
          </ScrollReveal>

          <div className="mt-16 grid gap-6 md:grid-cols-3">
            {problems.map((p, i) => (
              <ScrollReveal key={p.pain} delay={i * 120}>
                <div className="card-hover group rounded-2xl border border-error/10 bg-bg-secondary p-7">
                  <div className="mb-4 flex h-11 w-11 items-center justify-center rounded-xl bg-error/10">
                    <ProblemIcon name={p.icon} />
                  </div>
                  <h3 className="text-lg font-semibold text-text-primary">{p.pain}</h3>
                  <p className="mt-2 text-sm leading-relaxed text-text-secondary">{p.detail}</p>
                </div>
              </ScrollReveal>
            ))}
          </div>
        </div>
      </section>

      {/* ── Features ── */}
      <section className="py-24">
        <div className="mx-auto max-w-6xl px-6">
          <ScrollReveal>
            <h2 className="text-center text-3xl font-bold text-text-primary md:text-4xl">
              VoxLift does it{" "}
              <span className="bg-gradient-to-r from-brand to-brand-secondary bg-clip-text text-transparent">
                differently.
              </span>
            </h2>
          </ScrollReveal>

          <div className="mt-16 grid gap-6 md:grid-cols-2">
            {features.map((f, i) => (
              <ScrollReveal key={f.title} delay={i * 100}>
                <div className="card-hover group rounded-2xl border border-text-tertiary/10 bg-bg-secondary p-8">
                  <div className="flex gap-5">
                    <div className={`flex h-14 w-14 shrink-0 items-center justify-center rounded-2xl bg-gradient-to-br ${f.color} transition-transform group-hover:scale-110`}>
                      <FeatureIcon name={f.icon} />
                    </div>
                    <div>
                      <h3 className="text-lg font-semibold text-text-primary">{f.title}</h3>
                      <p className="mt-2 text-sm leading-relaxed text-text-secondary">{f.description}</p>
                    </div>
                  </div>
                </div>
              </ScrollReveal>
            ))}
          </div>
        </div>
      </section>

      {/* ── Demo ── */}
      <section className="border-y border-text-tertiary/10 bg-bg-tertiary/40 py-24 overflow-hidden">
        <div className="mx-auto max-w-6xl px-6">
          <ScrollReveal>
            <h2 className="text-center text-3xl font-bold text-text-primary md:text-4xl">
              See how it works.
            </h2>
            <p className="mx-auto mt-4 max-w-lg text-center text-lg text-text-secondary">
              One voice command. Instant logging. Zero friction.
            </p>
          </ScrollReveal>

          <ScrollReveal type="scale">
            <div className="mt-16 mx-auto max-w-2xl">
              <div className="rounded-2xl border border-text-tertiary/10 bg-bg-secondary p-8 space-y-6">
                <DemoStep command='"Upper body, bench press and curls"' result="Session created with 2 exercises" />
                <div className="h-px bg-text-tertiary/10" />
                <DemoStep command='"12 reps of bench press at 80 kg"' result="Set logged: 12×80kg" />
                <div className="h-px bg-text-tertiary/10" />
                <DemoStep command='"3 sets of 10 curls at 15 kg"' result="3 sets logged: 10×15kg each" />
                <div className="h-px bg-text-tertiary/10" />
                <DemoStep command='"50 pushups"' result="Set logged: 50 reps (bodyweight)" />
              </div>
            </div>
          </ScrollReveal>
        </div>
      </section>

      {/* ── How It Works ── */}
      <section className="relative py-24 overflow-hidden">
        <div className="mx-auto max-w-6xl px-6">
          <ScrollReveal>
            <h2 className="text-center text-3xl font-bold text-text-primary md:text-4xl">
              Three steps. Zero friction.
            </h2>
          </ScrollReveal>

          <div className="relative mt-16">
            <div className="absolute left-8 top-0 hidden h-full w-px bg-gradient-to-b from-brand/40 via-brand-secondary/40 to-brand/40 md:left-1/2 md:block" />

            <div className="space-y-12 md:space-y-16">
              {steps.map((step, i) => (
                <ScrollReveal key={step.num} type={i % 2 === 0 ? "left" : "right"} delay={i * 150}>
                  <div className={`flex flex-col items-center gap-6 md:flex-row ${i % 2 === 1 ? "md:flex-row-reverse" : ""}`}>
                    <div className="flex-1 text-center md:text-right">
                      {i % 2 === 0 && <StepContent title={step.title} desc={step.desc} />}
                    </div>
                    <div className="relative z-10 flex h-16 w-16 shrink-0 items-center justify-center rounded-full border-4 border-bg-primary bg-gradient-to-br from-brand to-brand-secondary shadow-lg shadow-brand/20">
                      <span className="text-lg font-bold text-white">{step.num}</span>
                    </div>
                    <div className="flex-1 text-center md:text-left">
                      {i % 2 === 1 && <StepContent title={step.title} desc={step.desc} />}
                    </div>
                  </div>
                </ScrollReveal>
              ))}
            </div>
          </div>
        </div>
      </section>

      {/* ── Stats ── */}
      <section className="py-24">
        <div className="mx-auto max-w-6xl px-6">
          <ScrollReveal>
            <div className="grid grid-cols-2 gap-8 md:grid-cols-4">
              <StatCard value={1} suffix="" label="Voice command per set" />
              <StatCard value={50} suffix="+" label="Exercises recognized" />
              <StatCard value={100} suffix="%" label="Offline & on-device" />
              <StatCard value={0} suffix="" prefix="$" label="To start logging" />
            </div>
          </ScrollReveal>
        </div>
      </section>

      {/* ── Social Proof ── */}
      <section className="border-y border-text-tertiary/10 bg-bg-tertiary/40 py-24">
        <div className="mx-auto max-w-6xl px-6">
          <ScrollReveal>
            <h2 className="text-center text-3xl font-bold text-text-primary md:text-4xl">
              People have been{" "}
              <span className="underline decoration-brand decoration-wavy decoration-2 underline-offset-4">
                asking
              </span>{" "}
              for this.
            </h2>
          </ScrollReveal>

          <div className="mt-16 grid gap-6 md:grid-cols-3">
            {quotes.map((q, i) => (
              <ScrollReveal key={i} delay={i * 120}>
                <div className="card-hover relative rounded-2xl border border-text-tertiary/10 bg-bg-secondary p-7">
                  <span className="absolute -top-3 left-5 text-5xl font-serif text-brand/20 leading-none select-none">
                    &ldquo;
                  </span>
                  <p className="relative mt-3 text-sm italic leading-relaxed text-text-secondary">{q.text}</p>
                  <div className="mt-5 flex items-center gap-2">
                    <div className="h-px flex-1 bg-text-tertiary/15" />
                    <span className="inline-flex items-center gap-1.5 rounded-full bg-bg-tertiary px-3 py-1 text-xs font-medium text-text-tertiary">
                      {q.platform}
                    </span>
                  </div>
                </div>
              </ScrollReveal>
            ))}
          </div>
        </div>
      </section>

      {/* ── Pricing ── */}
      <section className="py-24">
        <div className="mx-auto max-w-6xl px-6">
          <ScrollReveal>
            <h2 className="text-center text-3xl font-bold text-text-primary md:text-4xl">
              Start free. Upgrade when you&apos;re{" "}
              <span className="text-brand">ready.</span>
            </h2>
            <p className="mx-auto mt-4 max-w-lg text-center text-lg text-text-secondary">
              Log unlimited workouts for free. Go Pro for full history and progress charts.
            </p>
          </ScrollReveal>

          <div className="mt-16 grid gap-8 md:grid-cols-2 md:max-w-3xl md:mx-auto">
            <ScrollReveal delay={0}>
              <div className="card-hover rounded-2xl border border-text-tertiary/10 bg-bg-secondary p-8">
                <h3 className="text-lg font-semibold text-text-primary">Free</h3>
                <div className="mt-3">
                  <span className="text-4xl font-extrabold text-text-primary">$0</span>
                </div>
                <p className="mt-2 text-sm text-text-secondary">Forever free, no strings</p>
                <div className="my-6 h-px bg-text-tertiary/10" />
                <ul className="space-y-3">
                  {freeFeatures.map((f) => (
                    <li key={f} className="flex items-start gap-3 text-sm text-text-secondary">
                      <Checkmark className="text-success" />
                      {f}
                    </li>
                  ))}
                </ul>
              </div>
            </ScrollReveal>

            <ScrollReveal delay={150}>
              <div className="border-gradient card-hover relative rounded-2xl bg-bg-secondary p-8 shadow-xl shadow-brand/5">
                <div className="flex items-center gap-3">
                  <h3 className="text-lg font-semibold text-text-primary">Pro</h3>
                  <span className="rounded-full bg-brand/10 px-3 py-1 text-xs font-bold text-brand">BEST VALUE</span>
                </div>
                <div className="mt-3 flex items-baseline gap-2">
                  <span className="text-4xl font-extrabold text-text-primary">$3.99</span>
                  <span className="text-sm font-medium text-text-secondary">/month</span>
                </div>
                <p className="mt-2 text-sm text-text-secondary">or $29.99/year (save 37%)</p>
                <div className="my-6 h-px bg-text-tertiary/10" />
                <ul className="space-y-3">
                  {proFeatures.map((f) => (
                    <li key={f} className="flex items-start gap-3 text-sm text-text-secondary">
                      <Checkmark className="text-brand" />
                      {f}
                    </li>
                  ))}
                </ul>
              </div>
            </ScrollReveal>
          </div>

          <ScrollReveal>
            <p className="mt-10 text-center text-sm text-text-tertiary">
              7-day free trial included. Cancel anytime.
              <br />
              No account required. No data collected. Just your workouts.
            </p>
          </ScrollReveal>
        </div>
      </section>

      {/* ── Final CTA ── */}
      <section id="download" className="relative border-t border-text-tertiary/10 overflow-hidden">
        <div className="absolute inset-0 bg-gradient-to-br from-brand/5 via-bg-primary to-brand-secondary/5 animate-gradient" />
        <div className="orb orb-brand -right-20 bottom-0 h-64 w-64 animate-float" />
        <div className="orb orb-secondary -left-16 top-0 h-48 w-48 animate-float-slow" />

        <div className="relative mx-auto max-w-6xl px-6 py-24 text-center">
          <ScrollReveal>
            <div className="mx-auto h-20 w-20 rounded-[22px] bg-brand flex items-center justify-center shadow-xl">
              <svg className="h-10 w-10 text-white" viewBox="0 0 24 24" fill="currentColor">
                <path d="M12 14c1.66 0 3-1.34 3-3V5c0-1.66-1.34-3-3-3S9 3.34 9 5v6c0 1.66 1.34 3 3 3z" />
                <path d="M17 11c0 2.76-2.24 5-5 5s-5-2.24-5-5H5c0 3.53 2.61 6.43 6 6.92V21h2v-3.08c3.39-.49 6-3.39 6-6.92h-2z" />
              </svg>
            </div>
            <h2 className="mt-8 text-3xl font-bold text-text-primary md:text-5xl">
              Ready to lift{" "}
              <span className="bg-gradient-to-r from-brand to-amber-500 bg-clip-text text-transparent">
                smarter?
              </span>
            </h2>
            <p className="mx-auto mt-5 max-w-md text-lg text-text-secondary">
              Download VoxLift and log your first workout in seconds. Just speak.
            </p>
            <div className="mt-10 flex flex-col items-center gap-4 sm:flex-row sm:justify-center">
              <a href="#" className="cta-glow inline-flex items-center gap-2.5 rounded-full bg-brand px-10 py-4 text-lg font-semibold text-white shadow-lg shadow-brand/25 transition-all hover:brightness-110 hover:shadow-xl hover:shadow-brand/30">
                <AppleIcon className="h-5 w-5" />
                Download for iPhone
              </a>
            </div>
            <p className="mt-4 text-sm text-text-tertiary">
              Free &middot; iOS 18+ &middot; No account required
            </p>
          </ScrollReveal>
        </div>
      </section>

      {/* ── Footer ── */}
      <footer className="border-t border-text-tertiary/10 bg-bg-secondary/50 py-12">
        <div className="mx-auto max-w-6xl px-6">
          <div className="flex flex-col items-center gap-8 md:flex-row md:justify-between">
            <div className="flex items-center gap-3">
              <div className="h-7 w-7 rounded-lg bg-brand flex items-center justify-center">
                <svg className="h-4 w-4 text-white" viewBox="0 0 24 24" fill="currentColor">
                  <path d="M12 14c1.66 0 3-1.34 3-3V5c0-1.66-1.34-3-3-3S9 3.34 9 5v6c0 1.66 1.34 3 3 3z" />
                  <path d="M17 11c0 2.76-2.24 5-5 5s-5-2.24-5-5H5c0 3.53 2.61 6.43 6 6.92V21h2v-3.08c3.39-.49 6-3.39 6-6.92h-2z" />
                </svg>
              </div>
              <span className="text-sm font-semibold text-text-primary">VoxLift</span>
              <span className="text-sm text-text-tertiary">&mdash; Log workouts with your voice.</span>
            </div>
            <div className="flex flex-wrap justify-center gap-6 text-sm">
              <Link href="/privacy" className="text-text-tertiary transition-colors hover:text-text-secondary">Privacy</Link>
              <Link href="/terms" className="text-text-tertiary transition-colors hover:text-text-secondary">Terms</Link>
              <Link href="/support" className="text-text-tertiary transition-colors hover:text-text-secondary">Support</Link>
              <Link href="/blog" className="text-text-tertiary transition-colors hover:text-text-secondary">Blog</Link>
            </div>
          </div>
          <div className="mt-8 border-t border-text-tertiary/10 pt-6 text-center text-xs text-text-tertiary">
            &copy; {new Date().getFullYear()} VoxLift. All rights reserved. Built by RailsSquad.
          </div>
        </div>
      </footer>
    </div>
  );
}

/* ───── Sub-components ───── */

function StepContent({ title, desc }: { title: string; desc: string }) {
  return (
    <div>
      <h3 className="text-xl font-bold text-text-primary">{title}</h3>
      <p className="mt-2 text-sm leading-relaxed text-text-secondary">{desc}</p>
    </div>
  );
}

function StatCard({ value, suffix, prefix = "", label }: { value: number; suffix: string; prefix?: string; label: string }) {
  return (
    <div className="text-center">
      <div className="text-4xl font-extrabold md:text-5xl">
        <AnimatedCounter end={value} suffix={suffix} prefix={prefix} />
      </div>
      <p className="mt-2 text-sm text-text-secondary">{label}</p>
    </div>
  );
}

function DemoStep({ command, result }: { command: string; result: string }) {
  return (
    <div className="flex flex-col gap-2 sm:flex-row sm:items-center sm:gap-4">
      <div className="flex items-center gap-3 flex-1">
        <div className="flex h-8 w-8 shrink-0 items-center justify-center rounded-full bg-brand/10">
          <svg className="h-4 w-4 text-brand" viewBox="0 0 24 24" fill="currentColor">
            <path d="M12 14c1.66 0 3-1.34 3-3V5c0-1.66-1.34-3-3-3S9 3.34 9 5v6c0 1.66 1.34 3 3 3z" />
            <path d="M17 11c0 2.76-2.24 5-5 5s-5-2.24-5-5H5c0 3.53 2.61 6.43 6 6.92V21h2v-3.08c3.39-.49 6-3.39 6-6.92h-2z" />
          </svg>
        </div>
        <p className="text-sm font-medium text-text-primary">{command}</p>
      </div>
      <div className="flex items-center gap-2 pl-11 sm:pl-0">
        <svg className="h-4 w-4 shrink-0 text-success" viewBox="0 0 16 16" fill="currentColor">
          <path d="M13.78 4.22a.75.75 0 010 1.06l-7.25 7.25a.75.75 0 01-1.06 0L2.22 9.28a.75.75 0 011.06-1.06L6 10.94l6.72-6.72a.75.75 0 011.06 0z" />
        </svg>
        <p className="text-sm text-success">{result}</p>
      </div>
    </div>
  );
}

function Checkmark({ className = "" }: { className?: string }) {
  return (
    <svg className={`mt-0.5 h-4 w-4 shrink-0 ${className}`} viewBox="0 0 16 16" fill="currentColor">
      <path d="M13.78 4.22a.75.75 0 010 1.06l-7.25 7.25a.75.75 0 01-1.06 0L2.22 9.28a.75.75 0 011.06-1.06L6 10.94l6.72-6.72a.75.75 0 011.06 0z" />
    </svg>
  );
}

function ProblemIcon({ name }: { name: string }) {
  const cls = "h-5 w-5 text-error";
  switch (name) {
    case "taps":
      return (
        <svg className={cls} viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round">
          <path d="M18 11V6a2 2 0 0 0-2-2a2 2 0 0 0-2 2" />
          <path d="M14 10V4a2 2 0 0 0-2-2a2 2 0 0 0-2 2v2" />
          <path d="M10 10.5V6a2 2 0 0 0-2-2a2 2 0 0 0-2 2v8" />
          <path d="M18 8a2 2 0 1 1 4 0v6a8 8 0 0 1-8 8h-2c-2.8 0-4.5-.86-5.99-2.34l-3.6-3.6a2 2 0 0 1 2.83-2.82L7 13" />
        </svg>
      );
    case "sweat":
      return (
        <svg className={cls} viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round">
          <path d="M12 22a7 7 0 0 0 7-7c0-2-1-3.9-3-5.5s-3.5-4-4-6.5c-.5 2.5-2 4.9-4 6.5C6 11.1 5 13 5 15a7 7 0 0 0 7 7z" />
        </svg>
      );
    case "forget":
      return (
        <svg className={cls} viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round">
          <circle cx="12" cy="12" r="10" />
          <path d="M12 6v6l4 2" />
        </svg>
      );
    default:
      return null;
  }
}

function FeatureIcon({ name }: { name: string }) {
  const cls = "h-7 w-7 text-brand";
  switch (name) {
    case "mic":
      return (
        <svg className={cls} viewBox="0 0 24 24" fill="currentColor">
          <path d="M12 14c1.66 0 3-1.34 3-3V5c0-1.66-1.34-3-3-3S9 3.34 9 5v6c0 1.66 1.34 3 3 3z" />
          <path d="M17 11c0 2.76-2.24 5-5 5s-5-2.24-5-5H5c0 3.53 2.61 6.43 6 6.92V21h2v-3.08c3.39-.49 6-3.39 6-6.92h-2z" />
        </svg>
      );
    case "brain":
      return (
        <svg className={cls} viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round">
          <path d="M12 2a6 6 0 0 0-6 6c0 1.5.5 2.9 1.4 4A6 6 0 0 0 9 18.7V22h6v-3.3A6 6 0 0 0 16.6 12a6 6 0 0 0 1.4-4 6 6 0 0 0-6-6z" />
          <path d="M10 22h4" />
        </svg>
      );
    case "zap":
      return (
        <svg className={cls} viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round">
          <polygon points="13 2 3 14 12 14 11 22 21 10 12 10 13 2" />
        </svg>
      );
    case "chart":
      return (
        <svg className={cls} viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round">
          <line x1="18" y1="20" x2="18" y2="10" />
          <line x1="12" y1="20" x2="12" y2="4" />
          <line x1="6" y1="20" x2="6" y2="14" />
        </svg>
      );
    default:
      return null;
  }
}
