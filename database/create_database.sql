-- ===================================================
-- FOOD DELIVERY DATABASE - KOMPLETNY SKRYPT
-- ===================================================

-- 1. SCHEMAT I TABELE
CREATE SCHEMA IF NOT EXISTS food_app;
SET search_path TO food_app;

-- Tabele słownikowe
CREATE TABLE IF NOT EXISTS ORDER_STATUS (
    order_status_id SERIAL PRIMARY KEY,
    status_name VARCHAR(255) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS COURIER_STATUS (
    courier_status_id SERIAL PRIMARY KEY,
    status_name VARCHAR(255) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS MENU_CATEGORY (
    menu_category_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS CUISINE_CATEGORY (
    cuisine_category_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL UNIQUE
);

-- Tabele główne
CREATE TABLE IF NOT EXISTS CUSTOMER (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(255) NOT NULL,
    last_name VARCHAR(255) NOT NULL,
    phone_number VARCHAR(255) NOT NULL
);

CREATE TABLE IF NOT EXISTS OWNER (
    owner_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL
);

CREATE TABLE IF NOT EXISTS ADDRESS (
    address_id SERIAL PRIMARY KEY,
    street VARCHAR(255) NOT NULL,
    city VARCHAR(255) NOT NULL,
    postal_code VARCHAR(255) NOT NULL,
    additional_info TEXT
);

CREATE TABLE IF NOT EXISTS COURIER (
    courier_id SERIAL PRIMARY KEY,
    first_name VARCHAR(255) NOT NULL,
    last_name VARCHAR(255) NOT NULL,
    phone_number VARCHAR(255) NOT NULL,
    courier_status_id INT NOT NULL,
    
    CONSTRAINT fk_courier_status
        FOREIGN KEY (courier_status_id)
        REFERENCES COURIER_STATUS(courier_status_id)
);

CREATE TABLE IF NOT EXISTS RESTAURANT (
    restaurant_id SERIAL PRIMARY KEY,
    owner_id INT NOT NULL,
    address_id INT NOT NULL,
    name VARCHAR(255) NOT NULL,
    opening_hours VARCHAR(255) NOT NULL,
    minimum_order_value DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
    delivery_zone VARCHAR(255) NOT NULL,
    
    CONSTRAINT fk_owner
        FOREIGN KEY (owner_id)
        REFERENCES OWNER(owner_id),
    CONSTRAINT fk_address
        FOREIGN KEY (address_id)
        REFERENCES ADDRESS(address_id)
);

CREATE TABLE IF NOT EXISTS DISH (
    dish_id SERIAL PRIMARY KEY,
    restaurant_id INT NOT NULL,
    menu_category_id INT NOT NULL,
    name VARCHAR(255) NOT NULL,
    price DECIMAL(10, 2) NOT NULL CHECK (price > 0),
    
    CONSTRAINT fk_restaurant
        FOREIGN KEY (restaurant_id)
        REFERENCES RESTAURANT(restaurant_id)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_menu_category
        FOREIGN KEY (menu_category_id)
        REFERENCES MENU_CATEGORY(menu_category_id)
);

-- Tabele łączące
CREATE TABLE IF NOT EXISTS CUSTOMER_ADDRESS (
    customer_id INT NOT NULL,
    address_id INT NOT NULL,
    PRIMARY KEY (customer_id, address_id),
    CONSTRAINT fk_customer
        FOREIGN KEY (customer_id)
        REFERENCES CUSTOMER(customer_id)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_address
        FOREIGN KEY (address_id)
        REFERENCES ADDRESS(address_id)
        ON UPDATE CASCADE ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS RESTAURANT_CUISINECATEGORY (
    restaurant_id INT NOT NULL,
    cuisine_category_id INT NOT NULL,
    PRIMARY KEY (restaurant_id, cuisine_category_id),
    CONSTRAINT fk_restaurant
        FOREIGN KEY (restaurant_id)
        REFERENCES RESTAURANT(restaurant_id)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_cuisine_category
        FOREIGN KEY (cuisine_category_id)
        REFERENCES CUISINE_CATEGORY(cuisine_category_id)
);

CREATE TABLE IF NOT EXISTS FOOD_ORDER (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    address_id INT NOT NULL,
    restaurant_id INT NOT NULL,
    status_id INT NOT NULL,
    courier_id INT NULL,
    total_amount DECIMAL(10, 2) DEFAULT 0.00,
    payment_method VARCHAR(255),
    special_notes TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    
    CONSTRAINT fk_customer
        FOREIGN KEY (customer_id)
        REFERENCES CUSTOMER(customer_id)
        ON DELETE RESTRICT,
    CONSTRAINT fk_address
        FOREIGN KEY (address_id)
        REFERENCES ADDRESS(address_id)
        ON DELETE RESTRICT,
    CONSTRAINT fk_restaurant
        FOREIGN KEY (restaurant_id)
        REFERENCES RESTAURANT(restaurant_id)
        ON DELETE RESTRICT,
    CONSTRAINT fk_status
        FOREIGN KEY (status_id)
        REFERENCES ORDER_STATUS(order_status_id)
        ON DELETE RESTRICT,
    CONSTRAINT fk_courier
        FOREIGN KEY (courier_id)
        REFERENCES COURIER(courier_id)
        ON DELETE SET NULL
);

CREATE TABLE IF NOT EXISTS ORDER_CONTENTS (
    order_content_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL,
    dish_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    price_at_order_time DECIMAL(10, 2) NOT NULL,
    
    UNIQUE (order_id, dish_id),
    CONSTRAINT fk_order
        FOREIGN KEY (order_id)
        REFERENCES FOOD_ORDER(order_id)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_dish
        FOREIGN KEY (dish_id)
        REFERENCES DISH(dish_id)
        ON DELETE RESTRICT
);

CREATE TABLE IF NOT EXISTS RATING (
    rating_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL UNIQUE,
    customer_id INT NOT NULL,
    restaurant_id INT NOT NULL,
    courier_id INT,
    rating_value INT NOT NULL CHECK (rating_value BETWEEN 1 AND 5),
    comment TEXT,
    
    CONSTRAINT fk_order
        FOREIGN KEY (order_id)
        REFERENCES FOOD_ORDER(order_id),
    CONSTRAINT fk_customer
        FOREIGN KEY (customer_id)
        REFERENCES CUSTOMER(customer_id),
    CONSTRAINT fk_restaurant
        FOREIGN KEY (restaurant_id)
        REFERENCES RESTAURANT(restaurant_id),
    CONSTRAINT fk_courier
        FOREIGN KEY (courier_id)
        REFERENCES COURIER(courier_id)
);

CREATE TABLE IF NOT EXISTS STATUS_HISTORY (
    status_history_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL,
    old_status_id INT,
    new_status_id INT NOT NULL,
    change_timestamp TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    
    CONSTRAINT fk_order
        FOREIGN KEY (order_id)
        REFERENCES FOOD_ORDER(order_id)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_old_status
        FOREIGN KEY (old_status_id)
        REFERENCES ORDER_STATUS(order_status_id),
    CONSTRAINT fk_new_status
        FOREIGN KEY (new_status_id)
        REFERENCES ORDER_STATUS(order_status_id)
);

-- 2. DANE SŁOWNIKOWE
INSERT INTO ORDER_STATUS (status_name) VALUES
('Oczekuje na przyjęcie'),
('W przygotowaniu'),
('Gotowe do odbioru'),
('W drodze'),
('Dostarczone'),
('Anulowane')
ON CONFLICT (status_name) DO NOTHING;

INSERT INTO COURIER_STATUS (status_name) VALUES
('Dostępny'),
('Zajęty'),
('Niedostępny')
ON CONFLICT (status_name) DO NOTHING;

INSERT INTO MENU_CATEGORY (name) VALUES
('Pizza'),
('Makarony'),
('Sałatki'),
('Napoje'),
('Desery')
ON CONFLICT (name) DO NOTHING;

INSERT INTO CUISINE_CATEGORY (name) VALUES
('Włoska'),
('Amerykańska'),
('Japońska'),
('Polska')
ON CONFLICT (name) DO NOTHING;

-- 3. TRIGGERY
CREATE OR REPLACE FUNCTION food_app.f_log_status_change()
RETURNS TRIGGER AS $$
BEGIN
    IF (TG_OP = 'INSERT') THEN
        INSERT INTO food_app.STATUS_HISTORY (order_id, old_status_id, new_status_id)
        VALUES (NEW.order_id, NULL, NEW.status_id);
    ELSIF (TG_OP = 'UPDATE' AND NEW.status_id <> OLD.status_id) THEN
        INSERT INTO food_app.STATUS_HISTORY (order_id, old_status_id, new_status_id)
        VALUES (NEW.order_id, OLD.status_id, NEW.status_id);
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_log_status_change
AFTER INSERT OR UPDATE ON food_app.FOOD_ORDER
FOR EACH ROW
EXECUTE FUNCTION food_app.f_log_status_change();

CREATE OR REPLACE FUNCTION food_app.f_przelicz_kwote_zamowienia()
RETURNS TRIGGER AS $$
DECLARE
    v_suma_pozycji DECIMAL(10, 2);
    v_zamowienie_id INT;
BEGIN
    IF (TG_OP = 'DELETE') THEN
        v_zamowienie_id := OLD.order_id;
    ELSE
        v_zamowienie_id := NEW.order_id;
    END IF;
    
    SELECT COALESCE(SUM(quantity * price_at_order_time), 0.00)
    INTO v_suma_pozycji
    FROM food_app.ORDER_CONTENTS
    WHERE order_id = v_zamowienie_id;
    
    UPDATE food_app.FOOD_ORDER
    SET total_amount = v_suma_pozycji
    WHERE order_id = v_zamowienie_id;
    
    RETURN NULL;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_przelicz_kwote
AFTER INSERT OR UPDATE OR DELETE ON food_app.ORDER_CONTENTS
FOR EACH ROW
EXECUTE FUNCTION food_app.f_przelicz_kwote_zamowienia();

-- 4. FUNKCJA SKŁADANIA ZAMÓWIENIA
CREATE OR REPLACE FUNCTION food_app.f_zloz_zamowienie(
    p_customer_id INT,
    p_address_id INT,
    p_restaurant_id INT,
    p_special_notes TEXT,
    p_payment_method VARCHAR(255),
    p_pozycje_zamowienia JSONB
)
RETURNS INT AS $$
DECLARE
    v_order_id INT;
    v_status_oczekuje INT;
    v_min_wartosc DECIMAL(10, 2);
    v_suma_pozycji DECIMAL(10, 2) := 0.00;
    pozycja RECORD;
    v_cena_dania DECIMAL(10, 2);
BEGIN
    SELECT order_status_id INTO v_status_oczekuje
    FROM food_app.ORDER_STATUS WHERE status_name = 'Oczekuje na przyjęcie';
    
    IF v_status_oczekuje IS NULL THEN
        RAISE EXCEPTION 'Błąd krytyczny: Brak statusu "Oczekuje na przyjęcie" w tabeli ORDER_STATUS.';
    END IF;
    
    INSERT INTO food_app.FOOD_ORDER
    (customer_id, address_id, restaurant_id, status_id, payment_method, special_notes)
    VALUES
    (p_customer_id, p_address_id, p_restaurant_id, v_status_oczekuje, p_payment_method, p_special_notes)
    RETURNING order_id INTO v_order_id;
    
    FOR pozycja IN
        SELECT * FROM jsonb_to_recordset(p_pozycje_zamowienia)
        AS x(dish_id INT, quantity INT)
    LOOP
        SELECT price INTO v_cena_dania
        FROM food_app.DISH
        WHERE dish_id = pozycja.dish_id;
        
        INSERT INTO food_app.ORDER_CONTENTS
        (order_id, dish_id, quantity, price_at_order_time)
        VALUES
        (v_order_id, pozycja.dish_id, pozycja.quantity, v_cena_dania);
        
        v_suma_pozycji := v_suma_pozycji + (v_cena_dania * pozycja.quantity);
    END LOOP;
    
    SELECT minimum_order_value INTO v_min_wartosc
    FROM food_app.RESTAURANT
    WHERE restaurant_id = p_restaurant_id;
    
    IF v_suma_pozycji < v_min_wartosc THEN
        RAISE EXCEPTION 'Minimalna kwota zamówienia (%.2f) nie została osiągnięta. Twoje zamówienie (%.2f) zostało anulowane.',
            v_min_wartosc, v_suma_pozycji;
    END IF;
    
    RETURN v_order_id;
END;
$$ LANGUAGE plpgsql;

-- 5. DANE TESTOWE
INSERT INTO CUSTOMER (first_name, last_name, phone_number) VALUES
('Jan', 'Kowalski', '500100200'),
('Anna', 'Nowak', '501200300');

INSERT INTO OWNER (name) VALUES
('Mario Rossi'),
('Kenji Tanaka');

INSERT INTO ADDRESS (street, city, postal_code, additional_info) VALUES
('Słoneczna 15/8', 'Warszawa', '00-001', 'Proszę dzwonić domofonem'),
('Włoska 1', 'Warszawa', '00-002', 'Adres Pizzerii Mario'),
('Japońska 5', 'Warszawa', '00-003', 'Adres Sushi Master');

INSERT INTO CUSTOMER_ADDRESS (customer_id, address_id) VALUES
(1, 1);

INSERT INTO COURIER (first_name, last_name, phone_number, courier_status_id) VALUES
('Adam', 'Szybki', '600700800',
 (SELECT courier_status_id FROM COURIER_STATUS WHERE status_name = 'Dostępny'));

INSERT INTO RESTAURANT
(owner_id, address_id, name, opening_hours, minimum_order_value, delivery_zone)
VALUES
(
    (SELECT owner_id FROM OWNER WHERE name = 'Mario Rossi'),
    (SELECT address_id FROM ADDRESS WHERE street = 'Włoska 1'),
    'Pizzeria Mario',
    '10:00-22:00',
    35.00,
    'Centrum'
),
(
    (SELECT owner_id FROM OWNER WHERE name = 'Kenji Tanaka'),
    (SELECT address_id FROM ADDRESS WHERE street = 'Japońska 5'),
    'Sushi Master',
    '12:00-23:00',
    80.00,
    'Centrum, Mokotów'
);

INSERT INTO RESTAURANT_CUISINECATEGORY (restaurant_id, cuisine_category_id) VALUES
(1, (SELECT cuisine_category_id FROM CUISINE_CATEGORY WHERE name = 'Włoska')),
(2, (SELECT cuisine_category_id FROM CUISINE_CATEGORY WHERE name = 'Japońska'));

INSERT INTO DISH (restaurant_id, menu_category_id, name, price) VALUES
(1, (SELECT menu_category_id FROM MENU_CATEGORY WHERE name = 'Pizza'), 'Margherita', 25.00),
(1, (SELECT menu_category_id FROM MENU_CATEGORY WHERE name = 'Pizza'), 'Pepperoni', 30.00),
(1, (SELECT menu_category_id FROM MENU_CATEGORY WHERE name = 'Napoje'), 'Coca-Cola', 6.00),
(2, (SELECT menu_category_id FROM MENU_CATEGORY WHERE name = 'Desery'), 'Sushi Futomaki', 45.00);

-- Zamówienie testowe
INSERT INTO FOOD_ORDER
(customer_id, address_id, restaurant_id, status_id, courier_id, total_amount, payment_method, special_notes)
VALUES
(
    1,
    1,
    1,
    (SELECT order_status_id FROM ORDER_STATUS WHERE status_name = 'Dostarczone'),
    1,
    37.00,
    'Karta przy odbiorze',
    'Testowe zamówienie historyczne'
);

INSERT INTO ORDER_CONTENTS (order_id, dish_id, quantity, price_at_order_time)
VALUES
(1, 1, 1, 25.00),
(1, 3, 2, 6.00);

INSERT INTO RATING
(order_id, customer_id, restaurant_id, courier_id, rating_value, comment)
VALUES
(
    1,
    1,
    1,
    1,
    5,
    'Wszystko super!'
);