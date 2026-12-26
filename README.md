# MRUDGANDH — Premium Attar E-commerce

A multi-page Next.js 16.5.3 starter for the MRUDGANDH fragrance brand. It includes a responsive storefront, ten starter fragrance entries, product pages, local cart/wishlist persistence, checkout UX, Supabase schema and SSR authentication foundations, protected admin API routes, and Razorpay server-side order/signature/webhook handlers.

> **Launch status:** This is a source-code starter, not a live store. Supabase, Razorpay, real COD operations, courier tracking, business contact details, stock controls and final product/legal information must be configured and tested before accepting real orders. Image assets in this package are original vector bottle illustrations (SVG), not photographic 2K/4K studio images. They remain sharp at any display size.

## 1. Requirements

- Node.js 20.9+ (Node 22 LTS recommended)
- npm 10+
- A Supabase project for authentication/database/storage
- A Razorpay account for online payments (begin in Test Mode)

## 2. Run locally

```bash
npm install
cp .env.example .env.local
npm run dev
```

Open `http://localhost:3000`. On Windows PowerShell, copy the environment file with:

```powershell
Copy-Item .env.example .env.local
```

The storefront, product catalogue, filters, cart and wishlist can be explored before configuring Supabase. Cart and wishlist are saved in the current browser's local storage. A checkout in the unconfigured local preview creates a **local sample order only** in that browser; it is not sent to the business, does not reserve stock, and does not initiate delivery or payment.

## 3. Supabase setup

1. Create a Supabase project.
2. In **SQL Editor**, run `supabase/schema.sql`, then `supabase/seed.sql`.
3. Copy the Project URL and Publishable key into `.env.local` as `NEXT_PUBLIC_SUPABASE_URL` and `NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY`.
4. Copy the service-role key into `SUPABASE_SERVICE_ROLE_KEY`. This key is server-only. **Never prefix it with `NEXT_PUBLIC_`, commit it, or expose it in browser code.**
5. Enable Email/Password under Supabase Authentication. Configure the allowed redirect URLs, including `http://localhost:3000/**` and your production domain.
6. Register your owner account using `/register`. In Supabase SQL Editor, promote only that account to admin:

```sql
update public.profiles
set role = 'admin'
where id = (select id from auth.users where email = 'YOUR_ADMIN_EMAIL');
```

7. Sign out and sign back in, then open `/admin`.
8. Product images can be uploaded from `/admin/products` into the `product-images` Storage bucket. The `products.image_url` field is stored in Supabase; the starter storefront seed images are local SVG assets.

The Supabase SSR client follows the cookie-based `@supabase/ssr` setup described in the official documentation. Review the latest package release notes before upgrading dependencies because the SSR package has had breaking changes. See [Supabase SSR setup](https://supabase.com/docs/guides/auth/server-side/creating-a-client?framework=nextjs&queryGroups=framework&router=app).

## 4. Razorpay setup

1. Start with Razorpay **Test Mode** keys.
2. Add `RAZORPAY_KEY_ID`, `RAZORPAY_KEY_SECRET`, and `NEXT_PUBLIC_RAZORPAY_KEY_ID` to `.env.local`.
3. Add a webhook secret to `RAZORPAY_WEBHOOK_SECRET` and configure the webhook endpoint:
   `https://YOUR_DOMAIN/api/payments/webhook`
4. Subscribe to payment events such as `payment.captured` and `order.paid`.
5. Keep the `RAZORPAY_KEY_SECRET` and webhook secret on the server only.
6. Test successful, failed, cancelled and duplicate webhook scenarios in Razorpay Test Mode. Do not enable live keys until the business account and order workflows are ready.

The flow creates an order server-side, sends the gateway order ID to Checkout, validates the returned signature on the server, and accepts webhook updates only after signature verification. This follows the provider's required sequence. See [Razorpay Standard Checkout integration](https://razorpay.com/docs/payments/payment-gateway/web-integration/standard/integration-steps) and [Razorpay Webhooks](https://razorpay.com/docs/webhooks).

Online payment is disabled until valid keys and Supabase credentials exist. The browser does not store raw card data. The webhook URL must be public HTTPS in production.

## 5. Cash on Delivery

COD is disabled by default. To enable the server-side COD order endpoint after the business has configured operational fulfilment, set:

```env
NEXT_PUBLIC_ENABLE_COD=true
```

Do not enable COD until serviceable PIN codes, fraud controls, customer confirmation and courier collection workflows are decided. When Supabase is not configured, checkout may demonstrate a **local preview order**; that preview is explicitly not a real sale.

## 6. Environment variables

See `.env.example`. Add the verified store contact values before launch:

- `NEXT_PUBLIC_SUPPORT_EMAIL` — the customer-care inbox shown on the Contact page.
- `NEXT_PUBLIC_WHATSAPP_NUMBER` — international digits only, e.g. `91XXXXXXXXXX`; the WhatsApp shortcut stays hidden when blank.
- `NEXT_PUBLIC_SITE_URL` — the deployed HTTPS origin for metadata and sitemap.

Restart the dev server after changing environment variables. Do not commit `.env.local`.

## 7. Admin and data model

- `/admin` — admin landing page and module links
- `/admin/products` — protected product CRUD foundation and Storage upload
- `/admin/orders` — protected order list and status update
- Other admin module routes provide protected placeholders and schema foundations; complete their operational workflows before production use.
- API routes under `/api/admin/*` check the signed-in Supabase user and `profiles.role='admin'` server-side. They do not rely on hidden frontend buttons.
- `supabase/schema.sql` includes profiles, products, categories, variants, orders, order items, addresses, payments, coupons, reviews, wishlists, blog posts, newsletter subscribers, site settings, RLS policies and Storage policies.

## 8. Pages included

Home, Shop, Categories, New Arrivals, Best Sellers, Offers, About/Our Story, Gallery, Contact, Product Details, Search, Cart, Wishlist, Checkout, Order Confirmation, Track Order, Login, Register, Forgot Password, Account, Orders, Addresses, Profile, FAQ, Blog, Blog Details, Shipping Policy, Returns & Refunds, Privacy Policy, Terms, Admin Dashboard and Admin module routes.

## 9. Before production launch

- Configure the verified brand contact email, WhatsApp number, legal business identity and final policy text.
- Confirm product ingredients, sizes, labels, claims, pricing, taxes, stock and shipping rates. The product descriptions and prices are demo seed content.
- Replace SVG illustrations with approved product photography if photographic imagery is required.
- Complete admin workflows for categories, customers, coupon CRUD, review moderation, journal posts and site settings. The storefront reads Supabase products once the catalogue is seeded; cart and wishlist persist in the browser.
- Implement customer profile/address editing, server-side wishlist sync, courier tracking provider integration, atomic stock reservation/decrement, coupon usage-count updates and refund/cancellation workflows.
- Add rate limiting, bot protection, email/SMS notifications, audit logging, backups, monitoring and production error reporting.
- Add payment reconciliation and idempotency handling for webhook retries; reconcile provider-side payment status before fulfilment.
- Run security review, accessibility checks, responsive QA, test orders in Razorpay Test Mode, and production build verification. This package was syntax-checked, but a full Next.js build was not run in the generation environment because `npm install` timed out.

## 10. Useful commands

```bash
npm run dev
npm run typecheck
npm run build
npm run start
```

## Brand

**MRUDGANDH — FEEL THE FRAGRANCE...**

Palette: near-black, deep burgundy, champagne and antique gold. Typography uses premium serif display styling with clean sans-serif body text and system fallbacks. Motion is CSS/Framer Motion based, with reduced-motion support and mobile-friendly effects.
