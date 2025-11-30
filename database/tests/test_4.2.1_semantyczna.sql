-- =====================================================
-- TEST 4.2.1: Integralność semantyczna (typy, CHECK)
-- =====================================================

SET search_path TO food_app;

\echo '============================================'
\echo 'TEST 4.1: Ocena poza zakresem (1-5)'
\echo 'OCZEKIWANY REZULTAT: BŁĄD'
\echo '============================================'

-- Próba wstawienia oceny poza zakresem
INSERT INTO RATING (order_id, customer_id, restaurant_id, rating_value)
VALUES (1, 1, 1, 9);
-- OCZEKIWANY BŁĄD: violates check constraint "rating_rating_value_check"

\echo ''
\echo '============================================'
\echo 'TEST 4.2: Ujemna cena dania'
\echo 'OCZEKIWANY REZULTAT: BŁĄD'
\echo '============================================'

-- Próba wstawienia dania z ujemną ceną
INSERT INTO DISH (restaurant_id, menu_category_id, name, price)
VALUES (1, 1, 'Danie ujemne', -10.00);
-- OCZEKIWANY BŁĄD: violates check constraint "dish_price_check"

\echo ''
\echo '============================================'
\echo 'TEST 4.3: Zerowa ilość w zamówieniu'
\echo 'OCZEKIWANY REZULTAT: BŁĄD'
\echo '============================================'

-- Próba wstawienia pozycji z zerową ilością
INSERT INTO ORDER_CONTENTS (order_id, dish_id, quantity, price_at_order_time)
VALUES (1, 1, 0, 25.00);
-- OCZEKIWANY BŁĄD: violates check constraint "order_contents_quantity_check"

\echo ''
\echo '✅ Wszystkie testy semantyczne zakończone'