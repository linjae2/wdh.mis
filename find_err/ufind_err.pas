unit ufind_err;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, RzButton, Grids, BaseGrid, AdvGrid, AdvCGrid, DB, ADODB,
  StdCtrls;

type
  TForm1 = class(TForm)
    ADOConnection1: TADOConnection;
    ADOQuery0: TADOQuery;
    AdvColumnGrid1: TAdvColumnGrid;
    RzBitBtn1: TRzBitBtn;
    ADOQuery1: TADOQuery;
    ADOQuery2: TADOQuery;
    Label1: TLabel;
    Button1: TButton;
    EditYYYY: TEdit;
    EditMM: TEdit;
    procedure RzBitBtn1Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.RzBitBtn1Click(Sender: TObject);
var
   i, r: Integer;
begin
     if not ADOConnection1.Connected then
        ADOConnection1.Connected := True;

     //
     ADOQuery0.Active := False;
     ADOQuery0.SQL.Clear;
     ADOQuery0.SQL.Add('select distinct SUP_ACCT_CD from GCCACCTT order by SUP_ACCT_CD ');
     ADOQuery0.Active := True;


     ADOQuery1.Active := False;
     ADOQuery1.SQL.Clear;
     ADOQuery1.SQL.Add('select isnull(sum(MD_SUM),0), isnull(sum(MC_SUM),0) from GCSSSMNT '
                     + 'where FIS_YR = ''' + EditYYYY.Text + '''' 
                     + '  and FIS_MONTH = ''' + EditMM.Text + ''''
                     + '  and ACCT_CD = :i_acct_cd '
                     + '  and MGTITEM1 is null '
                     + '  and MGTITEM2 is null '
                     + '  and MGTITEM3 is null ');


     ADOQuery2.Active := False;
     ADOQuery2.SQL.Clear;
     ADOQuery2.SQL.Add('select isnull(sum(a.MD_SUM),0), isnull(sum(a.MC_SUM),0) from GCSSSMNT a, GCCACCTT b '
                     + 'where FIS_YR = ''' + EditYYYY.Text + '''' 
                     + '  and FIS_MONTH = ''' + EditMM.Text + ''''
                     + '  and b.SUP_ACCT_CD = :i_sup_acct_cd '
                     + '  and a.ACCT_CD = b.ACCT_CD '
                     + '  and MGTITEM1 is null '
                     + '  and MGTITEM2 is null '
                     + '  and MGTITEM3 is null ');                     


     r := ADOQuery0.RecordCount;

     AdvColumnGrid1.ClearNormalCells;
     AdvColumnGrid1.RowCount := r + 1;

     for i := 0 to r - 1 do begin

         Label1.Caption := inttostr(i+1) + '/' + inttostr(r);
         Label1.Repaint;

         AdvColumnGrid1.Cells[0, i+1] := ADOQuery0.Fields[0].Value;


         ADOQuery1.Active := False;
         ADOQuery1.Parameters.ParamByName('i_acct_cd').Value := ADOQuery0.Fields[0].Value;
         ADOQuery1.Active := True;

         AdvColumnGrid1.Cells[1, i+1] := FormatFloat('#,0', StrToIntDef(ADOQuery1.Fields[0].Value, 0));
         AdvColumnGrid1.Cells[2, i+1] := FormatFloat('#,0', StrToIntDef(ADOQuery1.Fields[1].Value, 0));



         ADOQuery2.Active := False;
         ADOQuery2.Parameters.ParamByName('i_sup_acct_cd').Value := ADOQuery0.Fields[0].Value;
         ADOQuery2.Active := True;

         AdvColumnGrid1.Cells[3, i+1] := FormatFloat('#,0', StrToIntDef(ADOQuery2.Fields[0].Value, 0));
         AdvColumnGrid1.Cells[4, i+1] := FormatFloat('#,0', StrToIntDef(ADOQuery2.Fields[1].Value, 0));


         if StrToIntDef(ADOQuery1.Fields[0].Value, 0) - StrToIntDef(ADOQuery2.Fields[0].Value, 0) <> 0 then
            AdvColumnGrid1.Cells[5, i+1] := FormatFloat('#,0', StrToIntDef(ADOQuery1.Fields[0].Value, 0) - StrToIntDef(ADOQuery2.Fields[0].Value, 0));


         if StrToIntDef(ADOQuery1.Fields[1].Value, 0) - StrToIntDef(ADOQuery2.Fields[1].Value, 0) <> 0 then
            AdvColumnGrid1.Cells[6, i+1] := FormatFloat('#,0', StrToIntDef(ADOQuery1.Fields[1].Value, 0) - StrToIntDef(ADOQuery2.Fields[1].Value, 0));



//         form1.Repaint;



         ADOQuery0.Next;
     end;

end;

procedure TForm1.Button1Click(Sender: TObject);
begin
     AdvColumnGrid1.SaveToXLS('errorlist.xls');
end;

end.
