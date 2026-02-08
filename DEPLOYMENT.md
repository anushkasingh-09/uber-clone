# Deployment Guide

This guide covers deploying the Uber Clone application to various platforms.

## Table of Contents
- [Prerequisites](#prerequisites)
- [Environment Setup](#environment-setup)
- [Backend Deployment](#backend-deployment)
- [Frontend Deployment](#frontend-deployment)
- [Database Setup](#database-setup)

## Prerequisites

- MongoDB Atlas account (free tier available)
- Google Maps API key with billing enabled
- Hosting platform account (Heroku, Railway, Render, etc.)
- Domain name (optional)

## Environment Setup

### Production Environment Variables

**Backend (.env):**
```env
NODE_ENV=production
DB_CONNECT=mongodb+srv://username:password@cluster.mongodb.net/uber-clone?retryWrites=true&w=majority
JWT_SECRET=your_very_secure_random_string_here
GOOGLE_MAPS_API=your_google_maps_api_key
PORT=3000
FRONTEND_URL=https://your-frontend-domain.com
```

**Frontend (.env):**
```env
VITE_BASE_URL=https://your-backend-domain.com
```

## Backend Deployment

### Option 1: Heroku

1. Install Heroku CLI
2. Login to Heroku:
```bash
heroku login
```

3. Create a new app:
```bash
cd Backend
heroku create your-app-name-backend
```

4. Set environment variables:
```bash
heroku config:set DB_CONNECT="your_mongodb_connection_string"
heroku config:set JWT_SECRET="your_jwt_secret"
heroku config:set GOOGLE_MAPS_API="your_google_api_key"
```

5. Deploy:
```bash
git subtree push --prefix Backend heroku main
```

### Option 2: Railway

1. Install Railway CLI
2. Login:
```bash
railway login
```

3. Initialize project:
```bash
cd Backend
railway init
```

4. Add environment variables in Railway dashboard
5. Deploy:
```bash
railway up
```

### Option 3: Render

1. Create account on Render.com
2. Create new Web Service
3. Connect your GitHub repository
4. Configure:
   - Build Command: `cd Backend && npm install`
   - Start Command: `cd Backend && npm start`
5. Add environment variables in dashboard
6. Deploy

### Option 4: DigitalOcean App Platform

1. Create account on DigitalOcean
2. Create new App
3. Connect GitHub repository
4. Configure build settings
5. Add environment variables
6. Deploy

## Frontend Deployment

### Option 1: Vercel (Recommended)

1. Install Vercel CLI:
```bash
npm install -g vercel
```

2. Deploy:
```bash
cd frontend
vercel
```

3. Set environment variables in Vercel dashboard
4. Configure build settings:
   - Build Command: `npm run build`
   - Output Directory: `dist`

### Option 2: Netlify

1. Install Netlify CLI:
```bash
npm install -g netlify-cli
```

2. Build the app:
```bash
cd frontend
npm run build
```

3. Deploy:
```bash
netlify deploy --prod --dir=dist
```

4. Set environment variables in Netlify dashboard

### Option 3: GitHub Pages

1. Update `vite.config.js`:
```javascript
export default {
  base: '/your-repo-name/',
  build: {
    outDir: 'dist'
  }
}
```

2. Build:
```bash
npm run build
```

3. Deploy using gh-pages:
```bash
npm install -g gh-pages
gh-pages -d dist
```

## Database Setup

### MongoDB Atlas Production Setup

1. Create production cluster
2. Configure network access:
   - Add your application's IP addresses
   - Or use 0.0.0.0/0 (less secure)
3. Create database user with strong password
4. Enable backup (recommended)
5. Set up monitoring and alerts
6. Create geospatial index:
```javascript
db.captains.createIndex({ "location": "2dsphere" })
```

## Post-Deployment Checklist

- [ ] All environment variables set correctly
- [ ] Database connection working
- [ ] Google Maps API key configured
- [ ] CORS configured for production domains
- [ ] SSL/HTTPS enabled
- [ ] Database indexes created
- [ ] Error logging configured
- [ ] Monitoring set up
- [ ] Backup strategy in place
- [ ] Security headers configured
- [ ] Rate limiting enabled (recommended)
- [ ] API key restrictions applied

## Monitoring and Maintenance

### Recommended Tools

- **Error Tracking:** Sentry, LogRocket
- **Performance:** New Relic, DataDog
- **Uptime Monitoring:** UptimeRobot, Pingdom
- **Analytics:** Google Analytics, Mixpanel

### Regular Maintenance

- Monitor API usage and costs
- Review error logs weekly
- Update dependencies monthly
- Backup database regularly
- Review security alerts
- Monitor performance metrics

## Troubleshooting

### Common Issues

**CORS Errors:**
- Update CORS configuration in `Backend/app.js`
- Add production frontend URL to allowed origins

**Database Connection:**
- Verify connection string
- Check IP whitelist
- Verify credentials

**Environment Variables:**
- Ensure all variables are set
- Check for typos
- Verify values are correct

**Build Failures:**
- Check Node.js version compatibility
- Verify all dependencies installed
- Review build logs

## Scaling Considerations

### Backend Scaling
- Use load balancer
- Implement caching (Redis)
- Database read replicas
- CDN for static assets

### Frontend Scaling
- CDN deployment
- Image optimization
- Code splitting
- Lazy loading

## Security in Production

- Enable HTTPS only
- Set secure cookie flags
- Implement rate limiting
- Use helmet.js
- Regular security audits
- Keep dependencies updated
- Monitor for vulnerabilities

## Cost Optimization

- Use free tiers when possible
- Monitor API usage
- Optimize database queries
- Implement caching
- Use CDN for static assets
- Set up billing alerts

## Support

For deployment issues, please open an issue on GitHub or contact support.
