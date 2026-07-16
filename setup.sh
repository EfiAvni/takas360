#!/bin/bash
cd /Users/muhammetavnikucuk/Projeler/takas360/apps/web

mkdir -p src/components/ui
mkdir -p src/components/layout
mkdir -p src/components/shared
mkdir -p src/components/listings
mkdir -p src/components/offers
mkdir -p src/components/profile
mkdir -p src/components/home
mkdir -p src/features
mkdir -p src/hooks
mkdir -p src/services
mkdir -p src/lib
mkdir -p src/utils
mkdir -p src/constants
mkdir -p src/types
mkdir -p src/data
mkdir -p src/styles
mkdir -p src/providers

# Create empty components
for comp in listings/ListingCard offers/OfferCard shared/CategoryCard shared/UserAvatar shared/SearchBar shared/NotificationItem; do
  echo "export default function $(basename $comp)() { return <div />; }" > "src/components/$comp.tsx"
done

# Create routes
ROUTES=(
  "login"
  "register"
  "profile"
  "profile/edit"
  "listings"
  "listings/new"
  "listings/[slug]"
  "offers"
  "messages"
  "favorites"
  "notifications"
)

for route in "${ROUTES[@]}"; do
  mkdir -p "src/app/$route"
  echo "export default function Page() { return <div />; }" > "src/app/$route/page.tsx"
done

