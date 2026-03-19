import type { Metadata } from "next";
import Link from "next/link";

export const metadata: Metadata = {
  title: "The Complete Guide to Voice Workout Logging | VoxLift Blog",
  description:
    "Learn how voice workout logging works, why it's faster than manual tracking, and how to get the best results with voice commands. Includes tips, example phrases, and a comparison to traditional logging.",
  openGraph: {
    title: "The Complete Guide to Voice Workout Logging",
    description:
      "Everything you need to know about logging workouts with your voice — how it works, why it's faster, and tips for best results.",
  },
};

export default function VoiceWorkoutLoggingGuide() {
  return (
    <article className="mx-auto max-w-3xl px-6 py-16">
      <header className="mb-12">
        <p className="mb-3 text-sm font-medium uppercase tracking-wider text-[#FF5722]">
          Guide
        </p>
        <h1 className="mb-4 text-4xl font-bold leading-tight tracking-tight text-white sm:text-5xl">
          The Complete Guide to Voice Workout Logging
        </h1>
        <p className="text-lg leading-relaxed text-white/60">
          Why speaking your sets is faster, easier, and more practical than
          tapping — and how to get the most out of voice-first workout
          tracking.
        </p>
        <time
          dateTime="2026-03-10"
          className="mt-4 block text-sm text-white/40"
        >
          Updated March 10, 2026
        </time>
      </header>

      <div className="space-y-6 text-base leading-relaxed text-white/80">
        {/* ---- What Is Voice Workout Logging ---- */}
        <section>
          <h2 className="mb-4 text-2xl font-bold text-white">
            What Is Voice Workout Logging?
          </h2>
          <p>
            Voice workout logging is exactly what it sounds like: instead of
            manually typing your exercises, sets, reps, and weight into an
            app, you speak them out loud. The app listens, interprets your
            words, and creates the log entry for you.
          </p>
          <p className="mt-3">
            This is not the same as using Siri or a general-purpose voice
            assistant. Dedicated voice workout loggers like{" "}
            <Link href="/" className="text-[#FF5722] hover:underline">
              VoxLift
            </Link>{" "}
            are built specifically to understand gym terminology — exercise
            names, rep ranges, weight units, and set structures — so the
            recognition is far more accurate than dictating into a notes app.
          </p>
        </section>

        {/* ---- Why It Matters ---- */}
        <section className="mt-12">
          <h2 className="mb-4 text-2xl font-bold text-white">
            Why Voice Logging Matters
          </h2>
          <p>
            Anyone who has tracked workouts manually knows the friction.
            You finish a set, towel off your hands, unlock your phone, find
            the right exercise, tap through the input fields, enter the
            weight and reps, and finally save. By the time you are done, your
            rest period is half over — or you skip logging altogether and try
            to remember everything after the session.
          </p>
          <p className="mt-3">
            Voice logging removes nearly all of that friction. Here is why
            that matters in practice:
          </p>
          <ul className="mt-4 list-inside list-disc space-y-2 text-white/70">
            <li>
              <strong className="text-white">Hands-free operation.</strong>{" "}
              Your hands are sweaty, chalked, or wrapped around a barbell.
              Voice input does not require touching your phone at all.
            </li>
            <li>
              <strong className="text-white">Speed.</strong> Speaking a full
              set entry takes about 3 seconds. Manual input typically takes
              15 to 30 seconds depending on the app.
            </li>
            <li>
              <strong className="text-white">Mid-set accuracy.</strong>{" "}
              Logging immediately after a set means you record the actual
              weight and reps while they are fresh, instead of trying to
              reconstruct them later.
            </li>
            <li>
              <strong className="text-white">Lower barrier to consistency.</strong>{" "}
              The easier logging feels, the more likely you are to do it
              every session. Consistency in tracking leads to better
              programming decisions over time.
            </li>
          </ul>
        </section>

        {/* ---- How VoxLift Works ---- */}
        <section className="mt-12">
          <h2 className="mb-4 text-2xl font-bold text-white">
            How On-Device Voice Recognition Works
          </h2>
          <p>
            <Link href="/" className="text-[#FF5722] hover:underline">
              VoxLift
            </Link>{" "}
            uses Apple&apos;s on-device speech recognition framework to
            process your voice entirely on your iPhone. Your audio never
            leaves the device — it is not sent to a server, not stored in the
            cloud, and not used for any purpose other than creating your log
            entry.
          </p>
          <p className="mt-3">
            This on-device approach has two major benefits. First, it works
            without an internet connection, so you can log workouts in a
            basement gym or anywhere with poor signal. Second, it is a
            genuinely private experience — no voice recordings are stored or
            transmitted anywhere.
          </p>
          <p className="mt-3">
            When you speak, VoxLift&apos;s parser identifies the key
            components of your statement: the exercise name, the number of
            sets, the number of reps, and the weight. It matches exercise
            names against its database using fuzzy matching, so saying
            &quot;bench&quot; correctly maps to &quot;Barbell Bench
            Press&quot; and &quot;RDLs&quot; maps to &quot;Romanian
            Deadlift.&quot;
          </p>
        </section>

        {/* ---- Example Commands ---- */}
        <section className="mt-12">
          <h2 className="mb-4 text-2xl font-bold text-white">
            Example Voice Commands
          </h2>
          <p>
            Voice logging works best when you speak naturally. You do not need
            to memorize a specific syntax or use robotic phrasing. Here are
            examples of commands VoxLift understands:
          </p>
          <div className="mt-6 space-y-3">
            {[
              {
                command: "3 sets of 12 bench press at 185 lbs",
                result: "Barbell Bench Press — 3 x 12 @ 185 lb",
              },
              {
                command: "Squat 225 for 5",
                result: "Barbell Back Squat — 1 x 5 @ 225 lb",
              },
              {
                command: "4 sets of 8 dumbbell rows 60 pounds",
                result: "Dumbbell Row — 4 x 8 @ 60 lb",
              },
              {
                command: "Deadlift 315 3 by 3",
                result: "Conventional Deadlift — 3 x 3 @ 315 lb",
              },
              {
                command: "Pull-ups bodyweight 3 sets of 10",
                result: "Pull-Up — 3 x 10 @ BW",
              },
              {
                command: "Overhead press 95 pounds 5 sets of 5",
                result: "Overhead Press — 5 x 5 @ 95 lb",
              },
            ].map((example) => (
              <div
                key={example.command}
                className="rounded-lg border border-white/10 bg-white/5 px-5 py-4"
              >
                <p className="font-mono text-sm text-[#FF5722]">
                  &quot;{example.command}&quot;
                </p>
                <p className="mt-1 text-sm text-white/50">
                  &rarr; {example.result}
                </p>
              </div>
            ))}
          </div>
          <p className="mt-4 text-white/60">
            Notice how the phrasing varies — sets before or after the
            exercise name, different ways to say the weight. VoxLift&apos;s
            parser handles these variations so you can speak the way that
            feels natural to you.
          </p>
        </section>

        {/* ---- Tips for Best Results ---- */}
        <section className="mt-12">
          <h2 className="mb-4 text-2xl font-bold text-white">
            Tips for Getting the Best Results
          </h2>
          <p>
            Voice recognition is reliable, but a few simple habits will
            improve accuracy even further:
          </p>
          <ol className="mt-4 list-inside list-decimal space-y-3 text-white/70">
            <li>
              <strong className="text-white">Speak at a normal volume.</strong>{" "}
              You do not need to shout or whisper. A conversational tone
              works best, even in a noisy gym. The on-device model is tuned
              to filter background noise.
            </li>
            <li>
              <strong className="text-white">
                Include the weight and reps in one phrase.
              </strong>{" "}
              Rather than saying the exercise name first and the numbers
              separately, combine them: &quot;bench 185 for 8.&quot; One
              continuous phrase is more accurately parsed than fragmented
              input.
            </li>
            <li>
              <strong className="text-white">
                Use common exercise names.
              </strong>{" "}
              Saying &quot;bench press&quot; or &quot;squat&quot; works
              better than obscure abbreviations. If your gym uses unique
              names for exercises, try the standard name first.
            </li>
            <li>
              <strong className="text-white">
                Confirm and adjust if needed.
              </strong>{" "}
              VoxLift shows you the parsed result immediately. If something
              is off, a quick tap to edit is still faster than manual entry
              from scratch.
            </li>
            <li>
              <strong className="text-white">
                Keep your phone within a few feet.
              </strong>{" "}
              The iPhone microphone picks up speech well at arm&apos;s
              length. You do not need to hold it up to your mouth.
            </li>
          </ol>
        </section>

        {/* ---- Voice vs Manual Comparison ---- */}
        <section className="mt-12">
          <h2 className="mb-4 text-2xl font-bold text-white">
            Voice Logging vs. Manual Logging
          </h2>
          <p>
            To be clear, manual logging apps are not bad — many lifters have
            tracked thousands of workouts with them successfully. The question
            is whether voice input fits your training style better. Here is
            how they compare:
          </p>
          <div className="mt-6 overflow-x-auto rounded-lg border border-white/10">
            <table className="w-full text-left text-sm">
              <thead>
                <tr className="border-b border-white/10 bg-white/5">
                  <th className="px-4 py-3 font-semibold text-white">Factor</th>
                  <th className="px-4 py-3 font-semibold text-white">Voice Logging</th>
                  <th className="px-4 py-3 font-semibold text-white">Manual Logging</th>
                </tr>
              </thead>
              <tbody className="text-white/70">
                <tr className="border-b border-white/5">
                  <td className="px-4 py-3 font-medium text-white">Speed per entry</td>
                  <td className="px-4 py-3">~3 seconds</td>
                  <td className="px-4 py-3">15-30 seconds</td>
                </tr>
                <tr className="border-b border-white/5">
                  <td className="px-4 py-3 font-medium text-white">Hands required</td>
                  <td className="px-4 py-3">None</td>
                  <td className="px-4 py-3">Both (phone + tapping)</td>
                </tr>
                <tr className="border-b border-white/5">
                  <td className="px-4 py-3 font-medium text-white">Works offline</td>
                  <td className="px-4 py-3">Yes (on-device)</td>
                  <td className="px-4 py-3">Varies by app</td>
                </tr>
                <tr className="border-b border-white/5">
                  <td className="px-4 py-3 font-medium text-white">Learning curve</td>
                  <td className="px-4 py-3">Minimal — just speak</td>
                  <td className="px-4 py-3">Low — familiar UI patterns</td>
                </tr>
                <tr className="border-b border-white/5">
                  <td className="px-4 py-3 font-medium text-white">Accuracy</td>
                  <td className="px-4 py-3">High (gym-tuned recognition)</td>
                  <td className="px-4 py-3">High (direct input)</td>
                </tr>
                <tr>
                  <td className="px-4 py-3 font-medium text-white">Gym noise</td>
                  <td className="px-4 py-3">Handled well with on-device models</td>
                  <td className="px-4 py-3">Not affected</td>
                </tr>
              </tbody>
            </table>
          </div>
        </section>

        {/* ---- Conclusion ---- */}
        <section className="mt-12">
          <h2 className="mb-4 text-2xl font-bold text-white">
            Is Voice Logging Right for You?
          </h2>
          <p>
            Voice workout logging is at its best when you train with
            intensity and do not want to break your flow to interact with
            your phone. If you do supersets, train with short rest periods, or
            simply hate the tedium of manual data entry, voice logging can
            meaningfully improve your tracking consistency.
          </p>
          <p className="mt-3">
            If you are curious to try it,{" "}
            <Link href="/" className="text-[#FF5722] hover:underline">
              VoxLift
            </Link>{" "}
            is free to download and does not require an account. Bring it to
            your next session and try logging a few sets by voice. Most
            people who try it find it hard to go back to tapping.
          </p>
        </section>
      </div>
    </article>
  );
}
