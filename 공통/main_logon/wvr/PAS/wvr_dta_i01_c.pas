unit wvr_dta_i01_c;

interface

uses SysUtils, Classes, Variants;

function wvr_dta_mdxpannt_qry09(i_fromdate,
                                i_enddate: string;
                                var va_workdate,
                                    va_rsltname,
                                    va_text,
                                    va_hname: Variant): Integer;

function WVR_DTA_COEXUSRT_QRY01( i_userid,
  i_grade,
  i_secret: string;
  var rtbl: Variant;
  var rtblnm: Variant ): LongInt;

function WVR_DTA_COUSERMT_QRY01( i_userid: string;
  var grpname: Variant;
  var logintime: Variant): LongInt;

function WVR_DTA_COUSERMT_UPD01( i_userid: string;
  i_password: string): LongInt;

function WVR_DTA_MDXMAILT_QRY01( i_userid: string;
  var mailcount: Variant): LongInt;

function WVR_DTA_MDXMAILT_QRY02( i_userid: string;
  var workdate: Variant;
  var userid: Variant;
  var receid: Variant;
  var meddept: Variant;
  var hname: Variant;
  var rsltname: Variant): LongInt;

function WVR_DTA_MDXMAILT_UPD01( i_workdate: string;
  i_userid: string;
  i_receid: string;
  i_notified: string ): LongInt;

function WVR_DTA_COUSERMT_QRY02( i_userid: string;
  var pwupdtt: Variant): LongInt;

function WVR_DTA_COUSERMT_QRY03( i_meddept: string;
  var userid: Variant;
  var hname: Variant;
  var onoff: Variant;
  var telno: Variant;
  var email: Variant;
  var grpname: Variant;
  var pcname: Variant;
  var userip: Variant): LongInt;

function WVR_DTA_COUSERMT_QRY04( i_groupw: string;
  var userid: Variant;
  var hname: Variant;
  var onoff: Variant;
  var telno: Variant;
  var email: Variant;
  var grpname: Variant;
  var pcname: Variant;
  var userip: Variant): LongInt;

function WVR_DTA_COPSWCKT_QRY01( var checkterm: Variant): LongInt;

function WVR_DTA_COUSERMT_UPD02( i_userid: string): LongInt;

function WVR_DTA_COLGHIST_UPD01( i_userid: string;
  i_rtbl: string): LongInt;

function WVR_DTA_CODEPTMT_QRY01(
  var deptgubn: Variant;
  var meddept: Variant;
  var deptname: Variant): LongInt;

function WVR_DTA_CODEPTMT_QRY02(
  i_meddept: string;
  var deptname: Variant): LongInt;

implementation

uses uDM, ADODB; //, ComFunc;

var
   msg_error: string;

function WVR_DTA_COEXUSRT_QRY01( i_userid,
  i_grade,
  i_secret: string;
  var rtbl: Variant;
  var rtblnm: Variant ): LongInt;
var
  i: Integer;
begin
//  DM.Connect;
  with DM.AdoQuery1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'SELECT a.FILENAME, b.FILEDESC'   +
          '  FROM CCEXUSRT a, CCEXECUT b'   +
          '  WHERE a.FILENAME = b.FILENAME' +
          '    AND b.USE_YN = ''Y'''        +
          '    AND a.WKPERS = :i_userid ');

      Parameters.ParamByName('i_userid').Value := i_userid;

      try
        Open();
        Result   := RecordCount;

        if Result > 0 then begin
          rtbl   := VarArrayCreate([0, Result-1], varVariant);
          rtblnm := VarArrayCreate([0, Result-1], varVariant);

          for i := 0 to Result -1 do begin
            rtbl[i]   := Fields[0].AsString;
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
//  dm.Disconnect;
end;

function WVR_DTA_COUSERMT_QRY01( i_userid: string;
  var grpname: Variant;
  var logintime: Variant): LongInt;
var
  i: Integer;
begin
  with DM.AdoQuery1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'SELECT  DEPT_NM,  ' +
          '        convert(char(10), getdate(), 111)+'' ''+convert(char(8), getdate(), 108)' +
          '  FROM CCUSERMT a, CCDEPART b'  +
          '  WHERE a.WKPERS  = :i_userid ' +
          '    AND a.DEPT_CD = b.DEPT_CD'

      );
      Parameters.ParamByName('i_userid').Value := i_userid;
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          grpname   := VarArrayCreate([0, Result-1], varVariant);
          logintime := VarArrayCreate([0, Result-1], varVariant);
          for i := 0 to Result -1 do begin
            grpname[i] := Fields[0].AsString;
            logintime[i] := Fields[1].AsString;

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

function WVR_DTA_COUSERMT_UPD01( i_userid: string; i_password: string): LongInt;
begin
//  DM.Connect;
  with DM.ADOQuery1 do
  begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
        'UPDATE GAINSAMT ' +
        '  SET PWD      = :i_password, ' +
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
//  DM.Disconnect;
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
  var workdate: Variant;
  var userid: Variant;
  var receid: Variant;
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
          'select convert(char(10), a.workdate, 111)+'' ''+convert(char(8), a.workdate, 108) workdate,' +
          '       a.userid,' +
          '       a.receid,' +
          '       CASE isnull(rtrim(b.meddept), ''*'') WHEN ''*'' THEN c.grpname ELSE d.deptname END meddept,' +
          '       b.hname,' +
          '       a.rsltname' +
          '  from mdxmailt a, cousermt b, cogrpwmt c, codeptmt d' +
          '  where a.receid = :i_userid ' +
          '    and a.recedate is null' +
          '    and isnull(a.notified, ''N'') = ''N''' +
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
          workdate := VarArrayCreate([0, Result-1], varVariant);
          userid := VarArrayCreate([0, Result-1], varVariant);
          receid := VarArrayCreate([0, Result-1], varVariant);
          meddept := VarArrayCreate([0, Result-1], varVariant);
          hname := VarArrayCreate([0, Result-1], varVariant);
          rsltname := VarArrayCreate([0, Result-1], varVariant);
          for i := 0 to Result - 1 do begin
            workdate[i] := Fields[0].AsString;
            userid[i] := Fields[1].AsString;
            receid[i] := Fields[2].AsString;
            meddept[i] := Fields[3].AsString;
            hname[i]   := Fields[4].AsString;
            rsltname[i]:= Fields[5].AsString;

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

function WVR_DTA_MDXMAILT_UPD01( i_workdate: string;
  i_userid: string;
  i_receid: string;
  i_notified: string ): LongInt;
begin
  with DM.ADOQuery1 do
  begin
    Close( );
    try
      SQL.Clear( );
      SQL.Add(
        'update mdxmailt' +
        '  set notified = :i_notified' +
        '  where workdate = convert(datetime, :i_workdate)' +
        '    and userid = :i_userid' +
        '    and receid = :i_receid'
      );
      try
        Parameters.ParamByName( 'i_notified' ).Value := i_notified;
        Parameters.ParamByName( 'i_workdate' ).Value := i_workdate;
        Parameters.ParamByName( 'i_userid' ).Value := i_userid;
        Parameters.ParamByName( 'i_receid' ).Value := i_receid;

        ExecSQL( );

        Result := RowsAffected;
      except
        on E: Exception do
        begin
          msg_error := E.Message;
          Result := -1;
        end;
      end;
    finally
      Close( );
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
        'select LST_UP_DTE ' +
        '  from CCUSERMT   ' +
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

function WVR_DTA_COUSERMT_QRY03( i_meddept: string;
  var userid: Variant;
  var hname: Variant;
  var onoff: Variant;
  var telno: Variant;
  var email: Variant;
  var grpname: Variant;
  var pcname: Variant;
  var userip: Variant): LongInt;
var
  i: Integer;
begin
  with DM.ADOQuery1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'SELECT a.userid, a.hname, b.onoff, a.telno, a.email, c.grpname,' +
          '       b.pcname, b.userip' +
          '  FROM cousermt a, (select a.userid,' +
          '                      case convert(char(10), isnull(a.todate, ''2999/12/31''), 111)' +
          '                        when ''2999/12/31'' then ''1''' +
          '                        else ''''' +
          '                      end onoff,' +
          '                      a.pcname,' +
          '                      a.userip' +
          '                    from colghist a, (select userid, max(lstlogdt) as max_lstlogdt' +
          '                                       from colghist' +
          '                                       where lstlogdt = convert(date, getdate())' +
          '                                         and rtbl = ''OCSMAINFORM''' +
          '                                       group by userid) b' +
          '                    where a.lstlogdt = b.max_lstlogdt' +
          '                      and a.userid = b.userid' +
          '                      and a.rtbl = ''OCSMAINFORM'') b, cogrpbmt c' +
          '  WHERE a.meddept = :i_meddept' +
          '    AND a.yyyymmdd >= getdate()' +
          '    AND a.userid *= b.userid' +
          '    AND a.groupw = c.groupw' +
          '    AND a.groupb = c.groupb' +
          '  ORDER BY a.hname, b.onoff DESC'
      );
      Parameters.ParamByName('i_meddept').Value := i_meddept;
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          userid := VarArrayCreate([0, Result-1], varVariant);
          hname := VarArrayCreate([0, Result-1], varVariant);
          onoff := VarArrayCreate([0, Result-1], varVariant);
          telno := VarArrayCreate([0, Result-1], varVariant);
          email := VarArrayCreate([0, Result-1], varVariant);
          grpname := VarArrayCreate([0, Result-1], varVariant);
          pcname := VarArrayCreate([0, Result-1], varVariant);
          userip := VarArrayCreate([0, Result-1], varVariant);
          for i := 0 to Result - 1 do begin
            userid[i] := Fields[0].AsString;
            hname[i] := Fields[1].AsString;
            onoff[i] := Fields[2].AsString;
            telno[i] := Fields[3].AsString;
            email[i] := Fields[4].AsString;
            grpname[i] := Fields[5].AsString;
            pcname[i] := Fields[6].AsString;
            userip[i] := Fields[7].AsString;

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

function WVR_DTA_COUSERMT_QRY04( i_groupw: string;
  var userid: Variant;
  var hname: Variant;
  var onoff: Variant;
  var telno: Variant;
  var email: Variant;
  var grpname: Variant;
  var pcname: Variant;
  var userip: Variant): LongInt;
var
  i: Integer;
begin
  with DM.ADOQuery1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'SELECT a.userid, a.hname, b.onoff, a.telno, a.email, c.grpname,' +
          '       b.pcname, b.userip' + 
          '  FROM cousermt a, (select a.userid,' +
          '                      case convert(char(10), isnull(a.todate, ''2999/12/31''), 111)' +
          '                        when ''2999/12/31'' then ''1''' +
          '                        else ''''' +
          '                      end onoff,' +
          '                      a.pcname,' +
          '                      a.userip' +
          '                    from colghist a, (select userid, max(lstlogdt) as max_lstlogdt' +
          '                                       from colghist' +
          '                                       where lstlogdt = convert(date, getdate())' +
          '                                         and rtbl = ''OCSMAINFORM''' +
          '                                       group by userid) b' +
          '                    where a.lstlogdt = b.max_lstlogdt' +
          '                      and a.userid = b.userid' +
          '                      and a.rtbl = ''OCSMAINFORM'') b, cogrpbmt c' +
          '  WHERE a.groupw = :i_groupw' +
          '    AND a.yyyymmdd >= getdate()' +
          '    AND a.userid *= b.userid' +
          '    AND a.groupw = c.groupw' +
          '    AND a.groupb = c.groupb' +
          '  ORDER BY a.hname, b.onoff DESC'
      );
      Parameters.ParamByName('i_groupw').Value := i_groupw;
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          userid := VarArrayCreate([0, Result-1], varVariant);
          hname := VarArrayCreate([0, Result-1], varVariant);
          onoff := VarArrayCreate([0, Result-1], varVariant);
          telno := VarArrayCreate([0, Result-1], varVariant);
          email := VarArrayCreate([0, Result-1], varVariant);
          grpname := VarArrayCreate([0, Result-1], varVariant);
          pcname := VarArrayCreate([0, Result-1], varVariant);
          userip := VarArrayCreate([0, Result-1], varVariant);
          for i := 0 to Result - 1 do begin
            userid[i] := Fields[0].AsString;
            hname[i] := Fields[1].AsString;
            onoff[i] := Fields[2].AsString;
            telno[i] := Fields[3].AsString;
            email[i] := Fields[4].AsString;
            grpname[i] := Fields[5].AsString;
            pcname[i] := Fields[6].AsString;
            userip[i] := Fields[7].AsString;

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

function WVR_DTA_COLGHIST_UPD01( i_userid: string;
  i_rtbl: string): LongInt;
begin
  with DM.ADOQuery1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
        'update colghist ' +
        '  set todate = getdate()' +
        '  where userid = :i_userid' +
        '    and rtbl = :i_rtbl' +
        '    and todate is null'
      );
      Parameters.ParamByName('i_userid').Value := i_userid;
      Parameters.ParamByName('i_rtbl').Value := i_rtbl;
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

function WVR_DTA_CODEPTMT_QRY01(
  var deptgubn: Variant;
  var meddept: Variant;
  var deptname: Variant): LongInt;
var
  i: Integer;
begin
  with DM.ADOQuery1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'SELECT ''M'', meddept, deptname' +  // 진료과
          '  FROM codeptmt' +
          ' UNION ALL' +
          ' SELECT ''W'', groupw, grpname' +   // 사용자그룹
          '  FROM cogrpwmt' +
          '  WHERE groupw NOT IN (''DO'', ''NU'')' +
          ' ORDER BY 1, 2'
      );
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          deptgubn := VarArrayCreate([0, Result-1], varVariant);
          meddept := VarArrayCreate([0, Result-1], varVariant);
          deptname := VarArrayCreate([0, Result-1], varVariant);
          for i := 0 to Result - 1 do begin
            deptgubn[i] := Fields[0].AsString;
            meddept[i] := Fields[1].AsString;
            deptname[i] := Fields[2].AsString;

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

function WVR_DTA_CODEPTMT_QRY02(
  i_meddept: string;
  var deptname: Variant): LongInt;
var
  i: Integer;
begin
  with DM.ADOQuery1 do
  begin
    Close( );
    try
      SQL.Clear( );
      SQL.Add(
          'select deptname' +
          '  from codeptmt' +
          '  where meddept = :i_meddept'
      );
      try
        Parameters.ParamByName( 'i_meddept' ).Value := i_meddept;

        Open( );

        Result := RecordCount;
        if Result > 0 then
        begin
          deptname := VarArrayCreate([0, Result-1], varVariant);
          for i := 0 to Result - 1 do
          begin
            deptname[i] := Fields[0].AsString;

            Next( );
          end;
        end;
      except
        on E: Exception do
        begin
          msg_error := E.Message;
          Result := -1;
        end;
      end;
    finally
      Close( );
    end;
  end;
end;

function wvr_dta_mdxpannt_qry09(i_fromdate,
                                i_enddate: string;
                                var va_workdate,
                                    va_rsltname,
                                    va_text,
                                    va_hname: Variant): Integer;
var
   i: Integer;
begin
     with DM.ADOQuery1 do begin
          Close();
          try
             SQL.Clear();
             SQL.Add('select a.workdate, '
                    + '      a.rsltname, '
                    + '       a.text, '
                    + '       b.hname '
                    + 'from mdxpannt a, cousermt b '
                    + 'where a.fromdate <= convert(datetime, :i_fromdate) '
                    + '  and a.enddate >= convert(datetime, :i_enddate) '
                    + '  and a.gubun = ''0'' '
                    + '  and a.userid = b.userid '
                    + 'order by workdate desc ');

             Parameters.ParamByName('i_fromdate').Value := i_fromdate;
             Parameters.ParamByName('i_enddate').Value := i_enddate;

             try
                Open();

                Result := 0;
                while not Eof do begin
                      Result := Result + 1;
                      Next;
                end;

                First;

                if Result > 0 then begin
                   va_workdate := VarArrayCreate([0, Result-1], varVariant);
                   va_rsltname := VarArrayCreate([0, Result-1], varVariant);
                   va_text     := VarArrayCreate([0, Result-1], varVariant);
                   va_hname    := VarArrayCreate([0, Result-1], varVariant);

                   for i := 0 to Result - 1 do begin
                       va_workdate[i] := Fields[0].AsString;
                       va_rsltname[i] := Fields[1].AsString;
                       va_text    [i] := Fields[2].AsString;
                       va_hname   [i] := Fields[3].AsString;

                       Next();
                   end;
                end;
             except on E: Exception do begin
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

