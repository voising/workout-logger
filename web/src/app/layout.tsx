import type { Metadata } from "next";
import { Inter } from "next/font/google";
import "./globals.css";

const inter = Inter({
  variable: "--font-inter",
  subsets: ["latin"],
});

export const metadata: Metadata = {
  title: "VoxLift — Log Workouts With Your Voice | Voice Workout Logger for iPhone",
  description:
    "The voice-first workout logger for iPhone. Say your sets, see them logged. No tapping, no typing — just speak between sets. On-device speech recognition, SwiftData persistence, free to start.",
  openGraph: {
    title: "VoxLift — Log Workouts With Your Voice",
    description:
      "Say your sets, see them logged. The voice-first workout logger that eliminates friction. Free on the App Store.",
    siteName: "VoxLift",
    type: "website",
  },
  twitter: {
    card: "summary_large_image",
    title: "VoxLift — Log Workouts With Your Voice",
    description:
      "Say your sets, see them logged. The voice-first workout logger that eliminates friction.",
  },
};

export default function RootLayout({
  children,
}: Readonly<{
  children: React.ReactNode;
}>) {
  return (
    <html lang="en">
      <head>
        <script
          type="application/ld+json"
          dangerouslySetInnerHTML={{
            __html: JSON.stringify({
              "@context": "https://schema.org",
              "@type": "SoftwareApplication",
              name: "VoxLift",
              operatingSystem: "iOS",
              applicationCategory: "HealthApplication",
              offers: {
                "@type": "Offer",
                price: "0",
                priceCurrency: "USD",
              },
              description:
                "A voice-first workout logger for iPhone. Say your sets, see them logged instantly.",
            }),
          }}
        />
      </head>
      <body className={`${inter.variable} font-sans antialiased`}>
        {children}
      </body>
    </html>
  );
}
