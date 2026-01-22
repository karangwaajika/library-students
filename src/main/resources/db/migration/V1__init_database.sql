CREATE TABLE users
(
    id uuid NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    description text,
    email character varying(255) NOT NULL,
    first_name character varying(255),
    last_name character varying(255),
    status character varying(255),
    updated_at timestamp(6) without time zone,
    CONSTRAINT users_pkey PRIMARY KEY (id),
    CONSTRAINT uk_users_email UNIQUE (email),
    CONSTRAINT users_status_check CHECK (status::text = ANY (ARRAY['ACTIVE'::character varying, 'INACTIVE'::character varying]::text[]))
);