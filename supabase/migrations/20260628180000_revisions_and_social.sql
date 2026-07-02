-- Revision requests + social links for app_settings

CREATE TABLE IF NOT EXISTS public.project_revisions (
  id TEXT PRIMARY KEY,
  project_id TEXT REFERENCES public.projects(id) ON DELETE SET NULL,
  ticket_id TEXT NOT NULL DEFAULT '',
  email TEXT NOT NULL,
  client_name TEXT NOT NULL DEFAULT '',
  revision_comments TEXT NOT NULL,
  additional_details TEXT NOT NULL DEFAULT '',
  uploaded_file TEXT NOT NULL DEFAULT '',
  storage_path TEXT NOT NULL DEFAULT '',
  google_drive_link TEXT NOT NULL DEFAULT '',
  status TEXT NOT NULL DEFAULT 'Pending'
    CHECK (status IN ('Pending', 'Reviewing', 'In Progress', 'Resolved', 'Closed')),
  admin_notes TEXT NOT NULL DEFAULT '',
  submission_date TIMESTAMPTZ NOT NULL DEFAULT now(),
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS project_revisions_status_idx ON public.project_revisions (status);
CREATE INDEX IF NOT EXISTS project_revisions_project_id_idx ON public.project_revisions (project_id);
CREATE INDEX IF NOT EXISTS project_revisions_email_idx ON public.project_revisions (email);

DROP TRIGGER IF EXISTS project_revisions_updated_at ON public.project_revisions;
CREATE TRIGGER project_revisions_updated_at
  BEFORE UPDATE ON public.project_revisions
  FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();

ALTER TABLE public.project_revisions ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.app_settings
  ADD COLUMN IF NOT EXISTS social_links JSONB NOT NULL DEFAULT '{}'::jsonb;
