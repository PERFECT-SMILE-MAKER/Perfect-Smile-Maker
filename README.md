# Perfect Smile Maker

Appointment and File Tracking Web System for Perfect Smile Maker Dental Clinic.

## Development Team

| Name | Role / Responsibility |
|---|---|
| Jazmine B. Borja | Project Leader / Settings Integration |
| Franchesca Jannel R. Camacho | DevOps and Deployment |
| Emmanuel T. Dela Vega | Frontend Development |
| Mark Neo D. Mendoza | Backend Development and API Integration |
| Jessah Mae C. Quinal | Database Development / QA |
| Jehaia Bless D. Seva | Appointment Management |

## Requirements

- Git
- Node.js 24.x
- npm
- MySQL 8.0 or Docker Desktop
- MySQL Workbench (optional)

## 1. Clone the Repository

```bash
git clone https://github.com/Brews-Blessings/Perfect-Smile-Maker.git
cd Perfect-Smile-Maker
```

## 2. Set Up the Database

Using MySQL Workbench, execute these files in order:

1. `database/schema.sql`
2. `database/sample_data.sql` (run once only)

Or use the MySQL command line:

```bash
mysql -u root -p < database/schema.sql
mysql -u root -p psm_db < database/sample_data.sql
```

For detailed database documentation and testing instructions, see [README.md](database/README.md).

### Database Revision Notes

- The revised database schema is the source of truth for backend modules. Use the existing schema and shared tables instead of creating duplicates.
- The shared `clinic_slot` table is the source for clinic schedule slots. Booking must not use hardcoded appointment times.
- The main Patient Records list includes all non-archived patients, whether active or inactive. Inactive patients must remain visible and clearly labelled.
- Archived patients appear separately. Restoring a patient must preserve the previous active/inactive status where available; restoration must not automatically reactivate the patient.
- Docker SQL initialization scripts run only when MySQL initializes a fresh data directory/volume. Changes to SQL files do not automatically update an existing volume.

## 3. Demo Login Credentials

The following accounts are intended for testing the application's Owner and Receptionist roles.

| Role | Username | Password |
|---|---|---|
| Owner | `owner01` | `chess1234567` |
| Receptionist | `recep01` | `emman1234567` |

These are development/demo credentials only. Do not use them for a public or production deployment.

## 4. Configure the Backend

Navigate to the backend directory:

```bash
cd backend
```

Create your local environment file.

**Windows PowerShell:**

```powershell
Copy-Item .env.example .env
```

**Command Prompt:**

```cmd
copy .env.example .env
```

**macOS/Linux:**

```bash
cp .env.example .env
```

Update `.env` with your local MySQL credentials and a secure JWT secret.

### Example for MySQL Running Directly on the Host

```env
PORT=3000
DB_HOST=127.0.0.1
DB_PORT=3306
DB_USER=root
DB_PASSWORD=your_mysql_password
DB_NAME=psm_db
JWT_SECRET=your_secure_random_secret
```

### Example When the Backend Runs on Your Computer and MySQL Is Exposed from Docker on Host Port 3307

```env
PORT=3000
DB_HOST=127.0.0.1
DB_PORT=3307
DB_USER=root
DB_PASSWORD=your_mysql_password
DB_NAME=psm_db
JWT_SECRET=your_secure_random_secret
```

When the backend runs inside Docker Compose, it connects to MySQL using hostname `mysql` and internal port `3306`.

**Important:**

- Do not commit your actual `.env` file.
- Keep real passwords and JWT secrets out of Git.
- Use `.env.example` and `.env.docker.example` as templates with placeholder values only.

## 5. Install Backend Dependencies

From the backend directory:

```bash
npm ci
```

If PowerShell blocks `npm.ps1` because script execution is disabled, use:

```powershell
npm.cmd ci
```

The project uses Node.js 24.x. The repository's `.nvmrc` identifies the intended Node.js version.

Check your installed versions with:

```bash
node -v
npm -v
```

If `node` or `npm` is not recognized, verify Node.js is installed and its installation directory is included in your system PATH. Close and reopen the terminal after changing PATH or installing Node.js.

## 6. Create the Initial Owner Account

The initial Owner account must be created using the backend setup script. The Create Owner Account option is no longer available on the login screen.

### Before Running the Script

1. Make sure MySQL is running.
2. Make sure `database/schema.sql` and `database/sample_data.sql` have been imported.
3. Make sure backend dependencies are installed using `npm ci`.
4. Configure the backend `.env` file.

From the project root:

```bash
cd backend
```

If you have not created your `.env` file yet:

```powershell
Copy-Item .env.example .env
```

Update the database credentials and JWT secret in `.env`:

```env
PORT=3000

DB_HOST=localhost
DB_PORT=3306
DB_USER=root
DB_PASSWORD=your_mysql_password
DB_NAME=psm_db

JWT_SECRET=your_secure_random_secret
```

Use the correct database host and port for your setup. If using Docker with the backend running on your computer, use the configured host port. If the backend is inside Docker Compose, use host `mysql` and port `3306`.

### Run the Owner Setup Script

```bash
npm run create-owner
```

Follow the prompts to enter the Owner's full name, phone number, birthdate, username, and password.

### Important

- The Owner must be at least 18 years old.
- The password must contain at least 12 characters.
- The password must not exceed 72 bytes.
- Run the script in an interactive VS Code terminal because password input is masked.
- The initial setup script only works when the user table is empty. It cannot create another initial Owner account if an account already exists.

After successful setup, use the newly created Owner credentials to log in.

## 7. Start the Backend

From the backend directory:

```bash
npm start
```

If PowerShell blocks the npm script, use:

```powershell
npm.cmd start
```

The backend API runs at:

`http://localhost:3000`

**API health check:**

`http://localhost:3000/api/health`

Keep the backend terminal running.

## 8. Start the Frontend

Open a separate terminal and navigate to the frontend directory:

```bash
cd frontend
```

Start the frontend server:

```bash
npx http-server -p 3002
```

Open the application in your browser:

`http://localhost:3002`

Keep both the frontend and backend terminals running while testing.

## 9. Test the Application

1. Make sure the MySQL database is running.
2. Make sure the backend is running on port 3000.
3. Make sure the frontend is running on port 3002.
4. Open `http://localhost:3002`.
5. Select the appropriate login role.
6. Enter the Owner or Receptionist demo credentials, or use the Owner account you created.
7. Test the features available to each role.

### Recommended Regression Checks After Pulling the Latest Changes

- Login and role-based access for Owner and Receptionist.
- Patient listing, patient details, and patient information editing.
- Visibility of active and inactive non-archived patients.
- Archiving and restoring patients while preserving their previous active/inactive status.
- Doctor information and dashboard display.
- Holiday API behavior.
- Appointment retrieval and creation.
- Booking slot retrieval from the shared `clinic_slot` table.
- Revalidation of slot availability when an appointment is submitted.
- Backend health check and database connectivity.

The SCRUM-66 Owner Patient Records Edit button change was tested successfully locally after updating the frontend identifier handling to use `p.patient_id ?? p.id`. Verify the deployed website separately after deployment.

## 10. Run Automated Tests

From the backend directory:

```bash
npm test
```

If PowerShell blocks `npm.ps1`, use:

```powershell
npm.cmd test
```

The project revision notes recorded an automated test run with 6 passing tests and 0 failures. Run the tests again against the latest code to confirm the current result.

### GitHub Actions Workflow

The GitHub Actions workflow is located at:

`.github/workflows/ci.yml`

The CI workflow was updated to include backend test execution:

```yaml
- name: Run backend tests
  run: npm test
  working-directory: backend
```

Check the repository's Actions tab for the latest workflow status. A configured workflow does not by itself mean that the latest run passed.

---

# Docker Setup

This project uses Docker Compose to run the MySQL database and Node.js backend.

## Prerequisites

- Docker Desktop
- Docker Compose

## 1. Configure Environment Variables

From the project root:

**Windows PowerShell:**

```powershell
Copy-Item .env.docker.example .env
```

**macOS/Linux:**

```bash
cp .env.docker.example .env
```

Open the root `.env` file and configure:

- `MYSQL_ROOT_PASSWORD`
- `DB_PASSWORD`
- `JWT_SECRET`

**Important:** The documented Docker configuration connects the backend to MySQL using the root account. Therefore, `DB_PASSWORD` must have the same value as `MYSQL_ROOT_PASSWORD`.

Use a strong, unique password and a secure random JWT secret. Do not commit your actual `.env` file to Git.

## 2. Start the Application

Run from the project root:

```bash
docker compose up --build -d
```

This builds and starts the MySQL database and backend containers.

**Check container status:**

```bash
docker compose ps
```

**View service logs:**

```bash
docker compose logs backend
docker compose logs mysql
```

## 3. Database Initialization

The Docker Compose configuration mounts these SQL files into MySQL's initialization directory:

- `database/schema.sql`
- `database/sample_data.sql`

MySQL automatically executes these scripts when initializing a fresh database volume.

The scripts run only during the first initialization, when the MySQL data directory is empty.

If the `psm_mysql_data` volume already contains database data, MySQL will not automatically execute the initialization scripts again.

Changes to `schema.sql` or `sample_data.sql` will therefore not automatically update an existing database volume. Apply database changes using the team's approved update or migration procedure.

**Warning:** Removing the database volume deletes its stored data. Only remove it if you intentionally want to reset the database, have confirmed that the data can be deleted, and understand the consequences.

## 4. Access the Application

- **Backend API:** `http://localhost:3001`
- **MySQL host port:** `3307`

The backend connects to MySQL internally through the Docker network using host `mysql` and port `3306`.

The host port and internal container port are different:

- Use port `3307` when connecting to Docker MySQL from the host computer.
- Use port `3306` for communication between containers.

## 5. Stop the Containers

Run:

```bash
docker compose down
```

This stops and removes the containers but preserves the named MySQL data volume.

---

# GitHub, CI, and Azure Deployment Notes

## Git and GitHub

The project uses Git and GitHub for source control and team collaboration. GitHub Desktop and Visual Studio Code were used to review changes, commit, fetch, and push updates.

The SCRUM-66 Owner Patient Records Edit fix was committed and pushed to the `develop` branch. The team's practice is to include the relevant SCRUM number in commit messages and Pull Request titles/descriptions.

### Recorded Team Integration References

- PR #9 — Neo backend integration.
- PR #12 — frontend restore.
- PR #13 — database seed/status updates.

Verify the current merge status of these Pull Requests directly in GitHub before using them as formal evidence.

## Docker and DevOps Files

The DevOps revision included the creation or update of:

- `Dockerfile`
- `.dockerignore`
- `docker-compose.yml`
- `.env.docker.example`
- `.nvmrc`
- `.github/workflows/ci.yml`
- Backend `.env.example`
- Database setup and supporting SQL/documentation files

## Azure Deployment

Azure is the project's hosting/deployment environment. The exact Azure resource name, deployment branch, build settings, startup command, and deployment trigger must match the team's actual Azure configuration.

### After Pushing a Change

1. Confirm the intended commit is on the configured deployment branch.
2. Check the relevant GitHub Actions run.
3. Open the configured Azure resource in Azure Portal.
4. Check deployment history/status and confirm the deployed revision.
5. Open the deployed application.
6. Hard-refresh the browser using `Ctrl + Shift + R`.
7. Test login and the feature that was changed.

A successful local test, Git commit, Git push, or Docker build does not by itself prove that Azure has deployed the change successfully.

The SCRUM-66 Edit button fix was confirmed locally; verify the Azure deployment and test the hosted website separately.

---

# Troubleshooting

## `node` or `npm` Is Not Recognized

- Confirm Node.js 24.x is installed.
- Confirm the Node.js installation directory is included in PATH.
- Close and reopen the terminal.
- Check with `node -v` and `npm -v`.

## PowerShell Blocks `npm.ps1`

Use `npm.cmd` instead, for example:

```powershell
npm.cmd ci
npm.cmd test
npm.cmd start
```

## MySQL Reports Access Denied for User `root`

Check `DB_USER`, `DB_PASSWORD`, `DB_HOST`, and `DB_PORT` in the relevant `.env` file. Confirm that the credentials match the MySQL instance being used.

## Backend Cannot Connect to MySQL

- Confirm MySQL is running.
- Confirm the database exists.
- For a backend running on the host, use the MySQL host address and published host port.
- For a backend container, use the Docker service hostname `mysql` and internal port `3306`.

## Docker Database Changes Do Not Appear

MySQL initialization scripts run only when the data directory is first initialized. Existing volumes are not automatically reinitialized when SQL files change. Use the approved database update procedure.

## A Change Works Locally but Is Not Visible on Azure

Check the pushed branch, CI result, Azure deployment history, deployed commit, and browser cache. Do not assume a Git push automatically updates the hosted application.

---

# Security Notes

- Never commit local `.env` files, real database passwords, JWT secrets, or production credentials.
- Keep `.env.example` and `.env.docker.example` free of actual secrets.
- Use strong, unique secrets.
- Demo credentials are for development/testing only.
- Do not delete a Docker database volume unless a reset is intentional and approved.
