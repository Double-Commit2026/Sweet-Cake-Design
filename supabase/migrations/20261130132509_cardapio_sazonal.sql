ALTER TABLE categories DROP CONSTRAINT IF EXISTS categories_tipo_check;
ALTER TABLE categories ADD CONSTRAINT categories_tipo_check
    CHECK (tipo IN ('delivery', 'encomenda', 'sazonal'));

ALTER TABLE categories ADD COLUMN IF NOT EXISTS data_inicio DATE;
ALTER TABLE categories ADD COLUMN IF NOT EXISTS data_fim DATE;