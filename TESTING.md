# Testing Guide

This guide covers testing strategies and procedures for the Uber Clone application.

## Table of Contents
- [Manual Testing](#manual-testing)
- [API Testing](#api-testing)
- [Frontend Testing](#frontend-testing)
- [Integration Testing](#integration-testing)
- [Test Scenarios](#test-scenarios)

## Manual Testing

### Prerequisites
- Application running locally
- MongoDB connected
- Google Maps API configured

### User Registration Flow

1. **Navigate to signup page**
   - URL: http://localhost:5173/signup
   - Verify page loads correctly

2. **Test form validation**
   - Try submitting empty form
   - Enter invalid email
   - Enter short password (< 6 chars)
   - Enter short first name (< 3 chars)
   - Verify error messages display

3. **Register new user**
   - Enter valid details:
     - First name: John
     - Last name: Doe
     - Email: john@example.com
     - Password: password123
   - Submit form
   - Verify redirect to home page
   - Verify token stored in localStorage

### User Login Flow

1. **Navigate to login page**
   - URL: http://localhost:5173/login
   - Verify page loads correctly

2. **Test invalid credentials**
   - Enter wrong email
   - Enter wrong password
   - Verify error messages

3. **Test valid login**
   - Enter correct credentials
   - Verify redirect to home
   - Verify user data loaded

### Captain Registration Flow

1. **Navigate to captain signup**
   - URL: http://localhost:5173/captain-signup
   - Verify page loads correctly

2. **Test form validation**
   - Test all required fields
   - Test vehicle type selection
   - Test capacity validation (min 1)

3. **Register new captain**
   - Enter valid details including vehicle info
   - Submit form
   - Verify redirect to captain home
   - Verify token stored

### Ride Booking Flow

1. **Login as user**
2. **Enter pickup location**
   - Type in pickup field
   - Verify autocomplete suggestions
   - Select a location

3. **Enter destination**
   - Type in destination field
   - Verify autocomplete suggestions
   - Select a location

4. **View fare estimates**
   - Verify fare displayed for all vehicle types
   - Verify distance and duration shown

5. **Select vehicle and book**
   - Choose vehicle type
   - Confirm booking
   - Verify ride created
   - Verify OTP generated

### Captain Ride Acceptance Flow

1. **Login as captain**
2. **Wait for ride request**
   - Verify real-time notification
   - View ride details

3. **Accept ride**
   - Click accept
   - Verify ride status updated
   - View pickup location

4. **Start ride**
   - Enter OTP
   - Start ride
   - Verify status changed

5. **Complete ride**
   - End ride
   - Verify completion

## API Testing

### Using cURL

#### Register User
```bash
curl -X POST http://localhost:3000/users/register \
  -H "Content-Type: application/json" \
  -d '{
    "fullname": {
      "firstname": "John",
      "lastname": "Doe"
    },
    "email": "john@example.com",
    "password": "password123"
  }'
```

#### Login User
```bash
curl -X POST http://localhost:3000/users/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "john@example.com",
    "password": "password123"
  }'
```

#### Get User Profile
```bash
curl -X GET http://localhost:3000/users/profile \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"
```

#### Register Captain
```bash
curl -X POST http://localhost:3000/captains/register \
  -H "Content-Type: application/json" \
  -d '{
    "fullname": {
      "firstname": "Jane",
      "lastname": "Smith"
    },
    "email": "jane@example.com",
    "password": "password123",
    "vehicle": {
      "color": "Black",
      "plate": "ABC123",
      "capacity": 4,
      "vehicleType": "car"
    }
  }'
```

#### Get Fare Estimate
```bash
curl -X GET "http://localhost:3000/rides/get-fare?pickup=New+York&destination=Boston" \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"
```

#### Create Ride
```bash
curl -X POST http://localhost:3000/rides/create \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_TOKEN_HERE" \
  -d '{
    "pickup": "Times Square, New York",
    "destination": "Central Park, New York",
    "vehicleType": "car"
  }'
```

### Using Postman

1. Import the API endpoints
2. Set up environment variables:
   - `base_url`: http://localhost:3000
   - `token`: Your JWT token
3. Test each endpoint
4. Verify responses

## Frontend Testing

### Component Testing Checklist

- [ ] All pages load without errors
- [ ] Navigation works correctly
- [ ] Forms validate input properly
- [ ] Error messages display correctly
- [ ] Success messages display correctly
- [ ] Loading states work
- [ ] Protected routes redirect properly
- [ ] Logout clears authentication
- [ ] Maps load and display correctly
- [ ] Real-time updates work via Socket.io

### Browser Compatibility

Test on:
- [ ] Chrome (latest)
- [ ] Firefox (latest)
- [ ] Safari (latest)
- [ ] Edge (latest)
- [ ] Mobile browsers

### Responsive Design

Test on:
- [ ] Desktop (1920x1080)
- [ ] Laptop (1366x768)
- [ ] Tablet (768x1024)
- [ ] Mobile (375x667)

## Integration Testing

### Socket.io Testing

1. **User joins**
   - Login as user
   - Verify socket connection
   - Check console for connection message

2. **Captain location updates**
   - Login as captain
   - Move location
   - Verify location updates sent

3. **Ride notifications**
   - Create ride as user
   - Verify captain receives notification
   - Check real-time updates

### Database Testing

1. **User creation**
   - Register user
   - Check MongoDB for user document
   - Verify password is hashed

2. **Ride creation**
   - Create ride
   - Check MongoDB for ride document
   - Verify all fields populated

3. **Token blacklisting**
   - Logout user
   - Check blacklistToken collection
   - Verify token added

## Test Scenarios

### Scenario 1: Complete Ride Flow

1. Register user
2. Register captain
3. User books ride
4. Captain receives notification
5. Captain accepts ride
6. Captain starts ride with OTP
7. Captain completes ride
8. Verify all status updates

### Scenario 2: Multiple Concurrent Rides

1. Create multiple user accounts
2. Create multiple captain accounts
3. Book multiple rides simultaneously
4. Verify each captain gets appropriate notification
5. Test ride assignment logic

### Scenario 3: Error Handling

1. Test with invalid API key
2. Test with database disconnected
3. Test with invalid tokens
4. Test with malformed requests
5. Verify appropriate error messages

### Scenario 4: Authentication Flow

1. Register user
2. Logout
3. Try accessing protected route
4. Verify redirect to login
5. Login again
6. Verify access granted

## Performance Testing

### Load Testing

Test with:
- 10 concurrent users
- 50 concurrent users
- 100 concurrent users

Monitor:
- Response times
- Error rates
- Database performance
- Socket.io connections

### Stress Testing

- Maximum concurrent rides
- Maximum socket connections
- Database query performance
- API rate limits

## Security Testing

### Authentication
- [ ] JWT tokens expire correctly
- [ ] Invalid tokens rejected
- [ ] Passwords hashed properly
- [ ] Token blacklisting works

### Authorization
- [ ] Users can't access captain routes
- [ ] Captains can't access user routes
- [ ] Protected routes require authentication

### Input Validation
- [ ] SQL injection prevention
- [ ] XSS prevention
- [ ] CSRF protection
- [ ] Input sanitization

## Automated Testing

### Future Implementation

Consider adding:
- Jest for unit testing
- React Testing Library for component tests
- Cypress for E2E testing
- Supertest for API testing

## Bug Reporting

When you find a bug:
1. Document steps to reproduce
2. Include screenshots/videos
3. Note environment details
4. Check if already reported
5. Create detailed issue on GitHub

## Test Coverage Goals

- Backend: 80%+ code coverage
- Frontend: 70%+ component coverage
- Integration: All critical paths tested
- E2E: All user flows tested

## Continuous Testing

- Run tests before commits
- Automated tests in CI/CD
- Regular manual testing
- User acceptance testing
- Performance monitoring

## Resources

- [Jest Documentation](https://jestjs.io/)
- [React Testing Library](https://testing-library.com/react)
- [Cypress](https://www.cypress.io/)
- [Postman](https://www.postman.com/)
