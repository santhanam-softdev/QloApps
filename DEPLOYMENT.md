# Deployment Guide for QloApps

## Step 1: Create GitHub Repository

1. Go to [GitHub](https://github.com) and sign in with your **santhanam-softdev** account
2. Click the "+" icon in the top right corner and select "New repository"
3. Repository name: `QloApps`
4. Description: "QloApps hotel reservation system"
5. Choose **Public** or **Private** (your preference)
6. **DO NOT** initialize with README, .gitignore, or license (we already have these)
7. Click "Create repository"

## Step 2: Push to GitHub

After creating the repository, run:

```bash
cd /Users/sandy/Documents/Work/QloApps
git push -u origin main
```

## Step 3: Deploy to Vercel

### Important Note:
**QloApps is a PHP application that requires:**
- PHP runtime
- MySQL database
- Server-side processing

**Vercel is primarily designed for:**
- Static sites
- Serverless functions (Node.js, Python, etc.)
- JAMstack applications

### Option 1: Vercel with PHP Runtime (Limited Support)

Vercel has experimental PHP support, but it's limited:

1. **Install Vercel CLI:**
   ```bash
   npm i -g vercel
   ```

2. **Create `vercel.json` configuration:**
   ```json
   {
     "version": 2,
     "builds": [
       {
         "src": "index.php",
         "use": "@vercel/php"
       }
     ],
     "routes": [
       {
         "src": "/(.*)",
         "dest": "/$1"
       }
     ]
   }
   ```

3. **Deploy:**
   ```bash
   vercel
   ```

**Limitations:**
- No MySQL database support on Vercel
- You'll need an external database (e.g., PlanetScale, Railway, or AWS RDS)
- Some PHP extensions may not be available
- File uploads and caching may have limitations

### Option 2: Recommended Alternatives for PHP Applications

For a full-featured PHP application like QloApps, consider these platforms:

#### A. **Railway** (Recommended)
- Full PHP support
- MySQL database included
- Easy deployment from GitHub
- Free tier available

1. Go to [Railway.app](https://railway.app)
2. Connect your GitHub account
3. Select the QloApps repository
4. Add MySQL service
5. Deploy

#### B. **Render**
- PHP support
- MySQL database
- Free tier available

1. Go to [Render.com](https://render.com)
2. Connect GitHub
3. Create a new Web Service
4. Add PostgreSQL or MySQL database

#### C. **DigitalOcean App Platform**
- Full PHP support
- Managed databases
- Easy scaling

#### D. **Heroku** (with buildpacks)
- PHP support via buildpacks
- Add-on databases available

### Option 3: Traditional Hosting

For production use, consider:
- **Shared hosting** with PHP/MySQL support
- **VPS** (DigitalOcean, Linode, AWS EC2)
- **Cloud hosting** (AWS, Google Cloud, Azure)

## Environment Variables for Vercel (if using Option 1)

If you proceed with Vercel, you'll need to set these in Vercel dashboard:

```
DB_SERVER=your-database-host
DB_NAME=your-database-name
DB_USER=your-database-user
DB_PASSWD=your-database-password
```

## Next Steps

1. ✅ Create GitHub repository
2. ✅ Push code to GitHub
3. Choose deployment platform (Vercel with limitations OR alternative platform)
4. Configure database connection
5. Set up environment variables
6. Deploy!

## Need Help?

- QloApps Documentation: https://docs.qloapps.com
- Vercel PHP Support: https://vercel.com/docs/concepts/functions/serverless-functions/runtimes/php
- Railway Documentation: https://docs.railway.app

