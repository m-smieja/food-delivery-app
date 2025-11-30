-- =====================================================
-- TEST 4.3: Logika biznesowa (Funkcje i Wyzwalacze)
-- =====================================================

SET search_path TO food_app;

\echo '============================================'
\echo 'TEST 4.11: Funkcja f_zloz_zamowienie (SUKCES)'
\echo '============================================'

-- Składamy zamówienie: 1x Margherita + 2x Cola = 37 zł
DO $$
DECLARE
    v_nowe_zamowienie_id INT;
BEGIN
    RAISE NOTICE 'Składanie zamówienia...';
    
    v_nowe_zamowienie_id := food_app.f_zloz_zamowienie(
        p_customer_id := 1,
        p_address_id := 1,
        p_restaurant_id := 1,
        p_special_notes := 'Proszę o szybką dostawę.',
        p_payment_method := 'Karta przy odbiorze',
        p_pozycje_zamowienia := '[{"dish_id": 1, "quantity": 1}, {"dish_id": 3, "quantity": 2}]'::JSONB
    );
    
    RAISE NOTICE 'Utworzono zamówienie o ID: %', v_nowe_zamowienie_id;
END $$;

\echo ''
\echo '============================================'
\echo 'TEST 4.12: Weryfikacja triggera trg_przelicz_kwote'
\echo '============================================'

-- Sprawdź czy total_amount został automatycznie przeliczony
\echo 'Sprawdzenie kwoty zamówienia (powinno być 37.00):'
SELECT order_id, total_amount
FROM FOOD_ORDER
WHERE customer_id = 1
ORDER BY order_id DESC
LIMIT 1;

\echo ''
\echo '============================================'
\echo 'TEST 4.13: Weryfikacja triggera trg_log_status_change (INSERT)'
\echo '============================================'

-- Sprawdź czy w STATUS_HISTORY pojawił się wpis o stworzeniu zamówienia
\echo 'Historia statusów (powinien być wpis "Oczekuje na przyjęcie"):'
SELECT 
    h.order_id,
    s_new.status_name
FROM STATUS_HISTORY h
JOIN ORDER_STATUS s_new ON h.new_status_id = s_new.order_status_id
WHERE h.order_id = (SELECT MAX(order_id) FROM FOOD_ORDER)
ORDER BY h.change_timestamp;

\echo ''
\echo '============================================'
\echo 'TEST 4.14: Weryfikacja triggera trg_log_status_change (UPDATE)'
\echo '============================================'

-- Zmień status zamówienia
\echo 'Zmiana statusu na "W przygotowaniu"...'
UPDATE FOOD_ORDER
SET status_id = (SELECT order_status_id FROM ORDER_STATUS WHERE status_name = 'W przygotowaniu')
WHERE order_id = (SELECT MAX(order_id) FROM FOOD_ORDER);

-- Sprawdź czy trigger dodał DRUGI wpis
\echo 'Historia statusów (powinny być 2 wpisy):'
SELECT 
    h.order_id,
    COALESCE(s_old.status_name, 'NULL') AS stary_status,
    s_new.status_name AS nowy_status,
    h.change_timestamp
FROM STATUS_HISTORY h
LEFT JOIN ORDER_STATUS s_old ON h.old_status_id = s_old.order_status_id
JOIN ORDER_STATUS s_new ON h.new_status_id = s_new.order_status_id
WHERE h.order_id = (SELECT MAX(order_id) FROM FOOD_ORDER)
ORDER BY h.change_timestamp;

\echo ''
\echo '============================================'
\echo 'TEST 4.15: Funkcja f_zloz_zamowienie (BŁĄD WALIDACJI)'
\echo 'OCZEKIWANY REZULTAT: BŁĄD'
\echo '============================================'

-- Składamy zamówienie poniżej minimum (1x Margherita = 25 zł, min = 35 zł)
DO $$
BEGIN
    PERFORM food_app.f_zloz_zamowienie(
        p_customer_id := 1,
        p_address_id := 1,
        p_restaurant_id := 1,
        p_special_notes := 'Tylko jedna pizza',
        p_payment_method := 'Gotówka',
        p_pozycje_zamowienia := '[{"dish_id": 1, "quantity": 1}]'::JSONB
    );
EXCEPTION
    WHEN OTHERS THEN
        RAISE NOTICE 'Przechwycono oczekiwany błąd: %', SQLERRM;
END $$;

\echo ''
\echo '✅ Wszystkie testy logiki biznesowej zakończone'