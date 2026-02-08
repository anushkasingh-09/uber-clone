# Security Policy

## Supported Versions

Currently supported versions with security updates:

| Version | Supported          |
| ------- | ------------------ |
| 1.0.x   | :white_check_mark: |

## Reporting a Vulnerability

If you discover a security vulnerability, please follow these steps:

1. **Do NOT** open a public issue
2. Email the details to: [your-email@example.com]
3. Include:
   - Description of the vulnerability
   - Steps to reproduce
   - Potential impact
   - Suggested fix (if any)

We will respond within 48 hours and work with you to address the issue.

## Security Best Practices

When deploying this application:

### Environment Variables
- Never commit `.env` files to version control
- Use strong, unique values for `JWT_SECRET`
- Rotate secrets regularly
- Use environment-specific configurations

### API Keys
- Restrict Google Maps API key by:
  - HTTP referrers
  - API restrictions
  - IP addresses (production)
- Monitor API usage regularly

### Database
- Use strong passwords for database users
- Enable MongoDB authentication
- Restrict network access
- Regular backups
- Use SSL/TLS for connections

### Authentication
- Implement rate limiting on auth endpoints
- Use HTTPS in production
- Set secure cookie flags
- Implement password complexity requirements
- Add account lockout after failed attempts

### General
- Keep dependencies updated
- Run security audits: `npm audit`
- Use HTTPS in production
- Implement CORS properly
- Sanitize user inputs
- Use helmet.js for security headers
- Enable logging and monitoring

## Known Security Considerations

- This is a demo/learning project
- Not production-ready without additional hardening
- Requires proper security review before deployment
- Missing features: rate limiting, input sanitization, etc.

## Updates

Security updates will be released as needed. Watch this repository for notifications.
