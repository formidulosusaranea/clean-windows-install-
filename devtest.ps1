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

sc.exe config EventSystem start= auto
sc.exe start EventSystem
sc.exe config SENS start= auto
sc.exe start SENS


