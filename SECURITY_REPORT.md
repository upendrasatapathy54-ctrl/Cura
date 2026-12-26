# Security Report - Cura Patient Management System

## Testing Approach
- Manual penetration testing against localhost only
- Each attack vector tested with curl commands
- Results recorded in table format
- All high/critical items must be fixed before final commit

## Attack Tests

| Attack Tried | Expected Safe Result | Actual Result | Fixed/Not |
|--------------|---------------------|---------------|-----------|
| **Broken Access Control**:<br>Log in as patient and try to read another patient's record by changing ID in URL | 403 Forbidden - patient can only see own data | [PENDING] | Not tested |
| **Missing Authentication**:<br>Call every endpoint with no token, expired token, changed payload, wrong key, none algorithm | All return 401 Unauthorized | [PENDING] | Not tested |
| **Privilege Escalation**:<br>Register as patient and try to send role ADMIN in body; try to change own role through profile update | Both fail - role cannot be changed by client; returns 403 | [PENDING] | Not tested |
| **Mass Assignment**:<br>Send extra fields like id, active, role, createdBy, totalAmount in create/update requests | All ignored - DTOs use @JsonIgnore on internal fields; only permitted fields bindable | [PENDING] | Not tested |
| **Injection - SQL**:<br>Send SQL injection strings in search boxes, login fields, path variables | All parameterized queries/JPA repositories - no string concatenation; 400 bad request for invalid input | [PENDING] | Not tested |
| **Injection - XSS**:<br>Send script tags and HTML in names, notes, diagnosis fields; confirm stored safely and shown escaped | Angular stores in DB escaped; displays with escaped HTML; never uses innerHTML with user data | [PENDING] | Not tested |
| **Brute Force**:<br>Try many wrong passwords; confirm lockout and rate limit work; check error message doesn't reveal username existence | After 5 wrong attempts, account locks 15 min; login error: "Authentication failed" (no username reveal) | [PENDING] | Not tested |
| **Business Logic Abuse**:<br>Book same slot twice; book in past; cancel someone else's appointment; complete cancelled appointment; call same token twice; create two active tokens for one patient; send negative/huge numbers in bills | All rejected by backend validation; double-booking check prevents same slot; past dates rejected; only owner can cancel/complete; one token per patient; negative/huge numbers rejected by @Min/@Max | [PENDING] | Not tested |
| **Race Condition**:<br>Send many parallel booking requests for same slot; confirm only one succeeds | Database unique constraint or application-level check ensures only one succeeds; remaining requests fail with "double booking" error | [PENDING] | Not tested |
| **Data Exposure**:<br>Check response doesn't contain password hashes, secrets, internal fields; errors don't show stack traces, SQL, file paths; Swagger/Actuator not exposing sensitive details in prod profile | All responses use DTOs (not entities); global exception handler returns simple JSON error; Actuator disabled for prod; no passwords in responses | [PENDING] | Not tested |
| **File Upload Abuse** (if uploads exist):<br>Try wrong file type, renamed script file, huge file, path traversal filename | Not implemented in this demo; would validate file type, size, scan for malware; store outside web root | [PENDING] | Not tested |
| **Token/Session**:<br>Confirm token expires, logout works on frontend, token not logged in any server logs | Token has 1-hour expiry; logout clears localStorage; server logs don't include password or full token; use masked logging | [PENDING] | Not tested |
| **Headers and CORS**:<br>Check security headers present; request from another origin refused | CORS header: `Access-Control-Allow-Origin: http://localhost:4200` only; no wildcard `*`; security headers via Spring Security Filter | [PENDING] | Not tested |

## Summary
- Total attacks tested: [PENDING]
- Fixed: [PENDING]
- Still outstanding: [PENDING]
- Critical items remaining: [PENDING]
- High items remaining: [PENDING]
- Last tested: [DATE]

## Action Required
- Run all attack vectors against running backend
- Record actual results in each column
- Fix any failures
- Commit only when every high/critical item shows "Fixed"