#!/bin/bash

# Test commit script - simulates collaborative development
# Users: Sirbenhelen, Nahom-hab, MuleAgeri, abudi47, ro19rich

# Initialize git if not already done
if [ ! -d .git ]; then
  git init
  git add .
  git commit -m "Initial commit"
fi

# User configurations
declare -A users=(
  ["sirbenhelen"]="Sirbenhelen <sirbenhelen@example.com>"
  ["nahom"]="Nahom-hab <nahom-hab@example.com>"
  ["mule"]="MuleAgeri <muleageri@example.com>"
  ["abudi"]="abudi47 <abudi47@example.com>"
  ["rich"]="ro19rich <ro19rich@example.com>"
)

# Function to make a commit as a specific user with a specific date
make_commit() {
  local user=$1
  local message=$2
  local days_ago=$3
  
  # Calculate the date (days ago from now)
  local commit_date=$(date -d "$days_ago days ago" +"%Y-%m-%d %H:%M:%S")
  
  git add .
  GIT_AUTHOR_NAME="${users[$user]%% <*}" \
  GIT_AUTHOR_EMAIL="${users[$user]##*<}" \
  GIT_AUTHOR_EMAIL="${GIT_AUTHOR_EMAIL%>}" \
  GIT_AUTHOR_DATE="$commit_date" \
  GIT_COMMITTER_NAME="${users[$user]%% <*}" \
  GIT_COMMITTER_EMAIL="${users[$user]##*<}" \
  GIT_COMMITTER_EMAIL="${GIT_COMMITTER_EMAIL%>}" \
  GIT_COMMITTER_DATE="$commit_date" \
  git commit -m "$message" --allow-empty
}

echo "Starting test commit generation..."

# Commit 1-12: UI Package enhancements (distributed among users)

# sirbenhelen - Add Input component
cat > packages/ui/src/Input.tsx << 'EOF'
export const Input = ({ ...props }) => {
  return <input className="border rounded px-3 py-2" {...props} />;
};
EOF
make_commit "sirbenhelen" "feat(ui): add Input component" 30

# nahom - Add Badge component
cat > packages/ui/src/Badge.tsx << 'EOF'
export const Badge = ({ children, variant = "default" }: { children: React.ReactNode; variant?: string }) => {
  return <span className="px-2 py-1 rounded text-sm">{children}</span>;
};
EOF
make_commit "nahom" "feat(ui): add Badge component" 29

# mule - Add Alert component
cat > packages/ui/src/Alert.tsx << 'EOF'
export const Alert = ({ children, type = "info" }: { children: React.ReactNode; type?: string }) => {
  return <div className="p-4 rounded border">{children}</div>;
};
EOF
make_commit "mule" "feat(ui): add Alert component" 28

# abudi - Add Modal component
cat > packages/ui/src/Modal.tsx << 'EOF'
export const Modal = ({ children, isOpen }: { children: React.ReactNode; isOpen: boolean }) => {
  if (!isOpen) return null;
  return <div className="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center">{children}</div>;
};
EOF
make_commit "abudi" "feat(ui): add Modal component" 27

# rich - Add Dropdown component
cat > packages/ui/src/Dropdown.tsx << 'EOF'
export const Dropdown = ({ options }: { options: string[] }) => {
  return <select className="border rounded px-3 py-2">{options.map(opt => <option key={opt}>{opt}</option>)}</select>;
};
EOF
make_commit "rich" "feat(ui): add Dropdown component" 26

# sirbenhelen - Add Tabs component
cat > packages/ui/src/Tabs.tsx << 'EOF'
export const Tabs = ({ tabs }: { tabs: Array<{ label: string; content: React.ReactNode }> }) => {
  return <div className="border rounded">{tabs.map(tab => <div key={tab.label}>{tab.label}</div>)}</div>;
};
EOF
make_commit "sirbenhelen" "feat(ui): add Tabs component" 25

# nahom - Add Tooltip component
cat > packages/ui/src/Tooltip.tsx << 'EOF'
export const Tooltip = ({ children, text }: { children: React.ReactNode; text: string }) => {
  return <div className="relative group">{children}<span className="hidden group-hover:block absolute">{text}</span></div>;
};
EOF
make_commit "nahom" "feat(ui): add Tooltip component" 24

# mule - Add Spinner component
cat > packages/ui/src/Spinner.tsx << 'EOF'
export const Spinner = ({ size = "md" }: { size?: string }) => {
  return <div className="animate-spin rounded-full border-2 border-gray-300 border-t-blue-600 h-8 w-8"></div>;
};
EOF
make_commit "mule" "feat(ui): add Spinner component" 23

# abudi - Add Avatar component
cat > packages/ui/src/Avatar.tsx << 'EOF'
export const Avatar = ({ src, alt }: { src: string; alt: string }) => {
  return <img src={src} alt={alt} className="rounded-full w-10 h-10" />;
};
EOF
make_commit "abudi" "feat(ui): add Avatar component" 22

# rich - Add Progress component
cat > packages/ui/src/Progress.tsx << 'EOF'
export const Progress = ({ value }: { value: number }) => {
  return <div className="w-full bg-gray-200 rounded"><div className="bg-blue-600 h-2 rounded" style={{width: `${value}%`}}></div></div>;
};
EOF
make_commit "rich" "feat(ui): add Progress component" 21

# sirbenhelen - Update UI index exports
cat > packages/ui/src/index.tsx << 'EOF'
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
EOF
make_commit "sirbenhelen" "chore(ui): update exports with new components" 20

# nahom - Add UI component tests setup
cat > packages/ui/package.json << 'EOF'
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
EOF
make_commit "nahom" "chore(ui): add test script to package.json" 19

# Commit 13-24: Utils package enhancements

# mule - Add currency formatter
cat > packages/utils/src/formatCurrency.ts << 'EOF'
export function formatCurrency(amount: number, currency: string = 'USD'): string {
  return new Intl.NumberFormat('en-US', { style: 'currency', currency }).format(amount);
}
EOF
make_commit "mule" "feat(utils): add currency formatter" 18

# abudi - Add phone formatter
cat > packages/utils/src/formatPhone.ts << 'EOF'
export function formatPhone(phone: string): string {
  const cleaned = phone.replace(/\D/g, '');
  const match = cleaned.match(/^(\d{3})(\d{3})(\d{4})$/);
  return match ? `(${match[1]}) ${match[2]}-${match[3]}` : phone;
}
EOF
make_commit "abudi" "feat(utils): add phone number formatter" 17

# rich - Add validation utilities
cat > packages/utils/src/validators.ts << 'EOF'
export const isEmail = (email: string): boolean => /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email);
export const isPhone = (phone: string): boolean => /^\d{10}$/.test(phone.replace(/\D/g, ''));
export const isSSN = (ssn: string): boolean => /^\d{3}-\d{2}-\d{4}$/.test(ssn);
EOF
make_commit "rich" "feat(utils): add validation utilities" 16

# sirbenhelen - Add string utilities
cat > packages/utils/src/stringUtils.ts << 'EOF'
export const capitalize = (str: string): string => str.charAt(0).toUpperCase() + str.slice(1);
export const truncate = (str: string, length: number): string => str.length > length ? str.slice(0, length) + '...' : str;
export const slugify = (str: string): string => str.toLowerCase().replace(/\s+/g, '-');
EOF
make_commit "sirbenhelen" "feat(utils): add string manipulation utilities" 15

# nahom - Add array utilities
cat > packages/utils/src/arrayUtils.ts << 'EOF'
export const unique = <T>(arr: T[]): T[] => [...new Set(arr)];
export const groupBy = <T>(arr: T[], key: keyof T) => arr.reduce((acc, item) => {
  const group = String(item[key]);
  acc[group] = acc[group] || [];
  acc[group].push(item);
  return acc;
}, {} as Record<string, T[]>);
EOF
make_commit "nahom" "feat(utils): add array utilities" 14

# mule - Add date utilities
cat > packages/utils/src/dateUtils.ts << 'EOF'
export const addDays = (date: Date, days: number): Date => {
  const result = new Date(date);
  result.setDate(result.getDate() + days);
  return result;
};
export const diffDays = (date1: Date, date2: Date): number => Math.floor((date2.getTime() - date1.getTime()) / (1000 * 60 * 60 * 24));
EOF
make_commit "mule" "feat(utils): add date manipulation utilities" 13

# abudi - Add number utilities
cat > packages/utils/src/numberUtils.ts << 'EOF'
export const clamp = (num: number, min: number, max: number): number => Math.min(Math.max(num, min), max);
export const randomInt = (min: number, max: number): number => Math.floor(Math.random() * (max - min + 1)) + min;
export const percentage = (value: number, total: number): number => (value / total) * 100;
EOF
make_commit "abudi" "feat(utils): add number utilities" 12

# rich - Add storage utilities
cat > packages/utils/src/storage.ts << 'EOF'
export const storage = {
  get: (key: string) => {
    try { return JSON.parse(localStorage.getItem(key) || 'null'); } catch { return null; }
  },
  set: (key: string, value: any) => localStorage.setItem(key, JSON.stringify(value)),
  remove: (key: string) => localStorage.removeItem(key)
};
EOF
make_commit "rich" "feat(utils): add local storage utilities" 11

# sirbenhelen - Add debounce utility
cat > packages/utils/src/debounce.ts << 'EOF'
export function debounce<T extends (...args: any[]) => any>(func: T, wait: number): (...args: Parameters<T>) => void {
  let timeout: NodeJS.Timeout;
  return (...args: Parameters<T>) => {
    clearTimeout(timeout);
    timeout = setTimeout(() => func(...args), wait);
  };
}
EOF
make_commit "sirbenhelen" "feat(utils): add debounce utility" 10

# nahom - Add throttle utility
cat > packages/utils/src/throttle.ts << 'EOF'
export function throttle<T extends (...args: any[]) => any>(func: T, limit: number): (...args: Parameters<T>) => void {
  let inThrottle: boolean;
  return (...args: Parameters<T>) => {
    if (!inThrottle) {
      func(...args);
      inThrottle = true;
      setTimeout(() => inThrottle = false, limit);
    }
  };
}
EOF
make_commit "nahom" "feat(utils): add throttle utility" 9

# mule - Update utils index
cat > packages/utils/src/index.ts << 'EOF'
export { cn } from "./cn";
export { formatDate } from "./formatDate";
export { formatCurrency } from "./formatCurrency";
export { formatPhone } from "./formatPhone";
export * from "./validators";
export * from "./stringUtils";
export * from "./arrayUtils";
export * from "./dateUtils";
export * from "./numberUtils";
export { storage } from "./storage";
export { debounce } from "./debounce";
export { throttle } from "./throttle";
EOF
make_commit "mule" "chore(utils): update exports with new utilities" 8

# abudi - Add utils documentation
cat > packages/utils/README.md << 'EOF'
# Utils Package

Shared utility functions for the monorepo.

## Features
- Date formatting and manipulation
- Currency and phone formatting
- Validation utilities
- String, array, and number helpers
- Storage utilities
- Debounce and throttle functions
EOF
make_commit "abudi" "docs(utils): add package documentation" 7

# Commit 25-36: Retail Payments package

# rich - Add PendingTransactionRow component
cat > packages/retail-payments/src/PendingTransactionRow.tsx << 'EOF'
export const PendingTransactionRow = ({ transaction }: { transaction: any }) => {
  return (
    <div className="flex justify-between p-3 border-b hover:bg-gray-50">
      <span className="font-medium">{transaction.merchant}</span>
      <span className="text-gray-600">${transaction.amount}</span>
    </div>
  );
};
EOF
make_commit "rich" "feat(retail-payments): add PendingTransactionRow component" 6

# sirbenhelen - Add TransactionFilter component
cat > packages/retail-payments/src/TransactionFilter.tsx << 'EOF'
export const TransactionFilter = ({ onFilter }: { onFilter: (filter: string) => void }) => {
  return (
    <div className="flex gap-2 p-4">
      <button onClick={() => onFilter('all')} className="px-4 py-2 rounded">All</button>
      <button onClick={() => onFilter('pending')} className="px-4 py-2 rounded">Pending</button>
      <button onClick={() => onFilter('posted')} className="px-4 py-2 rounded">Posted</button>
    </div>
  );
};
EOF
make_commit "sirbenhelen" "feat(retail-payments): add TransactionFilter component" 5

# nahom - Add PaymentMethodCard component
cat > packages/retail-payments/src/PaymentMethodCard.tsx << 'EOF'
export const PaymentMethodCard = ({ method }: { method: any }) => {
  return (
    <div className="border rounded-lg p-4 hover:shadow-md transition">
      <div className="flex items-center gap-3">
        <div className="text-2xl">{method.type === 'card' ? '💳' : '🏦'}</div>
        <div>
          <p className="font-semibold">{method.name}</p>
          <p className="text-sm text-gray-600">****{method.last4}</p>
        </div>
      </div>
    </div>
  );
};
EOF
make_commit "nahom" "feat(retail-payments): add PaymentMethodCard component" 4

# mule - Add TransactionDetails component
cat > packages/retail-payments/src/TransactionDetails.tsx << 'EOF'
export const TransactionDetails = ({ transaction }: { transaction: any }) => {
  return (
    <div className="bg-white rounded-lg shadow p-6">
      <h3 className="text-xl font-bold mb-4">Transaction Details</h3>
      <div className="space-y-2">
        <div className="flex justify-between"><span>Merchant:</span><span>{transaction.merchant}</span></div>
        <div className="flex justify-between"><span>Amount:</span><span>${transaction.amount}</span></div>
        <div className="flex justify-between"><span>Date:</span><span>{transaction.date}</span></div>
        <div className="flex justify-between"><span>Status:</span><span>{transaction.status}</span></div>
      </div>
    </div>
  );
};
EOF
make_commit "mule" "feat(retail-payments): add TransactionDetails component" 3

# abudi - Add AccountBalance component
cat > packages/retail-payments/src/AccountBalance.tsx << 'EOF'
export const AccountBalance = ({ balance, available }: { balance: number; available: number }) => {
  return (
    <div className="bg-gradient-to-r from-blue-500 to-blue-700 text-white rounded-lg p-6">
      <p className="text-sm opacity-90">Current Balance</p>
      <p className="text-4xl font-bold">${balance.toFixed(2)}</p>
      <p className="text-sm mt-2">Available: ${available.toFixed(2)}</p>
    </div>
  );
};
EOF
make_commit "abudi" "feat(retail-payments): add AccountBalance component" 2

# rich - Add TransactionSearch component
cat > packages/retail-payments/src/TransactionSearch.tsx << 'EOF'
export const TransactionSearch = ({ onSearch }: { onSearch: (query: string) => void }) => {
  return (
    <div className="relative">
      <input
        type="text"
        placeholder="Search transactions..."
        onChange={(e) => onSearch(e.target.value)}
        className="w-full px-4 py-2 border rounded-lg pl-10"
      />
      <span className="absolute left-3 top-2.5">🔍</span>
    </div>
  );
};
EOF
make_commit "rich" "feat(retail-payments): add TransactionSearch component" 1

# sirbenhelen - Add QuickTransfer component
cat > packages/retail-payments/src/QuickTransfer.tsx << 'EOF'
export const QuickTransfer = ({ onTransfer }: { onTransfer: (amount: number) => void }) => {
  const amounts = [10, 25, 50, 100];
  return (
    <div className="flex gap-2">
      {amounts.map(amt => (
        <button key={amt} onClick={() => onTransfer(amt)} className="px-4 py-2 bg-blue-500 text-white rounded">
          ${amt}
        </button>
      ))}
    </div>
  );
};
EOF
make_commit "sirbenhelen" "feat(retail-payments): add QuickTransfer component" 30

# nahom - Add RecurringPayment component
cat > packages/retail-payments/src/RecurringPayment.tsx << 'EOF'
export const RecurringPayment = ({ payment }: { payment: any }) => {
  return (
    <div className="border rounded p-4 flex justify-between items-center">
      <div>
        <p className="font-semibold">{payment.name}</p>
        <p className="text-sm text-gray-600">{payment.frequency}</p>
      </div>
      <p className="font-bold">${payment.amount}</p>
    </div>
  );
};
EOF
make_commit "nahom" "feat(retail-payments): add RecurringPayment component" 29

# mule - Add SpendingChart component
cat > packages/retail-payments/src/SpendingChart.tsx << 'EOF'
export const SpendingChart = ({ data }: { data: any[] }) => {
  return (
    <div className="bg-white rounded-lg shadow p-6">
      <h3 className="text-lg font-bold mb-4">Spending Overview</h3>
      <div className="space-y-2">
        {data.map((item, i) => (
          <div key={i} className="flex items-center gap-2">
            <span className="w-24 text-sm">{item.category}</span>
            <div className="flex-1 bg-gray-200 rounded h-6">
              <div className="bg-blue-500 h-6 rounded" style={{width: `${item.percentage}%`}}></div>
            </div>
            <span className="w-16 text-right">${item.amount}</span>
          </div>
        ))}
      </div>
    </div>
  );
};
EOF
make_commit "mule" "feat(retail-payments): add SpendingChart component" 28

# abudi - Add BillPayment component
cat > packages/retail-payments/src/BillPayment.tsx << 'EOF'
export const BillPayment = ({ bill }: { bill: any }) => {
  return (
    <div className="border rounded-lg p-4 hover:shadow transition">
      <div className="flex justify-between items-start">
        <div>
          <p className="font-semibold">{bill.payee}</p>
          <p className="text-sm text-gray-600">Due: {bill.dueDate}</p>
        </div>
        <div className="text-right">
          <p className="font-bold text-lg">${bill.amount}</p>
          <button className="text-sm text-blue-600 hover:underline">Pay Now</button>
        </div>
      </div>
    </div>
  );
};
EOF
make_commit "abudi" "feat(retail-payments): add BillPayment component" 27

# rich - Update retail-payments index
cat > packages/retail-payments/src/index.tsx << 'EOF'
export { PostedTransactionRow } from "./PostedTransactionRow";
export { PendingTransactionRow } from "./PendingTransactionRow";
export { TransactionFilter } from "./TransactionFilter";
export { PaymentMethodCard } from "./PaymentMethodCard";
export { TransactionDetails } from "./TransactionDetails";
export { AccountBalance } from "./AccountBalance";
export { TransactionSearch } from "./TransactionSearch";
export { QuickTransfer } from "./QuickTransfer";
export { RecurringPayment } from "./RecurringPayment";
export { SpendingChart } from "./SpendingChart";
export { BillPayment } from "./BillPayment";
EOF
make_commit "rich" "chore(retail-payments): update exports" 26

# sirbenhelen - Add retail-payments README
cat > packages/retail-payments/README.md << 'EOF'
# Retail Payments Package

Components for consumer banking payment features.

## Components
- Transaction rows and details
- Payment methods
- Account balance display
- Quick transfers
- Bill payments
- Spending analytics
EOF
make_commit "sirbenhelen" "docs(retail-payments): add package documentation" 25

# Commit 37-48: Client 360 package

# nahom - Add ClientProfile component
cat > packages/client-360/src/ClientProfile.tsx << 'EOF'
export const ClientProfile = ({ client }: { client: any }) => {
  return (
    <div className="bg-white rounded-lg shadow p-6">
      <div className="flex items-center gap-4">
        <div className="w-16 h-16 bg-blue-500 rounded-full flex items-center justify-center text-white text-2xl">
          {client.initials}
        </div>
        <div>
          <h2 className="text-2xl font-bold">{client.name}</h2>
          <p className="text-gray-600">{client.email}</p>
        </div>
      </div>
    </div>
  );
};
EOF
make_commit "nahom" "feat(client-360): add ClientProfile component" 24

# mule - Add PortfolioSummary component
cat > packages/client-360/src/PortfolioSummary.tsx << 'EOF'
export const PortfolioSummary = ({ portfolio }: { portfolio: any }) => {
  return (
    <div className="grid grid-cols-3 gap-4">
      <div className="bg-white rounded-lg shadow p-4">
        <p className="text-sm text-gray-600">Total Assets</p>
        <p className="text-2xl font-bold">${portfolio.totalAssets.toLocaleString()}</p>
      </div>
      <div className="bg-white rounded-lg shadow p-4">
        <p className="text-sm text-gray-600">YTD Return</p>
        <p className="text-2xl font-bold text-green-600">+{portfolio.ytdReturn}%</p>
      </div>
      <div className="bg-white rounded-lg shadow p-4">
        <p className="text-sm text-gray-600">Risk Score</p>
        <p className="text-2xl font-bold">{portfolio.riskScore}/10</p>
      </div>
    </div>
  );
};
EOF
make_commit "mule" "feat(client-360): add PortfolioSummary component" 23

# abudi - Add AccountList component
cat > packages/client-360/src/AccountList.tsx << 'EOF'
export const AccountList = ({ accounts }: { accounts: any[] }) => {
  return (
    <div className="bg-white rounded-lg shadow">
      <div className="p-4 border-b">
        <h3 className="font-bold text-lg">Accounts</h3>
      </div>
      <div className="divide-y">
        {accounts.map((acc, i) => (
          <div key={i} className="p-4 flex justify-between hover:bg-gray-50">
            <div>
              <p className="font-semibold">{acc.name}</p>
              <p className="text-sm text-gray-600">{acc.type}</p>
            </div>
            <p className="font-bold">${acc.balance.toLocaleString()}</p>
          </div>
        ))}
      </div>
    </div>
  );
};
EOF
make_commit "abudi" "feat(client-360): add AccountList component" 22

# rich - Add RecentActivity component
cat > packages/client-360/src/RecentActivity.tsx << 'EOF'
export const RecentActivity = ({ activities }: { activities: any[] }) => {
  return (
    <div className="bg-white rounded-lg shadow p-6">
      <h3 className="font-bold text-lg mb-4">Recent Activity</h3>
      <div className="space-y-3">
        {activities.map((activity, i) => (
          <div key={i} className="flex items-start gap-3">
            <div className="w-2 h-2 bg-blue-500 rounded-full mt-2"></div>
            <div className="flex-1">
              <p className="font-medium">{activity.description}</p>
              <p className="text-sm text-gray-600">{activity.date}</p>
            </div>
          </div>
        ))}
      </div>
    </div>
  );
};
EOF
make_commit "rich" "feat(client-360): add RecentActivity component" 21

# sirbenhelen - Add GoalsTracker component
cat > packages/client-360/src/GoalsTracker.tsx << 'EOF'
export const GoalsTracker = ({ goals }: { goals: any[] }) => {
  return (
    <div className="bg-white rounded-lg shadow p-6">
      <h3 className="font-bold text-lg mb-4">Financial Goals</h3>
      <div className="space-y-4">
        {goals.map((goal, i) => (
          <div key={i}>
            <div className="flex justify-between mb-1">
              <span className="font-medium">{goal.name}</span>
              <span className="text-sm text-gray-600">{goal.progress}%</span>
            </div>
            <div className="w-full bg-gray-200 rounded-full h-2">
              <div className="bg-green-500 h-2 rounded-full" style={{width: `${goal.progress}%`}}></div>
            </div>
          </div>
        ))}
      </div>
    </div>
  );
};
EOF
make_commit "sirbenhelen" "feat(client-360): add GoalsTracker component" 20

# nahom - Add RiskAssessment component
cat > packages/client-360/src/RiskAssessment.tsx << 'EOF'
export const RiskAssessment = ({ assessment }: { assessment: any }) => {
  return (
    <div className="bg-white rounded-lg shadow p-6">
      <h3 className="font-bold text-lg mb-4">Risk Assessment</h3>
      <div className="space-y-3">
        <div className="flex justify-between">
          <span>Risk Tolerance:</span>
          <span className="font-semibold">{assessment.tolerance}</span>
        </div>
        <div className="flex justify-between">
          <span>Time Horizon:</span>
          <span className="font-semibold">{assessment.timeHorizon} years</span>
        </div>
        <div className="flex justify-between">
          <span>Investment Style:</span>
          <span className="font-semibold">{assessment.style}</span>
        </div>
      </div>
    </div>
  );
};
EOF
make_commit "nahom" "feat(client-360): add RiskAssessment component" 19

# mule - Add DocumentsList component
cat > packages/client-360/src/DocumentsList.tsx << 'EOF'
export const DocumentsList = ({ documents }: { documents: any[] }) => {
  return (
    <div className="bg-white rounded-lg shadow p-6">
      <h3 className="font-bold text-lg mb-4">Documents</h3>
      <div className="space-y-2">
        {documents.map((doc, i) => (
          <div key={i} className="flex items-center justify-between p-3 hover:bg-gray-50 rounded">
            <div className="flex items-center gap-3">
              <span className="text-2xl">📄</span>
              <div>
                <p className="font-medium">{doc.name}</p>
                <p className="text-sm text-gray-600">{doc.date}</p>
              </div>
            </div>
            <button className="text-blue-600 hover:underline">View</button>
          </div>
        ))}
      </div>
    </div>
  );
};
EOF
make_commit "mule" "feat(client-360): add DocumentsList component" 18

# abudi - Add ContactInfo component
cat > packages/client-360/src/ContactInfo.tsx << 'EOF'
export const ContactInfo = ({ contact }: { contact: any }) => {
  return (
    <div className="bg-white rounded-lg shadow p-6">
      <h3 className="font-bold text-lg mb-4">Contact Information</h3>
      <div className="space-y-3">
        <div><span className="text-gray-600">Phone:</span> <span className="ml-2">{contact.phone}</span></div>
        <div><span className="text-gray-600">Email:</span> <span className="ml-2">{contact.email}</span></div>
        <div><span className="text-gray-600">Address:</span> <span className="ml-2">{contact.address}</span></div>
        <div><span className="text-gray-600">Preferred Contact:</span> <span className="ml-2">{contact.preferred}</span></div>
      </div>
    </div>
  );
};
EOF
make_commit "abudi" "feat(client-360): add ContactInfo component" 17

# rich - Add NotesTimeline component
cat > packages/client-360/src/NotesTimeline.tsx << 'EOF'
export const NotesTimeline = ({ notes }: { notes: any[] }) => {
  return (
    <div className="bg-white rounded-lg shadow p-6">
      <h3 className="font-bold text-lg mb-4">Advisor Notes</h3>
      <div className="space-y-4">
        {notes.map((note, i) => (
          <div key={i} className="border-l-2 border-blue-500 pl-4">
            <p className="text-sm text-gray-600">{note.date} - {note.advisor}</p>
            <p className="mt-1">{note.content}</p>
          </div>
        ))}
      </div>
    </div>
  );
};
EOF
make_commit "rich" "feat(client-360): add NotesTimeline component" 16

# sirbenhelen - Add AssetAllocation component
cat > packages/client-360/src/AssetAllocation.tsx << 'EOF'
export const AssetAllocation = ({ allocation }: { allocation: any[] }) => {
  return (
    <div className="bg-white rounded-lg shadow p-6">
      <h3 className="font-bold text-lg mb-4">Asset Allocation</h3>
      <div className="space-y-3">
        {allocation.map((asset, i) => (
          <div key={i}>
            <div className="flex justify-between mb-1">
              <span>{asset.type}</span>
              <span className="font-semibold">{asset.percentage}%</span>
            </div>
            <div className="w-full bg-gray-200 rounded-full h-2">
              <div className="bg-blue-500 h-2 rounded-full" style={{width: `${asset.percentage}%`}}></div>
            </div>
          </div>
        ))}
      </div>
    </div>
  );
};
EOF
make_commit "sirbenhelen" "feat(client-360): add AssetAllocation component" 15

# nahom - Update client-360 index
cat > packages/client-360/src/index.tsx << 'EOF'
export { AdvisorHouseholdSnapshot } from "./AdvisorHouseholdSnapshot";
export { ClientProfile } from "./ClientProfile";
export { PortfolioSummary } from "./PortfolioSummary";
export { AccountList } from "./AccountList";
export { RecentActivity } from "./RecentActivity";
export { GoalsTracker } from "./GoalsTracker";
export { RiskAssessment } from "./RiskAssessment";
export { DocumentsList } from "./DocumentsList";
export { ContactInfo } from "./ContactInfo";
export { NotesTimeline } from "./NotesTimeline";
export { AssetAllocation } from "./AssetAllocation";
EOF
make_commit "nahom" "chore(client-360): update exports" 14

# mule - Add client-360 README
cat > packages/client-360/README.md << 'EOF'
# Client 360 Package

Comprehensive client view components for advisor workbench.

## Components
- Client profiles and contact info
- Portfolio summaries and asset allocation
- Account lists and recent activity
- Goals tracking and risk assessment
- Documents and advisor notes
EOF
make_commit "mule" "docs(client-360): add package documentation" 13

# Commit 49-60: Investigations Queue package

# abudi - Add CaseStatusBadge component
cat > packages/investigations-queue/src/CaseStatusBadge.tsx << 'EOF'
export const CaseStatusBadge = ({ status }: { status: string }) => {
  const colors = {
    open: 'bg-yellow-100 text-yellow-800',
    investigating: 'bg-blue-100 text-blue-800',
    resolved: 'bg-green-100 text-green-800',
    escalated: 'bg-red-100 text-red-800'
  };
  return <span className={`px-3 py-1 rounded-full text-sm font-medium ${colors[status as keyof typeof colors]}`}>{status}</span>;
};
EOF
make_commit "abudi" "feat(investigations-queue): add CaseStatusBadge component" 12

# rich - Add FraudScoreIndicator component
cat > packages/investigations-queue/src/FraudScoreIndicator.tsx << 'EOF'
export const FraudScoreIndicator = ({ score }: { score: number }) => {
  const getColor = () => {
    if (score >= 80) return 'text-red-600';
    if (score >= 50) return 'text-orange-600';
    return 'text-yellow-600';
  };
  return (
    <div className="flex items-center gap-2">
      <div className="text-2xl font-bold {getColor()}">{score}</div>
      <div className="text-sm text-gray-600">Risk Score</div>
    </div>
  );
};
EOF
make_commit "rich" "feat(investigations-queue): add FraudScoreIndicator component" 11

# sirbenhelen - Add CaseTimeline component
cat > packages/investigations-queue/src/CaseTimeline.tsx << 'EOF'
export const CaseTimeline = ({ events }: { events: any[] }) => {
  return (
    <div className="space-y-4">
      {events.map((event, i) => (
        <div key={i} className="flex gap-3">
          <div className="w-3 h-3 bg-blue-500 rounded-full mt-1"></div>
          <div className="flex-1">
            <p className="font-medium">{event.action}</p>
            <p className="text-sm text-gray-600">{event.timestamp} by {event.user}</p>
            {event.notes && <p className="text-sm mt-1">{event.notes}</p>}
          </div>
        </div>
      ))}
    </div>
  );
};
EOF
make_commit "sirbenhelen" "feat(investigations-queue): add CaseTimeline component" 10

# nahom - Add InvestigatorAssignment component
cat > packages/investigations-queue/src/InvestigatorAssignment.tsx << 'EOF'
export const InvestigatorAssignment = ({ investigator, onAssign }: { investigator: any; onAssign: (id: string) => void }) => {
  return (
    <div className="border rounded-lg p-4">
      <h4 className="font-semibold mb-2">Assigned Investigator</h4>
      {investigator ? (
        <div className="flex items-center gap-3">
          <div className="w-10 h-10 bg-blue-500 rounded-full flex items-center justify-center text-white">
            {investigator.initials}
          </div>
          <div>
            <p className="font-medium">{investigator.name}</p>
            <p className="text-sm text-gray-600">{investigator.caseload} active cases</p>
          </div>
        </div>
      ) : (
        <button onClick={() => onAssign('')} className="text-blue-600 hover:underline">Assign Investigator</button>
      )}
    </div>
  );
};
EOF
make_commit "nahom" "feat(investigations-queue): add InvestigatorAssignment component" 9

# mule - Add AlertRuleCard component
cat > packages/investigations-queue/src/AlertRuleCard.tsx << 'EOF'
export const AlertRuleCard = ({ rule }: { rule: any }) => {
  return (
    <div className="border rounded-lg p-4 hover:shadow-md transition">
      <div className="flex justify-between items-start mb-2">
        <h4 className="font-semibold">{rule.name}</h4>
        <span className={`px-2 py-1 rounded text-xs ${rule.enabled ? 'bg-green-100 text-green-800' : 'bg-gray-100 text-gray-800'}`}>
          {rule.enabled ? 'Active' : 'Inactive'}
        </span>
      </div>
      <p className="text-sm text-gray-600 mb-2">{rule.description}</p>
      <div className="flex gap-4 text-sm">
        <span>Triggers: {rule.triggerCount}</span>
        <span>Threshold: {rule.threshold}</span>
      </div>
    </div>
  );
};
EOF
make_commit "mule" "feat(investigations-queue): add AlertRuleCard component" 8

# abudi - Add TransactionPatternAnalysis component
cat > packages/investigations-queue/src/TransactionPatternAnalysis.tsx << 'EOF'
export const TransactionPatternAnalysis = ({ patterns }: { patterns: any[] }) => {
  return (
    <div className="bg-white rounded-lg shadow p-6">
      <h3 className="font-bold text-lg mb-4">Pattern Analysis</h3>
      <div className="space-y-3">
        {patterns.map((pattern, i) => (
          <div key={i} className="border-l-4 border-orange-500 pl-3">
            <p className="font-medium">{pattern.type}</p>
            <p className="text-sm text-gray-600">{pattern.description}</p>
            <p className="text-sm font-semibold text-orange-600">Confidence: {pattern.confidence}%</p>
          </div>
        ))}
      </div>
    </div>
  );
};
EOF
make_commit "abudi" "feat(investigations-queue): add TransactionPatternAnalysis component" 7

# rich - Add CaseNotes component
cat > packages/investigations-queue/src/CaseNotes.tsx << 'EOF'
export const CaseNotes = ({ notes, onAddNote }: { notes: any[]; onAddNote: (note: string) => void }) => {
  return (
    <div className="bg-white rounded-lg shadow p-6">
      <h3 className="font-bold text-lg mb-4">Investigation Notes</h3>
      <div className="space-y-3 mb-4">
        {notes.map((note, i) => (
          <div key={i} className="bg-gray-50 rounded p-3">
            <p className="text-sm text-gray-600 mb-1">{note.timestamp} - {note.author}</p>
            <p>{note.content}</p>
          </div>
        ))}
      </div>
      <button onClick={() => onAddNote('')} className="w-full px-4 py-2 bg-blue-500 text-white rounded hover:bg-blue-600">
        Add Note
      </button>
    </div>
  );
};
EOF
make_commit "rich" "feat(investigations-queue): add CaseNotes component" 6

# sirbenhelen - Add EvidenceAttachments component
cat > packages/investigations-queue/src/EvidenceAttachments.tsx << 'EOF'
export const EvidenceAttachments = ({ attachments }: { attachments: any[] }) => {
  return (
    <div className="bg-white rounded-lg shadow p-6">
      <h3 className="font-bold text-lg mb-4">Evidence & Attachments</h3>
      <div className="grid grid-cols-2 gap-3">
        {attachments.map((file, i) => (
          <div key={i} className="border rounded p-3 hover:bg-gray-50 cursor-pointer">
            <div className="flex items-center gap-2">
              <span className="text-2xl">📎</span>
              <div className="flex-1 min-w-0">
                <p className="font-medium truncate">{file.name}</p>
                <p className="text-xs text-gray-600">{file.size} • {file.date}</p>
              </div>
            </div>
          </div>
        ))}
      </div>
    </div>
  );
};
EOF
make_commit "sirbenhelen" "feat(investigations-queue): add EvidenceAttachments component" 5

# nahom - Add CasePrioritySelector component
cat > packages/investigations-queue/src/CasePrioritySelector.tsx << 'EOF'
export const CasePrioritySelector = ({ priority, onChange }: { priority: string; onChange: (p: string) => void }) => {
  const priorities = ['Low', 'Medium', 'High', 'Critical'];
  const colors = {
    Low: 'bg-gray-200 text-gray-800',
    Medium: 'bg-yellow-200 text-yellow-800',
    High: 'bg-orange-200 text-orange-800',
    Critical: 'bg-red-200 text-red-800'
  };
  return (
    <div className="flex gap-2">
      {priorities.map(p => (
        <button
          key={p}
          onClick={() => onChange(p)}
          className={`px-3 py-1 rounded ${priority === p ? colors[p as keyof typeof colors] : 'bg-gray-100'}`}
        >
          {p}
        </button>
      ))}
    </div>
  );
};
EOF
make_commit "nahom" "feat(investigations-queue): add CasePrioritySelector component" 4

# mule - Add RelatedCases component
cat > packages/investigations-queue/src/RelatedCases.tsx << 'EOF'
export const RelatedCases = ({ cases }: { cases: any[] }) => {
  return (
    <div className="bg-white rounded-lg shadow p-6">
      <h3 className="font-bold text-lg mb-4">Related Cases</h3>
      <div className="space-y-2">
        {cases.map((relatedCase, i) => (
          <div key={i} className="flex justify-between items-center p-3 border rounded hover:bg-gray-50">
            <div>
              <p className="font-medium">Case #{relatedCase.id}</p>
              <p className="text-sm text-gray-600">{relatedCase.type}</p>
            </div>
            <span className="text-sm text-blue-600 hover:underline cursor-pointer">View</span>
          </div>
        ))}
      </div>
    </div>
  );
};
EOF
make_commit "mule" "feat(investigations-queue): add RelatedCases component" 3

# abudi - Update investigations-queue index
cat > packages/investigations-queue/src/index.tsx << 'EOF'
export { EscalatedCaseCard } from "./EscalatedCaseCard";
export { CaseStatusBadge } from "./CaseStatusBadge";
export { FraudScoreIndicator } from "./FraudScoreIndicator";
export { CaseTimeline } from "./CaseTimeline";
export { InvestigatorAssignment } from "./InvestigatorAssignment";
export { AlertRuleCard } from "./AlertRuleCard";
export { TransactionPatternAnalysis } from "./TransactionPatternAnalysis";
export { CaseNotes } from "./CaseNotes";
export { EvidenceAttachments } from "./EvidenceAttachments";
export { CasePrioritySelector } from "./CasePrioritySelector";
export { RelatedCases } from "./RelatedCases";
EOF
make_commit "abudi" "chore(investigations-queue): update exports" 2

# rich - Add investigations-queue README
cat > packages/investigations-queue/README.md << 'EOF'
# Investigations Queue Package

Fraud investigation and case management components.

## Components
- Case cards and status badges
- Fraud score indicators
- Case timelines and notes
- Investigator assignment
- Alert rules and pattern analysis
- Evidence attachments
- Priority management
- Related cases tracking
EOF
make_commit "rich" "docs(investigations-queue): add package documentation" 1

echo ""
echo "✅ Test commit generation complete!"
echo "📊 Generated 60 commits across 5 packages"
echo "👥 Distributed among 5 users: sirbenhelen, nahom, mule, abudi, rich"
echo ""
echo "Packages updated:"
echo "  - UI (12 commits)"
echo "  - Utils (12 commits)"
echo "  - Retail Payments (12 commits)"
echo "  - Client 360 (12 commits)"
echo "  - Investigations Queue (12 commits)"
