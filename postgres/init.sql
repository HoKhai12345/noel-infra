-- Chạy 1 lần khi volume Postgres còn trống.
-- 1 database chung, tách schema theo từng service.

CREATE SCHEMA IF NOT EXISTS greeting;
CREATE SCHEMA IF NOT EXISTS gift;

CREATE TABLE greeting.greetings (
    id          SERIAL PRIMARY KEY,
    message     TEXT NOT NULL,
    from_name   TEXT,
    created_at  TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE gift.gifts (
    id          SERIAL PRIMARY KEY,
    name        TEXT NOT NULL,
    quantity    INT  NOT NULL CHECK (quantity >= 0)
);

CREATE TABLE gift.draws (
    id          SERIAL PRIMARY KEY,
    gift_id     INT  NOT NULL REFERENCES gift.gifts(id),
    gift_name   TEXT NOT NULL,
    drawn_at    TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

INSERT INTO greeting.greetings (message, from_name) VALUES
    ('Chúc bạn một mùa Noel ấm áp và bình an.', 'Noel Bot'),
    ('Mong năm mới bạn code ít bug, deploy ít rollback.', 'Noel Bot'),
    ('Giáng sinh vui vẻ, học Docker thật vui!', 'Noel Bot');

INSERT INTO gift.gifts (name, quantity) VALUES
    ('Ly giữ nhiệt', 2),
    ('Sổ tay lập trình', 3),
    ('Móc khóa Noel', 5),
    ('Voucher cà phê', 4);
