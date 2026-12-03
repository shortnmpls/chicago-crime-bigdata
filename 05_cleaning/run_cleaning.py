"""Menjalankan skrip SQL dan mencatat durasi serta data yang diproses.

Contoh:
    python 05_cleaning/run_cleaning.py 05_cleaning/clean.sql

Autentikasi memakai Application Default Credentials:
    gcloud auth application-default login
Jangan menyimpan kunci akun layanan di repository ini.
"""
import csv
import sys
import time
from datetime import datetime
from pathlib import Path

from google.cloud import bigquery

PROJECT_ID = "GANTI_DENGAN_PROJECT_ID"
LOG_FILE = Path(__file__).with_name("log_cleaning.csv")


def jalankan(client: bigquery.Client, path: str) -> dict:
    sql = Path(path).read_text(encoding="utf-8").replace("PROJECT_ID", PROJECT_ID)
    # Cache dimatikan agar byte yang diproses mencerminkan eksekusi sebenarnya.
    config = bigquery.QueryJobConfig(use_query_cache=False)
    mulai = time.time()
    job = client.query(sql, job_config=config)
    job.result()
    return {
        "waktu": datetime.now().isoformat(timespec="seconds"),
        "berkas": path,
        "detik": round(time.time() - mulai, 1),
        "byte_diproses": job.total_bytes_processed,
        "byte_ditagih": job.total_bytes_billed,
        "slot_ms": getattr(job, "slot_millis", None),
        "baris_dml": job.num_dml_affected_rows,
    }


def main() -> None:
    if len(sys.argv) < 2:
        sys.exit("Gunakan: python run_cleaning.py <berkas.sql> [berkas2.sql ...]")
    client = bigquery.Client(project=PROJECT_ID)
    baru = not LOG_FILE.exists()
    with LOG_FILE.open("a", newline="", encoding="utf-8") as f:
        writer = None
        for path in sys.argv[1:]:
            catatan = jalankan(client, path)
            print(catatan)
            if writer is None:
                writer = csv.DictWriter(f, fieldnames=list(catatan))
                if baru:
                    writer.writeheader()
            writer.writerow(catatan)


if __name__ == "__main__":
    main()
