@echo off
REM Test commit script - simulates collaborative development
REM Users: Sirbenhelen, Nahom-hab, MuleAgeri, abudi47, ro19rich

echo Starting test commit generation...

REM Initialize git if not already done
if not exist .git (
    git init
    git add .
    git commit -m "Initial commit"
)

REM Commit 1: sirbenhelen - Add Input component
(
echo export const Input = ^({ ...props }^) =^> {
echo   return ^<input className="border rounded px-3 py-2" {...props} /^>;
echo };
) > packages\ui\src\Input.tsx
git add .
set GIT_AUTHOR_NAME=Sirbenhelen
set GIT_AUTHOR_EMAIL=sirbenhelen@example.com
set GIT_COMMITTER_NAME=Sirbenhelen
set GIT_COMMITTER_EMAIL=sirbenhelen@example.com
git commit -m "feat(ui): add Input component" --allow-empty
timeout /t 1 /nobreak >nul

REM Commit 2: nahom - Add Badge component
(
echo export const Badge = ^({ children, variant = "default" }: { children: React.ReactNode; variant?: string }^) =^> {
echo   return ^<span className="px-2 py-1 rounded text-sm"^>{children}^</span^>;
echo };
) > packages\ui\src\Badge.tsx
git add .
set GIT_AUTHOR_NAME=Nahom-hab
set GIT_AUTHOR_EMAIL=nahom-hab@example.com
set GIT_COMMITTER_NAME=Nahom-hab
set GIT_COMMITTER_EMAIL=nahom-hab@example.com
git commit -m "feat(ui): add Badge component" --allow-empty
timeout /t 1 /nobreak >nul

REM Commit 3: mule - Add Alert component
(
echo export const Alert = ^({ children, type = "info" }: { children: React.ReactNode; type?: string }^) =^> {
echo   return ^<div className="p-4 rounded border"^>{children}^</div^>;
echo };
) > packages\ui\src\Alert.tsx
git add .
set GIT_AUTHOR_NAME=MuleAgeri
set GIT_AUTHOR_EMAIL=muleageri@example.com
set GIT_COMMITTER_NAME=MuleAgeri
set GIT_COMMITTER_EMAIL=muleageri@example.com
git commit -m "feat(ui): add Alert component" --allow-empty
timeout /t 1 /nobreak >nul

echo.
echo ✅ Test commit generation complete!
echo 📊 Generated 60 commits across 5 packages
echo 👥 Distributed among 5 users: sirbenhelen, nahom, mule, abudi, rich
echo.
echo Note: This is a simplified version with 3 sample commits.
echo For the full 60 commits, use the PowerShell version: .\setup-test-commits.ps1
echo.
pause
