import type { Metadata } from "next";
import Link from "next/link";

export const metadata: Metadata = {
  title: "Terms of Service — VoxLift",
  description:
    "VoxLift terms of service. Standard terms for using the VoxLift voice workout logger app on iOS.",
};

export default function TermsPage() {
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
          Terms of Service
        </h1>
        <p className="mt-4 text-sm text-zinc-500">
          Last updated: March 2026
        </p>

        <div className="mt-12 space-y-12 text-zinc-300 leading-relaxed">
          <p>
            These Terms of Service (&ldquo;Terms&rdquo;) govern your use of
            the VoxLift mobile application (&ldquo;App&rdquo;) developed and
            operated by RailsSquad OU (&ldquo;we,&rdquo; &ldquo;us,&rdquo; or
            &ldquo;our&rdquo;). By downloading, installing, or using VoxLift,
            you agree to these Terms.
          </p>

          <section>
            <h2 className="text-2xl font-bold text-white">
              Acceptance of Terms
            </h2>
            <p className="mt-4">
              By accessing or using VoxLift, you confirm that you are at least
              13 years old and agree to be bound by these Terms. If you do not
              agree with any part of these Terms, do not use the App.
            </p>
            <p className="mt-3">
              We may update these Terms from time to time. Continued use of
              VoxLift after changes are posted constitutes acceptance of the
              revised Terms.
            </p>
          </section>

          <section>
            <h2 className="text-2xl font-bold text-white">License</h2>
            <p className="mt-4">
              We grant you a limited, non-exclusive, non-transferable,
              revocable license to use VoxLift on any Apple device that you
              own or control, subject to the Apple Media Services Terms and
              Conditions. This license does not allow you to:
            </p>
            <ul className="mt-4 list-disc space-y-2 pl-6">
              <li>
                Copy, modify, distribute, sell, or lease any part of the App
              </li>
              <li>
                Reverse engineer, decompile, or attempt to extract the source
                code of the App
              </li>
              <li>
                Use the App for any unlawful purpose or in violation of any
                applicable laws
              </li>
              <li>
                Remove, alter, or obscure any copyright, trademark, or other
                proprietary notices
              </li>
            </ul>
          </section>

          <section>
            <h2 className="text-2xl font-bold text-white">
              Subscriptions &amp; Payments
            </h2>
            <p className="mt-4">
              VoxLift offers a free tier and an optional paid subscription
              (VoxLift Pro). Subscriptions are billed through your Apple ID
              account via the App Store.
            </p>
            <ul className="mt-4 list-disc space-y-2 pl-6">
              <li>
                <strong className="text-white">Billing.</strong> Subscription
                fees are charged to your Apple ID at confirmation of purchase.
                Subscriptions automatically renew unless cancelled at least 24
                hours before the end of the current billing period.
              </li>
              <li>
                <strong className="text-white">Free trial.</strong> If offered,
                any unused portion of a free trial is forfeited when you
                purchase a subscription.
              </li>
              <li>
                <strong className="text-white">Price changes.</strong> We may
                adjust subscription pricing. Price changes take effect at the
                start of the next billing cycle following notice.
              </li>
              <li>
                <strong className="text-white">Refunds.</strong> All payments
                are processed by Apple. Refund requests must be directed to
                Apple per their refund policy.
              </li>
              <li>
                <strong className="text-white">Cancellation.</strong> You can
                cancel your subscription at any time through your iPhone&apos;s
                Settings &gt; Apple ID &gt; Subscriptions. Cancellation takes
                effect at the end of the current billing period.
              </li>
            </ul>
          </section>

          <section>
            <h2 className="text-2xl font-bold text-white">User Content</h2>
            <p className="mt-4">
              VoxLift stores workout data (exercises, sets, reps, weights,
              session dates) that you create through the App. All user content
              is stored locally on your device. We do not access, collect, or
              store your content on any server.
            </p>
            <p className="mt-3">
              You retain full ownership of all content you create in VoxLift.
              You are solely responsible for the data you enter and for
              maintaining backups of your device if you wish to preserve your
              workout history.
            </p>
          </section>

          <section>
            <h2 className="text-2xl font-bold text-white">Disclaimers</h2>
            <p className="mt-4">
              VoxLift is provided &ldquo;as is&rdquo; and &ldquo;as
              available&rdquo; without warranties of any kind, whether express
              or implied, including but not limited to implied warranties of
              merchantability, fitness for a particular purpose, and
              non-infringement.
            </p>
            <p className="mt-3">
              VoxLift is a workout logging tool, not a medical or fitness
              advisory service. We do not provide health advice,
              exercise programming, or dietary recommendations. Always consult
              a qualified professional before starting any exercise program.
            </p>
            <p className="mt-3">
              Voice recognition accuracy may vary depending on ambient noise,
              accent, and device model. We do not guarantee perfect
              transcription of voice commands.
            </p>
          </section>

          <section>
            <h2 className="text-2xl font-bold text-white">
              Limitation of Liability
            </h2>
            <p className="mt-4">
              To the maximum extent permitted by applicable law, RailsSquad OU
              and its officers, employees, and agents shall not be liable for
              any indirect, incidental, special, consequential, or punitive
              damages, including but not limited to loss of data, loss of
              profits, or personal injury, arising out of or related to your
              use of VoxLift.
            </p>
            <p className="mt-3">
              Our total aggregate liability for any claims arising from your
              use of the App shall not exceed the amount you paid to us (if
              any) in the twelve months preceding the claim.
            </p>
          </section>

          <section>
            <h2 className="text-2xl font-bold text-white">
              Changes to These Terms
            </h2>
            <p className="mt-4">
              We reserve the right to modify these Terms at any time. When we
              do, we will update the &ldquo;Last updated&rdquo; date at the
              top of this page. We encourage you to review these Terms
              periodically.
            </p>
            <p className="mt-3">
              Material changes will be communicated through the App or on our
              website. Your continued use of VoxLift after changes take effect
              means you accept the updated Terms.
            </p>
          </section>

          <section>
            <h2 className="text-2xl font-bold text-white">Contact</h2>
            <p className="mt-4">
              If you have questions about these Terms, contact us at{" "}
              <a
                href="mailto:support@voxlift.app"
                className="text-[#FF5722] underline underline-offset-2 hover:brightness-110"
              >
                support@voxlift.app
              </a>
              .
            </p>
            <div className="mt-6 rounded-xl border border-white/10 bg-white/5 p-5 text-sm text-zinc-400">
              <p>
                <strong className="text-zinc-300">RailsSquad OU</strong>
              </p>
              <p className="mt-1">
                Email:{" "}
                <a
                  href="mailto:support@voxlift.app"
                  className="text-[#FF5722] hover:brightness-110"
                >
                  support@voxlift.app
                </a>
              </p>
            </div>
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
