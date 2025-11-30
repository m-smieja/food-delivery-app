-- =====================================================
-- TEST 4.2.2: Integralność encji (PK, UNIQUE)
-- =====================================================

SET search_path TO food_app;

\echo '============================================'
\echo 'TEST 4.4: Duplikat status_name (UNIQUE)'
\echo 'OCZEKIWANY REZULTAT: BŁĄD'
\echo '============================================'

-- Próba wstawienia duplikatu statusu
INSERT INTO ORDER_STATUS (status_name) VALUES ('W przygotowaniu');
-- OCZEKIWANY BŁĄD: violates unique constraint "order_status_status_name_key"

\echo ''
\echo '============================================'
\echo 'TEST 4.5: Druga ocena dla tego samego zamówienia'
\echo 'OCZEKIWANY REZULTAT: BŁĄD'
\echo '============================================'

-- Próba wstawienia drugiej oceny dla order_id = 1
INSERT INTO RATING (order_id, customer_id, restaurant_id, rating_value)
VALUES (1, 1, 1, 4);
-- OCZEKIWANY BŁĄD: violates unique constraint "rating_order_id_key"

\echo ''
\echo '✅ Wszystkie testy integralności encji zakończone'