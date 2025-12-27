library logon;

{ Important note about DLL memory management: ShareMem must be the
  first unit in your library's USES clause AND your project's (select
  View-Project Source) USES clause if your DLL exports any procedures or
  functions that pass strings as parameters or function results. This
  applies to all strings passed to and from your DLL--even those that
  are nested in records and classes. ShareMem is the interface unit to
  the DELPHIMM.DLL shared memory manager, which must be deployed along
  with your DLL. To avoid using DELPHIMM.DLL, pass string information
  using PChar or ShortString parameters. }

uses
  ShareMem,
  SysUtils,
  Classes,
  ulogon in 'ulogon.pas' {fLogon},
  ComFunc in 'comfunc.pas',
  check in 'check.pas',
  NetworkComfunc in 'NetworkComfunc.pas',
  chkureqt in 'chkureqt.pas' {CHKFREQT},
  DMUnit in 'DMUnit.pas' {DM: TDataModule},
  lgn_dta_m01_c in 'lgn_dta_m01_c.pas',
  GB1112T in 'GB1112T.pas' {GB1112S};

exports
  Check_User,
  Check_User_Pass,
  //Check_Wvr_Version,
  Check_User_Exec,
  Check_Jinlyo_Reqt,
  LogIn,
  LogOut;

begin
end.
