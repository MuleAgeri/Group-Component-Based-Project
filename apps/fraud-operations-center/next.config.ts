import type { NextConfig } from "next";

const nextConfig: NextConfig = {
  transpilePackages: [
    "@repo/investigations-queue",
    "@repo/ui",
    "@repo/utils",
  ],
};

export default nextConfig;
