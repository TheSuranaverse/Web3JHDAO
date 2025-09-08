-- Create user profiles table
CREATE TABLE public.user_profiles (
  id UUID NOT NULL DEFAULT gen_random_uuid() PRIMARY KEY,
  wallet_address TEXT NOT NULL UNIQUE,
  username TEXT,
  level INTEGER NOT NULL DEFAULT 1,
  tokens INTEGER NOT NULL DEFAULT 100,
  voting_power INTEGER NOT NULL DEFAULT 100,
  total_quests_completed INTEGER NOT NULL DEFAULT 0,
  total_proposals_created INTEGER NOT NULL DEFAULT 0,
  total_votes_cast INTEGER NOT NULL DEFAULT 0,
  created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now(),
  updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now()
);

-- Create quests table
CREATE TABLE public.quests (
  id UUID NOT NULL DEFAULT gen_random_uuid() PRIMARY KEY,
  title TEXT NOT NULL,
  description TEXT NOT NULL,
  difficulty TEXT NOT NULL CHECK (difficulty IN ('beginner', 'intermediate', 'advanced')),
  reward_tokens INTEGER NOT NULL DEFAULT 10,
  reward_xp INTEGER NOT NULL DEFAULT 50,
  estimated_time TEXT,
  created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now()
);

-- Create user_quests table to track progress
CREATE TABLE public.user_quests (
  id UUID NOT NULL DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID NOT NULL REFERENCES public.user_profiles(id) ON DELETE CASCADE,
  quest_id UUID NOT NULL REFERENCES public.quests(id) ON DELETE CASCADE,
  status TEXT NOT NULL DEFAULT 'not_started' CHECK (status IN ('not_started', 'in_progress', 'completed')),
  progress JSONB DEFAULT '{}',
  started_at TIMESTAMP WITH TIME ZONE,
  completed_at TIMESTAMP WITH TIME ZONE,
  UNIQUE(user_id, quest_id)
);

-- Create proposals table
CREATE TABLE public.proposals (
  id UUID NOT NULL DEFAULT gen_random_uuid() PRIMARY KEY,
  creator_id UUID NOT NULL REFERENCES public.user_profiles(id) ON DELETE CASCADE,
  title TEXT NOT NULL,
  description TEXT NOT NULL,
  budget_requested INTEGER NOT NULL,
  execution_timeline TEXT NOT NULL,
  status TEXT NOT NULL DEFAULT 'active' CHECK (status IN ('active', 'passed', 'rejected', 'executed')),
  votes_for INTEGER NOT NULL DEFAULT 0,
  votes_against INTEGER NOT NULL DEFAULT 0,
  created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now(),
  voting_ends_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT (now() + INTERVAL '7 days')
);

-- Create proposal_votes table
CREATE TABLE public.proposal_votes (
  id UUID NOT NULL DEFAULT gen_random_uuid() PRIMARY KEY,
  proposal_id UUID NOT NULL REFERENCES public.proposals(id) ON DELETE CASCADE,
  voter_id UUID NOT NULL REFERENCES public.user_profiles(id) ON DELETE CASCADE,
  vote_type TEXT NOT NULL CHECK (vote_type IN ('for', 'against')),
  voting_power INTEGER NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now(),
  UNIQUE(proposal_id, voter_id)
);

-- Create courses table
CREATE TABLE public.courses (
  id UUID NOT NULL DEFAULT gen_random_uuid() PRIMARY KEY,
  title TEXT NOT NULL,
  description TEXT NOT NULL,
  difficulty TEXT NOT NULL CHECK (difficulty IN ('beginner', 'intermediate', 'advanced')),
  estimated_duration TEXT,
  reward_tokens INTEGER NOT NULL DEFAULT 50,
  reward_xp INTEGER NOT NULL DEFAULT 100,
  created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now()
);

-- Create user_courses table
CREATE TABLE public.user_courses (
  id UUID NOT NULL DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID NOT NULL REFERENCES public.user_profiles(id) ON DELETE CASCADE,
  course_id UUID NOT NULL REFERENCES public.courses(id) ON DELETE CASCADE,
  status TEXT NOT NULL DEFAULT 'not_started' CHECK (status IN ('not_started', 'in_progress', 'completed')),
  progress INTEGER NOT NULL DEFAULT 0 CHECK (progress >= 0 AND progress <= 100),
  started_at TIMESTAMP WITH TIME ZONE,
  completed_at TIMESTAMP WITH TIME ZONE,
  UNIQUE(user_id, course_id)
);

-- Create achievements table
CREATE TABLE public.achievements (
  id UUID NOT NULL DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID NOT NULL REFERENCES public.user_profiles(id) ON DELETE CASCADE,
  title TEXT NOT NULL,
  description TEXT NOT NULL,
  type TEXT NOT NULL CHECK (type IN ('quest', 'proposal', 'course', 'community', 'special')),
  nft_metadata JSONB,
  earned_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now()
);

-- Enable Row Level Security
ALTER TABLE public.user_profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.quests ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.user_quests ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.proposals ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.proposal_votes ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.courses ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.user_courses ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.achievements ENABLE ROW LEVEL SECURITY;

-- Create RLS policies for user_profiles
CREATE POLICY "Users can view all profiles" ON public.user_profiles FOR SELECT USING (true);
CREATE POLICY "Users can update own profile" ON public.user_profiles FOR UPDATE USING (wallet_address = current_setting('app.current_wallet', true));
CREATE POLICY "Users can insert own profile" ON public.user_profiles FOR INSERT WITH CHECK (wallet_address = current_setting('app.current_wallet', true));

-- Create RLS policies for quests (public read)
CREATE POLICY "Anyone can view quests" ON public.quests FOR SELECT USING (true);

-- Create RLS policies for user_quests
CREATE POLICY "Users can view own quest progress" ON public.user_quests FOR SELECT USING (user_id IN (SELECT id FROM public.user_profiles WHERE wallet_address = current_setting('app.current_wallet', true)));
CREATE POLICY "Users can update own quest progress" ON public.user_quests FOR UPDATE USING (user_id IN (SELECT id FROM public.user_profiles WHERE wallet_address = current_setting('app.current_wallet', true)));
CREATE POLICY "Users can insert own quest progress" ON public.user_quests FOR INSERT WITH CHECK (user_id IN (SELECT id FROM public.user_profiles WHERE wallet_address = current_setting('app.current_wallet', true)));

-- Create RLS policies for proposals
CREATE POLICY "Anyone can view proposals" ON public.proposals FOR SELECT USING (true);
CREATE POLICY "Users can create proposals" ON public.proposals FOR INSERT WITH CHECK (creator_id IN (SELECT id FROM public.user_profiles WHERE wallet_address = current_setting('app.current_wallet', true)));
CREATE POLICY "Users can update own proposals" ON public.proposals FOR UPDATE USING (creator_id IN (SELECT id FROM public.user_profiles WHERE wallet_address = current_setting('app.current_wallet', true)));

-- Create RLS policies for proposal_votes
CREATE POLICY "Anyone can view votes" ON public.proposal_votes FOR SELECT USING (true);
CREATE POLICY "Users can create own votes" ON public.proposal_votes FOR INSERT WITH CHECK (voter_id IN (SELECT id FROM public.user_profiles WHERE wallet_address = current_setting('app.current_wallet', true)));

-- Create RLS policies for courses (public read)
CREATE POLICY "Anyone can view courses" ON public.courses FOR SELECT USING (true);

-- Create RLS policies for user_courses
CREATE POLICY "Users can view own course progress" ON public.user_courses FOR SELECT USING (user_id IN (SELECT id FROM public.user_profiles WHERE wallet_address = current_setting('app.current_wallet', true)));
CREATE POLICY "Users can update own course progress" ON public.user_courses FOR UPDATE USING (user_id IN (SELECT id FROM public.user_profiles WHERE wallet_address = current_setting('app.current_wallet', true)));
CREATE POLICY "Users can insert own course progress" ON public.user_courses FOR INSERT WITH CHECK (user_id IN (SELECT id FROM public.user_profiles WHERE wallet_address = current_setting('app.current_wallet', true)));

-- Create RLS policies for achievements
CREATE POLICY "Users can view own achievements" ON public.achievements FOR SELECT USING (user_id IN (SELECT id FROM public.user_profiles WHERE wallet_address = current_setting('app.current_wallet', true)));
CREATE POLICY "Users can insert own achievements" ON public.achievements FOR INSERT WITH CHECK (user_id IN (SELECT id FROM public.user_profiles WHERE wallet_address = current_setting('app.current_wallet', true)));

-- Create function to update timestamps
CREATE OR REPLACE FUNCTION public.update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = now();
  RETURN NEW;
END;
$$ LANGUAGE plpgsql SET search_path = public;

-- Create triggers for automatic timestamp updates
CREATE TRIGGER update_user_profiles_updated_at
  BEFORE UPDATE ON public.user_profiles
  FOR EACH ROW
  EXECUTE FUNCTION public.update_updated_at_column();

-- Insert some sample data
INSERT INTO public.quests (title, description, difficulty, reward_tokens, reward_xp, estimated_time) VALUES
  ('Introduction to Blockchain', 'Learn the basics of blockchain technology and how it works.', 'beginner', 20, 100, '30 minutes'),
  ('Smart Contract Development', 'Build your first smart contract using Clarity.', 'intermediate', 50, 200, '2 hours'),
  ('DeFi Protocol Analysis', 'Analyze popular DeFi protocols and their mechanisms.', 'advanced', 100, 300, '4 hours');

INSERT INTO public.courses (title, description, difficulty, estimated_duration, reward_tokens, reward_xp) VALUES
  ('Blockchain Fundamentals', 'Complete course covering blockchain basics, consensus mechanisms, and cryptocurrencies.', 'beginner', '4 weeks', 200, 500),
  ('Stacks Development', 'Learn to build dApps on the Stacks blockchain using Clarity and JavaScript.', 'intermediate', '6 weeks', 300, 750),
  ('Bitcoin Layer 2 Solutions', 'Deep dive into Bitcoin scaling solutions and layer 2 protocols.', 'advanced', '8 weeks', 500, 1000);