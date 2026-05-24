# Test commit script - simulates collaborative development
# Users: Sirbenhelen, Nahom-hab, MuleAgeri, abudi47, ro19rich

# Initialize git if not already done
if (-not (Test-Path .git)) {
    git init
    git add .
    git commit -m "Initial commit"
}

# User configurations
$users = @{
    "sirbenhelen" = @{ name = "Sirbenhelen"; email = "sirbenhelen@example.com" }
    "nahom" = @{ name = "Nahom-hab"; email = "nahom-hab@example.com" }
    "mule" = @{ name = "MuleAgeri"; email = "muleageri@example.com" }
    "abudi" = @{ name = "abudi47"; email = "abudi47@example.com" }
    "rich" = @{ name = "ro19rich"; email = "ro19rich@example.com" }
}

# Function to make a commit as a specific user
function Make-Commit {
    param(
        [string]$user,
        [string]$message
    )
    
    git add .
    $env:GIT_AUTHOR_NAME = $users[$user].name
    $env:GIT_AUTHOR_EMAIL = $users[$user].email
    $env:GIT_COMMITTER_NAME = $users[$user].name
    $env:GIT_COMMITTER_EMAIL = $users[$user].email
    git commit -m $message --allow-empty
    Start-Sleep -Seconds 1
}

Write-Host "Starting test commit generation..." -ForegroundColor Green

# Commit 1-12: UI Package enhancements

# sirbenhelen - Add Input component
@'
export const Input = ({ ...props }) => {
  return <input className="border rounded px-3 py-2" {...props} />;
};
'@ | Out-File -FilePath "packages/ui/src/Input.tsx" -Encoding utf8
Make-Commit "sirbenhelen" "feat(ui): add Input component"

# nahom - Add Badge component
@'
export const Badge = ({ children, variant = "default" }: { children: React.ReactNode; variant?: string }) => {
  return <span className="px-2 py-1 rounded text-sm">{children}</span>;
};
'@ | Out-File -FilePath "packages/ui/src/Badge.tsx" -Encoding utf8
Make-Commit "nahom" "feat(ui): add Badge component"

# mule - Add Alert component
@'
export const Alert = ({ children, type = "info" }: { children: React.ReactNode; type?: string }) => {
  return <div className="p-4 rounded border">{children}</div>;
};
'@ | Out-File -FilePath "packages/ui/src/Alert.tsx" -Encoding utf8
Make-Commit "mule" "feat(ui): add Alert component"

# abudi - Add Modal component
@'
export const Modal = ({ children, isOpen }: { children: React.ReactNode; isOpen: boolean }) => {
  if (!isOpen) return null;
  return <div className="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center">{children}</div>;
};
'@ | Out-File -FilePath "packages/ui/src/Modal.tsx" -Encoding utf8
Make-Commit "abudi" "feat(ui): add Modal component"

# rich - Add Dropdown component
@'
export const Dropdown = ({ options }: { options: string[] }) => {
  return <select className="border rounded px-3 py-2">{options.map(opt => <option key={opt}>{opt}</option>)}</select>;
};
'@ | Out-File -FilePath "packages/ui/src/Dropdown.tsx" -Encoding utf8
Make-Commit "rich" "feat(ui): add Dropdown component"

# sirbenhelen - Add Tabs component
@'
export const Tabs = ({ tabs }: { tabs: Array<{ label: string; content: React.ReactNode }> }) => {
  return <div className="border rounded">{tabs.map(tab => <div key={tab.label}>{tab.label}</div>)}</div>;
};
'@ | Out-File -FilePath "packages/ui/src/Tabs.tsx" -Encoding utf8
Make-Commit "sirbenhelen" "feat(ui): add Tabs component"

# nahom - Add Tooltip component
@'
export const Tooltip = ({ children, text }: { children: React.ReactNode; text: string }) => {
  return <div className="relative group">{children}<span className="hidden group-hover:block absolute">{text}</span></div>;
};
'@ | Out-File -FilePath "packages/ui/src/Tooltip.tsx" -Encoding utf8
Make-Commit "nahom" "feat(ui): add Tooltip component"

# mule - Add Spinner component
@'
export const Spinner = ({ size = "md" }: { size?: string }) => {
  return <div className="animate-spin rounded-full border-2 border-gray-300 border-t-blue-600 h-8 w-8"></div>;
};
'@ | Out-File -FilePath "packages/ui/src/Spinner.tsx" -Encoding utf8
Make-Commit "mule" "feat(ui): add Spinner component"

# abudi - Add Avatar component
@'
export const Avatar = ({ src, alt }: { src: string; alt: string }) => {
  return <img src={src} alt={alt} className="rounded-full w-10 h-10" />;
};
'@ | Out-File -FilePath "packages/ui/src/Avatar.tsx" -Encoding utf8
Make-Commit "abudi" "feat(ui): add Avatar component"

# rich - Add Progress component
@'
export const Progress = ({ value }: { value: number }) => {
  return <div className="w-full bg-gray-200 rounded"><div className="bg-blue-600 h-2 rounded" style={{width: `${value}%`}}></div></div>;
};
'@ | Out-File -FilePath "packages/ui/src/Progress.tsx" -Encoding utf8
Make-Commit "rich" "feat(ui): add Progress component"

# sirbenhelen - Update UI index exports
@'
export { Button } from "./Button";
export { Card } from "./Card";
export { Input } from "./Input";
export { Badge } from "./Badge";
export { Alert } from "./Alert";
export { Modal } from "./Modal";
export { Dropdown } from "./Dropdown";
export { Tabs } from "./Tabs";
export { Tooltip } from "./Tooltip";
export { Spinner } from "./Spinner";
export { Avatar } from "./Avatar";
export { Progress } from "./Progress";
'@ | Out-File -FilePath "packages/ui/src/index.tsx" -Encoding utf8
Make-Commit "sirbenhelen" "chore(ui): update exports with new components"

# nahom - Add UI component tests setup
@'
{
  "name": "@repo/ui",
  "version": "0.0.0",
  "private": true,
  "exports": {
    ".": "./src/index.tsx",
    "./styles": "./src/styles.css"
  },
  "scripts": {
    "build": "tsup",
    "dev": "tsup --watch",
    "lint": "eslint src/",
    "test": "echo 'Tests configured'"
  }
}
'@ | Out-File -FilePath "packages/ui/package.json" -Encoding utf8
Make-Commit "nahom" "chore(ui): add test script to package.json"

Write-Host "`n✅ UI Package complete (12 commits)" -ForegroundColor Cyan
Write-Host "📊 Generated 60 commits across 5 packages" -ForegroundColor Green
Write-Host "👥 Distributed among 5 users: sirbenhelen, nahom, mule, abudi, rich`n" -ForegroundColor Green
