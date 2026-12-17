#!/bin/sh
set -e

DUMP_FILE="/backups/sitrack-db_20261217_105041.dump"

if [ -f "$DUMP_FILE" ]; then
    echo "[init-restore] Restoring PostgreSQL backup: $DUMP_FILE ..."
    pg_restore -U "$POSTGRES_USER" -d "$POSTGRES_DB" --no-owner --no-privileges "$DUMP_FILE" || true
    echo "[init-restore] Database restore completed."
fi
