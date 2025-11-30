-- =====================================================
-- TEST 4.2.3: Integralność referencyjna (FK)
-- =====================================================

SET search_path TO food_app;

\echo '============================================'
\echo 'TEST 4.6: Danie do nieistniejącej restauracji'
\echo 'OCZEKIWANY REZULTAT: BŁĄD'
\echo '============================================'

-- Próba wstawienia dania do nieistniejącej restauracji
INSERT INTO DISH (restaurant_id, menu_category_id, name, price)
VALUES (999, 1, 'Danie Widmo', 50.00);
-- OCZEKIWANY BŁĄD: violates foreign key constraint "dish_restaurant_id_fkey"

\echo ''
\echo '============================================'
\echo 'TEST 4.7: Zamówienie przez nieistniejącego klienta'
\echo 'OCZEKIWANY REZULTAT: BŁĄD'
\echo '============================================'

-- Próba złożenia zamówienia przez nieistniejącego klienta
INSERT INTO FOOD_ORDER (customer_id, address_id, restaurant_id, status_id)
VALUES (999, 1, 1, 1);
-- OCZEKIWANY BŁĄD: violates foreign key constraint "food_order_customer_id_fkey"

\echo ''
\echo '✅ Wszystkie testy integralności referencyjnej zakończone'