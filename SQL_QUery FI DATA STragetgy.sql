-- Databricks notebook source
-- MAGIC %md
-- MAGIC # Fact Details - table
-- MAGIC ## Count check

-- COMMAND ----------

Select count(*) from gfdo_qa_catalog.gf_fin_inforgl_sem.detail_f

-- COMMAND ----------

select count(distinct Gldt_Gltrn_Unique_Id) from gfdo_qa_catalog.gf_fin_inforgl_sem.detail_f

-- COMMAND ----------



-- COMMAND ----------

-- MAGIC %md
-- MAGIC ## MetaData Check

-- COMMAND ----------

DESCRIBE gfdo_qa_catalog.gf_fin_inforgl_sem.detail_f

-- COMMAND ----------

-- MAGIC %md
-- MAGIC ## edge case data validation

-- COMMAND ----------

Select * from gfdo_qa_catalog.gf_fin_inforgl_sem.detail_f 
WHERE Gldt_Year = 2025 AND Gldt_Month = 12
order by Gldt_Gltrn_Unique_Id desc

-- COMMAND ----------

SELECT Gldt_Year, Gldt_Month, sum(Gldt_Tran_Amt), sum(Gldt_Unit_Amt), sum(Gldt_Cad_Amt), sum(Gldt_Usd_Amt), sum(Gldt_Hkd_Amt), sum(Gldt_Func_Amt), sum(Gldt_Alt1_Amt), sum(Gldt_Alt2_Amt) from gfdo_qa_catalog.gf_fin_inforgl_sem.detail_f
group by Gldt_Year, Gldt_Month
ORDER BY Gldt_Year, Gldt_Month


-- COMMAND ----------

-- MAGIC %md
-- MAGIC # Fact GLBALANCE
-- MAGIC ## Countcheck

-- COMMAND ----------

Select count(*) from gfdo_qa_catalog.gf_fin_inforgl_sem.glbalance_f

-- COMMAND ----------

-- MAGIC %md
-- MAGIC ## Meta check

-- COMMAND ----------

describe gfdo_qa_catalog.gf_fin_inforgl_sem.glbalance_f

-- COMMAND ----------

-- MAGIC %md
-- MAGIC ## Edgecase and Financial Amount check

-- COMMAND ----------

SELECT Glba_Year, Glba_Month, sum(Glba_Txn_Amt), sum(Glba_Units_Amt), sum(Glba_Alt1_Amt), sum(Glba_Alt2_Amt), sum(Glba_Func_Amt), sum(Glba_Funcc_Amt), sum(Glba_Cad_Amt), sum(Glba_Cadc_Amt), sum(Glba_Cadpl_Amt), sum(Glba_Cadplc_Amt), sum(Glba_Usd_Amt), sum(Glba_Usdc_Amt), sum(Glba_Usdpl_Amt
), sum(Glba_Usdplc_Amt), sum(Glba_Hkd_Amt), sum(Glba_Hkdc_Amt),sum(Glba_Hkdplc_Amt), sum(Glba_Hkdpl_Amt)  from gfdo_qa_catalog.gf_fin_inforgl_sem.glbalance_f
group by Glba_Year, Glba_Month
ORDER BY Glba_Year, Glba_Month 




-- COMMAND ----------

Select * from gfdo_qa_catalog.gf_fin_inforgl_sem.glbalance_f 
WHERE Glba_Year = 2025 AND Glba_Month = 12
order by Btch_Id desc
