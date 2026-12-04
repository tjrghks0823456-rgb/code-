CREATE TABLE IF NOT EXISTS public.content_classification_feedback (
  channel_name TEXT PRIMARY KEY,
  topic TEXT NOT NULL,
  source TEXT DEFAULT 'user_feedback',
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

ALTER TABLE public.content_classification_feedback ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Allow public read" ON public.content_classification_feedback
  FOR SELECT USING (true);

CREATE POLICY "Allow public upsert" ON public.content_classification_feedback
  FOR INSERT WITH CHECK (true);

CREATE POLICY "Allow public update" ON public.content_classification_feedback
  FOR UPDATE USING (true);

GRANT SELECT, INSERT, UPDATE ON public.content_classification_feedback TO anon, authenticated;
