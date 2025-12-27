unit GB5241T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, StdCtrls, Grids, BaseGrid, AdvGrid, Buttons, Gauges,
  ExtCtrls, DB, ADODB, AdvObj;

type
  TGB5241S = class(TForm)
    Panel1: TPanel;
    Gauge1: TGauge;
    bbt_close: TBitBtn;
    bbt_save: TBitBtn;
    BitBtn1: TBitBtn;
    StatusBar1: TStatusBar;
    Label3: TLabel;
    dtp_Accur_Dt: TDateTimePicker;
    OpenDialog1: TOpenDialog;
    editgrid: TAdvStringGrid;
    ListBox1: TListBox;
    UpdateQuery: TADOQuery;
    Label1: TLabel;
    Label2: TLabel;
    procedure BitBtn1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure bbt_closeClick(Sender: TObject);
    procedure EditGridGetEditorType(Sender: TObject; ACol,
      ARow: Integer; var AEditor: TEditorType);
    procedure bbt_saveClick(Sender: TObject);
    procedure editgridDrawCell(Sender: TObject; ACol, ARow: Integer;
      Rect: TRect; State: TGridDrawState);
  private
    { Private declarations }
    ComboListItem  : TStringList;
    Function INSERT_GBYREXTT ( ACCUR_DT  : String;
                               ID        : String;
                               ACCUR_CLS : String;
                               ACCUR_MN  : String ) : Integer;
    Function DELETE_GBYREXTT ( ACCUR_DT  : String;
                               ID        : String;
                               ACCUR_CLS : String ) : Integer;

    Procedure ComboSetting;
  public
    { Public declarations }
  end;

var
  GB5241S: TGB5241S;

implementation

uses GBDMT, mUtils, comfunc;

{$R *.dfm}

procedure TGB5241S.BitBtn1Click(Sender: TObject);
var
 i : integer;
begin
  EditGrid.ColCount := 10;
  EditGrid.FixedCols := 6;
  if OpenDialog1.Execute then
  begin
    EditGrid.LoadFromXLS(OpenDialog1.FileName);
  end;
  for i := 6 to EditGrid.ColCount - 1 do
  begin
    AutoSizeGridColumnSync(EditGrid,i);
  end;
end;

procedure TGB5241S.FormShow(Sender: TObject);
begin
     GBDMS.CDSet_Sysdate.Active := True;
     dtp_Accur_Dt.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
     GBDMS.CDSet_Sysdate.Active := False;
     ComboSetting;
end;

procedure TGB5241S.bbt_closeClick(Sender: TObject);
begin
    Close;
end;

procedure TGB5241S.EditGridGetEditorType(Sender: TObject; ACol,
  ARow: Integer; var AEditor: TEditorType);
begin
    if ARow = 0 then
    begin
        if (ACol >= 6) and (Acol <= 15) then
           aEditor := edComboList;
(*
        case acol of
            1:aEditor:=edComboList;
            2:aEditor:=edEditBtn;
            3:aEditor:=edSpinEdit;
            4:aEditor:=edDateEdit;
        end;
*)
    end;
end;

procedure TGB5241S.bbt_saveClick(Sender: TObject);
var
  nCol,nRow :  Integer;
  sDte : String;
  nCount : Integer;
  rc : Integer;
begin
  Try
      Cursor :=  crHourGlass;
      sDte := Copy(DateToStr2(dtp_Accur_Dt.DateTime),1,4);
      rc := 1;
      nCount := 0;
      Gauge1.MaxValue := (EditGrid.ColCount - 6) * (EditGrid.RowCount - 2);
      Gauge1.MinValue := 0;
      Gauge1.Progress := 0;
      begin_work(UpdateQuery);
      For nCol := 6 to  EditGrid.ColCount - 1 do
      begin
          for nRow := 1 to EditGrid.RowCount - 1 do
          begin
              if Trim(EditGrid.Cells[nCol,0]) <> '' then
              begin
                  //ListBox1.Items.Add(EditGrid.Cells[0,nRow] + '    '  + EditGrid.Cells[2,nRow] + '    '  + EditGrid.Cells[nCol,0] + '     '  + IntToStr(nCol) + '   '  + IntToStr(nRow) + '   '  + IntToStr(StrToIntDef(Trim(EditGrid.Cells[nCol,nRow]),0)));
                     EditGrid.SelectRange(ncol,ncol,nrow,nrow);
                     DELETE_GBYREXTT( sDte,
                                       EditGrid.Cells[0,nRow],
                                       IntToStr(ComboListItem.IndexOf(EditGrid.Cells[nCol,0]) + 1));

                      rc := INSERT_GBYREXTT ( sDte,
                                              EditGrid.Cells[0,nRow],
                                              IntToStr(ComboListItem.IndexOf(EditGrid.Cells[nCol,0]) + 1),
                                              IntToStr(StrToIntDef(Trim(EditGrid.Cells[nCol,nRow]),0)));
                  if rc < 0 then
                  begin
                      rollback_work(UpdateQuery);
                      ShowMessage('실패하었습니다');
                      Break;
                  end;
              end;
              INC(nCount);
              Label2.Caption := FormatFloat('###,###',  nCount);
              Label2.Repaint;
              Gauge1.Progress := Gauge1.Progress + 1;
          end;
      end;
      if rc > 0 then
      begin
          commit_work(UpdateQuery);
          Gauge1.Progress := 0;
          ShowMessage('완료되었습니다');
      end;
  Finally
      Cursor :=  crDefault;
  end;
end;


Function TGB5241S.INSERT_GBYREXTT ( ACCUR_DT  : String;
                                   ID        : String;
                                   ACCUR_CLS : String;
                                   ACCUR_MN  : String ) : Integer;
var
  iResult : Integer;
begin
    iResult := 1;
    Try
        with UpdateQuery do
        begin
            Sql.Clear;
            Sql.Add('INSERT INTO GBYREXTT (');
            Sql.Add('  ACCUR_DT    ,     ');       //*발생일자        */
            Sql.Add('  ID          ,     ');       //*개인번호        */
            Sql.Add('  ACCUR_CLS   ,     ');       //*발생구분        */
            Sql.Add('  ACCUR_MN    ,     ');       //*발생금액        */
            Sql.Add('  EDIT_DT     ,     ');       //*수정일          */
            Sql.Add('  EDIT_ID  ) VALUES (    ');
            Sql.Add('  ' + '''' + Trim(ACCUR_DT)  + '''    ,     ');       //*발생일자        */
            Sql.Add('  ' + '''' + Trim(ID)        + '''    ,     ');       //*개인번호        */
            Sql.Add('  ' + '''' + Trim(ACCUR_CLS) + '''    ,     ');       //*발생구분        */
            Sql.Add('  ' +        ACCUR_MN        + '      ,     ');       //*발생금액        */
            Sql.Add('  CONVERT(CHAR(8),GETDATE(),112)      ,     ');       //*수정일          */
            Sql.Add('  ' + '''' + Trim(s_UserId)        + '''  ) ');
            ExecSql;
        end;
    except
      iResult := -1;
    end; { try end }
    Result := iResult;
end;


Function TGB5241S.DELETE_GBYREXTT ( ACCUR_DT  : String;
                                    ID        : String;
                                    ACCUR_CLS : String) : Integer;
var
  iResult : Integer;
begin
    iResult := 1;
    Try
        with UpdateQuery do
        begin
            Sql.Clear;
            Sql.Add(' DELETE FROM GBYREXTT');
            Sql.Add(' WHERE  ACCUR_DT  = ' + '''' + Trim(ACCUR_DT)  + '''         ');       //*발생일자        */
            Sql.Add('  AND   ID        = ' + '''' + Trim(ID)        + '''         ');       //*개인번호        */
            Sql.Add('  AND  ACCUR_CLS  = ' + '''' + Trim(ACCUR_CLS) + '''         ');       //*발생구분        */
            ExecSql;
        end;
    except
      iResult := -1;
    end; { try end }
    Result := iResult;
end;



Procedure TGB5241S.ComboSetting;
begin
        EditGrid.Clear;
        ComboListItem := TStringList.Create;
        EditGrid.ClearComboString;
        with UpdateQuery do
        begin
            Sql.Clear;
            Sql.Add(' SELECT LARGRP_CD,SMAGRP_CD,KOR_NM,REM,EDIT_DT,EDIT_ID  FROM GBCCODET ');
            Sql.Add(' WHERE LARGRP_CD = ''J2'' ');
            Sql.Add(' ORDER BY CONVERT(INT,SMAGRP_CD) ');
            Open;
            First;
            While Not Eof do
            begin
                EditGrid.AddComboString(FieldByName('KOR_NM').AsString);
                ComboListItem.Add(FieldByName('KOR_NM').AsString);
                Next;
            end;
        end;
end;
procedure TGB5241S.editgridDrawCell(Sender: TObject; ACol, ARow: Integer;
  Rect: TRect; State: TGridDrawState);
begin
  if (ARow >= 0) and ((ACol < 6)) then
  begin
    StringGrid_DrawCell(Sender,ACol, ARow,Rect,1);
  end;
end;

end.

