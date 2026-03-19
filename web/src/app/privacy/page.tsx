import type { Metadata } from "next";
import Link from "next/link";

export const metadata: Metadata = {
  title: "Privacy Policy — VoxLift",
  description:
    "VoxLift privacy policy. On-device speech recognition, local data storage, no analytics, no tracking. Your workout data stays on your device.",
};

export default function PrivacyPage() {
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

      {/* Content */}
      <main className="mx-auto max-w-4xl px-6 py-16 md:py-24">
        <h1 className="text-4xl font-extrabold tracking-tight md:text-5xl">
          Privacy Policy
        </h1>
        <p className="mt-4 text-sm text-zinc-500">
          Last updated: March 2026
        </p>

        <div className="mt-12 space-y-12 text-zinc-300 leading-relaxed">
          <p>
            VoxLift is built by RailsSquad OU. We believe your workout data is
            yours and yours alone. This privacy policy explains what data
            VoxLift handles, how it works, and why we designed it to keep
            everything on your device.
          </p>
          <p>
            The short version: we don&apos;t collect your data. We don&apos;t
            track you. We don&apos;t send your voice recordings anywhere.
            Everything stays on your iPhone.
          </p>

          <section>
            <h2 className="text-2xl font-bold text-white">
              Information We Collect
            </h2>
            <p className="mt-4">
              VoxLift does not collect personal information. We do not require
              an account, email address, or any form of registration to use
              the app.
            </p>
            <p className="mt-3">
              When you use voice logging, VoxLift uses Apple&apos;s on-device
              speech recognition framework (Speech.framework). Your voice is
              processed entirely on your iPhone. No audio data is recorded,
              stored, or transmitted to any server &mdash; ours or anyone
              else&apos;s. The speech recognizer converts your words to text
              locally, and only the resulting text (your exercise, sets, reps,
              and weight) is saved to your local workout log.
            </p>
            <p className="mt-3">
              We do not use analytics SDKs, crash reporting services, or any
              third-party tracking tools.
            </p>
          </section>

          <section>
            <h2 className="text-2xl font-bold text-white">
              How We Use Information
            </h2>
            <p className="mt-4">
              Since we don&apos;t collect information, there isn&apos;t much
              to say here. The workout data you create (exercises, sets, reps,
              weights, session dates) exists solely on your device to power
              the features you use: workout history, progress charts, personal
              records, and statistics.
            </p>
            <p className="mt-3">
              We never access, read, or process your workout data on any
              server. We have no server infrastructure that receives user data.
            </p>
          </section>

          <section>
            <h2 className="text-2xl font-bold text-white">Data Storage</h2>
            <p className="mt-4">
              All workout data is stored locally on your device using
              Apple&apos;s SwiftData framework. Your data lives in your
              app&apos;s sandboxed container and is protected by your
              device&apos;s security features (passcode, Face ID, encryption
              at rest).
            </p>
            <p className="mt-3">
              If you delete the VoxLift app, your workout data is permanently
              removed from your device. We cannot recover it because we never
              had a copy.
            </p>
            <p className="mt-3">
              If you use iCloud backup on your device, your VoxLift data may
              be included in your device backup per your iOS settings. This is
              managed by Apple and subject to Apple&apos;s privacy policy.
            </p>
          </section>

          <section>
            <h2 className="text-2xl font-bold text-white">
              Third-Party Services
            </h2>
            <p className="mt-4">
              VoxLift uses Apple&apos;s StoreKit framework to handle optional
              subscription purchases (VoxLift Pro). When you subscribe, the
              transaction is processed entirely by Apple through the App
              Store. We receive a transaction receipt that confirms your
              subscription status, but we do not receive your payment details,
              Apple ID, or billing information.
            </p>
            <p className="mt-3">
              Beyond the App Store and StoreKit, VoxLift does not integrate
              with any third-party services, SDKs, or APIs. There are no
              advertising networks, no analytics platforms, and no social
              media trackers in the app.
            </p>
          </section>

          <section>
            <h2 className="text-2xl font-bold text-white">
              Children&apos;s Privacy
            </h2>
            <p className="mt-4">
              VoxLift is not directed at children under 13. We do not
              knowingly collect any information from children. Since VoxLift
              does not collect personal information from any user, there is no
              risk of inadvertently collecting data from children.
            </p>
          </section>

          <section>
            <h2 className="text-2xl font-bold text-white">
              Changes to This Policy
            </h2>
            <p className="mt-4">
              If we ever change this privacy policy, we will update this page
              and the &ldquo;Last updated&rdquo; date above. If we ever
              introduce features that handle data differently, we will update
              this policy before those features ship and make the changes
              clear.
            </p>
            <p className="mt-3">
              Our commitment to keeping your data on your device is a core
              design principle of VoxLift, not a temporary stance.
            </p>
          </section>

          <section>
            <h2 className="text-2xl font-bold text-white">Contact</h2>
            <p className="mt-4">
              If you have questions about this privacy policy or how VoxLift
              handles data, reach out to us at{" "}
              <a
                href="mailto:support@voxlift.app"
                className="text-[#FF5722] underline underline-offset-2 hover:brightness-110"
              >
                support@voxlift.app
              </a>
              .
            </p>
          </section>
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
