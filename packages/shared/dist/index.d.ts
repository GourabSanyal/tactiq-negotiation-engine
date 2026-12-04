import { z } from "zod";
export declare const engineName = "negotiation-intelligence-engine";
export declare const recommendationSchema: z.ZodObject<{
    summary: z.ZodString;
    rationale: z.ZodString;
}, z.core.$strip>;
export type Recommendation = z.infer<typeof recommendationSchema>;
