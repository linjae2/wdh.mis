unit MonAveUseT0;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   StdCtrls,
   Spin,
   Buttons,
   ExtCtrls,
   ComCtrls;

type
   TMonAveUseS0 = class(TForm)
      SpeedButton1: TSpeedButton;
      SpeedButton2: TSpeedButton;
      Panel1: TPanel;
      Label1: TLabel;
      Panel2: TPanel;
      Label2: TLabel;
      dtp_Dte: TDateTimePicker;
      Label3: TLabel;
      combx_MgtDept: TComboBox;
      Label4: TLabel;
      rgKBN: TRadioGroup;
      procedure SpeedButton1Click(Sender: TObject);
      procedure SpeedButton2Click(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure FormCreate(Sender: TObject);
      procedure FormShow(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   MonAveUseS0: TMonAveUseS0;

implementation

uses ge1_t_09_c,
   GEWait,
   GeFunc,
   DBT1;

{$R *.DFM}

procedure TMonAveUseS0.SpeedButton1Click(Sender: TObject);
var
   sFromDate, sToDate: string;
   rv: LongInt;
   liKBN: Integer;
begin
   if combx_MgtDept.Items.IndexOf(combx_MgtDept.Text) = -1 then
      begin
         MessageDlg('존재하지 않는 관리부서입니다.!!', mtWarning, [mbOK], 0);
         combx_MgtDept.SelectAll;
         combx_MgtDept.SetFocus;
         Exit;
      end;

   ShowWait(2);
   Application.ProcessMessages;
   liKBN := StrToIntDef(Trim(Copy(rgKBN.Items.Strings[rgKBN.Itemindex], 1, 2)), 3) * -1;
   sFromDate := FormatDateTime('YYYY-MM', IncMonth(dtp_Dte.Date, liKBN)) + '-00';
   sToDate := FormatDateTime('YYYY-MM', IncMonth(dtp_Dte.Date, -1)) + '-99';

   rv := ge1_t_09_002(combx_MgtDept.Text, sFromDate, sToDate);

   HideWait;
   if (rv <= 0) then
      MessageBox(Self.Handle, '작업도중 에러가 발생했습니다.', '에러', mb_IconInformation)
   else
      MessageBox(Self.Handle, '성공적으로 이뤄졌습니다.', '성공', mb_IconInformation);
end;

procedure TMonAveUseS0.SpeedButton2Click(Sender: TObject);
begin
   Close;
end;

procedure TMonAveUseS0.FormClose(Sender: TObject;
   var Action: TCloseAction);
begin
   Action := CaFree;
   MonAveUseS0 := nil;
end;

procedure TMonAveUseS0.FormCreate(Sender: TObject);
begin
   dtp_Dte.Date := Date;

   with DM1.CDSet_MgtQry do
      begin
         if not (Active) then
            Open;
         First;
         while not EOF do
            begin
               combx_MgtDept.Items.Add(FieldByName('MGT_DEPT').Value);
               Next;
            end;
      end;

end;

procedure TMonAveUseS0.FormShow(Sender: TObject);
begin
   combx_MgtDept.Text := GetDept(s_UserId);
end;

end.
