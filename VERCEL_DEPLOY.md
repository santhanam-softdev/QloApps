# Deploy QloApps to Vercel - Step by Step Guide

## ⚠️ Important Limitations

**QloApps requires MySQL database**, but Vercel doesn't provide database hosting. You'll need:
1. An external MySQL database (PlanetScale, Railway, or any MySQL host)
2. Environment variables for database connection

## Step 1: Deploy to Vercel

### Option A: Using Vercel CLI (Recommended)

```bash
cd /Users/sandy/Documents/Work/QloApps
npx vercel
```

Follow the prompts:
- Set up and deploy? **Yes**
- Which scope? Select your account
- Link to existing project? **No** (first time)
- Project name: **qloapps** (or your choice)
- Directory: **./** (current directory)
- Override settings? **No**

### Option B: Using Vercel Dashboard

1. Go to https://vercel.com
2. Click "Add New Project"
3. Import your GitHub repository: `santhanam-softdev/QloApps`
4. Framework Preset: **Other**
5. Root Directory: **./**
6. Build Command: Leave empty
7. Output Directory: Leave empty
8. Install Command: Leave empty
9. Click "Deploy"

## Step 2: Set Up External Database

You need a MySQL database. Options:

### Option A: PlanetScale (Recommended - Free tier available)
1. Go to https://planetscale.com
2. Sign up for free
3. Create a database
4. Get connection string

### Option B: Railway
1. Go to https://railway.app
2. Create MySQL database
3. Get connection details

### Option C: Any MySQL Host
- Use your existing MySQL hosting
- Get connection details

## Step 3: Configure Environment Variables in Vercel

After deployment, go to your Vercel project settings:

1. Go to **Settings** → **Environment Variables**
2. Add these variables:

```
_DB_SERVER_=your-database-host
_DB_NAME_=your-database-name
_DB_USER_=your-database-user
_DB_PASSWD_=your-database-password
```

**Note:** QloApps uses `_DB_SERVER_`, `_DB_NAME_`, `_DB_USER_`, `_DB_PASSWD_` format.

## Step 4: Update Database Configuration

QloApps reads database config from `/config/settings.inc.php`. You may need to:
1. Create this file with environment variables
2. Or modify the config to read from Vercel env vars

## Step 5: Redeploy

After setting environment variables:
```bash
npx vercel --prod
```

Or trigger a new deployment from Vercel dashboard.

## Troubleshooting

### PHP Extensions
Vercel PHP runtime has limited extensions. QloApps needs:
- PDO_MySQL
- cURL
- GD
- SimpleXML
- Zip

If missing, you may need to use a different platform.

### File Uploads
Vercel has limitations on file uploads. Consider using:
- Vercel Blob Storage
- AWS S3
- Cloudinary

### Sessions & Cache
QloApps uses file-based sessions/cache. Consider:
- Redis (via Upstash on Vercel)
- Database sessions

## Alternative: Better Platforms for PHP Apps

For full QloApps functionality, consider:
- **Railway** - Full PHP + MySQL support
- **Render** - PHP + Database support
- **DigitalOcean App Platform** - Full stack support

## Need Help?

- Vercel Docs: https://vercel.com/docs
- QloApps Docs: https://docs.qloapps.com

