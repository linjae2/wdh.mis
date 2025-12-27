unit GEWait;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   ComCtrls,
   StdCtrls,
   ExtCtrls,
   ADODB,
   DB,
   Gauges;

type
   TGEWaitFrm = class(TForm)
      Panel1 : TPanel;
      lbl_Wait : TLabel;
      lbl_Message : TLabel;
      Animate1 : TAnimate;
      Gauge1 : TGauge;
      Timer1 : TTimer;
      Img_Wait : TImage;
      procedure FormCreate(Sender : TObject);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure Timer1Timer(Sender : TObject);
      procedure FormDestroy(Sender : TObject);
   private
      { Private declarations }
      gDataSet : TDataSet;
   public
      { Public declarations }
      procedure GaugeProcess(DataSet : TDataSet);
   end;

var
   GEWaitFrm : TGEWaitFrm;

implementation

{$R *.DFM}

procedure TGEWaitFrm.FormCreate(Sender : TObject);
begin
   Animate1.Play(1, 8, 8);
   Application.ProcessMessages;
end;

procedure TGEWaitFrm.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Animate1.Stop;
   try
      self.Gauge1.Progress := 0;
      self.Gauge1.Visible := False;
      self.Timer1.Enabled := False;
   except
   end;
   Action := caFree;
end;

procedure TGEWaitFrm.GaugeProcess(DataSet : TDataSet);
begin
   try
      gDataSet := DataSet;
      self.Gauge1.MinValue := 0;
      self.Gauge1.MaxValue := DataSet.RecordCount;

      self.Gauge1.Visible := True;

      self.Timer1.Enabled := True;
   except
   end;
end;

procedure TGEWaitFrm.Timer1Timer(Sender : TObject);
begin
   try
      self.Gauge1.Progress := Self.gDataSet.RecNo;
      self.Timer1.Enabled := not (self.Gauge1.Progress >= self.Gauge1.MaxValue);
   except
   end;
end;

procedure TGEWaitFrm.FormDestroy(Sender : TObject);
begin
   GEWaitFrm := nil;
end;

end.
