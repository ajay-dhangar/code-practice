export interface User {
  id: string;
  email: string;
  username: string;
  avatar_url?: string;
  problems_solved: number;
  daily_streak: number;
  skill_rating: number;
  created_at: string;
}

export interface Problem {
  id: string;
  title: string;
  description: string;
  difficulty: 'easy' | 'medium' | 'hard';
  tags: string[];
  constraints: string;
  examples: Example[];
  created_at: string;
  created_by: string;
}

export interface Example {
  input: string;
  output: string;
  explanation?: string;
}

export interface Submission {
  id: string;
  user_id: string;
  problem_id: string;
  language: string;
  code: string;
  status: 'accepted' | 'wrong_answer' | 'time_limit_exceeded' | 'runtime_error';
  runtime?: number;
  memory?: number;
  created_at: string;
}

export interface LeaderboardEntry {
  user_id: string;
  username: string;
  avatar_url?: string;
  problems_solved: number;
  skill_rating: number;
  rank: number;
}