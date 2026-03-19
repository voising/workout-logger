import Link from "next/link";

/* ───── Data ───── */

const posts = [
  {
    slug: "best-workout-logger-apps-iphone-2026",
    title: "Best Workout Logger Apps for iPhone in 2026",
    excerpt:
      "We compared the top workout logging apps on the App Store — from Strong and Hevy to VoxLift — so you can pick the right one for your training style.",
    readTime: "8 min read",
    category: "App Roundup",
  },
  {
    slug: "voice-workout-logging-guide",
    title: "The Complete Guide to Voice Workout Logging",
    excerpt:
      "Discover how voice-first logging eliminates friction, keeps your hands free, and helps you stay consistent. A step-by-step guide to logging sets by speaking.",
    readTime: "6 min read",
    category: "Guide",
  },
  {
    slug: "voxlift-vs-strong",
    title: "VoxLift vs Strong: Which Workout Tracker Is Right for You?",
    excerpt:
      "A head-to-head comparison of VoxLift and Strong covering logging speed, features, pricing, and which app fits different training styles.",
    readTime: "7 min read",
    category: "Comparison",
  },
  {
    slug: "workout-tracking-statistics-2026",
    title: "Workout Tracking Statistics & Trends in 2026",
    excerpt:
      "How many people actually track their workouts? We dig into the latest data on gym-goer habits, app adoption, and where the industry is headed.",
    readTime: "5 min read",
    category: "Research",
  },
  {
    slug: "free-vs-paid-workout-apps",
    title: "Free vs Paid Workout Apps: What You Actually Need",
    excerpt:
      "Do you really need a premium subscription to track your workouts? We break down what free tiers offer and when upgrading is worth it.",
    readTime: "6 min read",
    category: "Guide",
  },
  {
    slug: "how-to-track-gym-progress",
    title: "How to Track Your Gym Progress Effectively",
    excerpt:
      "Progressive overload only works if you measure it. Learn the metrics that matter, common tracking mistakes, and how to build a system that sticks.",
    readTime: "7 min read",
    category: "Guide",
  },
];

/* ───── Category color mapping ───── */

function categoryColor(category: string): string {
  switch (category) {
    case "App Roundup":
      return "bg-[#FF5722]/15 text-[#FF8A65]";
    case "Comparison":
      return "bg-purple-500/15 text-purple-400";
    case "Research":
      return "bg-blue-500/15 text-blue-400";
    case "Guide":
    default:
      return "bg-emerald-500/15 text-emerald-400";
  }
}

/* ───── Page ───── */

export default function BlogIndex() {
  return (
    <section className="mx-auto max-w-4xl px-6 py-16">
      <h1 className="text-4xl font-bold tracking-tight sm:text-5xl">
        Latest Articles
      </h1>
      <p className="mt-3 text-lg text-white/60">
        Tips, comparisons, and guides to help you get the most out of your
        training.
      </p>

      <div className="mt-12 grid gap-6 sm:grid-cols-2">
        {posts.map((post) => (
          <Link
            key={post.slug}
            href={`/blog/${post.slug}`}
            className="group rounded-2xl border border-white/10 bg-white/[0.03] p-6 transition-all duration-200 hover:border-[#FF5722]/40 hover:bg-white/[0.06] hover:shadow-lg hover:shadow-[#FF5722]/5"
          >
            <span
              className={`inline-block rounded-full px-3 py-1 text-xs font-medium ${categoryColor(post.category)}`}
            >
              {post.category}
            </span>

            <h2 className="mt-4 text-lg font-semibold leading-snug text-white transition-colors group-hover:text-[#FF5722]">
              {post.title}
            </h2>

            <p className="mt-2 text-sm leading-relaxed text-white/50">
              {post.excerpt}
            </p>

            <span className="mt-4 inline-block text-xs text-white/30">
              {post.readTime}
            </span>
          </Link>
        ))}
      </div>
    </section>
  );
}
