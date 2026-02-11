import z from "zod";

export const abuseMetadataSchema = z.object({
  flags: z.array(
    z.object({
      type: z.enum(["email_pattern", "suspicious_domain", "spam_keyword"]),
      at: z.string(),
      pattern: z.string().optional(),
      domain: z.string().optional(),
      keyword: z.string().optional(),
    })
  ),
  signals: z.array(
    z.object({
      type: z.string(),
      weight: z.number(),
      context: z.string(),
      at: z.string(),
    })
  ),
  lastAnalyzedAt: z.string().nullable(),
  lockedAt: z.string().optional(),
  lockedReason: z.string().optional(),
});
