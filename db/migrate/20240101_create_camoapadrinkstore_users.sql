CREATE TABLE users (
    id bigserial PRIMARY KEY,
    email varchar(255) NOT NULL DEFAULT '',
    encrypted_password varchar(255) NOT NULL DEFAULT '',
    reset_password_token varchar(255),
    reset_password_sent_at timestamptz,
    remember_me boolean DEFAULT false,
    remember_created_at timestamptz,
    name varchar(255),
    created_at timestamp without time zone NOT NULL,
    updated_at timestamp without time zone NOT NULL
);
CREATE UNIQUE INDEX index_users_on_email ON users (email);