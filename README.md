# Azura — Harnish Kanpariya
Rebuilt source scaffold for the attached Next.js package. The original src/public folders were missing, so this is a fresh portfolio implementation, not an exact recovery of the prior design. The dimensional hero is CSS artwork, not a recovered 3D portrait.

## Setup
1. Extract the ZIP. Open its project folder in VS Code.
2. Run `npm ci` and `npm run build`. Start with `npm run dev`.
3. Optional: copy .env.local.example to .env.local and fill in the Supabase URL and anon/publishable key. Without these, pages still render and projects show a configuration message.
4. Review and execute supabase_schema.sql in Supabase SQL Editor after backing up existing data. It creates the needed tables and seed software/categories, replaces the supplied permissive policies, and does not delete existing projects. Other policies you created independently should be audited. Do not assume an existing database is secure before reviewing policies.
5. Create your admin user in Supabase Auth. In SQL Editor, replace the placeholder email below with your exact admin user's email. This grants the admin role for that account only; sign out/in afterwards for a refreshed JWT.
   ```sql
   update auth.users
   set raw_app_meta_data = coalesce(raw_app_meta_data, '{}'::jsonb) || '{"role":"admin"}'::jsonb
   where email = 'YOUR_ADMIN_EMAIL';
   ```
   Visit /admin to sign in and publish projects using image URLs. No service-role key is needed by this app. Never commit real credentials. Rate limit the public contact form before production.
6. Upload the project files and folders to the Vercel-connected repository (harnishkanpariya-art/azura), not an enclosing ZIP/folder, with package.json at the configured root. Keep .env.local, node_modules, .next, and .git out.
7. Set the public Supabase environment variables in Vercel and deploy.

## Routes and scope
Home, portfolio filters, software pages, project details/gallery, about, resume, contact, admin login and basic project publishing. Project images are supplied by their owner using URLs. No demo projects published locally. No original face image, resume PDF, storage uploader, full category CRUD, or original 3D character was provided; those are follow-up improvements. Contact and admin need Supabase configuration and real account testing. No service-role secret is used.

## Claude handoff
Open this extracted folder in Claude Code. Add original local source/assets if available; preserve functioning routes and schema security. Implement image uploads with owner/admin-only storage policies, edit/delete/category management, real resume and preferred character assets. Verify npm run build after changes. Never force-push, expose secrets, or publish unverified project samples.
