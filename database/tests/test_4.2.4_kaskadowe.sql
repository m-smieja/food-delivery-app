\echo '============================================'
\echo 'TEST 4.9: ON DELETE SET NULL (POPRAWIONY)'
\echo '============================================'

DO $$
DECLARE
    v_test_courier_id INT;
    v_test_order_id INT;
BEGIN
    -- Utwórz nowego kuriera (żeby nie kolidować z istniejącymi danymi)
    INSERT INTO COURIER (first_name, last_name, phone_number, courier_status_id)
    VALUES ('Test', 'Kurier', '999999999', 
            (SELECT courier_status_id FROM COURIER_STATUS WHERE status_name = 'Dostępny'))
    RETURNING courier_id INTO v_test_courier_id;
    
    RAISE NOTICE 'Utworzono testowego kuriera ID: %', v_test_courier_id;
    
    -- Utwórz zamówienie BEZ OCENY (to był problem)
    INSERT INTO FOOD_ORDER (customer_id, address_id, restaurant_id, status_id, courier_id)
    VALUES (2, 1, 1, 
            (SELECT order_status_id FROM ORDER_STATUS WHERE status_name = 'Dostarczone'),
            v_test_courier_id)
    RETURNING order_id INTO v_test_order_id;
    
    RAISE NOTICE 'Utworzono zamówienie ID: % z kurierem ID: %', v_test_order_id, v_test_courier_id;
    
    -- Sprawdź courier_id przed usunięciem
    RAISE NOTICE 'Courier_id przed usunięciem: %', 
        (SELECT courier_id FROM FOOD_ORDER WHERE order_id = v_test_order_id);
    
    -- Usuń kuriera (SET NULL powinien ustawić courier_id na NULL)
    DELETE FROM COURIER WHERE courier_id = v_test_courier_id;
    
    -- Sprawdź courier_id po usunięciu
    IF (SELECT courier_id FROM FOOD_ORDER WHERE order_id = v_test_order_id) IS NULL THEN
        RAISE NOTICE '✅ SET NULL działa poprawnie - courier_id został ustawiony na NULL';
    ELSE
        RAISE NOTICE '❌ SET NULL nie działa';
    END IF;
    
    -- Cleanup
    DELETE FROM FOOD_ORDER WHERE order_id = v_test_order_id;
END $$;