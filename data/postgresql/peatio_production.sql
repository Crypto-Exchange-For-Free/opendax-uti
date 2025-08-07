CREATE DATABASE  IF NOT EXISTS `peatio_production` /*!40100 DEFAULT CHARACTER SET utf8mb3 */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `peatio_production`;
-- MySQL dump 10.13  Distrib 8.0.34, for Win64 (x86_64)
--
-- Host: 109.236.90.63    Database: peatio_production
-- ------------------------------------------------------
-- Server version	8.0.41

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `accounts`
--

DROP TABLE IF EXISTS `accounts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `accounts` (
  `member_id` bigint NOT NULL,
  `currency_id` varchar(10) NOT NULL,
  `balance` decimal(34,18) NOT NULL DEFAULT '0.000000000000000000',
  `locked` decimal(34,18) NOT NULL DEFAULT '0.000000000000000000',
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`currency_id`,`member_id`),
  UNIQUE KEY `index_accounts_on_currency_id_and_member_id` (`currency_id`,`member_id`),
  KEY `index_accounts_on_member_id` (`member_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `adjustments`
--

DROP TABLE IF EXISTS `adjustments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `adjustments` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `reason` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `creator_id` bigint NOT NULL,
  `validator_id` bigint DEFAULT NULL,
  `amount` decimal(34,18) NOT NULL,
  `asset_account_code` smallint unsigned NOT NULL,
  `receiving_account_number` varchar(64) NOT NULL,
  `currency_id` varchar(255) NOT NULL,
  `category` tinyint NOT NULL,
  `state` tinyint NOT NULL,
  `created_at` datetime(3) NOT NULL,
  `updated_at` datetime(3) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `index_adjustments_on_currency_id` (`currency_id`),
  KEY `index_adjustments_on_currency_id_and_state` (`currency_id`,`state`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ar_internal_metadata`
--

DROP TABLE IF EXISTS `ar_internal_metadata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ar_internal_metadata` (
  `key` varchar(255) NOT NULL,
  `value` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `assets`
--

DROP TABLE IF EXISTS `assets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `assets` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `code` int NOT NULL,
  `currency_id` varchar(255) NOT NULL,
  `reference_type` varchar(255) DEFAULT NULL,
  `reference_id` bigint DEFAULT NULL,
  `debit` decimal(34,18) NOT NULL DEFAULT '0.000000000000000000',
  `credit` decimal(34,18) NOT NULL DEFAULT '0.000000000000000000',
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `index_assets_on_currency_id` (`currency_id`),
  KEY `index_assets_on_reference_type_and_reference_id` (`reference_type`,`reference_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `beneficiaries`
--

DROP TABLE IF EXISTS `beneficiaries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `beneficiaries` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `member_id` bigint NOT NULL,
  `currency_id` varchar(10) NOT NULL,
  `name` varchar(64) NOT NULL,
  `description` varchar(255) DEFAULT '',
  `data_encrypted` varchar(1024) DEFAULT NULL,
  `pin` mediumint unsigned NOT NULL,
  `sent_at` datetime DEFAULT NULL,
  `state` tinyint unsigned NOT NULL DEFAULT '0',
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `index_beneficiaries_on_member_id` (`member_id`),
  KEY `index_beneficiaries_on_currency_id` (`currency_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `blockchains`
--

DROP TABLE IF EXISTS `blockchains`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `blockchains` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `key` varchar(255) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `client` varchar(255) NOT NULL,
  `server` varchar(255) DEFAULT NULL,
  `height` bigint NOT NULL,
  `explorer_address` varchar(255) DEFAULT NULL,
  `explorer_transaction` varchar(255) DEFAULT NULL,
  `min_confirmations` int NOT NULL DEFAULT '6',
  `status` varchar(255) NOT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `index_blockchains_on_key` (`key`),
  KEY `index_blockchains_on_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `currencies`
--

DROP TABLE IF EXISTS `currencies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `currencies` (
  `id` varchar(10) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `description` text,
  `homepage` varchar(255) DEFAULT NULL,
  `blockchain_key` varchar(32) DEFAULT NULL,
  `parent_id` varchar(255) DEFAULT NULL,
  `type` varchar(30) NOT NULL DEFAULT 'coin',
  `deposit_fee` decimal(34,18) NOT NULL DEFAULT '0.000000000000000000',
  `min_deposit_amount` decimal(34,18) NOT NULL DEFAULT '0.000000000000000000',
  `min_collection_amount` decimal(34,18) NOT NULL DEFAULT '0.000000000000000000',
  `withdraw_fee` decimal(34,18) NOT NULL DEFAULT '0.000000000000000000',
  `min_withdraw_amount` decimal(34,18) NOT NULL DEFAULT '0.000000000000000000',
  `withdraw_limit_24h` decimal(34,18) NOT NULL DEFAULT '0.000000000000000000',
  `withdraw_limit_72h` decimal(34,18) NOT NULL DEFAULT '0.000000000000000000',
  `position` int NOT NULL,
  `options` json DEFAULT NULL,
  `visible` tinyint(1) NOT NULL DEFAULT '1',
  `deposit_enabled` tinyint(1) NOT NULL DEFAULT '1',
  `withdrawal_enabled` tinyint(1) NOT NULL DEFAULT '1',
  `base_factor` bigint NOT NULL DEFAULT '1',
  `precision` tinyint NOT NULL DEFAULT '8',
  `icon_url` varchar(255) DEFAULT NULL,
  `price` decimal(34,18) NOT NULL DEFAULT '1.0000000000000000',
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `index_currencies_on_visible` (`visible`),
  KEY `index_currencies_on_position` (`position`),
  KEY `index_currencies_on_parent_id` (`parent_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `currencies_wallets`
--

DROP TABLE IF EXISTS `currencies_wallets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `currencies_wallets` (
  `currency_id` varchar(255) DEFAULT NULL,
  `wallet_id` bigint DEFAULT NULL,
  UNIQUE KEY `index_currencies_wallets_on_currency_id_and_wallet_id` (`currency_id`,`wallet_id`),
  KEY `index_currencies_wallets_on_currency_id` (`currency_id`),
  KEY `index_currencies_wallets_on_wallet_id` (`wallet_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `deposits`
--

DROP TABLE IF EXISTS `deposits`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `deposits` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `member_id` bigint NOT NULL,
  `currency_id` varchar(10) NOT NULL,
  `amount` decimal(34,18) NOT NULL,
  `fee` decimal(34,18) NOT NULL,
  `address` varchar(512) DEFAULT NULL,
  `from_addresses` text,
  `txid` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
  `txout` int DEFAULT NULL,
  `aasm_state` varchar(30) NOT NULL,
  `block_number` int DEFAULT NULL,
  `type` varchar(30) NOT NULL,
  `transfer_type` int DEFAULT NULL,
  `tid` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `spread` varchar(1000) DEFAULT NULL,
  `created_at` datetime(3) NOT NULL,
  `updated_at` datetime(3) NOT NULL,
  `completed_at` datetime(3) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `index_deposits_on_currency_id_and_txid_and_txout` (`currency_id`,`txid`,`txout`),
  KEY `index_deposits_on_currency_id` (`currency_id`),
  KEY `index_deposits_on_type` (`type`),
  KEY `index_deposits_on_member_id_and_txid` (`member_id`,`txid`),
  KEY `index_deposits_on_aasm_state_and_member_id_and_currency_id` (`aasm_state`,`member_id`,`currency_id`),
  KEY `index_deposits_on_tid` (`tid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `engines`
--

DROP TABLE IF EXISTS `engines`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `engines` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `driver` varchar(255) NOT NULL,
  `uid` varchar(255) DEFAULT NULL,
  `url` varchar(255) DEFAULT NULL,
  `key_encrypted` varchar(255) DEFAULT NULL,
  `secret_encrypted` varchar(255) DEFAULT NULL,
  `data_encrypted` varchar(1024) DEFAULT NULL,
  `state` int NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `expenses`
--

DROP TABLE IF EXISTS `expenses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `expenses` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `code` int NOT NULL,
  `currency_id` varchar(255) NOT NULL,
  `reference_type` varchar(255) DEFAULT NULL,
  `reference_id` bigint DEFAULT NULL,
  `debit` decimal(34,18) NOT NULL DEFAULT '0.000000000000000000',
  `credit` decimal(34,18) NOT NULL DEFAULT '0.000000000000000000',
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `index_expenses_on_currency_id` (`currency_id`),
  KEY `index_expenses_on_reference_type_and_reference_id` (`reference_type`,`reference_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `internal_transfers`
--

DROP TABLE IF EXISTS `internal_transfers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `internal_transfers` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `currency_id` varchar(255) NOT NULL,
  `amount` decimal(34,18) NOT NULL,
  `sender_id` bigint NOT NULL,
  `receiver_id` bigint NOT NULL,
  `state` int NOT NULL DEFAULT '1',
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jobs` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `pointer` int unsigned DEFAULT NULL,
  `counter` int DEFAULT NULL,
  `data` json DEFAULT NULL,
  `error_code` tinyint unsigned NOT NULL DEFAULT '255',
  `error_message` varchar(255) DEFAULT NULL,
  `started_at` datetime DEFAULT NULL,
  `finished_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `liabilities`
--

DROP TABLE IF EXISTS `liabilities`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `liabilities` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `code` int NOT NULL,
  `currency_id` varchar(255) NOT NULL,
  `member_id` bigint DEFAULT NULL,
  `reference_type` varchar(255) DEFAULT NULL,
  `reference_id` bigint DEFAULT NULL,
  `debit` decimal(34,18) NOT NULL DEFAULT '0.000000000000000000',
  `credit` decimal(34,18) NOT NULL DEFAULT '0.000000000000000000',
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `index_liabilities_on_currency_id` (`currency_id`),
  KEY `index_liabilities_on_member_id` (`member_id`),
  KEY `index_liabilities_on_reference_type_and_reference_id` (`reference_type`,`reference_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `markets`
--

DROP TABLE IF EXISTS `markets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `markets` (
  `id` varchar(20) NOT NULL,
  `base_unit` varchar(10) NOT NULL,
  `quote_unit` varchar(10) NOT NULL,
  `engine_id` bigint NOT NULL,
  `amount_precision` tinyint NOT NULL DEFAULT '4',
  `price_precision` tinyint NOT NULL DEFAULT '4',
  `min_price` decimal(34,18) NOT NULL DEFAULT '0.0000000000000000',
  `max_price` decimal(34,18) NOT NULL DEFAULT '0.0000000000000000',
  `min_amount` decimal(34,18) NOT NULL DEFAULT '0.0000000000000000',
  `position` int NOT NULL,
  `data` json DEFAULT NULL,
  `state` varchar(32) NOT NULL DEFAULT 'enabled',
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `index_markets_on_base_unit_and_quote_unit` (`base_unit`,`quote_unit`),
  KEY `index_markets_on_base_unit` (`base_unit`),
  KEY `index_markets_on_quote_unit` (`quote_unit`),
  KEY `index_markets_on_position` (`position`),
  KEY `index_markets_on_engine_id` (`engine_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `members`
--

DROP TABLE IF EXISTS `members`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `members` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `uid` varchar(32) NOT NULL,
  `email` varchar(255) NOT NULL,
  `level` int NOT NULL,
  `role` varchar(16) NOT NULL,
  `group` varchar(32) NOT NULL DEFAULT 'vip-0',
  `state` varchar(16) NOT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  `username` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `index_members_on_email` (`email`),
  UNIQUE KEY `index_members_on_uid` (`uid`),
  UNIQUE KEY `index_members_on_username` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `operations_accounts`
--

DROP TABLE IF EXISTS `operations_accounts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `operations_accounts` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `code` mediumint NOT NULL,
  `type` varchar(10) NOT NULL,
  `kind` varchar(30) NOT NULL,
  `currency_type` varchar(10) NOT NULL,
  `description` varchar(100) DEFAULT NULL,
  `scope` varchar(10) NOT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `index_operations_accounts_on_code` (`code`),
  UNIQUE KEY `index_operations_accounts_on_type_and_kind_and_currency_type` (`type`,`kind`,`currency_type`),
  KEY `index_operations_accounts_on_type` (`type`),
  KEY `index_operations_accounts_on_currency_type` (`currency_type`),
  KEY `index_operations_accounts_on_scope` (`scope`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `uuid` varbinary(16) NOT NULL,
  `remote_id` varchar(255) DEFAULT NULL,
  `bid` varchar(10) NOT NULL,
  `ask` varchar(10) NOT NULL,
  `market_id` varchar(20) NOT NULL,
  `price` decimal(34,18) DEFAULT NULL,
  `volume` decimal(34,18) NOT NULL,
  `origin_volume` decimal(34,18) NOT NULL,
  `maker_fee` decimal(19,18) NOT NULL DEFAULT '0.000000000000000000',
  `taker_fee` decimal(19,18) NOT NULL DEFAULT '0.000000000000000000',
  `state` int NOT NULL,
  `type` varchar(8) NOT NULL,
  `member_id` bigint NOT NULL,
  `ord_type` varchar(30) NOT NULL,
  `locked` decimal(34,18) NOT NULL DEFAULT '0.000000000000000000',
  `origin_locked` decimal(34,18) NOT NULL DEFAULT '0.000000000000000000',
  `funds_received` decimal(34,18) DEFAULT '0.000000000000000000',
  `trades_count` int NOT NULL DEFAULT '0',
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `index_orders_on_uuid` (`uuid`),
  KEY `index_orders_on_member_id` (`member_id`) USING BTREE,
  KEY `index_orders_on_state` (`state`) USING BTREE,
  KEY `index_orders_on_type_and_state_and_member_id` (`type`,`state`,`member_id`),
  KEY `index_orders_on_type_and_state_and_market_id` (`type`,`state`,`market_id`),
  KEY `index_orders_on_type_and_market_id` (`type`,`market_id`),
  KEY `index_orders_on_type_and_member_id` (`type`,`member_id`),
  KEY `index_orders_on_updated_at` (`updated_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `payment_addresses`
--

DROP TABLE IF EXISTS `payment_addresses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment_addresses` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `member_id` bigint DEFAULT NULL,
  `wallet_id` bigint DEFAULT NULL,
  `address` varchar(512) DEFAULT NULL,
  `remote` tinyint(1) NOT NULL DEFAULT '0',
  `secret_encrypted` varchar(255) DEFAULT NULL,
  `details_encrypted` varchar(1024) DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `index_payment_addresses_on_member_id` (`member_id`),
  KEY `index_payment_addresses_on_wallet_id` (`wallet_id`),
  KEY `index_payment_addresses_on_address` (`address`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `refunds`
--

DROP TABLE IF EXISTS `refunds`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `refunds` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `deposit_id` bigint NOT NULL,
  `state` varchar(30) NOT NULL,
  `address` varchar(255) NOT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `index_refunds_on_deposit_id` (`deposit_id`),
  KEY `index_refunds_on_state` (`state`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `revenues`
--

DROP TABLE IF EXISTS `revenues`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `revenues` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `code` int NOT NULL,
  `currency_id` varchar(255) NOT NULL,
  `member_id` bigint DEFAULT NULL,
  `reference_type` varchar(255) DEFAULT NULL,
  `reference_id` bigint DEFAULT NULL,
  `debit` decimal(34,18) NOT NULL DEFAULT '0.0000000000000000',
  `credit` decimal(34,18) NOT NULL DEFAULT '0.0000000000000000',
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `index_revenues_on_currency_id` (`currency_id`),
  KEY `index_revenues_on_reference_type_and_reference_id` (`reference_type`,`reference_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `schema_migrations`
--

DROP TABLE IF EXISTS `schema_migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `schema_migrations` (
  `version` varchar(255) NOT NULL,
  PRIMARY KEY (`version`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `stats_member_pnl`
--

DROP TABLE IF EXISTS `stats_member_pnl`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stats_member_pnl` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `member_id` bigint NOT NULL,
  `pnl_currency_id` varchar(10) NOT NULL,
  `currency_id` varchar(10) NOT NULL,
  `total_credit` decimal(48,16) DEFAULT '0.0000000000000000',
  `total_credit_fees` decimal(48,16) DEFAULT '0.0000000000000000',
  `total_debit_fees` decimal(48,16) DEFAULT '0.0000000000000000',
  `total_debit` decimal(48,16) DEFAULT '0.0000000000000000',
  `total_credit_value` decimal(48,16) DEFAULT '0.0000000000000000',
  `total_debit_value` decimal(48,16) DEFAULT '0.0000000000000000',
  `total_balance_value` decimal(48,16) DEFAULT '0.0000000000000000',
  `average_balance_price` decimal(48,16) DEFAULT '0.0000000000000000',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `index_currency_ids_and_member_id` (`pnl_currency_id`,`currency_id`,`member_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `stats_member_pnl_idx`
--

DROP TABLE IF EXISTS `stats_member_pnl_idx`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stats_member_pnl_idx` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `pnl_currency_id` varchar(10) NOT NULL,
  `currency_id` varchar(10) NOT NULL,
  `reference_type` varchar(255) NOT NULL,
  `last_id` bigint DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `index_currency_ids_and_type` (`pnl_currency_id`,`currency_id`,`reference_type`),
  KEY `index_currency_ids_and_last_id` (`pnl_currency_id`,`currency_id`,`last_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trades`
--

DROP TABLE IF EXISTS `trades`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `trades` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `price` decimal(34,18) NOT NULL,
  `amount` decimal(34,18) NOT NULL,
  `total` decimal(34,18) NOT NULL DEFAULT '0.0000000000000000',
  `maker_order_id` bigint NOT NULL,
  `taker_order_id` bigint NOT NULL,
  `market_id` varchar(20) NOT NULL,
  `maker_id` bigint NOT NULL,
  `taker_id` bigint NOT NULL,
  `taker_type` varchar(20) NOT NULL DEFAULT '',
  `created_at` datetime(3) NOT NULL,
  `updated_at` datetime(3) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `index_trades_on_maker_order_id` (`maker_order_id`) USING BTREE,
  KEY `index_trades_on_taker_order_id` (`taker_order_id`) USING BTREE,
  KEY `index_trades_on_market_id_and_created_at` (`market_id`,`created_at`),
  KEY `index_trades_on_created_at` (`created_at`),
  KEY `index_trades_on_maker_id` (`maker_id`),
  KEY `index_trades_on_taker_id` (`taker_id`),
  KEY `index_trades_on_taker_type` (`taker_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `trading_fees`
--

DROP TABLE IF EXISTS `trading_fees`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `trading_fees` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `market_id` varchar(20) NOT NULL DEFAULT 'any',
  `group` varchar(32) NOT NULL DEFAULT 'any',
  `maker` decimal(7,6) NOT NULL DEFAULT '0.000000',
  `taker` decimal(7,6) NOT NULL DEFAULT '0.000000',
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `index_trading_fees_on_market_id_and_group` (`market_id`,`group`),
  KEY `index_trading_fees_on_market_id` (`market_id`),
  KEY `index_trading_fees_on_group` (`group`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `transactions`
--

DROP TABLE IF EXISTS `transactions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `transactions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `currency_id` varchar(255) NOT NULL,
  `reference_type` varchar(255) DEFAULT NULL,
  `reference_id` bigint DEFAULT NULL,
  `txid` varchar(255) DEFAULT NULL,
  `from_address` varchar(255) DEFAULT NULL,
  `to_address` varchar(255) DEFAULT NULL,
  `amount` decimal(34,18) NOT NULL DEFAULT '0.0000000000000000',
  `block_number` int DEFAULT NULL,
  `txout` int DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `options` json DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `index_transactions_on_currency_id_and_txid` (`currency_id`,`txid`),
  KEY `index_transactions_on_reference_type_and_reference_id` (`reference_type`,`reference_id`),
  KEY `index_transactions_on_txid` (`txid`),
  KEY `index_transactions_on_currency_id` (`currency_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `transfers`
--

DROP TABLE IF EXISTS `transfers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `transfers` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `key` varchar(30) NOT NULL,
  `category` tinyint NOT NULL,
  `description` varchar(255) DEFAULT '',
  `created_at` datetime(3) NOT NULL,
  `updated_at` datetime(3) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `index_transfers_on_key` (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `triggers`
--

DROP TABLE IF EXISTS `triggers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `triggers` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `order_id` bigint NOT NULL,
  `order_type` tinyint unsigned NOT NULL,
  `value` varbinary(128) NOT NULL,
  `state` tinyint unsigned NOT NULL DEFAULT '0',
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `index_triggers_on_order_id` (`order_id`),
  KEY `index_triggers_on_order_type` (`order_type`),
  KEY `index_triggers_on_state` (`state`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `wallets`
--

DROP TABLE IF EXISTS `wallets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wallets` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `blockchain_key` varchar(32) DEFAULT NULL,
  `name` varchar(64) DEFAULT NULL,
  `address` varchar(255) NOT NULL,
  `kind` int NOT NULL,
  `gateway` varchar(20) NOT NULL DEFAULT '',
  `settings_encrypted` varchar(1024) DEFAULT NULL,
  `balance` json DEFAULT NULL,
  `max_balance` decimal(34,18) NOT NULL DEFAULT '0.000000000000000000',
  `status` varchar(32) DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `index_wallets_on_status` (`status`),
  KEY `index_wallets_on_kind` (`kind`),
  KEY `index_wallets_on_kind_and_currency_id_and_status` (`kind`,`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `whitelisted_smart_contracts`
--

DROP TABLE IF EXISTS `whitelisted_smart_contracts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `whitelisted_smart_contracts` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `description` varchar(255) DEFAULT NULL,
  `address` varchar(255) NOT NULL,
  `state` varchar(30) NOT NULL,
  `blockchain_key` varchar(32) NOT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `index_whitelisted_smart_contracts_on_address_and_blockchain_key` (`address`,`blockchain_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `withdraw_limits`
--

DROP TABLE IF EXISTS `withdraw_limits`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `withdraw_limits` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `group` varchar(32) NOT NULL DEFAULT 'any',
  `kyc_level` varchar(32) NOT NULL DEFAULT 'any',
  `limit_24_hour` decimal(34,18) NOT NULL DEFAULT '0.0000000000000000',
  `limit_1_month` decimal(34,18) NOT NULL DEFAULT '0.0000000000000000',
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `index_withdraw_limits_on_group_and_kyc_level` (`group`,`kyc_level`),
  KEY `index_withdraw_limits_on_group` (`group`),
  KEY `index_withdraw_limits_on_kyc_level` (`kyc_level`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `withdraws`
--

DROP TABLE IF EXISTS `withdraws`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `withdraws` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `member_id` bigint NOT NULL,
  `beneficiary_id` bigint DEFAULT NULL,
  `currency_id` varchar(10) NOT NULL,
  `amount` decimal(34,18) NOT NULL,
  `fee` decimal(34,18) NOT NULL,
  `txid` varchar(128) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL,
  `aasm_state` varchar(30) NOT NULL,
  `block_number` int DEFAULT NULL,
  `sum` decimal(34,18) NOT NULL,
  `type` varchar(30) NOT NULL,
  `transfer_type` int DEFAULT NULL,
  `tid` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `rid` varchar(512) NOT NULL,
  `note` varchar(256) DEFAULT NULL,
  `metadata` json DEFAULT NULL,
  `error` json DEFAULT NULL,
  `created_at` datetime(3) NOT NULL,
  `updated_at` datetime(3) NOT NULL,
  `completed_at` datetime(3) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `index_withdraws_on_currency_id_and_txid` (`currency_id`,`txid`),
  KEY `index_withdraws_on_currency_id` (`currency_id`),
  KEY `index_withdraws_on_aasm_state` (`aasm_state`),
  KEY `index_withdraws_on_member_id` (`member_id`),
  KEY `index_withdraws_on_type` (`type`),
  KEY `index_withdraws_on_tid` (`tid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-05-24 21:50:29
