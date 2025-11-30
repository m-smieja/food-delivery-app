#!/bin/bash

echo "🧪 Test 1: Restauracje"
curl -s http://localhost:3000/api/restaurants | jq '.[] | .name'

echo -e "\n🧪 Test 2: Filtr kuchni"
curl -s "http://localhost:3000/api/restaurants?cuisine=Włoska" | jq '.[0].name'

echo -e "\n🧪 Test 3: Menu Pizzerii"
curl -s http://localhost:3000/api/menu/restaurant/1 | jq '.menu | keys'

echo -e "\n🧪 Test 4: Statusy"
curl -s http://localhost:3000/api/orders/statuses/all | jq '.[].status_name'

echo -e "\n🧪 Test 5: Zamówienie (sukces)"
curl -s -X POST http://localhost:3000/api/orders \
  -H "Content-Type: application/json" \
  -d '{"customer_id":1,"address_id":1,"restaurant_id":1,"payment_method":"Gotówka","items":[{"dish_id":1,"quantity":2}]}' | jq '.'

echo -e "\n🧪 Test 6: Zamówienie (błąd - za niska kwota)"
curl -s -X POST http://localhost:3000/api/orders \
  -H "Content-Type: application/json" \
  -d '{"customer_id":1,"address_id":1,"restaurant_id":1,"payment_method":"Karta","items":[{"dish_id":3,"quantity":1}]}' | jq '.'

echo -e "\n✅ Testy zakończone"