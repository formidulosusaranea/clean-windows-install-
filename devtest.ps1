.
sc.exe config lmhosts start= disabled
sc.exe stop lmhosts
sc.exe config FDResPub start= disabled
sc.exe stop FDResPub

sc.exe config CDPSvc start= disabled
sc.exe stop CDPSvc

sc.exe config  start= disabled
sc.exe stop 

sc.exe config  start= disabled
sc.exe stop 
