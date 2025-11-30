#!/bin/bash

echo "⚠️  RESETOWANIE BAZY DANYCH"
echo "Usuwam bazę food_delivery..."
sudo -u postgres dropdb food_delivery

echo "Tworzę nową bazę..."
sudo -u postgres createdb food_delivery

echo "Wykonuję skrypt tworzący..."
sudo -u postgres psql -d food_delivery -f create_database.sql

echo "✅ Baza została zresetowana!"