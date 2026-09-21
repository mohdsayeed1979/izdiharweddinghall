import { NextRequest, NextResponse } from "next/server";

const rateLimit = new Map<string, { count: number; ts: number }>();
const WINDOW_MS = 60_000;
const MAX_REQUESTS = 5;

function isRateLimited(ip: string) {
  const now = Date.now();
  const entry = rateLimit.get(ip);
  if (!entry || now - entry.ts > WINDOW_MS) {
    rateLimit.set(ip, { count: 1, ts: now });
    return false;
  }
  entry.count += 1;
  return entry.count > MAX_REQUESTS;
}

function sanitize(value: unknown, maxLen = 500): string {
  if (typeof value !== "string") return "";
  return value.trim().slice(0, maxLen);
}

export async function POST(request: NextRequest) {
  const ip = request.headers.get("x-forwarded-for") ?? "unknown";
  if (isRateLimited(ip)) {
    return NextResponse.json({ error: "Too many requests" }, { status: 429 });
  }

  let body: Record<string, unknown>;
  try {
    body = await request.json();
  } catch {
    return NextResponse.json({ error: "Invalid JSON" }, { status: 400 });
  }

  const name = sanitize(body.name, 100);
  const phone = sanitize(body.phone, 30);

  if (!name || !phone) {
    return NextResponse.json({ error: "Name and phone are required" }, { status: 400 });
  }

  const inquiry = {
    name,
    phone,
    email: sanitize(body.email, 150),
    eventType: sanitize(body.eventType, 50),
    preferredDate: sanitize(body.date ?? body.preferredDate, 20),
    guests: sanitize(body.guests, 10),
    message: sanitize(body.message, 1000),
    language: sanitize(body.language, 5) || "en",
    source: sanitize(body.source, 50) || "website",
    receivedAt: new Date().toISOString(),
  };

  // eslint-disable-next-line no-console
  console.log("[inquiry]", inquiry);

  return NextResponse.json({ ok: true });
}
