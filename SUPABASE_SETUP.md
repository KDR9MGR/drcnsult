# Supabase Setup Guide for DrConsult

This guide will help you set up your Supabase backend for the DrConsult app.

## 📋 Prerequisites

- Supabase project created at https://supabase.com
- Project URL: `https://zeeihlrbhvjsmdfcgkwb.supabase.co`
- Anon Key: Already configured in the app

## 🚀 Step-by-Step Setup

### Step 1: Create Database Tables

1. Open your Supabase Dashboard: https://supabase.com/dashboard/project/zeeihlrbhvjsmdfcgkwb

2. Go to **SQL Editor** (left sidebar)

3. Click **New Query**

4. Copy the entire contents of `supabase_schema.sql` and paste it into the editor

5. Click **Run** (or press Cmd/Ctrl + Enter)

6. You should see a success message confirming all tables were created

### Step 2: Configure Authentication

1. Go to **Authentication** → **Providers** in your Supabase dashboard

2. Enable **Email** provider:
   - Toggle "Enable Email provider" to ON
   - Enable "Confirm email" if you want email verification (recommended)
   - Save changes

3. **Email Templates** (Optional but recommended):
   - Go to **Authentication** → **Email Templates**
   - Customize the email templates for:
     - Confirm Signup
     - Reset Password
     - Magic Link

4. **URL Configuration**:
   - Go to **Authentication** → **URL Configuration**
   - Set your app's redirect URLs (for now, you can use defaults)

### Step 3: Configure Storage

1. Go to **Storage** in the Supabase dashboard

2. Three buckets should be auto-created by the SQL script:
   - `avatars` (public) - for user profile pictures
   - `posts` (public) - for post images/videos
   - `prescriptions` (private) - for sensitive medical documents

3. If they weren't created, manually create them:
   - Click **New bucket**
   - Name: `avatars`, Public: Yes
   - Name: `posts`, Public: Yes
   - Name: `prescriptions`, Public: No

### Step 4: Enable Realtime

1. Go to **Database** → **Replication** in the Supabase dashboard

2. Find the `messages` table in the list

3. Toggle **Realtime** to ON for the `messages` table

4. This enables real-time chat functionality

### Step 5: Test Database Connection

Run this test query in SQL Editor to verify everything is working:

```sql
-- Test query
SELECT
  table_name
FROM
  information_schema.tables
WHERE
  table_schema = 'public'
  AND table_type = 'BASE TABLE'
ORDER BY
  table_name;
```

You should see all these tables:
- chats
- comments
- consultations
- doctor_profiles
- messages
- payments
- post_likes
- posts
- users

## 🧪 Testing the App

### Test 1: Sign Up

1. Run the app: `flutter run`

2. Click "Sign Up" on the login screen

3. Enter test credentials:
   - Email: `test@example.com`
   - Password: `Test123!`
   - Name: `Test User`

4. Click Sign Up

5. Check Supabase Dashboard:
   - Go to **Authentication** → **Users**
   - You should see the new user
   - Go to **Table Editor** → **users**
   - You should see the user profile

### Test 2: Login

1. Click "Sign In"

2. Enter the same credentials

3. You should be redirected to the home screen

4. Check the profile tab to see your user info

### Test 3: Database Operations

Test in SQL Editor:

```sql
-- View all users
SELECT * FROM users;

-- View user with email
SELECT * FROM users WHERE email = 'test@example.com';

-- Check auth user
SELECT * FROM auth.users WHERE email = 'test@example.com';
```

## 📊 Creating Sample Data

### Create a Doctor Profile

First, create a user account through the app with email `doctor@example.com`.

Then run this SQL (replace `USER_ID` with the actual doctor's user ID from auth.users):

```sql
-- Update user to doctor type
UPDATE users
SET user_type = 'doctor'
WHERE email = 'doctor@example.com';

-- Create doctor profile
INSERT INTO doctor_profiles (
  user_id,
  specialization,
  qualification,
  experience_years,
  hourly_rate,
  bio,
  is_available
) VALUES (
  'REPLACE_WITH_DOCTOR_USER_ID',
  'General Medicine',
  'MBBS, MD',
  10,
  500,
  'Experienced general physician specializing in family medicine.',
  true
);
```

### Create Sample Posts

```sql
-- Create a blog post (replace DOCTOR_USER_ID)
INSERT INTO posts (
  author_id,
  title,
  content,
  type,
  tags
) VALUES (
  'REPLACE_WITH_DOCTOR_USER_ID',
  '5 Essential Tips for Better Sleep',
  'Getting quality sleep is crucial for your overall health. Here are 5 scientifically-backed tips: 1. Maintain a consistent sleep schedule, 2. Create a relaxing bedtime routine, 3. Optimize your bedroom environment, 4. Limit screen time before bed, 5. Watch your diet and exercise.',
  'blog',
  ARRAY['sleep', 'health', 'wellness']
);

-- Create a video post
INSERT INTO posts (
  author_id,
  title,
  content,
  type,
  media_url,
  thumbnail_url,
  video_duration,
  tags
) VALUES (
  'REPLACE_WITH_DOCTOR_USER_ID',
  'Quick Stretching Routine for Office Workers',
  'Follow this 5-minute stretching routine to relieve tension.',
  'video',
  'https://example.com/video.mp4',
  'https://example.com/thumbnail.jpg',
  300,
  ARRAY['exercise', 'stretching', 'wellness']
);
```

## 🔒 Security Checklist

✅ **Row Level Security (RLS)** is enabled on all tables
✅ **Auth policies** prevent unauthorized access
✅ **Storage policies** protect sensitive files
✅ **API keys** are configured in app

⚠️ **Important Security Notes:**

1. **Never commit** the service role key to version control
2. **Use environment variables** in production
3. **Enable email confirmation** before going live
4. **Set up proper CORS** settings for your domain

## 🔧 Troubleshooting

### Issue: "Failed to create user profile"

**Solution:** Check that the `users` table RLS policies allow inserts:

```sql
-- Allow authenticated users to insert their own profile
CREATE POLICY "Users can insert own profile" ON users
FOR INSERT
WITH CHECK (auth.uid() = id);
```

### Issue: "Cannot read messages"

**Solution:** Verify Realtime is enabled:

```sql
-- Check realtime config
SELECT * FROM pg_publication_tables WHERE pubname = 'supabase_realtime';
```

### Issue: "Invalid API key"

**Solution:** Verify your keys in `lib/core/config/supabase_config.dart` match your Supabase project settings.

## 📱 App Features Using Supabase

| Feature | Supabase Service | Tables Used |
|---------|-----------------|-------------|
| Authentication | Supabase Auth | auth.users, users |
| User Profiles | Database | users, doctor_profiles |
| Social Feed | Database | posts, post_likes, comments |
| Chat | Database + Realtime | chats, messages |
| Consultations | Database | consultations |
| Payments | Database | payments |
| File Upload | Storage | avatars, posts, prescriptions |

## 🎯 Next Steps

1. ✅ Database created
2. ✅ Auth configured
3. ✅ Storage set up
4. ✅ Realtime enabled
5. ⬜ Test signup/login
6. ⬜ Create sample data
7. ⬜ Test chat functionality
8. ⬜ Configure production settings

## 📚 Useful Supabase Resources

- [Supabase Auth Documentation](https://supabase.com/docs/guides/auth)
- [Row Level Security](https://supabase.com/docs/guides/auth/row-level-security)
- [Realtime](https://supabase.com/docs/guides/realtime)
- [Storage](https://supabase.com/docs/guides/storage)
- [SQL Functions](https://supabase.com/docs/guides/database/functions)

## 🆘 Getting Help

If you encounter issues:

1. Check Supabase logs in Dashboard → Logs
2. Use SQL Editor to query tables directly
3. Check browser console for API errors
4. Review RLS policies if data access fails

## ✅ Verification Checklist

Before launching:

- [ ] All tables created successfully
- [ ] Email auth provider enabled
- [ ] Storage buckets created with correct policies
- [ ] Realtime enabled for messages table
- [ ] Test user can sign up
- [ ] Test user can log in
- [ ] User profile created in database
- [ ] Sample posts visible in feed
- [ ] Chat system works
- [ ] File uploads work

---

**Your Supabase backend is now fully configured!** 🎉

The app is ready to use with full authentication, database operations, real-time chat, and file storage.
