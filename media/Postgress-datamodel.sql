CREATE TABLE "Material" (
  "id" SERIAL PRIMARY KEY,
  "type" varchar(2),
  "name" varchar(200),
  "chemical_formula" varchar(200)
);

CREATE TABLE "Recipe" (
  "id" SERIAL PRIMARY KEY,
  "name" varchar,
  "tag" varchar,
  "img_link" link,
  "creation_date" date
);

CREATE TABLE "Steps" (
  "id" SERIAL PRIMARY KEY,
  "recipe_id" int,
  "text" varchar(100)
);

CREATE TABLE "Supply" (
  "id" SERIAL PRIMARY KEY,
  "recipe" int,
  "position" int,
  "material" int,
  "value" int,
  "type" varchar(2)
);

ALTER TABLE "Steps" ADD FOREIGN KEY ("recipe_id") REFERENCES "Recipe" ("id");

ALTER TABLE "Supply" ADD FOREIGN KEY ("recipe") REFERENCES "Recipe" ("id");

ALTER TABLE "Supply" ADD FOREIGN KEY ("material") REFERENCES "Material" ("id");
