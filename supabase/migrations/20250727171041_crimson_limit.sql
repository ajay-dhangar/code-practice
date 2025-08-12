/*
  # Seed sample data for development

  1. Sample Problems
    - Add a variety of problems with different difficulties
    - Include proper examples and constraints
    - Cover common algorithm topics

  2. Notes
    - This is for development/demo purposes
    - In production, problems would be added through admin interface
*/

-- Insert sample problems
INSERT INTO problems (title, description, difficulty, tags, constraints, examples) VALUES
(
  'Two Sum',
  'Given an array of integers nums and an integer target, return indices of the two numbers such that they add up to target.

You may assume that each input would have exactly one solution, and you may not use the same element twice.

You can return the answer in any order.',
  'easy',
  ARRAY['Array', 'Hash Table'],
  '• 2 ≤ nums.length ≤ 10⁴
• -10⁹ ≤ nums[i] ≤ 10⁹  
• -10⁹ ≤ target ≤ 10⁹
• Only one valid answer exists.',
  '[
    {
      "input": "nums = [2,7,11,15], target = 9",
      "output": "[0,1]",
      "explanation": "Because nums[0] + nums[1] == 9, we return [0, 1]."
    },
    {
      "input": "nums = [3,2,4], target = 6", 
      "output": "[1,2]",
      "explanation": "Because nums[1] + nums[2] == 6, we return [1, 2]."
    }
  ]'::jsonb
),
(
  'Add Two Numbers',
  'You are given two non-empty linked lists representing two non-negative integers. The digits are stored in reverse order, and each of their nodes contains a single digit. Add the two numbers and return the sum as a linked list.

You may assume the two numbers do not contain any leading zero, except the number 0 itself.',
  'medium',
  ARRAY['Linked List', 'Math', 'Recursion'],
  '• The number of nodes in each linked list is in the range [1, 100].
• 0 ≤ Node.val ≤ 9
• It is guaranteed that the list represents a number that does not have leading zeros.',
  '[
    {
      "input": "l1 = [2,4,3], l2 = [5,6,4]",
      "output": "[7,0,8]",
      "explanation": "342 + 465 = 807."
    },
    {
      "input": "l1 = [0], l2 = [0]",
      "output": "[0]",
      "explanation": "0 + 0 = 0."
    }
  ]'::jsonb
),
(
  'Longest Substring Without Repeating Characters',
  'Given a string s, find the length of the longest substring without repeating characters.',
  'medium',
  ARRAY['Hash Table', 'String', 'Sliding Window'],
  '• 0 ≤ s.length ≤ 5 * 10⁴
• s consists of English letters, digits, symbols and spaces.',
  '[
    {
      "input": "s = \"abcabcbb\"",
      "output": "3",
      "explanation": "The answer is \"abc\", with the length of 3."
    },
    {
      "input": "s = \"bbbbb\"",
      "output": "1", 
      "explanation": "The answer is \"b\", with the length of 1."
    }
  ]'::jsonb
),
(
  'Median of Two Sorted Arrays',
  'Given two sorted arrays nums1 and nums2 of size m and n respectively, return the median of the two sorted arrays.

The overall run time complexity should be O(log (m+n)).',
  'hard',
  ARRAY['Array', 'Binary Search', 'Divide and Conquer'],
  '• nums1.length == m
• nums2.length == n
• 0 ≤ m ≤ 1000
• 0 ≤ n ≤ 1000
• 1 ≤ m + n ≤ 2000
• -10⁶ ≤ nums1[i], nums2[i] ≤ 10⁶',
  '[
    {
      "input": "nums1 = [1,3], nums2 = [2]",
      "output": "2.00000",
      "explanation": "merged array = [1,2,3] and median is 2."
    },
    {
      "input": "nums1 = [1,2], nums2 = [3,4]",
      "output": "2.50000",
      "explanation": "merged array = [1,2,3,4] and median is (2 + 3) / 2 = 2.5."
    }
  ]'::jsonb
),
(
  'Valid Parentheses',
  'Given a string s containing just the characters ''('', '')'', ''{'', ''}'', ''['' and '']'', determine if the input string is valid.

An input string is valid if:
1. Open brackets must be closed by the same type of brackets.
2. Open brackets must be closed in the correct order.
3. Every close bracket has a corresponding open bracket of the same type.',
  'easy',
  ARRAY['String', 'Stack'],
  '• 1 ≤ s.length ≤ 10⁴
• s consists of parentheses only ''()[]{}''.', 
  '[
    {
      "input": "s = \"()\"",
      "output": "true",
      "explanation": "The string is valid."
    },
    {
      "input": "s = \"()[]{}\"",
      "output": "true",
      "explanation": "All brackets are properly matched."
    },
    {
      "input": "s = \"(]\"",
      "output": "false",
      "explanation": "Brackets are not properly matched."
    }
  ]'::jsonb
),
(
  'Merge k Sorted Lists',
  'You are given an array of k linked-lists lists, each linked-list is sorted in ascending order.

Merge all the linked-lists into one sorted linked-list and return it.',
  'hard',
  ARRAY['Linked List', 'Divide and Conquer', 'Heap', 'Merge Sort'],
  '• k == lists.length
• 0 ≤ k ≤ 10⁴
• 0 ≤ lists[i].length ≤ 500
• -10⁴ ≤ lists[i][j] ≤ 10⁴
• lists[i] is sorted in ascending order.
• The sum of lists[i].length will not exceed 10⁴.',
  '[
    {
      "input": "lists = [[1,4,5],[1,3,4],[2,6]]",
      "output": "[1,1,2,3,4,4,5,6]",
      "explanation": "The linked-lists are: [1->4->5, 1->3->4, 2->6]. Merging them into one sorted list: 1->1->2->3->4->4->5->6."
    },
    {
      "input": "lists = []",
      "output": "[]",
      "explanation": "No lists to merge."
    }
  ]'::jsonb
);