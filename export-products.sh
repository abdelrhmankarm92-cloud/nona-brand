#!/usr/bin/env bash
# تصدير منتجات نونا براند من Supabase إلى ملف JSON
# الاستخدام: bash export-products.sh [اسم الملف]
set -euo pipefail

SB_URL="https://rmicfxsjfjqrfpxcmxln.supabase.co"
SB_KEY="sb_publishable_6Ytqzg38DEruqMleHPfuAA_a4-_W4n9"
OUT="${1:-products-$(date +%Y-%m-%d).json}"

curl -sS --fail \
  "$SB_URL/rest/v1/products?select=*&order=sort.asc,created_at.asc" \
  -H "apikey: $SB_KEY" \
  -H "Accept: application/json" \
  -o "$OUT"

echo "اتحفظ: $OUT"
echo "عدد المنتجات: $(grep -o '"id"' "$OUT" | wc -l | tr -d ' ')"
