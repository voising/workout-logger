import type { MetadataRoute } from "next";

const BASE_URL = "https://voxlift.app";

export default function sitemap(): MetadataRoute.Sitemap {
  const lastModified = new Date();

  return [
    {
      url: BASE_URL,
      lastModified,
      changeFrequency: "weekly",
      priority: 1,
    },
    {
      url: `${BASE_URL}/privacy`,
      lastModified,
      priority: 0.3,
    },
    {
      url: `${BASE_URL}/terms`,
      lastModified,
      priority: 0.3,
    },
    {
      url: `${BASE_URL}/support`,
      lastModified,
      priority: 0.5,
    },
    {
      url: `${BASE_URL}/blog`,
      lastModified,
      changeFrequency: "weekly",
      priority: 0.8,
    },
    {
      url: `${BASE_URL}/blog/best-workout-logger-apps-iphone-2026`,
      lastModified,
      priority: 0.7,
    },
    {
      url: `${BASE_URL}/blog/voice-workout-logging-guide`,
      lastModified,
      priority: 0.7,
    },
    {
      url: `${BASE_URL}/blog/voxlift-vs-strong`,
      lastModified,
      priority: 0.7,
    },
    {
      url: `${BASE_URL}/blog/workout-tracking-statistics-2026`,
      lastModified,
      priority: 0.6,
    },
    {
      url: `${BASE_URL}/blog/free-vs-paid-workout-apps`,
      lastModified,
      priority: 0.6,
    },
    {
      url: `${BASE_URL}/blog/how-to-track-gym-progress`,
      lastModified,
      priority: 0.7,
    },
  ];
}
