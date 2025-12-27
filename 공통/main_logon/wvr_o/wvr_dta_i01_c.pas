unit wvr_dta_i01_c;

interface

uses SysUtils, Classes, Variants;

function WVR_DTA_COEXUSRT_QRY01( i_userid,
  i_grade,
  i_secret: string;
  var rtbl: Variant;
  var rtblnm: Variant ): LongInt;

function WVR_DTA_COUSERMT_QRY01( i_userid: string;
  var grpname: Variant): LongInt;

function WVR_DTA_COUSERMT_UPD01( i_userid: string;
  i_password: string): LongInt;

function WVR_DTA_MDXMAILT_QRY01( i_userid: string;
  var mailcount: Variant): LongInt;

function WVR_DTA_MDXMAILT_QRY02( i_userid: string;
  var meddept: Variant;
  var hname: Variant;
  var rsltname: Variant): LongInt;

function WVR_DTA_COUSERMT_QRY02( i_userid: string;
  var pwupdtt: Variant): LongInt;

function WVR_DTA_COPSWCKT_QRY01( var checkterm: Variant): LongInt;

function WVR_DTA_COUSERMT_UPD02( i_userid: string): LongInt;

implementation

uses DMUnit, ComFunc;

function WVR_DTA_COEXUSRT_QRY01( i_userid,
  i_grade,
  i_secret: string;
  var rtbl: Variant;
  var rtblnm: Variant ): LongInt;
var
  i: Integer;
begin
  with DM.ADOQuery1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'SELECT a.FILENAME, b.FILEDESC' +
          '  FROM CCEXUSRT a, CCEXECUT b' +
          '  WHERE a.FILENAME = b.FILENAME' +
          '    AND a.WKPERS = :i_userid ' 
          //'    AND a.grade = :i_grade ' +
          //'    AND a.secret = :i_secret '
      );
      Parameters.ParamByName('i_userid').Value := i_userid;
      //ParamByName('i_grade').Value := i_grade;
      //ParamByName('i_secret').Value := i_secret;
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          rtbl := VarArrayCreate([0, Result-1], varVariant);
          rtblnm := VarArrayCreate([0, Result-1], varVariant);
          for i := 0 to Result -1 do begin
            rtbl[i] := Fields[0].AsString;
            rtblnm[i] := Fields[1].AsString;
            Next();
          end;
        end;
      except
        on E: Exception do begin
          msg_error := E.Message;
          Result := -1;
        end;
      end;
    finally
      Close();
    end;
  end;
end;

function WVR_DTA_COUSERMT_QRY01( i_userid: string;
  var grpname: Variant): LongInt;
var
  i: Integer;
begin
  with DM.ADOQuery1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'SELECT  DEPT_NM' +
          '  FROM CCUSERMT a, CCDEPART b' +
          '  WHERE a.WKPERS = :i_userid ' +
          '    AND a.DEPT_CD = b.DEPT_CD'
      );
      Parameters.ParamByName('i_userid').Value := i_userid;
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          grpname := VarArrayCreate([0, Result-1], varVariant);
          for i := 0 to Result -1 do begin
            grpname[i] := Fields[0].AsString;

            Next();
          end;
        end;
      except
        on E: Exception do begin
          msg_error := E.Message;
          Result := -1;
        end;
      end;
    finally
      Close();
    end;
  end;
end;

function WVR_DTA_COUSERMT_UPD01( i_userid: string;
  i_password: string): LongInt;
begin
  with DM.ADOQuery1 do
  begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
        'UPDATE GAINSAMT ' +
        '  SET PWD = :i_password, ' +
        '      EDIT_DTE = CONVERT(CHAR(8),GETDATE(),112) ' +
        '  WHERE ID = :i_userid '
      );
      Parameters.ParamByName('i_userid').Value := i_userid;
      Parameters.ParamByName('i_password').Value := i_password;
      try
        ExecSQL();

        Result := 1;
      except
        on E: Exception do
        begin
          msg_error := E.Message;
          Result := -1;
        end;
      end;
    finally
      Close();
    end;
  end;
end;

function WVR_DTA_MDXMAILT_QRY01( i_userid: string;
  var mailcount: Variant): LongInt;
var
  i: Integer;
begin
  with DM.ADOQuery1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
        'SELECT COUNT(*) ' +
        '  FROM mdxmailt ' +
        '  WHERE receid = :i_userid ' +
        '    AND recedate IS NULL '
      );
      Parameters.ParamByName('i_userid').Value := i_userid;
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          mailcount := VarArrayCreate([0, Result-1], varVariant);
          for i := 0 to Result -1 do begin
            mailcount[i] := Fields[0].AsString;

            Next();
          end;
        end;
      except
        on E: Exception do begin
          msg_error := E.Message;
          Result := -1;
        end;
      end;
    finally
      Close();
    end;
  end;
end;

function WVR_DTA_MDXMAILT_QRY02( i_userid: string;
  var meddept: Variant;
  var hname: Variant;
  var rsltname: Variant): LongInt;
var
  i: Integer;
begin
  with DM.ADOQuery1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'select CASE isnull(rtrim(b.meddept), ''*'') WHEN ''*'' THEN c.grpname ELSE d.deptname END meddept,' +
          '       b.hname,' +
          '       a.rsltname' +
          '  from mdxmailt a, cousermt b, cogrpwmt c, codeptmt d' +
          '  where a.receid = :i_userid ' +
          '    and a.recedate is null' +
          '    and a.userid = b.userid' +
          '    and d.meddept =* b.meddept' +
          '    and c.groupw =* b.groupw' +
          '  order by workdate'
      );
      Parameters.ParamByName('i_userid').Value := i_userid;
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          meddept := VarArrayCreate([0, Result-1], varVariant);
          hname := VarArrayCreate([0, Result-1], varVariant);
          rsltname := VarArrayCreate([0, Result-1], varVariant);
          for i := 0 to Result - 1 do begin
            meddept[i] := Fields[0].AsString;
            hname[i]   := Fields[1].AsString;
            rsltname[i]:= Fields[2].AsString;

            Next();
          end;
        end;
      except
        on E: Exception do begin
          msg_error := E.Message;
          Result := -1;
        end;
      end;
    finally
      Close();
    end;
  end;
end;

function WVR_DTA_COUSERMT_QRY02( i_userid: string;
  var pwupdtt: Variant): LongInt;
var
  i: Integer;
begin
  with DM.ADOQuery1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
        'select convert(char(8), LST_UP_DTE, 112)+'' ''+convert(char(8), LST_UP_DTE, 112) ' +
        '  from CCUSERMT ' +
        '  where WKPERS = :i_userid'
      );
      Parameters.ParamByName('i_userid').Value := i_userid;
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          pwupdtt := VarArrayCreate([0, Result-1], varVariant);
          for i := 0 to Result - 1 do begin
            pwupdtt[i] := Fields[0].AsString;

            Next();
          end;
        end;
      except
        on E: Exception do begin
          msg_error := E.Message;
          Result := -1;
        end;
      end;
    finally
      Close();
    end;
  end;
end;

function WVR_DTA_COPSWCKT_QRY01( var checkterm: Variant): LongInt;
var
  i: Integer;
begin
  with DM.ADOQuery1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
        'select checkterm ' +
        '  from copswckt '
      );
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          checkterm := VarArrayCreate([0, Result-1], varVariant);
          for i := 0 to Result - 1 do begin
            checkterm[i] := Fields[0].AsString;
            Next();
          end;
        end;
      except
        on E: Exception do begin
          msg_error := E.Message;
          Result := -1;
        end;
      end;
    finally
      Close();
    end;
  end;
end;

function WVR_DTA_COUSERMT_UPD02( i_userid: string): LongInt;
begin
  with DM.ADOQuery1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
        'update CCUSERMT ' +
        '  set LST_UP_DTE = getdate() ' +
        '  where WKPERS = :i_userid'
      );
      Parameters.ParamByName('i_userid').Value := i_userid;
      try
        ExecSQL();

        Result := 1;
      except
        on E: Exception do begin
          msg_error := E.Message;
          Result := -1;
        end;
      end;
    finally
      Close();
    end;
  end;
end;

end.

