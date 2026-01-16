#!/usr/bin/env sh
set -eu

echo "[entrypoint] Ensure local folders..."
mkdir -p /app/data/raw

if [ -n "${AZURE_STORAGE_CONNECTION_STRING:-}" ]; then
  echo "[entrypoint] Azure mode detected, syncing parquet from Blob -> /app/data/raw"
  /app/.venv/bin/python - <<'PY'
import os
from azure.storage.blob import BlobServiceClient

conn = os.environ["AZURE_STORAGE_CONNECTION_STRING"]
container = os.getenv("AZURE_CONTAINER_NAME", "raw")

svc = BlobServiceClient.from_connection_string(conn)
cc = svc.get_container_client(container)

os.makedirs("/app/data/raw", exist_ok=True)

count = 0
for b in cc.list_blobs():
    if b.name.endswith(".parquet"):
        local_path = os.path.join("/app/data/raw", os.path.basename(b.name))
        blob = cc.get_blob_client(container=container, blob=b.name)
        with open(local_path, "wb") as f:
            f.write(blob.download_blob().readall())
        print(f"[entrypoint] downloaded {b.name} -> {local_path}")
        count += 1

print(f"[entrypoint] total parquet downloaded: {count}")
PY
else
  echo "[entrypoint] No Azure connection string, skipping sync"
fi

echo "[entrypoint] Starting pipeline..."
exec /app/.venv/bin/python /app/main.py
