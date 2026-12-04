import { z } from "zod";

export const engineName = "negotiation-intelligence-engine";

export const recommendationSchema = z.object({
  summary: z.string(),
  rationale: z.string(),
});

export type Recommendation = z.infer<typeof recommendationSchema>;
