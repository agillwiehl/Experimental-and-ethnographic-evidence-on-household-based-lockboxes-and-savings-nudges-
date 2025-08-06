

//import df_savings.xlsx from your file path
import excel "df_saving.xlsx", sheet("Sheet1") firstrow clear 



teffects ra (lead_saving_at_all, logit) (intent_tr), vce(cluster hh_id)

outreg2 using immediate_saving_ate_11_16_24.doc, replace ci ctitle (Saving at all - ATE) 




teffects ra (lead_saving_at_all, logit) (intent_tr) if expenditure_per_capita<4666.67, vce(cluster hh_id) 


outreg2 using immediate_saving_ate_11_16_24.doc, append ci ctitle (Saving at all - ATE, low expenditure) 
 

teffects ra (lead_saving_at_all, logit) (intent_tr) if expenditure_per_capita>=4666.67 & expenditure_per_capita<9800, vce(cluster hh_id)

outreg2 using immediate_saving_ate_11_16_24.doc, append ci ctitle (Saving at all - ATE, mid expenditure) 


teffects ra (lead_saving_at_all, logit) (intent_tr) if expenditure_per_capita>9800, vce(cluster hh_id)

outreg2 using immediate_saving_ate_11_16_24.doc, append ci ctitle (Saving at all - ATE, high expenditure) 
