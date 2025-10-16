add-content -path C:\Users\papak\.ssh\config -value  @'

Host ${hostname}
     HostName ${hostname}
     User ${user}
     IdentityFile ${identityfile}
'@