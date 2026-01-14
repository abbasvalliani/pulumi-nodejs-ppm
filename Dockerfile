FROM pulumi/pulumi-nodejs:latest

# Install pnpm (choose one)
RUN corepack enable && corepack prepare pnpm@10.7.0 --activate

# Optional: speedups / tooling
RUN apt-get update && apt-get install -y git ca-certificates && rm -rf /var/lib/apt/lists/*

WORKDIR /workspace