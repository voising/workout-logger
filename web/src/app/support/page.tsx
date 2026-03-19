import type { Metadata } from "next";
import Link from "next/link";

export const metadata: Metadata = {
  title: "Support — VoxLift",
  description:
    "Get help with VoxLift. Frequently asked questions about voice workout logging, subscriptions, privacy, and more.",
};

const faqs = [
  {
    question: "How does voice recognition work in VoxLift?",
    answer:
      "VoxLift uses Apple\u2019s built-in Speech framework to process your voice entirely on your iPhone. When you tap the mic button and speak, your words are converted to text on-device \u2014 no audio is sent to any server. The app then parses the text to identify exercises, sets, reps, and weight. It works offline, in airplane mode, and even in noisy gym environments with reasonable accuracy.",
  },
  {
    question: "What exercises does VoxLift support?",
    answer:
      "VoxLift ships with a dictionary of 50+ common exercises covering major muscle groups: chest (bench press, incline press, flyes), back (rows, pull-ups, deadlifts), shoulders (overhead press, lateral raises), legs (squats, leg press, lunges, leg curls), arms (curls, tricep extensions, dips), and core exercises. The app uses fuzzy matching, so \u201cbench,\u201d \u201cbench press,\u201d and \u201cbarbell bench press\u201d all map to the same exercise. We\u2019re actively expanding the exercise library with each update.",
  },
  {
    question: "Does VoxLift work offline?",
    answer:
      "Yes, completely. VoxLift is designed to work without any internet connection. Voice recognition runs on-device using Apple\u2019s Speech framework, and all workout data is stored locally with SwiftData. You can log entire workouts in airplane mode, in a basement gym with no signal, or anywhere else. There is no cloud sync or server dependency.",
  },
  {
    question: "What do I get with VoxLift Pro?",
    answer:
      "The free version of VoxLift gives you unlimited voice logging, session creation, active session view, last 7 days of history, a home screen widget, and the full exercise dictionary. VoxLift Pro ($3.99/month or $29.99/year) unlocks full workout history, progress charts and statistics, personal records tracking, search and filter for past sessions, and data export. A 7-day free trial is included so you can try everything before committing.",
  },
  {
    question: "How do I cancel my subscription?",
    answer:
      "You can cancel your VoxLift Pro subscription anytime through your iPhone. Go to Settings \u203a tap your name (Apple ID) \u203a Subscriptions \u203a VoxLift \u203a Cancel Subscription. Your Pro features remain active until the end of your current billing period. Apple handles all billing, so we never have access to your payment information.",
  },
  {
    question: "Is my workout data private?",
    answer:
      "Absolutely. VoxLift stores all data locally on your device using Apple\u2019s SwiftData framework. We have no servers that receive or store your workout data. We don\u2019t use analytics, crash reporting, or any third-party tracking SDKs. Your voice is processed on-device and never recorded. The only external service involved is Apple\u2019s App Store for processing subscription payments. You can read our full privacy policy for details.",
  },
  {
    question: "What happens to my data if I delete the app?",
    answer:
      "If you delete VoxLift from your iPhone, all workout data stored in the app is permanently removed. Since we don\u2019t store your data on any server, we cannot recover it. If you want to keep a backup, use VoxLift Pro\u2019s data export feature before deleting. Your data may also be included in iCloud device backups if you have those enabled.",
  },
  {
    question: "VoxLift isn\u2019t recognizing my voice correctly. What can I do?",
    answer:
      "Try speaking clearly at a natural pace. You don\u2019t need to shout, but avoid whispering. Background gym music is usually fine, but very loud environments can reduce accuracy. Make sure your iPhone microphone isn\u2019t blocked. Using a consistent format helps too \u2014 for example: \u201c12 reps of bench press at 80 kg\u201d or \u201c3 sets of 10 curls at 15 kg.\u201d If you have a strong accent, the recognition may improve over time as Apple\u2019s on-device models adapt to your speech patterns.",
  },
];

export default function SupportPage() {
  return (
    <div className="min-h-screen bg-[#0A0A0A] text-white">
      {/* Nav */}
      <nav className="sticky top-0 z-50 border-b border-white/10 bg-[#0A0A0A]/80 backdrop-blur-xl">
        <div className="mx-auto flex max-w-4xl items-center justify-between px-6 py-4">
          <Link href="/" className="flex items-center gap-3 group">
            <div className="h-9 w-9 rounded-xl bg-[#FF5722] flex items-center justify-center transition-transform group-hover:scale-110">
              <svg className="h-5 w-5 text-white" viewBox="0 0 24 24" fill="currentColor">
                <path d="M12 14c1.66 0 3-1.34 3-3V5c0-1.66-1.34-3-3-3S9 3.34 9 5v6c0 1.66 1.34 3 3 3z" />
                <path d="M17 11c0 2.76-2.24 5-5 5s-5-2.24-5-5H5c0 3.53 2.61 6.43 6 6.92V21h2v-3.08c3.39-.49 6-3.39 6-6.92h-2z" />
              </svg>
            </div>
            <span className="text-lg font-bold">VoxLift</span>
          </Link>
          <Link href="/" className="text-sm text-zinc-400 transition-colors hover:text-white">
            &larr; Back to Home
          </Link>
        </div>
      </nav>

      {/* Hero */}
      <div className="border-b border-white/10 bg-gradient-to-b from-[#FF5722]/5 to-transparent py-16 md:py-24">
        <div className="mx-auto max-w-4xl px-6 text-center">
          <div className="mx-auto flex h-16 w-16 items-center justify-center rounded-2xl bg-[#FF5722]/10">
            <svg className="h-8 w-8 text-[#FF5722]" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round">
              <circle cx="12" cy="12" r="10" />
              <path d="M9.09 9a3 3 0 0 1 5.83 1c0 2-3 3-3 3" />
              <line x1="12" y1="17" x2="12.01" y2="17" />
            </svg>
          </div>
          <h1 className="mt-6 text-4xl font-extrabold tracking-tight md:text-5xl">
            Support &amp; FAQ
          </h1>
          <p className="mx-auto mt-4 max-w-xl text-lg text-zinc-400">
            Everything you need to know about VoxLift. Can&apos;t find your
            answer? Reach out and we&apos;ll help.
          </p>
        </div>
      </div>

      {/* FAQ */}
      <main className="mx-auto max-w-4xl px-6 py-16 md:py-24">
        <h2 className="text-2xl font-bold">Frequently Asked Questions</h2>

        <div className="mt-10 space-y-4">
          {faqs.map((faq, i) => (
            <details
              key={i}
              className="group rounded-2xl border border-white/10 bg-white/[0.02] transition-colors open:bg-white/[0.04]"
            >
              <summary className="flex cursor-pointer items-center justify-between gap-4 px-6 py-5 text-left font-semibold text-white select-none list-none [&::-webkit-details-marker]:hidden">
                <span>{faq.question}</span>
                <svg
                  className="h-5 w-5 shrink-0 text-zinc-500 transition-transform group-open:rotate-45"
                  viewBox="0 0 24 24"
                  fill="none"
                  stroke="currentColor"
                  strokeWidth="2"
                  strokeLinecap="round"
                  strokeLinejoin="round"
                >
                  <line x1="12" y1="5" x2="12" y2="19" />
                  <line x1="5" y1="12" x2="19" y2="12" />
                </svg>
              </summary>
              <div className="px-6 pb-6 text-sm leading-relaxed text-zinc-400">
                {faq.answer}
              </div>
            </details>
          ))}
        </div>

        {/* Contact */}
        <div className="mt-20 rounded-2xl border border-white/10 bg-gradient-to-br from-[#FF5722]/5 to-transparent p-8 text-center md:p-12">
          <h2 className="text-2xl font-bold">Still need help?</h2>
          <p className="mx-auto mt-3 max-w-md text-zinc-400">
            We read every email and typically respond within 24 hours. No
            bots, no ticket systems &mdash; just a real reply.
          </p>
          <a
            href="mailto:support@voxlift.app"
            className="mt-8 inline-flex items-center gap-2.5 rounded-full bg-[#FF5722] px-8 py-3.5 text-sm font-semibold text-white transition-all hover:brightness-110"
          >
            <svg className="h-4 w-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round">
              <path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z" />
              <polyline points="22,6 12,13 2,6" />
            </svg>
            support@voxlift.app
          </a>
        </div>
      </main>

      {/* Footer */}
      <footer className="border-t border-white/10 py-10">
        <div className="mx-auto max-w-4xl px-6 flex flex-col items-center gap-4 text-sm text-zinc-500 sm:flex-row sm:justify-between">
          <span>&copy; {new Date().getFullYear()} VoxLift. Built by RailsSquad OU.</span>
          <div className="flex gap-6">
            <Link href="/privacy" className="hover:text-zinc-300">Privacy</Link>
            <Link href="/terms" className="hover:text-zinc-300">Terms</Link>
            <Link href="/support" className="hover:text-zinc-300">Support</Link>
          </div>
        </div>
      </footer>
    </div>
  );
}
