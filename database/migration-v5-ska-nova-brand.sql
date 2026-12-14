-- ============================================================
-- SkaiNova Brand Rename
-- Run after the existing portfolio migrations.
-- ============================================================

-- Update the existing public site settings so an already-seeded database
-- immediately uses the new brand without changing contact or social handles.
UPDATE site_settings
SET value = jsonb_set(
  value,
  '{subheadline}',
  to_jsonb(
    replace(
      replace(
        coalesce(value->>'subheadline', 'SkaiNova is a software engineering team crafting websites, mobile apps, and digital platforms for businesses across Ghana and beyond.'),
        'SkaiTech Solutions',
        'SkaiNova'
      ),
      'SkaiTechgh',
      'SkaiNova'
    )
  ),
  true
)
WHERE key = 'hero';

UPDATE site_settings
SET value = jsonb_set(
  value,
  '{title}',
  to_jsonb(
    replace(
      replace(coalesce(value->>'title', 'About SkaiNova'), 'SkaiTech Solutions', 'SkaiNova'),
      'SkaiTechgh',
      'SkaiNova'
    )
  ),
  true
)
WHERE key = 'about';

UPDATE site_settings
SET value = jsonb_set(
  jsonb_set(
    value,
    '{brand_name}',
    to_jsonb('SkaiNova'::text),
    true
  ),
  '{logo_alt}',
  to_jsonb(
    replace(
      replace(coalesce(value->>'logo_alt', 'SkaiNova logo'), 'SkaiTech Solutions', 'SkaiNova'),
      'SkaiTechgh',
      'SkaiNova'
    )
  ),
  true
)
WHERE key = 'brand';

UPDATE site_settings
SET value = jsonb_set(
  jsonb_set(
    value,
    '{copyright}',
    to_jsonb(
      replace(
        replace(coalesce(value->>'copyright', '© 2026 SkaiNova. All rights reserved.'), 'SkaiTech Solutions', 'SkaiNova'),
        'SkaiTechgh',
        'SkaiNova'
      )
    ),
    true
  ),
  '{description}',
  to_jsonb(
    replace(
      replace(coalesce(value->>'description', 'SkaiNova builds websites, mobile apps, and digital platforms for businesses in Ghana and beyond.'), 'SkaiTech Solutions', 'SkaiNova'),
      'SkaiTechgh',
      'SkaiNova'
    )
  ),
  true
)
WHERE key = 'footer';

-- Rename the seeded flagship project and any seeded testimonial copy that
-- used the former public brand. Custom project and testimonial content is
-- left untouched unless it contains the exact former product name.
UPDATE projects
SET
  title = 'SkaiNova',
  description = replace(description, 'SkaiTechgh', 'SkaiNova'),
  short_description = replace(short_description, 'SkaiTechgh', 'SkaiNova')
WHERE lower(title) = 'skaitechgh';

UPDATE testimonials
SET content = replace(content, 'SkaiTechgh', 'SkaiNova')
WHERE content LIKE '%SkaiTechgh%';
