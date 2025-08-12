/*
  # Fix user creation database error

  1. Database Functions
    - Create or replace the trigger function to handle new user creation
    - Ensure proper error handling and data extraction from auth metadata

  2. Triggers
    - Create trigger to automatically create user profile when auth user is created

  3. Security
    - Ensure RLS policies allow user creation
*/

-- Create or replace the trigger function
CREATE OR REPLACE FUNCTION public.create_user_profile()
RETURNS TRIGGER AS $$
BEGIN
  INSERT INTO public.users (id, username, problems_solved, daily_streak, skill_rating, created_at, updated_at)
  VALUES (
    NEW.id,
    COALESCE(NEW.raw_user_meta_data->>'username', split_part(NEW.email, '@', 1)),
    0,
    0,
    1200,
    NOW(),
    NOW()
  );
  RETURN NEW;
EXCEPTION
  WHEN OTHERS THEN
    -- Log the error but don't fail the auth creation
    RAISE LOG 'Error creating user profile: %', SQLERRM;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- Drop existing trigger if it exists
DROP TRIGGER IF EXISTS create_user_profile_trigger ON auth.users;

-- Create the trigger
CREATE TRIGGER create_user_profile_trigger
  AFTER INSERT ON auth.users
  FOR EACH ROW
  EXECUTE FUNCTION public.create_user_profile();

-- Update RLS policies to ensure users can be created
DROP POLICY IF EXISTS "Users can create own profile" ON public.users;

CREATE POLICY "Users can create own profile"
  ON public.users
  FOR INSERT
  TO authenticated
  WITH CHECK (auth.uid() = id);