import type { NextConfig } from "next";

const nextConfig: NextConfig = {
  // Output as static SPA (HTML/CSS/JS) — no Node.js server needed.
  output: "export",

  // When served by FastAPI, assets sit at the root.
  // Change this if you mount static files under a sub-path.
  basePath: "",

  // Disable image optimization (requires Node.js runtime).
  images: {
    unoptimized: true,
  },
};

export default nextConfig;
