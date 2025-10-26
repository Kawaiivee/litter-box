-- Create pets table
CREATE TABLE pets (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES auth.users(id),
    name TEXT NOT NULL,
    gender TEXT,
    description TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Create tags table (master list of available tags)
CREATE TABLE tags (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name TEXT NOT NULL UNIQUE,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Create pet_tags junction table (many-to-many relationship)
CREATE TABLE pet_tags (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    pet_id UUID NOT NULL REFERENCES pets(id),
    tag_id UUID NOT NULL REFERENCES tags(id),
    created_at TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE(pet_id, tag_id)
);

-- Create pet_media table
CREATE TABLE pet_media (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    pet_id UUID NOT NULL REFERENCES pets(id),
    media_type TEXT NOT NULL,
    file_url TEXT NOT NULL,
    file_name TEXT,
    file_size INTEGER,
    ranking INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Create pet_match_status table
CREATE TABLE pet_match_status (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    status TEXT NOT NULL,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Insert default match statuses
INSERT INTO pet_match_status (status) VALUES 
('pending'),
('accepted'),
('denied'),
('expired');

-- Create pet_matches table
CREATE TABLE pet_matches (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    initiator_user_id UUID NOT NULL REFERENCES auth.users(id),
    initiator_user_name TEXT,
    initiator_pet_id UUID NOT NULL REFERENCES pets(id),
    initiator_pet_name TEXT,
    responder_user_id UUID NOT NULL REFERENCES auth.users(id),
    responder_user_name TEXT,
    responder_pet_id UUID NOT NULL REFERENCES pets(id),
    responder_pet_name TEXT,
    status_id UUID NOT NULL REFERENCES pet_match_status(id),
    chat_id UUID,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Create chats table
CREATE TABLE chats (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    pet_match_id UUID NOT NULL REFERENCES pet_matches(id),
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Create chat_messages table
CREATE TABLE chat_messages (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    chat_id UUID NOT NULL REFERENCES chats(id),
    author_user_id UUID NOT NULL REFERENCES auth.users(id),
    author_pet_id UUID NOT NULL REFERENCES pets(id),
    recipient_user_id UUID NOT NULL REFERENCES auth.users(id),
    recipient_pet_id UUID NOT NULL REFERENCES pets(id),
    message TEXT NOT NULL,
    created_at TIMESTAMPTZ DEFAULT NOW()
);