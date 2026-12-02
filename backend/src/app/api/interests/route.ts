import { handle, json } from "@/lib/http";
import { q } from "@/lib/db";

export const GET = handle(async (request) => {
  const language = new URL(request.url).searchParams.get("lang") === "en" ? "en" : "ar";
  const interests = await q<{ slug: string; name_en: string; name_ar: string }>(
    "SELECT slug,name_en,name_ar FROM interests ORDER BY slug",
  );
  // Keep canonical names and stable slugs; the app selects the requested label.
  return json({ language, interests });
});
