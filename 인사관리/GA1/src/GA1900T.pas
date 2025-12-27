// 프로그램명 : 각종증명서인쇄(GA1900S)
unit GA1900T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, ComCtrls, Mask, Db,DBClient, DBCtrls, Grids,
  DBGrids, ADODB, Variants;

type
  TGA1900S = class(TForm)
    Panel2: TPanel;
    bbt_close: TBitBtn;
    bbt_print: TBitBtn;
    rg_1: TRadioGroup;
    DTP1: TDateTimePicker;
    Label1: TLabel;
    Label2: TLabel;
    EditDeal: TEdit;
    Label3: TLabel;
    EditUse: TEdit;
    GroupBox1: TGroupBox;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    DS1: TDataSource;
    dbed_ID: TDBEdit;
    dbed_NM: TDBEdit;
    dbed_ENM: TDBEdit;
    dbed_SSN: TDBEdit;
    dbed_3: TDBEdit;
    dbed_From: TDBEdit;
    dbed_11: TDBEdit;
    dbed_To: TDBEdit;
    dbed_Jobtype: TDBEdit;
    Label10: TLabel;
    dbed_EJobtype: TDBEdit;
    dbed_Lu_DEPT_CD: TDBEdit;
    DBGrid1: TDBGrid;
    DSReport: TDataSource;
    bbt_preview: TBitBtn;
    bbt_input: TBitBtn;
    bbt_delete: TBitBtn;
    Panel5: TPanel;
    Panel1: TPanel;
    CDSet1: TADOQuery;
    CDSet1Lu_JOBTYPE_CD: TStringField;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1ENG_NM: TStringField;
    CDSet1HANMUN_NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1PYSTEP: TStringField;
    CDSet1JOB_CD: TStringField;
    CDSet1IN_DTE: TStringField;
    CDSet1POSRK_DTE: TStringField;
    CDSet1RET_DTE: TStringField;
    CDSet1DEPT_CD: TStringField;
    CDSet1Lu_JOBTYPE_ENM: TStringField;
    CDSet1SUSPN_FROM: TStringField;
    CDSet1SUSPN_TO: TStringField;
    CDSet1Lu_DEPT_CD: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSetReport: TADOQuery;
    CDSetReportLu_JOBTYPE_CD: TStringField;
    CDSetReportLu_DEPT_CD: TStringField;
    CDSetReportID: TStringField;
    CDSetReportNM: TStringField;
    CDSetReportENG_NM: TStringField;
    CDSetReportHANMUN_NM: TStringField;
    CDSetReportSSN: TStringField;
    CDSetReportIN_DTE: TStringField;
    CDSetReportRET_DTE: TStringField;
    CDSetReportDEPT_CD: TStringField;
    CDSetReportSUSPN_FROM: TStringField;
    CDSetReportJOBTYPE_CD: TStringField;
    CheckBox1: TCheckBox;
    pnl_Indte: TPanel;
    Panel4: TPanel;
    CheckBox2: TCheckBox;
    In_Dte1: TDateTimePicker;
    Ret_Dte1: TDateTimePicker;
    Label9: TLabel;
    CheckBox3: TCheckBox;
    In_Dte2: TDateTimePicker;
    Ret_Dte2: TDateTimePicker;
    Label16: TLabel;
    CheckBox4: TCheckBox;
    In_Dte3: TDateTimePicker;
    Ret_Dte3: TDateTimePicker;
    Label17: TLabel;
    CheckBox5: TCheckBox;
    In_Dte4: TDateTimePicker;
    Ret_Dte4: TDateTimePicker;
    Label18: TLabel;
    CDSetReportLu_JOBTYPE_ENM: TStringField;
    procedure bbt_closeClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_printClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure bbt_inputClick(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure rg_1Click(Sender: TObject);
    procedure dbed_NMKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure CheckBox1Click(Sender: TObject);
  private
    { Private declarations }
  public
    Year, Month, Day: word;
    sBirth, sFromDate, sToDate, sCurDate :  String;

    { Public declarations }
  end;

var
  GA1900S: TGA1900S;

implementation

uses
    GA8480B, GA8490B, GA8491B,
    GA1001T, GADMCOT, mUtils ;

{$R *.DFM}


procedure TGA1900S.FormShow(Sender: TObject);
begin
   with GADMCOS do
   begin
     // 직원직종
     CDSet005.Active := False;
     CDSet005.Active := True;
     //공통부서 (인사 사용중인것만 가져온다)
     CDSet099.Active := False;
     CDSet099.Active := True;
   end;
   
   CDSet1.Parameters.ParamByName('IN_ID2').Value := '';
   CDSet1.Active := True;

   dbed_ID.SetFocus ;
   // 현재날짜로 세팅
   with GADMCOS do
   begin
     CDSet_Sysdate.Active := False;
     CDSet_Sysdate.Active := True;
     DTP1.Date     :=  StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
     In_Dte1.Date  :=  StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
     In_Dte2.Date  :=  StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
     In_Dte3.Date  :=  StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
     In_Dte4.Date  :=  StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
     Ret_Dte1.Date :=  StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
     Ret_Dte2.Date :=  StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
     Ret_Dte3.Date :=  StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
     Ret_Dte4.Date :=  StrToDate2(CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
   end;

   CDSetReport.Active :=  False;
   CDSetReport.Parameters.ParamByName('IN_ID').Value := '';
   CDSetReport.Active :=  True ;

   dbed_NM.SetFocus;
end;

procedure TGA1900S.bbt_closeClick(Sender: TObject);
begin
   GA1900S.Close;
   GA1900S.Free;
end;

procedure TGA1900S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA1900S := nil;
   Action := caFree;
end;

procedure TGA1900S.bbt_printClick(Sender: TObject);
var
ssExeName: string;
begin
   if CDSetReport.IsEmpty then
   begin
     MessageDlg('조회를 먼저 하십시오.', mtWarning, [mbOk], 0);
     Exit;
   end;

   if rg_1.ItemIndex = -1 then
   begin
     MessageDlg('출력물을 선택하십시오.', mtWarning, [mbOk], 0);
     Exit;
   end;

   Try
     Screen.Cursor := crHourGlass ;

     // 인쇄물을 선택하여 인쇄
     case rg_1.ItemIndex of
     0 : // 재직증명서
        begin
           CDSetReport.First;

           While not CDSetReport.Eof do
           begin
             if ( Trim(CDSetReport.FieldByName('RET_DTE').AsString) <> '' )  then
             begin
                DBGrid1.SelectedRows.CurrentRowSelected := True;
                MessageDlg('퇴직자입니다.', mtWarning, [mbOk], 0);
                CDSetReport.Delete;
                Exit;
             end;

             CDSetReport.Next;
           end;

           CDSetReport.First;

           GA8480R := TGA8480R.create(Application);
           GA8480R.QuickRep1.PreviewInitialState := wsMaximized;


          { //2019.11.05 그림이 나왔다 안나왔다해서 보완해봄 -start
           ssExeName := UpperCase(Application.ExeName);
           ssExeName := StringReplace(ssExeName, 'GA1.EXE', 'logo.jpg', [rfReplaceAll ]);

           GA8480R.QRImage2.picture.LoadFromFile(ssExeName);
           //2019.11.05 그림이 나왔다 안나왔다해서 보완해봄 -end
          }

           if  (Sender as TBitBtn).Tag = 1 then
           begin
               GA8480R.QuickRep1.Print
           end
           else if (Sender as TBitBtn).Tag = 2 then
           begin
                GA8480R.QuickRep1.Preview;
           end;

           GA8480R.Free;
        end;
     1 : // 퇴직증명서
        begin
           CDSetReport.First;

           While not CDSetReport.Eof do
           begin
              if ( Trim(CDSet1.FieldByName('RET_DTE').AsString) = '' ) then
              begin
                DBGrid1.SelectedRows.CurrentRowSelected := True;

                MessageDlg('재직자입니다.', mtWarning, [mbOk], 0);
                CDSetReport.Delete;
              Exit;
             end;
             CDSetReport.Next;
           end;

           CDSetReport.First;

           GA8480R := TGA8480R.create(Application);
           GA8480R.QuickRep1.PreviewInitialState := wsMaximized;

           if (Sender as TBitBtn).Tag = 1 then
             GA8480R.QuickRep1.Print
           else if (Sender as TBitBtn).Tag = 2 then
           begin
             Screen.Cursor := crDefault ;
             GA8480R.QuickRep1.Preview;
           end;

           GA8480R.Free;
        end;
     2 :  // 경력증명서
        begin
           CDSetReport.First;
           While not CDSetReport.Eof do
           begin
           //  if (Trim(CDSetReport.FieldByName('RET_DTE').AsString) <> '' )  then
           //  begin
           //     DBGrid1.SelectedRows.CurrentRowSelected := True;
           //  end;
           //
           //  if (CDSetReport.FieldByName('RET_DTE').AsString <> '' )  then
           //  begin
           //     DBGrid1.SelectedRows.CurrentRowSelected := True;
           //     MessageDlg('퇴직자입니다.', mtWarning, [mbOk], 0);
           //     CDSetReport.Delete;
           //     Exit;
           //  end;
             DBGrid1.SelectedRows.CurrentRowSelected := True;
             CDSetReport.Next;
           end;

           CDSetReport.First;
           GA8480R := TGA8480R.create(Application);
           GA8480R.QuickRep1.PreviewInitialState := wsMaximized;

           if (Sender as TBitBtn).Tag = 1 then
             GA8480R.QuickRep1.Print
           else if (Sender as TBitBtn).Tag = 2 then
           begin
             Screen.Cursor := crDefault ;
             GA8480R.QuickRep1.Preview;
           end;

           GA8480R.Free;
        end;
     3 :  // 영문재직증명서
        begin
           CDSetReport.First;
           While not CDSetReport.Eof do
           begin
             if ( CDSetReport.FieldByName('ENG_NM').Value = NULL )  then
             begin
                DBGrid1.SelectedRows.CurrentRowSelected := True;
                MessageDlg('영문명이 없습니다.', mtWarning, [mbOk], 0);
                CDSetReport.Delete;
                Exit;
             end;
             if (CDSetReport.FieldByName('RET_DTE').AsString <> '' )  then
             begin
                DBGrid1.SelectedRows.CurrentRowSelected := True;
                MessageDlg('퇴직자입니다.', mtWarning, [mbOk], 0);
                CDSetReport.Delete;
                Exit;
             end;

             CDSetReport.Next;
           end;

           CDSetReport.First;

           GA8490R := TGA8490R.create(Application);
           GA8490R.QuickRep1.PreviewInitialState := wsMaximized;

           if (Sender as TBitBtn).Tag = 1 then
             GA8490R.QuickRep1.Print
           else if (Sender as TBitBtn).Tag = 2 then
           begin
             Screen.Cursor := crDefault ;
             GA8490R.QuickRep1.Preview;
           end;

           GA8490R.Free;
        end;
     4 :  // 영문경력증명서
        begin
           CDSetReport.First;
           While not CDSetReport.Eof do
           begin
              if ( CDSet1.FieldByName('ENG_NM').Value = NULL )  then
              begin
                DBGrid1.SelectedRows.CurrentRowSelected := True;
                MessageDlg('영문명이 없습니다.', mtWarning, [mbOk], 0);
                CDSetReport.Delete;
                Exit;
              end;

              if ( Trim(CDSet1.FieldByName('RET_DTE').AsString) = '' ) then
              begin
                DBGrid1.SelectedRows.CurrentRowSelected := True;
                MessageDlg('재직자입니다.', mtWarning, [mbOk], 0);
                CDSetReport.Delete;
                Exit;
              end;
             CDSetReport.Next;
           end;
           CDSetReport.First;

           GA8491R := TGA8491R.create(Application);
           GA8491R.QuickRep1.PreviewInitialState := wsMaximized;

           if (Sender as TBitBtn).Tag = 1 then
             GA8491R.QuickRep1.Print
           else if (Sender as TBitBtn).Tag = 2 then
           begin
             Screen.Cursor := crDefault ;
             GA8491R.QuickRep1.Preview;
           end;

           GA8491R.Free;
        end;
     end;

   finally
     Screen.Cursor := crDefault ;
   end;
end;

procedure TGA1900S.bbt_inputClick(Sender: TObject);
begin
   CDSetReport.Parameters.ParamByName('IN_ID').Value := dbed_ID.Text;
   CDSetReport.Active :=  True;

   //먼저 빈 레코드를 하나 추가한다.
   CDSetReport.Append;
   //대상자Grid에 없는 정보는 기본정보에서 대입한다.
   CDSetReport.FieldByName('ID').Value         := CDSet1.FieldByName('ID').Value;
   CDSetReport.FieldByName('NM').Value         := CDSet1.FieldByName('NM').Value;
   CDSetReport.FieldByName('ENG_NM').Value     := CDSet1.FieldByName('ENG_NM').Value;
   CDSetReport.FieldByName('HANMUN_NM').Value  := CDSet1.FieldByName('HANMUN_NM').Value;
   CDSetReport.FieldByName('SSN').Value        := CDSet1.FieldByName('SSN').Value;
   CDSetReport.FieldByName('IN_DTE').Value     := CDSet1.FieldByName('IN_DTE').Value ;
   CDSetReport.FieldByName('RET_DTE').Value    := CDSet1.FieldByName('RET_DTE').Value;
   CDSetReport.FieldByName('DEPT_CD').Value    := CDSet1.FieldByName('DEPT_CD').Value;
   CDSetReport.FieldByName('SUSPN_FROM').Value := CDSet1.FieldByName('SUSPN_FROM').Value ;
   CDSetReport.FieldByName('JOBTYPE_CD').Value := CDSet1.FieldByName('JOBTYPE_CD').Value ;
   CDSetReport.Post;
end;

procedure TGA1900S.bbt_deleteClick(Sender: TObject);
begin
   if CDSetReport.IsEmpty then
   begin
     MessageDlg('삭제할 내용이 없습니다 !', mtWarning, [mbOk], 0);
     Exit;
   end;

   CDSetReport.Delete;
   dbed_NM.SetFocus;
end;

procedure TGA1900S.rg_1Click(Sender: TObject);
begin
   CDSet1.Active :=  False ;
   CDSet1.Parameters.ParamByName('IN_ID2').Value := '';
   CDSet1.Active :=  True ;

   CDSetReport.Active :=  False;
   CDSetReport.Parameters.ParamByName('IN_ID').Value := '';
   CDSetReport.Active :=  True ;

   dbed_NM.SetFocus;
end;

procedure TGA1900S.dbed_NMKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  sString : String;
begin
   if rg_1.ItemIndex < 0 then
   begin
     MessageDlg('출력물을 선택하십시오.', mtWarning, [mbOk], 0);
     Exit;
   end;

   if (Key = VK_Return) and (Length(Trim(dbed_NM.Text)) > 0) then
   begin
     Try
       Screen.Cursor := crHourGlass;

       GA1001S := TGA1001S.Create(Self);
       GA1001S.CDSetnm.Close;
       GA1001S.CDSetnm.SQL.Clear;

       sString := ' SELECT  ID,	NM,	SSN, JOBTYPE_CD, POSRK_CD, DEPT_CD,  RET_DTE   FROM GAINSAMT   '
                  +'WHERE NM LIKE ''' + Trim(dbed_NM.Text)+'%''';

       GA1001S.CDSetnm.SQL.Text := sString;
       GA1001S.CDSetnm.Open;

       if GA1001S.CDSetnm.IsEmpty then
       begin
          ShowMessage('동일명이 없습니다 !');
          GA1001S.Free;
          Exit;
       end;

       //동명이인이 없을경우 조회한다
       if ( GA1001S.CDSetnm.RecordCount = 1 ) then
       begin
          dbed_ID.Text := GA1001S.CDSetnm.FieldByName('ID').AsString;
          dbed_NM.Text := GA1001S.CDSetnm.FieldByName('NM').AsString;
          GA1001S.Free;
       end
       //동명이인이 있을 경우 화면을 띄운다
       else if GA1001S.ShowModal = mrOk then
       begin
          dbed_ID.Text := GA1001S.CDSetnm.FieldByName('ID').AsString;
          dbed_NM.Text := GA1001S.CDSetnm.FieldByName('NM').AsString;
          GA1001S.Free;
       end;

       CDSet1.Parameters.ParamByName('IN_ID2').Value := dbed_ID.Text;
       CDSet1.Active:= False;
       CDSet1.Active:= True;

       if ( CDSet1.RecordCount < 1 ) then
       begin
         MessageDlg('직원이 없습니다.', mtWarning, [mbOk], 0);
         Exit;
       end;

       case  rg_1.ItemIndex of
       0 : // 재직증명서
          begin
            if ( CDSet1.FieldByName('RET_DTE').Value <> NULL )  then
            begin
              MessageDlg('퇴직자입니다.', mtWarning, [mbOk], 0);
                if CDSetReport.IsEmpty then
                   begin
                   Exit;
                   end
                else
                   begin
                   CDSetReport.Delete;
                   dbed_NM.SetFocus;
                   Exit;
                   end;
            end;
          end;
       1 : // 퇴직증명서
          begin
            if ( CDSet1.FieldByName('RET_DTE').Value = NULL ) then
            begin
              MessageDlg('재직자입니다.', mtWarning, [mbOk], 0);
                if CDSetReport.IsEmpty then
                   begin
                   Exit;
                   end
                else
                   begin
                   CDSetReport.Delete;
                   dbed_NM.SetFocus;
                   Exit;
                   end;
            end;
          end;
       2 :  // 경력증명서
          begin
            //if ( CDSet1.FieldByName('RET_DTE').Value = NULL ) then
            //begin
            //  MessageDlg('재직자입니다.', mtWarning, [mbOk], 0);
            //    if CDSetReport.IsEmpty then
            //       begin
            //       Exit;
            //       end
            //    else
            //       begin
            //       CDSetReport.Delete;
            //       dbed_NM.SetFocus;
            //       Exit;
            //       end;
            //end;
          end;
       3 :  // 영문재직증명서
          begin
            if ( CDSet1.FieldByName('ENG_NM').Value = NULL )  then
            begin
               MessageDlg('영문명이 없습니다.', mtWarning, [mbOk], 0);
                if CDSetReport.IsEmpty then
                   begin
                   Exit;
                   end
                else
                   begin
                   CDSetReport.Delete;
                   dbed_NM.SetFocus;
                   Exit;
                   end;
            end;
            if ( CDSet1.FieldByName('RET_DTE').Value <> NULL )  then
            begin
               MessageDlg('퇴직자입니다.', mtWarning, [mbOk], 0);
                if CDSetReport.IsEmpty then
                   begin
                   Exit;
                   end
                else
                   begin
                   CDSetReport.Delete;
                   dbed_NM.SetFocus;
                   Exit;
                   end;
            end;
          end;
       4 :  // 영문경력증명서
          begin
            if ( CDSet1.FieldByName('ENG_NM').Value = NULL )  then
            begin
              MessageDlg('영문명이 없습니다.', mtWarning, [mbOk], 0);
                if CDSetReport.IsEmpty then
                   begin
                   Exit;
                   end
                else
                   begin
                   CDSetReport.Delete;
                   dbed_NM.SetFocus;
                   Exit;
                   end;
            end;

            if ( CDSet1.FieldByName('RET_DTE').Value = NULL ) then
            begin
              MessageDlg('재직자입니다.', mtWarning, [mbOk], 0);
                if CDSetReport.IsEmpty then
                   begin
                   Exit;
                   end
                else
                   begin
                   CDSetReport.Delete;
                   dbed_NM.SetFocus;
                   Exit;
                   end;
            end;
          end;
       end;

       dbed_NM.SelectAll;
       bbt_inputClick(Sender);

     finally
       Screen.Cursor := crDefault;
     end;
   end;
end;

procedure TGA1900S.CheckBox1Click(Sender: TObject);
begin
  if pnl_Indte.Visible = False then
     pnl_Indte.Visible := True
  else
     pnl_Indte.Visible := False;
end;

end.
