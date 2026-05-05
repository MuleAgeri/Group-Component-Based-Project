import type { NextConfig } from "next";

const nextConfig: NextConfig = {
  transpilePackages: [
    "@repo/retail-payments",
    "@repo/ui",
    "@repo/utils",
  ],
};

export default nextConfig;
