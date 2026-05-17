# DEPLOYMENT GUIDE: MAXNUSSI VIDEO COURSES
# Target Platform: Fly.io (App + Postgres) + Cloudflare (R2 Storage)
# Profile: Minimal Cost / Basic Services

## 1. INFRASTRUCTURE SETUP (FLY.IO)

### Prerequisites
- Install flyctl: `curl -L https://fly.io/install.sh | sh`
- Login: `fly auth login`

### Provisioning
Run these from the project root:

1. **Create the App:**
   `fly apps create max-nussi-video-courses`

2. **Create a Development-Grade Postgres (Cheapest):**
   `fly postgres create --name max-nussi-db --initial-cluster-size 1 --vm-size shared-cpu-1x --volume-size 1`
   *Note: This uses the smallest possible VM and disk.*

3. **Attach Database:**
   `fly postgres attach --app max-nussi-video-courses max-nussi-db`
   *This automatically sets the DATABASE_URL secret.*

---

## 2. STORAGE SETUP (CLOUDFLARE R2)

### Create Bucket
1. Log in to Cloudflare Dashboard > R2.
2. Create a bucket named `video-courses`.

### Get Credentials
1. Click "Manage R2 API Tokens".
2. Create API token with "Edit" permissions.
3. Save the **Access Key ID**, **Secret Access Key**, and the **Account ID** found on the R2 overview page.

### Configure CORS (CRITICAL for Video Player)
1. Go to your bucket > Settings > CORS Policy.
2. Add the following JSON (replace with your actual fly.dev URL):
[
  {
    "AllowedOrigins": ["https://max-nussi-video-courses.fly.dev"],
    "AllowedMethods": ["GET", "HEAD"],
    "AllowedHeaders": ["*"],
    "ExposeHeaders": [],
    "MaxAgeSeconds": 3000
  }
]

---

## 3. SECURITY & ENVIRONMENT CONFIGURATION

### Set Secrets on Fly.io
Run this command to store sensitive data (do not put these in .env):

fly secrets set \
  S3_KEY="your_access_key_id" \
  S3_SECRET="your_secret_access_key" \
  S3_BUCKET="video-courses" \
  S3_ENDPOINT="https://<your_account_id>.r2.cloudflarestorage.com" \
  S3_REGION="auto" \
  LUCKY_ENV="production" \
  SECRET_KEY_BASE="$(lucky gen.secret_key)"

### Security Checklist
- [ ] **Database:** Access is restricted to the internal Fly network by default.
- [ ] **R2:** Bucket is private; however, because our app returns direct URLs, ensure you use Cloudflare's "Public Bucket" or "Custom Domain" feature in R2 settings to allow browser access to the files.
- [ ] **SSL:** Fly.io provides automatic SSL. The `fly.toml` is configured to `force_https = true`.

---

## 4. ESTIMATED MONTHLY COSTS (USD)

| Service | Tier | Estimated Cost |
| :--- | :--- | :--- |
| **Fly.io App** | shared-cpu-1x (256MB RAM) | ~$2.00 (Often fits in free allowance*) |
| **Fly Postgres** | shared-cpu-1x (256MB RAM) + 1GB Disk | ~$3.00 |
| **Cloudflare R2** | First 10GB / Month | **$0.00 (Free)** |
| **Cloudflare Egress** | Bandwidth | **$0.00 (Free)** |
| **TOTAL** | | **~$5.00 / month** |

*\*Note: Fly.io has a free hobby allowance that may cover the app VM, but the Postgres volume usually incurs a small cost.*

---

## 5. DEPLOYMENT

### Initial Deploy
`fly deploy`

### Seeding Admin User
After deployment, run the seed task on the live server:
`fly ssh console -C "/app/bin/lucky db.seed.required_data"`

---

## 6. MAINTENANCE

### Monitoring Logs
`fly logs`

### Scaling Up (If needed)
`fly scale count 2` (Adds a second instance for high availability)
