import type { NextConfig } from "next";

const nextConfig: NextConfig = {
  transpilePackages: ["@repo/client-360", "@repo/ui", "@repo/utils"],
};

export default nextConfig;
