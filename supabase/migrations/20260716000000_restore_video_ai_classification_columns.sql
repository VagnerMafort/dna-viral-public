-- Restore the AI classification columns expected by analyze-narrative,
-- replace_video_narrative_atomic, the generated Supabase types and the UI.
--
-- These columns existed in the source project's generated types, but the
-- sanitized migration history did not include their original creation.
ALTER TABLE public.videos
  ADD COLUMN IF NOT EXISTS segmento_ia text,
  ADD COLUMN IF NOT EXISTS confianca_segmento numeric,
  ADD COLUMN IF NOT EXISTS estilo_visual_ia text,
  ADD COLUMN IF NOT EXISTS confianca_estilo numeric;
