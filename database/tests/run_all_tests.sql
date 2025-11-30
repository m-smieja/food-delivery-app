-- =====================================================
-- GŁÓWNY SKRYPT TESTOWY
-- Wykonuje wszystkie testy z Zadania 4
-- =====================================================

\echo '====================================================='
\echo '  TESTOWANIE BAZY DANYCH FOOD DELIVERY'
\echo '  Projekt: Bazy Danych - Etap II'
\echo '====================================================='
\echo ''

\echo '📋 Rozpoczynam testy...'
\echo ''

-- Test 4.2.1: Integralność semantyczna
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\echo '🧪 ZADANIE 4.2.1: Integralność semantyczna'
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\i tests/test_4.2.1_semantyczna.sql
\echo ''

-- Test 4.2.2: Integralność encji
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\echo '🧪 ZADANIE 4.2.2: Integralność encji'
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\i tests/test_4.2.2_encji.sql
\echo ''

-- Test 4.2.3: Integralność referencyjna
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\echo '🧪 ZADANIE 4.2.3: Integralność referencyjna'
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\i tests/test_4.2.3_referencyjna.sql
\echo ''

-- Test 4.2.4: Akcje kaskadowe
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\echo '🧪 ZADANIE 4.2.4: Akcje kaskadowe'
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\i tests/test_4.2.4_kaskadowe.sql
\echo ''

-- Test 4.3: Logika biznesowa
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\echo '🧪 ZADANIE 4.3: Logika biznesowa'
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\i tests/test_4.3_logika_biznesowa.sql
\echo ''

\echo '====================================================='
\echo '  🎉 WSZYSTKIE TESTY ZAKOŃCZONE!'
\echo '====================================================='