#!/bin/bash
# Daily load: archive today's file and report counts

SOURCE="data/txns.csv"
TODAY=$(date +%Y-%m-%d)
ARCHIVE="data/archive/txns_$TODAY.csv"

if [ ! -f "$SOURCE" ]; then
  echo "ERROR: $SOURCE not found"
  exit 1
fi

mkdir -p data/archive
cp "$SOURCE" "$ARCHIVE"

RECORDS=$(tail -n +2 "$SOURCE" | wc -l)
DECLINED=$(grep -c ",declined" "$SOURCE")

echo "$TODAY: loaded $RECORDS records, $DECLINED declined -> $ARCHIVE"
