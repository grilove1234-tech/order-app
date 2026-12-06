CREATE TABLE IF NOT EXISTS menus(id SERIAL PRIMARY KEY,name TEXT NOT NULL UNIQUE,description TEXT NOT NULL,price INTEGER NOT NULL CHECK(price>=0),image_url TEXT NOT NULL,stock_quantity INTEGER NOT NULL CHECK(stock_quantity>=0));
CREATE TABLE IF NOT EXISTS options(id SERIAL PRIMARY KEY,menu_id INTEGER NOT NULL REFERENCES menus(id),name TEXT NOT NULL,price INTEGER NOT NULL CHECK(price>=0),UNIQUE(menu_id,name));
CREATE TABLE IF NOT EXISTS orders(id SERIAL PRIMARY KEY,created_at TIMESTAMPTZ NOT NULL DEFAULT now(),status TEXT NOT NULL DEFAULT '주문 접수' CHECK(status IN ('주문 접수','제조 중','제조 완료')),total INTEGER NOT NULL CHECK(total>=0));
CREATE TABLE IF NOT EXISTS order_items(id SERIAL PRIMARY KEY,order_id INTEGER NOT NULL REFERENCES orders(id),menu_id INTEGER NOT NULL REFERENCES menus(id),menu_name TEXT NOT NULL,quantity INTEGER NOT NULL CHECK(quantity>0),options JSONB NOT NULL,unit_price INTEGER NOT NULL CHECK(unit_price>=0));
INSERT INTO menus(name,description,price,image_url,stock_quantity) VALUES
('아메리카노(ICE)','시원하고 깔끔한 아이스 아메리카노',4000,'/americano-ice.jpg',50),
('아메리카노(HOT)','따뜻하고 깊은 풍미의 아메리카노',4000,'/americano-hot.jpg',50),
('카페라떼','부드러운 우유와 에스프레소의 조화',4500,'/caffe-latte.jpg',50)
ON CONFLICT(name) DO NOTHING;
INSERT INTO options(menu_id,name,price) SELECT m.id,o.name,o.price FROM menus m CROSS JOIN (VALUES ('샷 추가',500),('시럽 추가',300)) AS o(name,price) ON CONFLICT(menu_id,name) DO NOTHING;
