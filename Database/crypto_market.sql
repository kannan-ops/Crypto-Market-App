-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 28, 2026 at 09:10 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `crypto_market`
--

-- --------------------------------------------------------

--
-- Table structure for table `coins`
--

CREATE TABLE `coins` (
  `id` int(11) NOT NULL,
  `coin_gecko_id` varchar(255) NOT NULL,
  `symbol` varchar(50) NOT NULL,
  `name` varchar(255) NOT NULL,
  `image` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `coins`
--

INSERT INTO `coins` (`id`, `coin_gecko_id`, `symbol`, `name`, `image`, `created_at`, `updated_at`) VALUES
(1, 'bitcoin', 'BTC', 'Bitcoin', 'https://coin-images.coingecko.com/coins/images/1/large/bitcoin.png?1696501400', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(2, 'ethereum', 'ETH', 'Ethereum', 'https://coin-images.coingecko.com/coins/images/279/large/ethereum.png?1696501628', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(3, 'tether', 'USDT', 'Tether', 'https://coin-images.coingecko.com/coins/images/325/large/Tether.png?1696501661', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(4, 'binancecoin', 'BNB', 'BNB', 'https://coin-images.coingecko.com/coins/images/825/large/bnb-icon2_2x.png?1696501970', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(5, 'ripple', 'XRP', 'XRP', 'https://coin-images.coingecko.com/coins/images/44/large/xrp-symbol-white-128.png?1696501442', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(6, 'usd-coin', 'USDC', 'USDC', 'https://coin-images.coingecko.com/coins/images/6319/large/USDC.png?1769615602', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(7, 'solana', 'SOL', 'Solana', 'https://coin-images.coingecko.com/coins/images/4128/large/solana.png?1718769756', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(8, 'tron', 'TRX', 'TRON', 'https://coin-images.coingecko.com/coins/images/1094/large/photo_2026-04-13_09-59-16.png?1776048311', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(9, 'figure-heloc', 'FIGR_HELOC', 'Figure Heloc', 'https://coin-images.coingecko.com/coins/images/68480/large/figure.png?1755863954', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(10, 'hyperliquid', 'HYPE', 'Hyperliquid', 'https://coin-images.coingecko.com/coins/images/50882/large/hyperliquid.jpg?1729431300', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(11, 'dogecoin', 'DOGE', 'Dogecoin', 'https://coin-images.coingecko.com/coins/images/5/large/dogecoin.png?1696501409', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(12, 'zcash', 'ZEC', 'Zcash', 'https://coin-images.coingecko.com/coins/images/486/large/Brandmark-Yellow_%281%29.png?1785810558', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(13, 'rain', 'RAIN', 'Rain', 'https://coin-images.coingecko.com/coins/images/69134/large/Rain_logo_1_.png?1762952191', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(14, 'usds', 'USDS', 'USDS', 'https://coin-images.coingecko.com/coins/images/39926/large/usds.webp?1726666683', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(15, 'chainlink', 'LINK', 'Chainlink', 'https://coin-images.coingecko.com/coins/images/877/large/Chainlink_Logo_500.png?1760023405', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(16, 'leo-token', 'LEO', 'LEO Token', 'https://coin-images.coingecko.com/coins/images/8418/large/leo-token.png?1696508607', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(17, 'whitebit', 'WBT', 'WhiteBIT Coin', 'https://coin-images.coingecko.com/coins/images/27045/large/wbt_token.png?1696526096', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(18, 'monero', 'XMR', 'Monero', 'https://coin-images.coingecko.com/coins/images/69/large/monero_logo.png?1696501460', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(19, 'cardano', 'ADA', 'Cardano', 'https://coin-images.coingecko.com/coins/images/975/large/cardano.png?1696502090', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(20, 'stellar', 'XLM', 'Stellar', 'https://coin-images.coingecko.com/coins/images/100/large/fmpFRHHQ_400x400.jpg?1735231350', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(21, 'bitcoin-cash', 'BCH', 'Bitcoin Cash', 'https://coin-images.coingecko.com/coins/images/780/large/bitcoin-cash-circle.png?1696501932', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(22, 'dai', 'DAI', 'Dai', 'https://coin-images.coingecko.com/coins/images/9956/large/Badge_Dai.png?1696509996', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(23, 'canton-network', 'CC', 'Canton', 'https://coin-images.coingecko.com/coins/images/70468/large/Canton-Ticker_%281%29.png?1762826299', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(24, 'usd1-wlfi', 'USD1', 'USD1', 'https://coin-images.coingecko.com/coins/images/54977/large/USD1_1000x1000_transparent.png?1749297002', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(25, 'ethena-usde', 'USDE', 'Ethena USDe', 'https://coin-images.coingecko.com/coins/images/33613/large/usde.png?1733810059', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(26, 'the-open-network', 'GRAM', 'Gram (prev. Toncoin)', 'https://coin-images.coingecko.com/coins/images/17980/large/Gram_Circular_Badge.png?1781524778', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(27, 'litecoin', 'LTC', 'Litecoin', 'https://coin-images.coingecko.com/coins/images/2/large/litecoin.png?1696501400', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(28, 'hedera-hashgraph', 'HBAR', 'Hedera', 'https://coin-images.coingecko.com/coins/images/3688/large/hbar.png?1696504364', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(29, 'global-dollar', 'USDG', 'Global Dollar', 'https://coin-images.coingecko.com/coins/images/51281/large/GDN_USDG_Token_200x200.png?1730484111', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(30, 'avalanche-2', 'AVAX', 'Avalanche', 'https://coin-images.coingecko.com/coins/images/12559/large/Avalanche_Circle_RedWhite_Trans.png?1696512369', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(31, 'shiba-inu', 'SHIB', 'Shiba Inu', 'https://coin-images.coingecko.com/coins/images/11939/large/shiba.png?1696511800', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(32, 'sui', 'SUI', 'Sui', 'https://coin-images.coingecko.com/coins/images/26375/large/sui-ocean-square.png?1727791290', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(33, 'uniswap', 'UNI', 'Uniswap', 'https://coin-images.coingecko.com/coins/images/12504/large/uniswap-logo.png?1720676669', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(34, 'hashnote-usyc', 'USYC', 'Circle USYC', 'https://coin-images.coingecko.com/coins/images/51054/large/Hashnote_SDYC_200x200.png?1730370965', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(35, 'crypto-com-chain', 'CRO', 'Cronos', 'https://coin-images.coingecko.com/coins/images/7310/large/cro_token_logo.png?1696507599', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(36, 'blackrock-usd-institutional-digital-liquidity-fund', 'BUIDL', 'BlackRock USD Institutional Digital Liquidity Fund', 'https://coin-images.coingecko.com/coins/images/36291/large/blackrock.png?1711013223', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(37, 'tether-gold', 'XAUT', 'Tether Gold', 'https://coin-images.coingecko.com/coins/images/10481/large/logo.png?1774627372', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(38, 'paypal-usd', 'PYUSD', 'PayPal USD', 'https://coin-images.coingecko.com/coins/images/31212/large/PYUSD_Token_Logo_2x.png?1765987788', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(39, 'memecore', 'M', 'MemeCore', 'https://coin-images.coingecko.com/coins/images/53247/large/square-bg-transparent.png?1752637478', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(40, 'near', 'NEAR', 'NEAR Protocol', 'https://coin-images.coingecko.com/coins/images/10365/large/near.jpg?1696510367', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(41, 'okb', 'OKB', 'OKB', 'https://coin-images.coingecko.com/coins/images/4463/large/WeChat_Image_20220118095654.png?1696505053', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(42, 'bittensor', 'TAO', 'Bittensor', 'https://coin-images.coingecko.com/coins/images/28452/large/ARUsPeNQ_400x400.jpeg?1696527447', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(43, 'ripple-usd', 'RLUSD', 'Ripple USD', 'https://coin-images.coingecko.com/coins/images/39651/large/RLUSD_200x200_%281%29.png?1727376633', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(44, 'ondo-us-dollar-yield', 'USDY', 'Ondo US Dollar Yield', 'https://coin-images.coingecko.com/coins/images/31700/large/usdy_%281%29.png?1696530524', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(45, 'pax-gold', 'PAXG', 'PAX Gold', 'https://coin-images.coingecko.com/coins/images/9519/large/asset-paxg.png?1785284785', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(46, 'aave', 'AAVE', 'Aave', 'https://coin-images.coingecko.com/coins/images/12645/large/aave-token-round.png?1720472354', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(47, 'aster-2', 'ASTER', 'Aster', 'https://coin-images.coingecko.com/coins/images/69040/large/_ASTER.png?1757326782', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(48, 'world-liberty-financial', 'WLFI', 'World Liberty Financial', 'https://coin-images.coingecko.com/coins/images/50767/large/wlfi.png?1756438915', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(49, 'pump-fun', 'PUMP', 'Pump.fun', 'https://coin-images.coingecko.com/coins/images/67164/large/pump.jpg?1751949376', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(50, 'ondo-finance', 'ONDO', 'Ondo', 'https://coin-images.coingecko.com/coins/images/26580/large/ONDO.png?1696525656', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(51, 'mantle', 'MNT', 'Mantle', 'https://coin-images.coingecko.com/coins/images/30980/large/MNT_Token_Logo.png?1765516974', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(52, 'morpho', 'MORPHO', 'Morpho', 'https://coin-images.coingecko.com/coins/images/29837/large/Morpho-token-icon.png?1726771230', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(53, 'ethena', 'ENA', 'Ethena', 'https://coin-images.coingecko.com/coins/images/36530/large/ethena.png?1711701436', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(54, 'pepe', 'PEPE', 'Pepe', 'https://coin-images.coingecko.com/coins/images/29850/large/pepe-token.jpeg?1696528776', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(55, 'sky', 'SKY', 'Sky', 'https://coin-images.coingecko.com/coins/images/39925/large/sky.jpg?1724827980', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(56, 'htx-dao', 'HTX', 'HTX DAO', 'https://coin-images.coingecko.com/coins/images/35491/large/Frame_1321318576.png?1708908626', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(57, 'usdd', 'USDD', 'USDD', 'https://coin-images.coingecko.com/coins/images/25380/large/UUSD.jpg?1696524513', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(58, 'polkadot', 'DOT', 'Polkadot', 'https://coin-images.coingecko.com/coins/images/12171/large/polkadot.jpg?1766533446', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(59, 'worldcoin-wld', 'WLD', 'Worldcoin', 'https://coin-images.coingecko.com/coins/images/31069/large/worldcoin.jpeg?1696529903', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(60, 'bitget-token', 'BGB', 'Bitget Token', 'https://coin-images.coingecko.com/coins/images/11610/large/Bitget_logo.png?1736925727', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(61, 'internet-computer', 'ICP', 'Internet Computer', 'https://coin-images.coingecko.com/coins/images/14495/large/Internet_Computer_logo.png?1696514180', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(62, 'falcon-finance', 'USDF', 'Falcon USD', 'https://coin-images.coingecko.com/coins/images/54558/large/ff_200_X_200.png?1740741076', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(63, 'bfusd', 'BFUSD', 'BFUSD', 'https://coin-images.coingecko.com/coins/images/68227/large/bfusd.png?1755132827', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(64, 'united-stables', 'U', 'United Stables', 'https://coin-images.coingecko.com/coins/images/71157/large/united-stables-logo.jpg?1766061640', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(65, 'usdgo', 'USDGO', 'USDGO', 'https://coin-images.coingecko.com/coins/images/102172077/large/USDGO_%287%29.png?1771437018', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(66, 'ethereum-classic', 'ETC', 'Ethereum Classic', 'https://coin-images.coingecko.com/coins/images/453/large/ethereum-classic-logo.png?1696501717', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(67, 'spiko-amundi-overnight-swap-fund-eur', 'EURSAFO', 'Spiko Amundi Overnight Swap Fund (EUR)', 'https://coin-images.coingecko.com/coins/images/102172591/large/Fund_eurSAF0.png?1774104814', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(68, 'polygon-ecosystem-token', 'POL', 'POL (ex-MATIC)', 'https://coin-images.coingecko.com/coins/images/32440/large/pol.png?1759114181', '2026-08-28 06:31:35', '2026-08-28 06:31:35'),
(69, 'bitway', 'BTW', 'Bitway', 'https://coin-images.coingecko.com/coins/images/71205/large/BTW_Token_200x200.png?1786291907', '2026-08-28 06:31:36', '2026-08-28 06:31:36'),
(70, 'pi-network', 'PI', 'Pi Network', 'https://coin-images.coingecko.com/coins/images/54342/large/pi_network.jpg?1739347576', '2026-08-28 06:31:36', '2026-08-28 06:31:36'),
(71, 'kucoin-shares', 'KCS', 'KuCoin', 'https://coin-images.coingecko.com/coins/images/1047/large/sa9z79.png?1696502152', '2026-08-28 06:31:36', '2026-08-28 06:31:36'),
(72, 'blockchain-capital', 'BCAP', 'Blockchain Capital', 'https://coin-images.coingecko.com/coins/images/56040/large/bcap_logo_200.png?1748088291', '2026-08-28 06:31:36', '2026-08-28 06:31:36'),
(73, 'quant-network', 'QNT', 'Quant', 'https://coin-images.coingecko.com/coins/images/3370/large/5ZOu7brX_400x400.jpg?1696504070', '2026-08-28 06:31:36', '2026-08-28 06:31:36'),
(74, 'eutbl', 'EUTBL', 'Spiko EU T-Bills Money Market Fund', 'https://coin-images.coingecko.com/coins/images/39657/large/EUTBL.png?1723517425', '2026-08-28 06:31:36', '2026-08-28 06:31:36'),
(75, 'lighter', 'LIT', 'Lighter', 'https://coin-images.coingecko.com/coins/images/71121/large/lighter.png?1765888098', '2026-08-28 06:31:36', '2026-08-28 06:31:36'),
(76, 'janus-henderson-anemoy-treasury-fund', 'JTRSY', 'Janus Henderson Anemoy Treasury Fund', 'https://coin-images.coingecko.com/coins/images/70445/large/JTRSY.png?1762078582', '2026-08-28 06:31:36', '2026-08-28 06:31:36'),
(77, 'gatechain-token', 'GT', 'Gate', 'https://coin-images.coingecko.com/coins/images/8183/large/200X200.png?1735246724', '2026-08-28 06:31:36', '2026-08-28 06:31:36'),
(78, 'nexo', 'NEXO', 'NEXO', 'https://coin-images.coingecko.com/coins/images/3695/large/CG-nexo-token-200x200_2x.png?1730414360', '2026-08-28 06:31:36', '2026-08-28 06:31:36'),
(79, 'superstate-short-duration-us-government-securities-fund-ustb', 'USTB', 'Invesco Short Duration US Government Securities Fund', 'https://coin-images.coingecko.com/coins/images/35012/large/Invesco_icon_lg.png?1780816895', '2026-08-28 06:31:36', '2026-08-28 06:31:36'),
(80, 'venice-token', 'VVV', 'Venice Token', 'https://coin-images.coingecko.com/coins/images/54023/large/VVV_Token_Transparent.png?1741856877', '2026-08-28 06:31:36', '2026-08-28 06:31:36'),
(81, 'algorand', 'ALGO', 'Algorand', 'https://coin-images.coingecko.com/coins/images/4380/large/download.png?1696504978', '2026-08-28 06:31:36', '2026-08-28 06:31:36'),
(82, 'just', 'JST', 'JUST', 'https://coin-images.coingecko.com/coins/images/11095/large/JUST.jpg?1696511035', '2026-08-28 06:31:36', '2026-08-28 06:31:36'),
(83, 'cosmos', 'ATOM', 'Cosmos Hub', 'https://coin-images.coingecko.com/coins/images/1481/large/cosmos_hub.png?1696502525', '2026-08-28 06:31:36', '2026-08-28 06:31:36'),
(84, 'kaspa', 'KAS', 'Kaspa', 'https://coin-images.coingecko.com/coins/images/25751/large/kaspa-icon-exchanges.png?1696524837', '2026-08-28 06:31:36', '2026-08-28 06:31:36'),
(85, 'render-token', 'RENDER', 'Render', 'https://coin-images.coingecko.com/coins/images/11636/large/rndr.png?1696511529', '2026-08-28 06:31:36', '2026-08-28 06:31:36'),
(86, 'jupiter-exchange-solana', 'JUP', 'Jupiter', 'https://coin-images.coingecko.com/coins/images/34188/large/jup.png?1704266489', '2026-08-28 06:31:36', '2026-08-28 06:31:36'),
(87, 'stable-2', 'STABLE', '​​Stable', 'https://coin-images.coingecko.com/coins/images/69242/large/stable-logotype-framed-square-light.png?1762753913', '2026-08-28 06:31:36', '2026-08-28 06:31:36'),
(88, 'official-trump', 'TRUMP', 'Official Trump', 'https://coin-images.coingecko.com/coins/images/53746/large/trump.png?1737171561', '2026-08-28 06:31:36', '2026-08-28 06:31:36'),
(89, 'janus-henderson-anemoy-aaa-clo-fund', 'JAAA', 'Janus Henderson Anemoy AAA CLO Fund', 'https://coin-images.coingecko.com/coins/images/70446/large/jaaa.png?1762078666', '2026-08-28 06:31:36', '2026-08-28 06:31:36'),
(90, 'gho', 'GHO', 'GHO', 'https://coin-images.coingecko.com/coins/images/30663/large/gho-token-logo.png?1720517092', '2026-08-28 06:31:36', '2026-08-28 06:31:36'),
(91, 'ylds', 'YLDS', 'YLDS', 'https://coin-images.coingecko.com/coins/images/66486/large/YLDS.png?1772560579', '2026-08-28 06:31:36', '2026-08-28 06:31:36'),
(92, 'beldex', 'BDX', 'Beldex', 'https://coin-images.coingecko.com/coins/images/5111/large/Beldex.png?1696505631', '2026-08-28 06:31:36', '2026-08-28 06:31:36'),
(93, 'arbitrum', 'ARB', 'Arbitrum', 'https://coin-images.coingecko.com/coins/images/16547/large/arb.jpg?1721358242', '2026-08-28 06:31:36', '2026-08-28 06:31:36'),
(94, 'pudgy-penguins', 'PENGU', 'Pudgy Penguins', 'https://coin-images.coingecko.com/coins/images/52622/large/PUDGY_PENGUINS_PENGU_PFP.png?1733809110', '2026-08-28 06:31:36', '2026-08-28 06:31:36'),
(95, 'vechain', 'VET', 'VeChain', 'https://coin-images.coingecko.com/coins/images/1167/large/VET.png?1742383283', '2026-08-28 06:31:36', '2026-08-28 06:31:36'),
(96, 'filecoin', 'FIL', 'Filecoin', 'https://coin-images.coingecko.com/coins/images/12817/large/filecoin.png?1696512609', '2026-08-28 06:31:36', '2026-08-28 06:31:36'),
(97, 'pancakeswap-token', 'CAKE', 'PancakeSwap', 'https://coin-images.coingecko.com/coins/images/12632/large/pancakeswap-cake-logo_%281%29.png?1696512440', '2026-08-28 06:31:36', '2026-08-28 06:31:36'),
(98, 'flare-networks', 'FLR', 'Flare', 'https://coin-images.coingecko.com/coins/images/28624/large/FLR-icon200x200.png?1696527609', '2026-08-28 06:31:36', '2026-08-28 06:31:36'),
(99, 'xdce-crowd-sale', 'XDC', 'XDC Network', 'https://coin-images.coingecko.com/coins/images/2912/large/xdc-icon.png?1696503661', '2026-08-28 06:31:36', '2026-08-28 06:31:36'),
(100, 'spx6900', 'SPX', 'SPX6900', 'https://coin-images.coingecko.com/coins/images/31401/large/centeredcoin_%281%29.png?1737048493', '2026-08-28 06:31:36', '2026-08-28 06:31:36');

-- --------------------------------------------------------

--
-- Table structure for table `price_history`
--

CREATE TABLE `price_history` (
  `id` int(11) NOT NULL,
  `coin_id` int(11) NOT NULL,
  `price` decimal(24,10) NOT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `price_history`
--

INSERT INTO `price_history` (`id`, `coin_id`, `price`, `timestamp`) VALUES
(401, 1, 79833.0000000000, '2026-08-28 06:36:03'),
(402, 1, 82520.0861252100, '2026-08-21 06:36:03'),
(403, 2, 2585.5322013300, '2026-08-28 06:36:03'),
(404, 2, 2592.3184810200, '2026-08-21 06:36:03'),
(405, 3, 1.0363677500, '2026-08-28 06:36:03'),
(406, 3, 1.0056407800, '2026-08-21 06:36:03'),
(407, 4, 716.3006783700, '2026-08-28 06:36:03'),
(408, 4, 690.7177887500, '2026-08-21 06:36:03'),
(409, 5, 1.3867109000, '2026-08-28 06:36:03'),
(410, 5, 1.3751495300, '2026-08-21 06:36:03'),
(411, 6, 0.9616314900, '2026-08-28 06:36:03'),
(412, 6, 0.9888115100, '2026-08-21 06:36:03'),
(413, 7, 106.0908604500, '2026-08-28 06:36:03'),
(414, 7, 110.1095236900, '2026-08-21 06:36:03'),
(415, 8, 0.3488867800, '2026-08-28 06:36:03'),
(416, 8, 0.3534064100, '2026-08-21 06:36:03'),
(417, 9, 1.0780385800, '2026-08-28 06:36:03'),
(418, 9, 1.0540946700, '2026-08-21 06:36:03'),
(419, 10, 84.4800466900, '2026-08-28 06:36:03'),
(420, 10, 81.3014562200, '2026-08-21 06:36:03'),
(421, 11, 0.0861339600, '2026-08-28 06:36:03'),
(422, 11, 0.0845280300, '2026-08-21 06:36:03'),
(423, 12, 762.1635110100, '2026-08-28 06:36:03'),
(424, 12, 776.8801611600, '2026-08-21 06:36:03'),
(425, 13, 0.0168984700, '2026-08-28 06:36:03'),
(426, 13, 0.0175593600, '2026-08-21 06:36:03'),
(427, 14, 1.0164202900, '2026-08-28 06:36:03'),
(428, 14, 1.0392292400, '2026-08-21 06:36:03'),
(429, 15, 12.2883591600, '2026-08-28 06:36:03'),
(430, 15, 12.1274560900, '2026-08-21 06:36:03'),
(431, 16, 9.7163290300, '2026-08-28 06:36:03'),
(432, 16, 9.3609422200, '2026-08-21 06:36:03'),
(433, 17, 72.7425278000, '2026-08-28 06:36:03'),
(434, 17, 70.7600303400, '2026-08-21 06:36:03'),
(435, 18, 443.8583721500, '2026-08-28 06:36:03'),
(436, 18, 447.7434710800, '2026-08-21 06:36:03'),
(437, 19, 0.2039594200, '2026-08-28 06:36:03'),
(438, 19, 0.2115366200, '2026-08-21 06:36:03'),
(439, 20, 0.1856956300, '2026-08-28 06:36:03'),
(440, 20, 0.1913297900, '2026-08-21 06:36:03'),
(441, 21, 274.2626125300, '2026-08-28 06:36:03'),
(442, 21, 273.4551632800, '2026-08-21 06:36:03'),
(443, 22, 1.0332884700, '2026-08-28 06:36:03'),
(444, 22, 0.9994740100, '2026-08-21 06:36:03'),
(445, 23, 0.1132129000, '2026-08-28 06:36:03'),
(446, 23, 0.1094195200, '2026-08-21 06:36:03'),
(447, 24, 0.9658922600, '2026-08-28 06:36:04'),
(448, 24, 0.9635185700, '2026-08-21 06:36:04'),
(449, 25, 0.9637007300, '2026-08-28 06:36:04'),
(450, 25, 0.9946273500, '2026-08-21 06:36:04'),
(451, 26, 1.4025353600, '2026-08-28 06:36:04'),
(452, 26, 1.4530083000, '2026-08-21 06:36:04'),
(453, 27, 50.7831552200, '2026-08-28 06:36:04'),
(454, 27, 51.1652082300, '2026-08-21 06:36:04'),
(455, 28, 0.0812258100, '2026-08-28 06:36:04'),
(456, 28, 0.0790807500, '2026-08-21 06:36:04'),
(457, 29, 1.0107877100, '2026-08-28 06:36:04'),
(458, 29, 0.9734079200, '2026-08-21 06:36:04'),
(459, 30, 7.2814407400, '2026-08-28 06:36:04'),
(460, 30, 7.1843809400, '2026-08-21 06:36:04'),
(461, 31, 0.0000051300, '2026-08-28 06:36:04'),
(462, 31, 0.0000052500, '2026-08-21 06:36:04'),
(463, 32, 0.7522753800, '2026-08-28 06:36:04'),
(464, 32, 0.7814985600, '2026-08-21 06:36:04'),
(465, 33, 4.7627859300, '2026-08-28 06:36:04'),
(466, 33, 4.8463835700, '2026-08-21 06:36:04'),
(467, 34, 1.1855959800, '2026-08-28 06:36:04'),
(468, 34, 1.1641261700, '2026-08-21 06:36:04'),
(469, 35, 0.0601230300, '2026-08-28 06:36:04'),
(470, 35, 0.0578686000, '2026-08-21 06:36:04'),
(471, 36, 0.9828726900, '2026-08-28 06:36:04'),
(472, 36, 0.9603288500, '2026-08-21 06:36:04'),
(473, 37, 4392.2368357400, '2026-08-28 06:36:04'),
(474, 37, 4455.9465004100, '2026-08-21 06:36:04'),
(475, 38, 0.9741269500, '2026-08-28 06:36:04'),
(476, 38, 1.0117181400, '2026-08-21 06:36:04'),
(477, 39, 1.1332773100, '2026-08-28 06:36:04'),
(478, 39, 1.1631780300, '2026-08-21 06:36:04'),
(479, 40, 1.9524774100, '2026-08-28 06:36:04'),
(480, 40, 1.9360325100, '2026-08-21 06:36:04'),
(481, 41, 116.3679114900, '2026-08-28 06:36:04'),
(482, 41, 112.2830255400, '2026-08-21 06:36:04'),
(483, 42, 244.8465515300, '2026-08-28 06:36:04'),
(484, 42, 237.3763970200, '2026-08-21 06:36:04'),
(485, 43, 0.9633391400, '2026-08-28 06:36:04'),
(486, 43, 0.9667290100, '2026-08-21 06:36:04'),
(487, 44, 1.1020710700, '2026-08-28 06:36:04'),
(488, 44, 1.1408072100, '2026-08-21 06:36:04'),
(489, 45, 4580.6011233600, '2026-08-28 06:36:04'),
(490, 45, 4733.1556702800, '2026-08-21 06:36:04'),
(491, 46, 130.7125085800, '2026-08-28 06:36:04'),
(492, 46, 130.9698026000, '2026-08-21 06:36:04'),
(493, 48, 0.0623528600, '2026-08-28 06:36:04'),
(494, 48, 0.0604794800, '2026-08-21 06:36:04'),
(495, 47, 0.7094334300, '2026-08-28 06:36:04'),
(496, 47, 0.6842502100, '2026-08-21 06:36:04'),
(497, 49, 0.0045699600, '2026-08-28 06:36:04'),
(498, 49, 0.0045349800, '2026-08-21 06:36:04'),
(499, 50, 0.3570156000, '2026-08-28 06:36:04'),
(500, 50, 0.3672805100, '2026-08-21 06:36:04'),
(501, 51, 0.5163365800, '2026-08-28 06:36:04'),
(502, 51, 0.5358023700, '2026-08-21 06:36:04'),
(503, 52, 2.5978271900, '2026-08-28 06:36:05'),
(504, 52, 2.6298467100, '2026-08-21 06:36:05'),
(505, 53, 0.1724555800, '2026-08-28 06:36:05'),
(506, 53, 0.1685354900, '2026-08-21 06:36:05'),
(507, 54, 0.0000038700, '2026-08-28 06:36:05'),
(508, 54, 0.0000037200, '2026-08-21 06:36:05'),
(509, 55, 0.0665348400, '2026-08-28 06:36:05'),
(510, 55, 0.0653344300, '2026-08-21 06:36:05'),
(511, 56, 0.0000016100, '2026-08-28 06:36:05'),
(512, 56, 0.0000016400, '2026-08-21 06:36:05'),
(513, 57, 0.9785690800, '2026-08-28 06:36:05'),
(514, 57, 1.0168554500, '2026-08-21 06:36:05'),
(515, 58, 0.8875502000, '2026-08-28 06:36:05'),
(516, 58, 0.9069755400, '2026-08-21 06:36:05'),
(517, 59, 0.4179009300, '2026-08-28 06:36:05'),
(518, 59, 0.4121751700, '2026-08-21 06:36:05'),
(519, 60, 1.9791561700, '2026-08-28 06:36:05'),
(520, 60, 1.9064686200, '2026-08-21 06:36:05'),
(521, 61, 2.3904943300, '2026-08-28 06:36:05'),
(522, 61, 2.3264798000, '2026-08-21 06:36:05'),
(523, 62, 0.9577953900, '2026-08-28 06:36:05'),
(524, 62, 0.9668392600, '2026-08-21 06:36:05'),
(525, 63, 0.9704327700, '2026-08-28 06:36:05'),
(526, 63, 1.0066942300, '2026-08-21 06:36:05'),
(527, 64, 1.0061959100, '2026-08-28 06:36:05'),
(528, 64, 1.0362878300, '2026-08-21 06:36:05'),
(529, 65, 1.0368010400, '2026-08-28 06:36:05'),
(530, 65, 1.0330731500, '2026-08-21 06:36:05'),
(531, 66, 8.0063168900, '2026-08-28 06:36:05'),
(532, 66, 7.7417691400, '2026-08-21 06:36:05'),
(533, 67, 1.1787467900, '2026-08-28 06:36:05'),
(534, 67, 1.1396194600, '2026-08-21 06:36:05'),
(535, 68, 0.1030080800, '2026-08-28 06:36:05'),
(536, 68, 0.1028271500, '2026-08-21 06:36:05'),
(537, 69, 0.3912846100, '2026-08-28 06:36:05'),
(538, 69, 0.4039985300, '2026-08-21 06:36:05'),
(539, 70, 0.0920743000, '2026-08-28 06:36:05'),
(540, 70, 0.0953623600, '2026-08-21 06:36:05'),
(541, 71, 7.3919518500, '2026-08-28 06:36:05'),
(542, 71, 7.4427624700, '2026-08-21 06:36:05'),
(543, 72, 110.2919822800, '2026-08-28 06:36:05'),
(544, 72, 107.3287492900, '2026-08-21 06:36:05'),
(545, 73, 63.0638477000, '2026-08-28 06:36:05'),
(546, 73, 60.7399650700, '2026-08-21 06:36:05'),
(547, 74, 1.1967028200, '2026-08-28 06:36:05'),
(548, 74, 1.1815308000, '2026-08-21 06:36:05'),
(549, 75, 3.3620795200, '2026-08-28 06:36:05'),
(550, 75, 3.4457105700, '2026-08-21 06:36:05'),
(551, 76, 1.0927825000, '2026-08-28 06:36:05'),
(552, 76, 1.1351351800, '2026-08-21 06:36:05'),
(553, 77, 8.2425131000, '2026-08-28 06:36:05'),
(554, 77, 8.3822453000, '2026-08-21 06:36:05'),
(555, 78, 0.8866044400, '2026-08-28 06:36:05'),
(556, 78, 0.8700470800, '2026-08-21 06:36:05'),
(557, 79, 11.4200567600, '2026-08-28 06:36:05'),
(558, 79, 10.9912151700, '2026-08-21 06:36:05'),
(559, 80, 17.1105422900, '2026-08-28 06:36:05'),
(560, 80, 16.7274583900, '2026-08-21 06:36:05'),
(561, 81, 0.0858324100, '2026-08-28 06:36:05'),
(562, 81, 0.0871338700, '2026-08-21 06:36:05'),
(563, 82, 0.0952237800, '2026-08-28 06:36:05'),
(564, 82, 0.0989089100, '2026-08-21 06:36:05'),
(565, 83, 1.5390443100, '2026-08-28 06:36:05'),
(566, 83, 1.5788765600, '2026-08-21 06:36:05'),
(567, 84, 0.0299065900, '2026-08-28 06:36:05'),
(568, 84, 0.0296357500, '2026-08-21 06:36:05'),
(569, 85, 1.5439914200, '2026-08-28 06:36:06'),
(570, 85, 1.4894354600, '2026-08-21 06:36:06'),
(571, 86, 0.2311762700, '2026-08-28 06:36:06'),
(572, 86, 0.2242161600, '2026-08-21 06:36:06'),
(573, 87, 0.0267911200, '2026-08-28 06:36:06'),
(574, 87, 0.0269042200, '2026-08-21 06:36:06'),
(575, 89, 1.0125822700, '2026-08-28 06:36:06'),
(576, 89, 1.0484824800, '2026-08-21 06:36:06'),
(577, 88, 2.8039646100, '2026-08-28 06:36:06'),
(578, 88, 2.8963277700, '2026-08-21 06:36:06'),
(579, 90, 1.0339797100, '2026-08-28 06:36:06'),
(580, 90, 1.0353362400, '2026-08-21 06:36:06'),
(581, 91, 1.0357598700, '2026-08-28 06:36:06'),
(582, 91, 1.0042395000, '2026-08-21 06:36:06'),
(583, 92, 0.0802467700, '2026-08-28 06:36:06'),
(584, 92, 0.0774165800, '2026-08-21 06:36:06'),
(585, 93, 0.0875543200, '2026-08-28 06:36:06'),
(586, 93, 0.0869440700, '2026-08-21 06:36:06'),
(587, 94, 0.0091063700, '2026-08-28 06:36:06'),
(588, 94, 0.0093725400, '2026-08-21 06:36:06'),
(589, 95, 0.0067997800, '2026-08-28 06:36:06'),
(590, 95, 0.0070548300, '2026-08-21 06:36:06'),
(591, 96, 0.7219883300, '2026-08-28 06:36:06'),
(592, 96, 0.7304308700, '2026-08-21 06:36:06'),
(593, 97, 1.8188511400, '2026-08-28 06:36:06'),
(594, 97, 1.7765725400, '2026-08-21 06:36:06'),
(595, 98, 0.0065641700, '2026-08-28 06:36:06'),
(596, 98, 0.0063176900, '2026-08-21 06:36:06'),
(597, 99, 0.0274062000, '2026-08-28 06:36:06'),
(598, 99, 0.0269284300, '2026-08-21 06:36:06'),
(599, 100, 0.5735258300, '2026-08-28 06:36:06'),
(600, 100, 0.5853028300, '2026-08-21 06:36:06');

-- --------------------------------------------------------

--
-- Table structure for table `research_notes`
--

CREATE TABLE `research_notes` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `coin_id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `notes` text NOT NULL,
  `rating` int(11) DEFAULT NULL CHECK (`rating` >= 1 and `rating` <= 5),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `research_notes`
--

INSERT INTO `research_notes` (`id`, `user_id`, `coin_id`, `title`, `notes`, `rating`, `created_at`, `updated_at`) VALUES
(201, 1, 1, 'Bitcoin (BTC) - Layer 1 Scalability & India Web3 Ecosystem Adoption', 'Demonstrates strong validator participation from Indian developer hubs like Bengaluru and Hyderabad. Network security and low latency make it ideal for high-frequency retail transactions. Research report compiled by Aarav.', 5, '2026-08-28 06:36:01', '2026-08-28 06:36:01'),
(202, 2, 2, 'Ethereum (ETH) - Smart Contract Growth & DeFi Protocol Inflows', 'High total value locked (TVL) observed across decentralized liquidity pools. Increasing dApp integration by fintech innovators across South Asia. Research report compiled by Ananya.', 4, '2026-08-28 06:36:01', '2026-08-28 06:36:01'),
(203, 3, 3, 'Tether (USDT) - Tokenomics, Staking Yields & Supply Schedule', 'Sustainable proof-of-stake rewards with predictable emissions schedule. Strong staking participation by long-term institutional nodes. Research report compiled by Rohan.', 4, '2026-08-28 06:36:01', '2026-08-28 06:36:01'),
(204, 4, 4, 'BNB (BNB) - Market Valuation, Liquidity & INR Pair Trading', 'Robust liquidity across international and domestic order books with minimal slippage. Great accumulation candidate for long-term portfolio diversification. Research report compiled by Priya.', 3, '2026-08-28 06:36:01', '2026-08-28 06:36:01'),
(205, 5, 5, 'XRP (XRP) - Cross-Chain Interoperability & Enterprise Solutions', 'Seamless bridging mechanisms and fast settlement times support enterprise remittance and decentralized supply-chain tracking use-cases. Research report compiled by Aditya.', 5, '2026-08-28 06:36:01', '2026-08-28 06:36:01'),
(206, 6, 6, 'USDC (USDC) - Technical Support, Volume Profile & Momentum Analysis', 'Forming higher lows on the daily chart with solid volume accumulation around key moving averages. Momentum oscillators indicate steady bullish continuation. Research report compiled by Sneha.', 4, '2026-08-28 06:36:01', '2026-08-28 06:36:01'),
(207, 7, 7, 'Solana (SOL) - Decentralized Governance & Community Growth', 'Vibrant and growing developer community with regular hackathons in Mumbai, Delhi, and Pune. High voter turnout on key improvement proposals (CIPs). Research report compiled by Vikram.', 4, '2026-08-28 06:36:01', '2026-08-28 06:36:01'),
(208, 8, 8, 'TRON (TRX) - DEX Volume Trends & Liquidity Pool Depth', '24-hour decentralized exchange volume surging with deep automated market maker (AMM) reserves protecting against high price impact. Research report compiled by Neha.', 5, '2026-08-28 06:36:01', '2026-08-28 06:36:01'),
(209, 9, 9, 'Figure Heloc (FIGR_HELOC) - Macro Hedge Characteristics & Digital Store of Value', 'Increasingly viewed as a digital inflation hedge among tech-savvy millennials and young professionals looking for alternative wealth generation. Research report compiled by Rahul.', 5, '2026-08-28 06:36:01', '2026-08-28 06:36:01'),
(210, 10, 10, 'Hyperliquid (HYPE) - Emerging Web3 Gaming & NFT Ecosystem Traction', 'High user engagement in Web3 mobile gaming dApps with zero gas sub-networks driving mass consumer onboarding. Research report compiled by Pooja.', 4, '2026-08-28 06:36:01', '2026-08-28 06:36:01'),
(211, 11, 11, 'Dogecoin (DOGE) - Layer 1 Scalability & India Web3 Ecosystem Adoption', 'Demonstrates strong validator participation from Indian developer hubs like Bengaluru and Hyderabad. Network security and low latency make it ideal for high-frequency retail transactions. Research report compiled by Amit.', 5, '2026-08-28 06:36:01', '2026-08-28 06:36:01'),
(212, 12, 12, 'Zcash (ZEC) - Smart Contract Growth & DeFi Protocol Inflows', 'High total value locked (TVL) observed across decentralized liquidity pools. Increasing dApp integration by fintech innovators across South Asia. Research report compiled by Divya.', 4, '2026-08-28 06:36:01', '2026-08-28 06:36:01'),
(213, 13, 13, 'Rain (RAIN) - Tokenomics, Staking Yields & Supply Schedule', 'Sustainable proof-of-stake rewards with predictable emissions schedule. Strong staking participation by long-term institutional nodes. Research report compiled by Rajesh.', 4, '2026-08-28 06:36:01', '2026-08-28 06:36:01'),
(214, 14, 14, 'USDS (USDS) - Market Valuation, Liquidity & INR Pair Trading', 'Robust liquidity across international and domestic order books with minimal slippage. Great accumulation candidate for long-term portfolio diversification. Research report compiled by Kavita.', 3, '2026-08-28 06:36:01', '2026-08-28 06:36:01'),
(215, 15, 15, 'Chainlink (LINK) - Cross-Chain Interoperability & Enterprise Solutions', 'Seamless bridging mechanisms and fast settlement times support enterprise remittance and decentralized supply-chain tracking use-cases. Research report compiled by Suresh.', 5, '2026-08-28 06:36:01', '2026-08-28 06:36:01'),
(216, 16, 16, 'LEO Token (LEO) - Technical Support, Volume Profile & Momentum Analysis', 'Forming higher lows on the daily chart with solid volume accumulation around key moving averages. Momentum oscillators indicate steady bullish continuation. Research report compiled by Deepika.', 4, '2026-08-28 06:36:01', '2026-08-28 06:36:01'),
(217, 17, 17, 'WhiteBIT Coin (WBT) - Decentralized Governance & Community Growth', 'Vibrant and growing developer community with regular hackathons in Mumbai, Delhi, and Pune. High voter turnout on key improvement proposals (CIPs). Research report compiled by Karthik.', 4, '2026-08-28 06:36:01', '2026-08-28 06:36:01'),
(218, 18, 18, 'Monero (XMR) - DEX Volume Trends & Liquidity Pool Depth', '24-hour decentralized exchange volume surging with deep automated market maker (AMM) reserves protecting against high price impact. Research report compiled by Swati.', 5, '2026-08-28 06:36:01', '2026-08-28 06:36:01'),
(219, 19, 19, 'Cardano (ADA) - Macro Hedge Characteristics & Digital Store of Value', 'Increasingly viewed as a digital inflation hedge among tech-savvy millennials and young professionals looking for alternative wealth generation. Research report compiled by Manish.', 5, '2026-08-28 06:36:01', '2026-08-28 06:36:01'),
(220, 20, 20, 'Stellar (XLM) - Emerging Web3 Gaming & NFT Ecosystem Traction', 'High user engagement in Web3 mobile gaming dApps with zero gas sub-networks driving mass consumer onboarding. Research report compiled by Ritu.', 4, '2026-08-28 06:36:01', '2026-08-28 06:36:01'),
(221, 21, 21, 'Bitcoin Cash (BCH) - Layer 1 Scalability & India Web3 Ecosystem Adoption', 'Demonstrates strong validator participation from Indian developer hubs like Bengaluru and Hyderabad. Network security and low latency make it ideal for high-frequency retail transactions. Research report compiled by Deepak.', 5, '2026-08-28 06:36:01', '2026-08-28 06:36:01'),
(222, 22, 22, 'Dai (DAI) - Smart Contract Growth & DeFi Protocol Inflows', 'High total value locked (TVL) observed across decentralized liquidity pools. Increasing dApp integration by fintech innovators across South Asia. Research report compiled by Meera.', 4, '2026-08-28 06:36:01', '2026-08-28 06:36:01'),
(223, 23, 23, 'Canton (CC) - Tokenomics, Staking Yields & Supply Schedule', 'Sustainable proof-of-stake rewards with predictable emissions schedule. Strong staking participation by long-term institutional nodes. Research report compiled by Sanjay.', 4, '2026-08-28 06:36:01', '2026-08-28 06:36:01'),
(224, 24, 24, 'USD1 (USD1) - Market Valuation, Liquidity & INR Pair Trading', 'Robust liquidity across international and domestic order books with minimal slippage. Great accumulation candidate for long-term portfolio diversification. Research report compiled by Anjali.', 3, '2026-08-28 06:36:01', '2026-08-28 06:36:01'),
(225, 25, 25, 'Ethena USDe (USDE) - Cross-Chain Interoperability & Enterprise Solutions', 'Seamless bridging mechanisms and fast settlement times support enterprise remittance and decentralized supply-chain tracking use-cases. Research report compiled by Arjun.', 5, '2026-08-28 06:36:01', '2026-08-28 06:36:01'),
(226, 26, 26, 'Gram (prev. Toncoin) (GRAM) - Technical Support, Volume Profile & Momentum Analysis', 'Forming higher lows on the daily chart with solid volume accumulation around key moving averages. Momentum oscillators indicate steady bullish continuation. Research report compiled by Sunita.', 4, '2026-08-28 06:36:01', '2026-08-28 06:36:01'),
(227, 27, 27, 'Litecoin (LTC) - Decentralized Governance & Community Growth', 'Vibrant and growing developer community with regular hackathons in Mumbai, Delhi, and Pune. High voter turnout on key improvement proposals (CIPs). Research report compiled by Varun.', 4, '2026-08-28 06:36:01', '2026-08-28 06:36:01'),
(228, 28, 28, 'Hedera (HBAR) - DEX Volume Trends & Liquidity Pool Depth', '24-hour decentralized exchange volume surging with deep automated market maker (AMM) reserves protecting against high price impact. Research report compiled by Shreya.', 5, '2026-08-28 06:36:01', '2026-08-28 06:36:01'),
(229, 29, 29, 'Global Dollar (USDG) - Macro Hedge Characteristics & Digital Store of Value', 'Increasingly viewed as a digital inflation hedge among tech-savvy millennials and young professionals looking for alternative wealth generation. Research report compiled by Gaurav.', 5, '2026-08-28 06:36:01', '2026-08-28 06:36:01'),
(230, 30, 30, 'Avalanche (AVAX) - Emerging Web3 Gaming & NFT Ecosystem Traction', 'High user engagement in Web3 mobile gaming dApps with zero gas sub-networks driving mass consumer onboarding. Research report compiled by Isha.', 4, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(231, 31, 31, 'Shiba Inu (SHIB) - Layer 1 Scalability & India Web3 Ecosystem Adoption', 'Demonstrates strong validator participation from Indian developer hubs like Bengaluru and Hyderabad. Network security and low latency make it ideal for high-frequency retail transactions. Research report compiled by Nikhil.', 5, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(232, 32, 32, 'Sui (SUI) - Smart Contract Growth & DeFi Protocol Inflows', 'High total value locked (TVL) observed across decentralized liquidity pools. Increasing dApp integration by fintech innovators across South Asia. Research report compiled by Tanvi.', 4, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(233, 33, 33, 'Uniswap (UNI) - Tokenomics, Staking Yields & Supply Schedule', 'Sustainable proof-of-stake rewards with predictable emissions schedule. Strong staking participation by long-term institutional nodes. Research report compiled by Siddharth.', 4, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(234, 34, 34, 'Circle USYC (USYC) - Market Valuation, Liquidity & INR Pair Trading', 'Robust liquidity across international and domestic order books with minimal slippage. Great accumulation candidate for long-term portfolio diversification. Research report compiled by Bhavna.', 3, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(235, 35, 35, 'Cronos (CRO) - Cross-Chain Interoperability & Enterprise Solutions', 'Seamless bridging mechanisms and fast settlement times support enterprise remittance and decentralized supply-chain tracking use-cases. Research report compiled by Abhishek.', 5, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(236, 36, 36, 'BlackRock USD Institutional Digital Liquidity Fund (BUIDL) - Technical Support, Volume Profile & Momentum Analysis', 'Forming higher lows on the daily chart with solid volume accumulation around key moving averages. Momentum oscillators indicate steady bullish continuation. Research report compiled by Pallavi.', 4, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(237, 37, 37, 'Tether Gold (XAUT) - Decentralized Governance & Community Growth', 'Vibrant and growing developer community with regular hackathons in Mumbai, Delhi, and Pune. High voter turnout on key improvement proposals (CIPs). Research report compiled by Pranav.', 4, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(238, 38, 38, 'PayPal USD (PYUSD) - DEX Volume Trends & Liquidity Pool Depth', '24-hour decentralized exchange volume surging with deep automated market maker (AMM) reserves protecting against high price impact. Research report compiled by Payal.', 5, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(239, 39, 39, 'MemeCore (M) - Macro Hedge Characteristics & Digital Store of Value', 'Increasingly viewed as a digital inflation hedge among tech-savvy millennials and young professionals looking for alternative wealth generation. Research report compiled by Harsh.', 5, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(240, 40, 40, 'NEAR Protocol (NEAR) - Emerging Web3 Gaming & NFT Ecosystem Traction', 'High user engagement in Web3 mobile gaming dApps with zero gas sub-networks driving mass consumer onboarding. Research report compiled by Radhika.', 4, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(241, 41, 41, 'OKB (OKB) - Layer 1 Scalability & India Web3 Ecosystem Adoption', 'Demonstrates strong validator participation from Indian developer hubs like Bengaluru and Hyderabad. Network security and low latency make it ideal for high-frequency retail transactions. Research report compiled by Kunal.', 5, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(242, 42, 42, 'Bittensor (TAO) - Smart Contract Growth & DeFi Protocol Inflows', 'High total value locked (TVL) observed across decentralized liquidity pools. Increasing dApp integration by fintech innovators across South Asia. Research report compiled by Rashmi.', 4, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(243, 43, 43, 'Ripple USD (RLUSD) - Tokenomics, Staking Yields & Supply Schedule', 'Sustainable proof-of-stake rewards with predictable emissions schedule. Strong staking participation by long-term institutional nodes. Research report compiled by Vivek.', 4, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(244, 44, 44, 'Ondo US Dollar Yield (USDY) - Market Valuation, Liquidity & INR Pair Trading', 'Robust liquidity across international and domestic order books with minimal slippage. Great accumulation candidate for long-term portfolio diversification. Research report compiled by Nandini.', 3, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(245, 45, 45, 'PAX Gold (PAXG) - Cross-Chain Interoperability & Enterprise Solutions', 'Seamless bridging mechanisms and fast settlement times support enterprise remittance and decentralized supply-chain tracking use-cases. Research report compiled by Alok.', 5, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(246, 46, 46, 'Aave (AAVE) - Technical Support, Volume Profile & Momentum Analysis', 'Forming higher lows on the daily chart with solid volume accumulation around key moving averages. Momentum oscillators indicate steady bullish continuation. Research report compiled by Simran.', 4, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(247, 47, 47, 'Aster (ASTER) - Decentralized Governance & Community Growth', 'Vibrant and growing developer community with regular hackathons in Mumbai, Delhi, and Pune. High voter turnout on key improvement proposals (CIPs). Research report compiled by Akash.', 4, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(248, 48, 48, 'World Liberty Financial (WLFI) - DEX Volume Trends & Liquidity Pool Depth', '24-hour decentralized exchange volume surging with deep automated market maker (AMM) reserves protecting against high price impact. Research report compiled by Shruti.', 5, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(249, 49, 49, 'Pump.fun (PUMP) - Macro Hedge Characteristics & Digital Store of Value', 'Increasingly viewed as a digital inflation hedge among tech-savvy millennials and young professionals looking for alternative wealth generation. Research report compiled by Tarun.', 5, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(250, 50, 50, 'Ondo (ONDO) - Emerging Web3 Gaming & NFT Ecosystem Traction', 'High user engagement in Web3 mobile gaming dApps with zero gas sub-networks driving mass consumer onboarding. Research report compiled by Komal.', 4, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(251, 51, 51, 'Mantle (MNT) - Layer 1 Scalability & India Web3 Ecosystem Adoption', 'Demonstrates strong validator participation from Indian developer hubs like Bengaluru and Hyderabad. Network security and low latency make it ideal for high-frequency retail transactions. Research report compiled by Ayush.', 5, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(252, 52, 52, 'Morpho (MORPHO) - Smart Contract Growth & DeFi Protocol Inflows', 'High total value locked (TVL) observed across decentralized liquidity pools. Increasing dApp integration by fintech innovators across South Asia. Research report compiled by Riya.', 4, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(253, 53, 53, 'Ethena (ENA) - Tokenomics, Staking Yields & Supply Schedule', 'Sustainable proof-of-stake rewards with predictable emissions schedule. Strong staking participation by long-term institutional nodes. Research report compiled by Mohit.', 4, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(254, 54, 54, 'Pepe (PEPE) - Market Valuation, Liquidity & INR Pair Trading', 'Robust liquidity across international and domestic order books with minimal slippage. Great accumulation candidate for long-term portfolio diversification. Research report compiled by Kriti.', 3, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(255, 55, 55, 'Sky (SKY) - Cross-Chain Interoperability & Enterprise Solutions', 'Seamless bridging mechanisms and fast settlement times support enterprise remittance and decentralized supply-chain tracking use-cases. Research report compiled by Yash.', 5, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(256, 56, 56, 'HTX DAO (HTX) - Technical Support, Volume Profile & Momentum Analysis', 'Forming higher lows on the daily chart with solid volume accumulation around key moving averages. Momentum oscillators indicate steady bullish continuation. Research report compiled by Sakshi.', 4, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(257, 57, 57, 'USDD (USDD) - Decentralized Governance & Community Growth', 'Vibrant and growing developer community with regular hackathons in Mumbai, Delhi, and Pune. High voter turnout on key improvement proposals (CIPs). Research report compiled by Chetan.', 4, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(258, 58, 58, 'Polkadot (DOT) - DEX Volume Trends & Liquidity Pool Depth', '24-hour decentralized exchange volume surging with deep automated market maker (AMM) reserves protecting against high price impact. Research report compiled by Vidya.', 5, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(259, 59, 59, 'Worldcoin (WLD) - Macro Hedge Characteristics & Digital Store of Value', 'Increasingly viewed as a digital inflation hedge among tech-savvy millennials and young professionals looking for alternative wealth generation. Research report compiled by Mayank.', 5, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(260, 60, 60, 'Bitget Token (BGB) - Emerging Web3 Gaming & NFT Ecosystem Traction', 'High user engagement in Web3 mobile gaming dApps with zero gas sub-networks driving mass consumer onboarding. Research report compiled by Preeti.', 4, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(261, 61, 61, 'Internet Computer (ICP) - Layer 1 Scalability & India Web3 Ecosystem Adoption', 'Demonstrates strong validator participation from Indian developer hubs like Bengaluru and Hyderabad. Network security and low latency make it ideal for high-frequency retail transactions. Research report compiled by Dev.', 5, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(262, 62, 62, 'Falcon USD (USDF) - Smart Contract Growth & DeFi Protocol Inflows', 'High total value locked (TVL) observed across decentralized liquidity pools. Increasing dApp integration by fintech innovators across South Asia. Research report compiled by Sonali.', 4, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(263, 63, 63, 'BFUSD (BFUSD) - Tokenomics, Staking Yields & Supply Schedule', 'Sustainable proof-of-stake rewards with predictable emissions schedule. Strong staking participation by long-term institutional nodes. Research report compiled by Sahil.', 4, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(264, 64, 64, 'United Stables (U) - Market Valuation, Liquidity & INR Pair Trading', 'Robust liquidity across international and domestic order books with minimal slippage. Great accumulation candidate for long-term portfolio diversification. Research report compiled by Nidhi.', 3, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(265, 65, 65, 'USDGO (USDGO) - Cross-Chain Interoperability & Enterprise Solutions', 'Seamless bridging mechanisms and fast settlement times support enterprise remittance and decentralized supply-chain tracking use-cases. Research report compiled by Rohit.', 5, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(266, 66, 66, 'Ethereum Classic (ETC) - Technical Support, Volume Profile & Momentum Analysis', 'Forming higher lows on the daily chart with solid volume accumulation around key moving averages. Momentum oscillators indicate steady bullish continuation. Research report compiled by Chetna.', 4, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(267, 67, 67, 'Spiko Amundi Overnight Swap Fund (EUR) (EURSAFO) - Decentralized Governance & Community Growth', 'Vibrant and growing developer community with regular hackathons in Mumbai, Delhi, and Pune. High voter turnout on key improvement proposals (CIPs). Research report compiled by Sameer.', 4, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(268, 68, 68, 'POL (ex-MATIC) (POL) - DEX Volume Trends & Liquidity Pool Depth', '24-hour decentralized exchange volume surging with deep automated market maker (AMM) reserves protecting against high price impact. Research report compiled by Rashi.', 5, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(269, 69, 69, 'Bitway (BTW) - Macro Hedge Characteristics & Digital Store of Value', 'Increasingly viewed as a digital inflation hedge among tech-savvy millennials and young professionals looking for alternative wealth generation. Research report compiled by Vishal.', 5, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(270, 70, 70, 'Pi Network (PI) - Emerging Web3 Gaming & NFT Ecosystem Traction', 'High user engagement in Web3 mobile gaming dApps with zero gas sub-networks driving mass consumer onboarding. Research report compiled by Tanya.', 4, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(271, 71, 71, 'KuCoin (KCS) - Layer 1 Scalability & India Web3 Ecosystem Adoption', 'Demonstrates strong validator participation from Indian developer hubs like Bengaluru and Hyderabad. Network security and low latency make it ideal for high-frequency retail transactions. Research report compiled by Ashwin.', 5, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(272, 72, 72, 'Blockchain Capital (BCAP) - Smart Contract Growth & DeFi Protocol Inflows', 'High total value locked (TVL) observed across decentralized liquidity pools. Increasing dApp integration by fintech innovators across South Asia. Research report compiled by Jyoti.', 4, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(273, 73, 73, 'Quant (QNT) - Tokenomics, Staking Yields & Supply Schedule', 'Sustainable proof-of-stake rewards with predictable emissions schedule. Strong staking participation by long-term institutional nodes. Research report compiled by Ankit.', 4, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(274, 74, 74, 'Spiko EU T-Bills Money Market Fund (EUTBL) - Market Valuation, Liquidity & INR Pair Trading', 'Robust liquidity across international and domestic order books with minimal slippage. Great accumulation candidate for long-term portfolio diversification. Research report compiled by Vandana.', 3, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(275, 75, 75, 'Lighter (LIT) - Cross-Chain Interoperability & Enterprise Solutions', 'Seamless bridging mechanisms and fast settlement times support enterprise remittance and decentralized supply-chain tracking use-cases. Research report compiled by Harish.', 5, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(276, 76, 76, 'Janus Henderson Anemoy Treasury Fund (JTRSY) - Technical Support, Volume Profile & Momentum Analysis', 'Forming higher lows on the daily chart with solid volume accumulation around key moving averages. Momentum oscillators indicate steady bullish continuation. Research report compiled by Ankita.', 4, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(277, 77, 77, 'Gate (GT) - Decentralized Governance & Community Growth', 'Vibrant and growing developer community with regular hackathons in Mumbai, Delhi, and Pune. High voter turnout on key improvement proposals (CIPs). Research report compiled by Bharat.', 4, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(278, 78, 78, 'NEXO (NEXO) - DEX Volume Trends & Liquidity Pool Depth', '24-hour decentralized exchange volume surging with deep automated market maker (AMM) reserves protecting against high price impact. Research report compiled by Rekha.', 5, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(279, 79, 79, 'Invesco Short Duration US Government Securities Fund (USTB) - Macro Hedge Characteristics & Digital Store of Value', 'Increasingly viewed as a digital inflation hedge among tech-savvy millennials and young professionals looking for alternative wealth generation. Research report compiled by Gautam.', 5, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(280, 80, 80, 'Venice Token (VVV) - Emerging Web3 Gaming & NFT Ecosystem Traction', 'High user engagement in Web3 mobile gaming dApps with zero gas sub-networks driving mass consumer onboarding. Research report compiled by Shilpa.', 4, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(281, 81, 81, 'Algorand (ALGO) - Layer 1 Scalability & India Web3 Ecosystem Adoption', 'Demonstrates strong validator participation from Indian developer hubs like Bengaluru and Hyderabad. Network security and low latency make it ideal for high-frequency retail transactions. Research report compiled by Hemant.', 5, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(282, 82, 82, 'JUST (JST) - Smart Contract Growth & DeFi Protocol Inflows', 'High total value locked (TVL) observed across decentralized liquidity pools. Increasing dApp integration by fintech innovators across South Asia. Research report compiled by Lavanya.', 4, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(283, 83, 83, 'Cosmos Hub (ATOM) - Tokenomics, Staking Yields & Supply Schedule', 'Sustainable proof-of-stake rewards with predictable emissions schedule. Strong staking participation by long-term institutional nodes. Research report compiled by Jay.', 4, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(284, 84, 84, 'Kaspa (KAS) - Market Valuation, Liquidity & INR Pair Trading', 'Robust liquidity across international and domestic order books with minimal slippage. Great accumulation candidate for long-term portfolio diversification. Research report compiled by Manisha.', 3, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(285, 85, 85, 'Render (RENDER) - Cross-Chain Interoperability & Enterprise Solutions', 'Seamless bridging mechanisms and fast settlement times support enterprise remittance and decentralized supply-chain tracking use-cases. Research report compiled by Lokesh.', 5, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(286, 86, 86, 'Jupiter (JUP) - Technical Support, Volume Profile & Momentum Analysis', 'Forming higher lows on the daily chart with solid volume accumulation around key moving averages. Momentum oscillators indicate steady bullish continuation. Research report compiled by Poonam.', 4, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(287, 87, 87, '​​Stable (STABLE) - Decentralized Governance & Community Growth', 'Vibrant and growing developer community with regular hackathons in Mumbai, Delhi, and Pune. High voter turnout on key improvement proposals (CIPs). Research report compiled by Naveen.', 4, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(288, 88, 88, 'Official Trump (TRUMP) - DEX Volume Trends & Liquidity Pool Depth', '24-hour decentralized exchange volume surging with deep automated market maker (AMM) reserves protecting against high price impact. Research report compiled by Garima.', 5, '2026-08-28 06:36:02', '2026-08-28 06:36:02'),
(289, 89, 89, 'Janus Henderson Anemoy AAA CLO Fund (JAAA) - Macro Hedge Characteristics & Digital Store of Value', 'Increasingly viewed as a digital inflation hedge among tech-savvy millennials and young professionals looking for alternative wealth generation. Research report compiled by Pankaj.', 5, '2026-08-28 06:36:03', '2026-08-28 06:36:03'),
(290, 90, 90, 'GHO (GHO) - Emerging Web3 Gaming & NFT Ecosystem Traction', 'High user engagement in Web3 mobile gaming dApps with zero gas sub-networks driving mass consumer onboarding. Research report compiled by Archana.', 4, '2026-08-28 06:36:03', '2026-08-28 06:36:03'),
(291, 91, 91, 'YLDS (YLDS) - Layer 1 Scalability & India Web3 Ecosystem Adoption', 'Demonstrates strong validator participation from Indian developer hubs like Bengaluru and Hyderabad. Network security and low latency make it ideal for high-frequency retail transactions. Research report compiled by Rakesh.', 5, '2026-08-28 06:36:03', '2026-08-28 06:36:03'),
(292, 92, 92, 'Beldex (BDX) - Smart Contract Growth & DeFi Protocol Inflows', 'High total value locked (TVL) observed across decentralized liquidity pools. Increasing dApp integration by fintech innovators across South Asia. Research report compiled by Dolly.', 4, '2026-08-28 06:36:03', '2026-08-28 06:36:03'),
(293, 93, 93, 'Arbitrum (ARB) - Tokenomics, Staking Yields & Supply Schedule', 'Sustainable proof-of-stake rewards with predictable emissions schedule. Strong staking participation by long-term institutional nodes. Research report compiled by Sachin.', 4, '2026-08-28 06:36:03', '2026-08-28 06:36:03'),
(294, 94, 94, 'Pudgy Penguins (PENGU) - Market Valuation, Liquidity & INR Pair Trading', 'Robust liquidity across international and domestic order books with minimal slippage. Great accumulation candidate for long-term portfolio diversification. Research report compiled by Geeta.', 3, '2026-08-28 06:36:03', '2026-08-28 06:36:03'),
(295, 95, 95, 'VeChain (VET) - Cross-Chain Interoperability & Enterprise Solutions', 'Seamless bridging mechanisms and fast settlement times support enterprise remittance and decentralized supply-chain tracking use-cases. Research report compiled by Sandeep.', 5, '2026-08-28 06:36:03', '2026-08-28 06:36:03'),
(296, 96, 96, 'Filecoin (FIL) - Technical Support, Volume Profile & Momentum Analysis', 'Forming higher lows on the daily chart with solid volume accumulation around key moving averages. Momentum oscillators indicate steady bullish continuation. Research report compiled by Karishma.', 4, '2026-08-28 06:36:03', '2026-08-28 06:36:03'),
(297, 97, 97, 'PancakeSwap (CAKE) - Decentralized Governance & Community Growth', 'Vibrant and growing developer community with regular hackathons in Mumbai, Delhi, and Pune. High voter turnout on key improvement proposals (CIPs). Research report compiled by Saurabh.', 4, '2026-08-28 06:36:03', '2026-08-28 06:36:03'),
(298, 98, 98, 'Flare (FLR) - DEX Volume Trends & Liquidity Pool Depth', '24-hour decentralized exchange volume surging with deep automated market maker (AMM) reserves protecting against high price impact. Research report compiled by Leela.', 5, '2026-08-28 06:36:03', '2026-08-28 06:36:03'),
(299, 99, 99, 'XDC Network (XDC) - Macro Hedge Characteristics & Digital Store of Value', 'Increasingly viewed as a digital inflation hedge among tech-savvy millennials and young professionals looking for alternative wealth generation. Research report compiled by Tushar.', 5, '2026-08-28 06:36:03', '2026-08-28 06:36:03'),
(300, 100, 100, 'SPX6900 (SPX) - Emerging Web3 Gaming & NFT Ecosystem Traction', 'High user engagement in Web3 mobile gaming dApps with zero gas sub-networks driving mass consumer onboarding. Research report compiled by Madhu.', 4, '2026-08-28 06:36:03', '2026-08-28 06:36:03');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `created_at`, `updated_at`) VALUES
(1, 'Aarav', 'aarav1@crypto-market.in', '2026-08-28 06:13:50', '2026-08-28 06:35:46'),
(2, 'Ananya', 'ananya2@crypto-market.in', '2026-08-28 06:31:36', '2026-08-28 06:35:46'),
(3, 'Rohan', 'rohan3@crypto-market.in', '2026-08-28 06:31:36', '2026-08-28 06:35:46'),
(4, 'Priya', 'priya4@crypto-market.in', '2026-08-28 06:31:36', '2026-08-28 06:35:46'),
(5, 'Aditya', 'aditya5@crypto-market.in', '2026-08-28 06:31:36', '2026-08-28 06:35:46'),
(6, 'Sneha', 'sneha6@crypto-market.in', '2026-08-28 06:31:36', '2026-08-28 06:35:46'),
(7, 'Vikram', 'vikram7@crypto-market.in', '2026-08-28 06:31:36', '2026-08-28 06:35:46'),
(8, 'Neha', 'neha8@crypto-market.in', '2026-08-28 06:31:36', '2026-08-28 06:35:47'),
(9, 'Rahul', 'rahul9@crypto-market.in', '2026-08-28 06:31:36', '2026-08-28 06:35:47'),
(10, 'Pooja', 'pooja10@crypto-market.in', '2026-08-28 06:31:36', '2026-08-28 06:35:47'),
(11, 'Amit', 'amit11@crypto-market.in', '2026-08-28 06:31:36', '2026-08-28 06:35:47'),
(12, 'Divya', 'divya12@crypto-market.in', '2026-08-28 06:31:36', '2026-08-28 06:35:47'),
(13, 'Rajesh', 'rajesh13@crypto-market.in', '2026-08-28 06:31:36', '2026-08-28 06:35:47'),
(14, 'Kavita', 'kavita14@crypto-market.in', '2026-08-28 06:31:36', '2026-08-28 06:35:47'),
(15, 'Suresh', 'suresh15@crypto-market.in', '2026-08-28 06:31:36', '2026-08-28 06:35:47'),
(16, 'Deepika', 'deepika16@crypto-market.in', '2026-08-28 06:31:36', '2026-08-28 06:35:47'),
(17, 'Karthik', 'karthik17@crypto-market.in', '2026-08-28 06:31:36', '2026-08-28 06:35:47'),
(18, 'Swati', 'swati18@crypto-market.in', '2026-08-28 06:31:36', '2026-08-28 06:35:47'),
(19, 'Manish', 'manish19@crypto-market.in', '2026-08-28 06:31:36', '2026-08-28 06:35:47'),
(20, 'Ritu', 'ritu20@crypto-market.in', '2026-08-28 06:31:36', '2026-08-28 06:35:47'),
(21, 'Deepak', 'deepak21@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:47'),
(22, 'Meera', 'meera22@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:47'),
(23, 'Sanjay', 'sanjay23@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:47'),
(24, 'Anjali', 'anjali24@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:47'),
(25, 'Arjun', 'arjun25@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:47'),
(26, 'Sunita', 'sunita26@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:47'),
(27, 'Varun', 'varun27@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:47'),
(28, 'Shreya', 'shreya28@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:47'),
(29, 'Gaurav', 'gaurav29@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:47'),
(30, 'Isha', 'isha30@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:47'),
(31, 'Nikhil', 'nikhil31@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:47'),
(32, 'Tanvi', 'tanvi32@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:47'),
(33, 'Siddharth', 'siddharth33@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:47'),
(34, 'Bhavna', 'bhavna34@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:47'),
(35, 'Abhishek', 'abhishek35@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:47'),
(36, 'Pallavi', 'pallavi36@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:47'),
(37, 'Pranav', 'pranav37@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:47'),
(38, 'Payal', 'payal38@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:47'),
(39, 'Harsh', 'harsh39@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:47'),
(40, 'Radhika', 'radhika40@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:47'),
(41, 'Kunal', 'kunal41@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:47'),
(42, 'Rashmi', 'rashmi42@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:47'),
(43, 'Vivek', 'vivek43@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:47'),
(44, 'Nandini', 'nandini44@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:47'),
(45, 'Alok', 'alok45@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:47'),
(46, 'Simran', 'simran46@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:47'),
(47, 'Akash', 'akash47@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:47'),
(48, 'Shruti', 'shruti48@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:47'),
(49, 'Tarun', 'tarun49@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:47'),
(50, 'Komal', 'komal50@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:47'),
(51, 'Ayush', 'ayush51@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:47'),
(52, 'Riya', 'riya52@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:47'),
(53, 'Mohit', 'mohit53@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:47'),
(54, 'Kriti', 'kriti54@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:47'),
(55, 'Yash', 'yash55@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:47'),
(56, 'Sakshi', 'sakshi56@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:47'),
(57, 'Chetan', 'chetan57@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:47'),
(58, 'Vidya', 'vidya58@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:47'),
(59, 'Mayank', 'mayank59@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:47'),
(60, 'Preeti', 'preeti60@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:47'),
(61, 'Dev', 'dev61@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:47'),
(62, 'Sonali', 'sonali62@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:47'),
(63, 'Sahil', 'sahil63@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:47'),
(64, 'Nidhi', 'nidhi64@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:47'),
(65, 'Rohit', 'rohit65@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:47'),
(66, 'Chetna', 'chetna66@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:50'),
(67, 'Sameer', 'sameer67@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:52'),
(68, 'Rashi', 'rashi68@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:53'),
(69, 'Vishal', 'vishal69@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:53'),
(70, 'Tanya', 'tanya70@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:54'),
(71, 'Ashwin', 'ashwin71@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:54'),
(72, 'Jyoti', 'jyoti72@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:55'),
(73, 'Ankit', 'ankit73@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:56'),
(74, 'Vandana', 'vandana74@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:59'),
(75, 'Harish', 'harish75@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:59'),
(76, 'Ankita', 'ankita76@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:59'),
(77, 'Bharat', 'bharat77@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:59'),
(78, 'Rekha', 'rekha78@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:59'),
(79, 'Gautam', 'gautam79@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:59'),
(80, 'Shilpa', 'shilpa80@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:59'),
(81, 'Hemant', 'hemant81@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:59'),
(82, 'Lavanya', 'lavanya82@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:59'),
(83, 'Jay', 'jay83@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:59'),
(84, 'Manisha', 'manisha84@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:59'),
(85, 'Lokesh', 'lokesh85@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:59'),
(86, 'Poonam', 'poonam86@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:59'),
(87, 'Naveen', 'naveen87@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:59'),
(88, 'Garima', 'garima88@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:59'),
(89, 'Pankaj', 'pankaj89@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:59'),
(90, 'Archana', 'archana90@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:59'),
(91, 'Rakesh', 'rakesh91@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:59'),
(92, 'Dolly', 'dolly92@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:59'),
(93, 'Sachin', 'sachin93@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:59'),
(94, 'Geeta', 'geeta94@crypto-market.in', '2026-08-28 06:31:37', '2026-08-28 06:35:59'),
(95, 'Sandeep', 'sandeep95@crypto-market.in', '2026-08-28 06:31:38', '2026-08-28 06:35:59'),
(96, 'Karishma', 'karishma96@crypto-market.in', '2026-08-28 06:31:38', '2026-08-28 06:35:59'),
(97, 'Saurabh', 'saurabh97@crypto-market.in', '2026-08-28 06:31:38', '2026-08-28 06:35:59'),
(98, 'Leela', 'leela98@crypto-market.in', '2026-08-28 06:31:38', '2026-08-28 06:35:59'),
(99, 'Tushar', 'tushar99@crypto-market.in', '2026-08-28 06:31:38', '2026-08-28 06:36:00'),
(100, 'Madhu', 'madhu100@crypto-market.in', '2026-08-28 06:31:38', '2026-08-28 06:36:00');

-- --------------------------------------------------------

--
-- Table structure for table `watchlists`
--

CREATE TABLE `watchlists` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `coin_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `watchlists`
--

INSERT INTO `watchlists` (`id`, `user_id`, `coin_id`, `created_at`) VALUES
(201, 1, 1, '2026-08-28 06:36:00'),
(202, 2, 4, '2026-08-28 06:36:00'),
(203, 3, 7, '2026-08-28 06:36:00'),
(204, 4, 10, '2026-08-28 06:36:00'),
(205, 5, 13, '2026-08-28 06:36:00'),
(206, 6, 16, '2026-08-28 06:36:00'),
(207, 7, 19, '2026-08-28 06:36:00'),
(208, 8, 22, '2026-08-28 06:36:00'),
(209, 9, 25, '2026-08-28 06:36:00'),
(210, 10, 28, '2026-08-28 06:36:00'),
(211, 11, 31, '2026-08-28 06:36:00'),
(212, 12, 34, '2026-08-28 06:36:00'),
(213, 13, 37, '2026-08-28 06:36:00'),
(214, 14, 40, '2026-08-28 06:36:00'),
(215, 15, 43, '2026-08-28 06:36:00'),
(216, 16, 46, '2026-08-28 06:36:00'),
(217, 17, 49, '2026-08-28 06:36:00'),
(218, 18, 52, '2026-08-28 06:36:00'),
(219, 19, 55, '2026-08-28 06:36:00'),
(220, 20, 58, '2026-08-28 06:36:00'),
(221, 21, 61, '2026-08-28 06:36:00'),
(222, 22, 64, '2026-08-28 06:36:00'),
(223, 23, 67, '2026-08-28 06:36:00'),
(224, 24, 70, '2026-08-28 06:36:00'),
(225, 25, 73, '2026-08-28 06:36:00'),
(226, 26, 76, '2026-08-28 06:36:00'),
(227, 27, 79, '2026-08-28 06:36:00'),
(228, 28, 82, '2026-08-28 06:36:00'),
(229, 29, 85, '2026-08-28 06:36:00'),
(230, 30, 88, '2026-08-28 06:36:00'),
(231, 31, 91, '2026-08-28 06:36:00'),
(232, 32, 94, '2026-08-28 06:36:00'),
(233, 33, 97, '2026-08-28 06:36:00'),
(234, 34, 100, '2026-08-28 06:36:00'),
(235, 35, 3, '2026-08-28 06:36:00'),
(236, 36, 6, '2026-08-28 06:36:00'),
(237, 37, 9, '2026-08-28 06:36:00'),
(238, 38, 12, '2026-08-28 06:36:00'),
(239, 39, 15, '2026-08-28 06:36:00'),
(240, 40, 18, '2026-08-28 06:36:00'),
(241, 41, 21, '2026-08-28 06:36:00'),
(242, 42, 24, '2026-08-28 06:36:00'),
(243, 43, 27, '2026-08-28 06:36:00'),
(244, 44, 30, '2026-08-28 06:36:00'),
(245, 45, 33, '2026-08-28 06:36:00'),
(246, 46, 36, '2026-08-28 06:36:00'),
(247, 47, 39, '2026-08-28 06:36:00'),
(248, 48, 42, '2026-08-28 06:36:00'),
(249, 49, 45, '2026-08-28 06:36:00'),
(250, 50, 48, '2026-08-28 06:36:00'),
(251, 51, 51, '2026-08-28 06:36:00'),
(252, 52, 54, '2026-08-28 06:36:00'),
(253, 53, 57, '2026-08-28 06:36:00'),
(254, 54, 60, '2026-08-28 06:36:00'),
(255, 55, 63, '2026-08-28 06:36:00'),
(256, 56, 66, '2026-08-28 06:36:00'),
(257, 57, 69, '2026-08-28 06:36:00'),
(258, 58, 72, '2026-08-28 06:36:00'),
(259, 59, 75, '2026-08-28 06:36:00'),
(260, 60, 78, '2026-08-28 06:36:00'),
(261, 61, 81, '2026-08-28 06:36:00'),
(262, 62, 84, '2026-08-28 06:36:00'),
(263, 63, 87, '2026-08-28 06:36:00'),
(264, 64, 90, '2026-08-28 06:36:00'),
(265, 65, 93, '2026-08-28 06:36:00'),
(266, 66, 96, '2026-08-28 06:36:00'),
(267, 67, 99, '2026-08-28 06:36:00'),
(268, 68, 2, '2026-08-28 06:36:00'),
(269, 69, 5, '2026-08-28 06:36:00'),
(270, 70, 8, '2026-08-28 06:36:00'),
(271, 71, 11, '2026-08-28 06:36:00'),
(272, 72, 14, '2026-08-28 06:36:00'),
(273, 73, 17, '2026-08-28 06:36:00'),
(274, 74, 20, '2026-08-28 06:36:00'),
(275, 75, 23, '2026-08-28 06:36:00'),
(276, 76, 26, '2026-08-28 06:36:00'),
(277, 77, 29, '2026-08-28 06:36:00'),
(278, 78, 32, '2026-08-28 06:36:01'),
(279, 79, 35, '2026-08-28 06:36:01'),
(280, 80, 38, '2026-08-28 06:36:01'),
(281, 81, 41, '2026-08-28 06:36:01'),
(282, 82, 44, '2026-08-28 06:36:01'),
(283, 83, 47, '2026-08-28 06:36:01'),
(284, 84, 50, '2026-08-28 06:36:01'),
(285, 85, 53, '2026-08-28 06:36:01'),
(286, 86, 56, '2026-08-28 06:36:01'),
(287, 87, 59, '2026-08-28 06:36:01'),
(288, 88, 62, '2026-08-28 06:36:01'),
(289, 89, 65, '2026-08-28 06:36:01'),
(290, 90, 68, '2026-08-28 06:36:01'),
(291, 91, 71, '2026-08-28 06:36:01'),
(292, 92, 74, '2026-08-28 06:36:01'),
(293, 93, 77, '2026-08-28 06:36:01'),
(294, 94, 80, '2026-08-28 06:36:01'),
(295, 95, 83, '2026-08-28 06:36:01'),
(296, 96, 86, '2026-08-28 06:36:01'),
(297, 97, 89, '2026-08-28 06:36:01'),
(298, 98, 92, '2026-08-28 06:36:01'),
(299, 99, 95, '2026-08-28 06:36:01'),
(300, 100, 98, '2026-08-28 06:36:01');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `coins`
--
ALTER TABLE `coins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `coin_gecko_id` (`coin_gecko_id`),
  ADD KEY `coin_gecko_id_2` (`coin_gecko_id`),
  ADD KEY `symbol` (`symbol`);

--
-- Indexes for table `price_history`
--
ALTER TABLE `price_history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `coin_id` (`coin_id`,`timestamp`);

--
-- Indexes for table `research_notes`
--
ALTER TABLE `research_notes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `coin_id` (`coin_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `email_2` (`email`);

--
-- Indexes for table `watchlists`
--
ALTER TABLE `watchlists`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_id` (`user_id`,`coin_id`),
  ADD KEY `coin_id` (`coin_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `coins`
--
ALTER TABLE `coins`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=301;

--
-- AUTO_INCREMENT for table `price_history`
--
ALTER TABLE `price_history`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=601;

--
-- AUTO_INCREMENT for table `research_notes`
--
ALTER TABLE `research_notes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=307;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=101;

--
-- AUTO_INCREMENT for table `watchlists`
--
ALTER TABLE `watchlists`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=306;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `price_history`
--
ALTER TABLE `price_history`
  ADD CONSTRAINT `price_history_ibfk_1` FOREIGN KEY (`coin_id`) REFERENCES `coins` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `research_notes`
--
ALTER TABLE `research_notes`
  ADD CONSTRAINT `research_notes_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `research_notes_ibfk_2` FOREIGN KEY (`coin_id`) REFERENCES `coins` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `watchlists`
--
ALTER TABLE `watchlists`
  ADD CONSTRAINT `watchlists_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `watchlists_ibfk_2` FOREIGN KEY (`coin_id`) REFERENCES `coins` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
