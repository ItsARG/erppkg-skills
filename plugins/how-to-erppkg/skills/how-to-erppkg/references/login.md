# Signing in (Authentik)

The firm uses **Authentik** at **https://auth.capkg.in** for secure sign-in to ERPNext.
Every user has a password **plus** a second step (WhatsApp code, authenticator app or passkey).

## First time (new user)

1. You get an email **"Set up your sign-in for PKGCA office"** from *PKGCA Office ERP*.
   Check Spam if it isn't in the inbox, and mark it *Not spam*.
2. Open the link → **Continue** (confirms it's your email).
3. **Set your password** (twice). Use a long one you don't use anywhere else.
4. **Choose your second step** — pick one:
   - **WhatsApp code** — a 6-digit code comes on WhatsApp each time.
   - **Authenticator app (Google / Microsoft Authenticator)** — scan the QR code once.
   - **Passkey (fingerprint, face or phone lock)** — fastest and safest; no codes at all.
   - **Email code** — a code by email (weakest; use only if nothing else works).
5. You're taken to **erp.capkg.in/login** → press **Login with Authentik** → you're in.

The link is valid for **3 days** and works **once**. Expired or used? Ask a partner to resend it.

## Every day

**erp.capkg.in → Login with Authentik.** If you're already signed in to Authentik, it goes straight
in. Otherwise: email → password → your second step. Sessions last several days, so this is rare.

With a **passkey**: on the Authentik page click the email box; the browser offers your passkey —
confirm with fingerprint/PIN and you're in without a password or code.

## Add or change your second step

auth.capkg.in → sign in → top right **User interface → Settings → Credentials → MFA Devices →
Enroll**. Adding a **passkey** as a backup to WhatsApp is recommended.

## Problems

| Symptom | Fix |
|---|---|
| Forgot password | auth.capkg.in → **Forgot password?** → email → link → set a new one → your usual second step. |
| "Request has been denied" after opening a link | Open the link in a **private/incognito tab** (an old half-finished sign-in in the browser confuses it). Still failing → ask for a new link. |
| "Link was already used" | Each link works once. Ask a partner for a new one. |
| WhatsApp code didn't come | Wait 1 minute, check the number on WhatsApp; use another method (passkey/app) if you set one up. Tell a partner if WhatsApp codes stop for everyone. |
| Lost phone | Tell a partner immediately — they can remove the old device so you can set up again. |
| ERPNext page asks for a password | Don't type it there — press **Login with Authentik**. |

**Never share your password or codes** with anyone, including the office. No one from the firm
will ask for them.
