-- ====================================================================
-- PROJECT: Multi-Asset Financial Portfolio Analysis
-- DESCRIPTION: Standardizes and analyzes historical market data across 
--              heterogeneous sources (Coca-Cola, Toyota, Intel, BMW).
-- ====================================================================

USE FinancialPortfolioDB;
GO

-- 1. Create a Standardized View to unify type mismatches and case variance
CREATE OR ALTER VIEW v_PortfolioMaster AS
SELECT 
    CAST([Date] AS DATE) AS TradeDate,
    'Coca-Cola' AS AssetName,
    CAST([Close] AS DECIMAL(18,4)) AS ClosingPrice
FROM dbo.KO_CocaCola_Stock_Prices_1980_2026

UNION ALL

SELECT 
    CAST([Date] AS DATE) AS TradeDate,
    'Toyota' AS AssetName,
    CAST([Close] AS DECIMAL(18,4)) AS ClosingPrice
FROM dbo.ToyotaStock

UNION ALL

SELECT 
    CAST([date] AS DATE) AS TradeDate,
    'Intel' AS AssetName,
    CAST([close] AS DECIMAL(18,4)) AS ClosingPrice
FROM dbo.IntelStock

UNION ALL

SELECT 
    CAST([date] AS DATE) AS TradeDate,
    'BMW' AS AssetName,
    CAST([close] AS DECIMAL(18,4)) AS ClosingPrice
FROM dbo.BMWStock;
GO

-- 2. Compute close-to-close returns, asset volatility, and extreme variants
WITH RankedPrices AS (
    SELECT 
        TradeDate,
        AssetName,
        ClosingPrice,
        LAG(ClosingPrice, 1) OVER (PARTITION BY AssetName ORDER BY TradeDate) AS PreviousClose
    FROM v_PortfolioMaster
),
DailyReturns AS (
    SELECT 
        TradeDate,
        AssetName,
        ClosingPrice,
        ROUND(((ClosingPrice - PreviousClose) / PreviousClose) * 100, 4) AS DailyReturnPct
    FROM RankedPrices
    WHERE PreviousClose IS NOT NULL
)
SELECT 
    AssetName,
    COUNT(TradeDate) AS TotalActiveTradingDays,
    ROUND(MIN(ClosingPrice), 2) AS MinimumPrice,
    ROUND(MAX(ClosingPrice), 2) AS MaximumPrice,
    ROUND(AVG(DailyReturnPct), 4) AS AverageDailyReturnPct,
    ROUND(STDEV(DailyReturnPct), 2) AS Volatility_Risk_Pct,
    ROUND(MAX(DailyReturnPct), 2) AS BestSingleDayReturn_Pct,
    ROUND(MIN(DailyReturnPct), 2) AS WorstSingleDayReturn_Pct
FROM DailyReturns
GROUP BY AssetName
ORDER BY AverageDailyReturnPct DESC;
GO