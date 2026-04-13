-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema store_dev
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema store_dev
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `store_dev` DEFAULT CHARACTER SET utf8 ;
USE `store_dev` ;

-- -----------------------------------------------------
-- Table `store_dev`.`clients`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `store_dev`.`clients` (
  `client_id` INT NOT NULL AUTO_INCREMENT,
  `first_name` VARCHAR(45) NULL,
  `last_name` VARCHAR(45) NULL,
  `email` VARCHAR(45) NULL,
  `birth_date` DATE NULL,
  `points` SMALLINT NULL,
  PRIMARY KEY (`client_id`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `store_dev`.`orders`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `store_dev`.`orders` (
  `order_id` INT NOT NULL AUTO_INCREMENT,
  `order_date` DATE NULL,
  `status` VARCHAR(45) NULL,
  `comment` VARCHAR(45) NULL,
  `arrival_date` DATE NULL,
  `client_id` INT NOT NULL,
  PRIMARY KEY (`order_id`, `client_id`),
  INDEX `fk_orders_clients_idx` (`client_id` ASC) VISIBLE,
  CONSTRAINT `fk_orders_clients`
    FOREIGN KEY (`client_id`)
    REFERENCES `store_dev`.`clients` (`client_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;



INSERT INTO clients (first_name,last_name,email,birth_date,points)
VALUES ("john","heckins","johnheckins@test.all","1999-08-01",500),
("dave","globgolab","biggamer772@test.all","2004-08-01",50),
("jeffery","einstein","eintein@test.all","2003-08-01",4000),
("wiggers","john","hulabaaloo222@test.all","2020-08-01",300);

INSERT INTO orders (order_date,status,comment,arrival_date,client_id)
VALUES ("2000-11-09","lost in transit","we hit the fucking north tower","2001-09-11",3),
("1833-04-08","arrived","i dont know man","2026-01-01",1),
("2026-04-10","its in the straight of hormuz","they blew up the ship","2026-04-11",3),
("2020-01-01","arrived","succesful delivery","2020-02-11",2),
("2000-11-9","lost in transit","we got lost in arctic","2000-9-11",3),
("2005-02-09","arrived","succesful delivery","2006-04-11",2),
("0002-06-15","arrived?","huh?","2025-03-12",1);