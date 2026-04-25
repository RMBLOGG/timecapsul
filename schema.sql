-- ============================================
-- KOTAK MASA DEPAN — Supabase Schema Setup
-- Jalankan di Supabase SQL Editor
-- ============================================

-- Drop dulu kalau ada sisa dari percobaan sebelumnya
DROP TABLE IF EXISTS letters CASCADE;
DROP FUNCTION IF EXISTS set_opened_at CASCADE;

-- Tabel utama surat
CREATE TABLE letters (
  id            UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  created_at    TIMESTAMPTZ DEFAULT NOW(),
  author_id     UUID NOT NULL,
  author_email  TEXT NOT NULL,
  author_name   TEXT,
  title         TEXT NOT NULL,
  body          TEXT NOT NULL,
  for_type      TEXT DEFAULT 'partner',
  recipient_email TEXT,
  open_date     DATE NOT NULL,
  is_opened     BOOLEAN DEFAULT FALSE,
  opened_at     TIMESTAMPTZ
);

-- Index
CREATE INDEX idx_letters_author    ON letters(author_id);
CREATE INDEX idx_letters_open_date ON letters(open_date);
CREATE INDEX idx_letters_recipient ON letters(recipient_email);

-- ============================================
-- ROW LEVEL SECURITY
-- ============================================

ALTER TABLE letters ENABLE ROW LEVEL SECURITY;

-- Penulis bisa lihat semua suratnya sendiri
CREATE POLICY "author_select_own"
  ON letters FOR SELECT
  TO authenticated
  USING (auth.uid() = author_id);

-- Penerima bisa lihat surat yang ditujukan ke mereka
CREATE POLICY "recipient_select"
  ON letters FOR SELECT
  TO authenticated
  USING (
    auth.uid() != author_id
    AND (
      for_type = 'both'
      OR recipient_email = (auth.jwt() ->> 'email')
    )
  );

-- Hanya penulis yang bisa insert
CREATE POLICY "author_insert"
  ON letters FOR INSERT
  TO authenticated
  WITH CHECK (auth.uid() = author_id);

-- Update is_opened boleh oleh penulis atau penerima
CREATE POLICY "update_opened_status"
  ON letters FOR UPDATE
  TO authenticated
  USING (
    auth.uid() = author_id
    OR for_type = 'both'
    OR recipient_email = (auth.jwt() ->> 'email')
  );

-- ============================================
-- TRIGGER: catat waktu surat dibuka
-- ============================================

CREATE OR REPLACE FUNCTION set_opened_at()
RETURNS TRIGGER AS $$
BEGIN
  IF NEW.is_opened = TRUE AND OLD.is_opened = FALSE THEN
    NEW.opened_at = NOW();
  END IF;
  RETURN NEW;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

CREATE TRIGGER trigger_opened_at
  BEFORE UPDATE ON letters
  FOR EACH ROW EXECUTE FUNCTION set_opened_at();

-- ============================================
-- CATATAN:
-- Untuk fitur "dari dia" bisa bekerja:
-- 1. Pilih for_type = 'both' agar semua user yg login bisa lihat
-- 2. Atau isi recipient_email = email pasanganmu
-- ============================================
