unit PGAMAIN;

interface

uses
    Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
    Dialogs, Menus, ImgList, ComCtrls, ExtCtrls, StdCtrls, jpeg, QuickRpt;

type
    TGBMAIN = class(TForm)
        ImageList1: TImageList;
        mm_GB0000: TMainMenu;
        N0: TMenuItem;
        mm_1000: TMenuItem;
        mm_1100: TMenuItem;
        mm_7000: TMenuItem;
        N8: TMenuItem;
        mm_7010: TMenuItem;
        mm_7020: TMenuItem;
        mm_7030: TMenuItem;
        N22: TMenuItem;
        mm_0900: TMenuItem;
        mm_0200: TMenuItem;
        mm_1370: TMenuItem;
        N1: TMenuItem;
        mm_1110: TMenuItem;
        mm_1130: TMenuItem;
        mm_1140: TMenuItem;
        N9: TMenuItem;
        mm_1200: TMenuItem;
        mm_6600: TMenuItem;
        mm_6610: TMenuItem;
        mm_9000: TMenuItem;
        mm_9010: TMenuItem;
        mm_9020: TMenuItem;
        N13: TMenuItem;
        mm_9200: TMenuItem;
        mm_9210: TMenuItem;
        mm_9220: TMenuItem;
        mm_9230: TMenuItem;
        N14: TMenuItem;
        mm_9600: TMenuItem;
        mm_1120: TMenuItem;
        mm_1160: TMenuItem;
        N24: TMenuItem;
        mm_1340: TMenuItem;
        mm_1350: TMenuItem;
        mm_1360: TMenuItem;
        mm_3910: TMenuItem;
        N4: TMenuItem;
        mm_2100: TMenuItem;
        mm_2200: TMenuItem;
        N15: TMenuItem;
        mm_2290: TMenuItem;
        mm_2300: TMenuItem;
        mm_2310: TMenuItem;
        N16: TMenuItem;
        mm_2710: TMenuItem;
        N17: TMenuItem;
        mm_8030: TMenuItem;
        mm_1600: TMenuItem;
        N29: TMenuItem;
        mm_9800: TMenuItem;
        N6: TMenuItem;
        mm_2510: TMenuItem;
        mm_2520: TMenuItem;
        N18: TMenuItem;
        mm_2530: TMenuItem;
        mm_2540: TMenuItem;
        mm_3300: TMenuItem;
        mm_3400: TMenuItem;
        mm_2550: TMenuItem;
        mm_2560: TMenuItem;
        mm_2570: TMenuItem;
        mm_3500: TMenuItem;
        mm_3100: TMenuItem;
        mm_2750: TMenuItem;
        N19: TMenuItem;
        mm_2800: TMenuItem;
        mm_9100: TMenuItem;
        N23: TMenuItem;
        mm_2400: TMenuItem;
        MASTER3: TMenuItem;
        mm_4000: TMenuItem;
        N11: TMenuItem;
        mm_5200: TMenuItem;
        mm_5210: TMenuItem;
        mm_5260: TMenuItem;
        N30: TMenuItem;
        mm_5220: TMenuItem;
        mm_5230: TMenuItem;
        mm_5240: TMenuItem;
        mm_5250: TMenuItem;
        N31: TMenuItem;
        mm_5300: TMenuItem;
        N7: TMenuItem;
        mm_5410: TMenuItem;
        mm_5420: TMenuItem;
        mm_5430: TMenuItem;
        mm_5440: TMenuItem;
        N32: TMenuItem;
        mm_5500: TMenuItem;
        mm_5510: TMenuItem;
        N20: TMenuItem;
        mm_5600: TMenuItem;
        N2: TMenuItem;
        mm_6200: TMenuItem;
        mm_6150: TMenuItem;
        mm_6170: TMenuItem;
        N26: TMenuItem;
        mm_6210: TMenuItem;
        mm_6020: TMenuItem;
        mm_6700: TMenuItem;
        N27: TMenuItem;
        mm_6990: TMenuItem;
        mm_6220: TMenuItem;
        mm_6100: TMenuItem;
        mm_6300: TMenuItem;
        N28: TMenuItem;
        mm_6230: TMenuItem;
        mm_6400: TMenuItem;
        mm_6450: TMenuItem;
        mm_1500: TMenuItem;
        N25: TMenuItem;
        mm_1150: TMenuItem;
        N3: TMenuItem;
        mm_8200: TMenuItem;
        mm_8230: TMenuItem;
        mm_8240: TMenuItem;
        mm_1113: TMenuItem;
        N12: TMenuItem;
        mm_1330: TMenuItem;
        mm_3200: TMenuItem;
        mm_8010: TMenuItem;
        mm_8020: TMenuItem;
        mm_8040: TMenuItem;
        mm_8050: TMenuItem;
        mm_8250: TMenuItem;
        mm_2810: TMenuItem;
        mm_8060: TMenuItem;
        N5: TMenuItem;
        mm_9040: TMenuItem;
        mm_9700: TMenuItem;
        mm_9110: TMenuItem;
        mm_3810: TMenuItem;
        mm_9900: TMenuItem;
        StatusBar1: TStatusBar;
        N33: TMenuItem;
        N34: TMenuItem;
        r1: TMenuItem;
        N35: TMenuItem;
        N36: TMenuItem;
        N37: TMenuItem;
        N38: TMenuItem;
        N39: TMenuItem;
        N40: TMenuItem;
        N41: TMenuItem;
        N42: TMenuItem;
        dnjf1: TMenuItem;
        N43: TMenuItem;
        N44: TMenuItem;
        N45: TMenuItem;
        N46: TMenuItem;
        N47: TMenuItem;
        N48: TMenuItem;
        N49: TMenuItem;
        N110: TMenuItem;
        N50: TMenuItem;
        N51: TMenuItem;
        N52: TMenuItem;
        N53: TMenuItem;
        N56: TMenuItem;
        N57: TMenuItem;
        N58: TMenuItem;
        N59: TMenuItem;
        N200420051: TMenuItem;
        N60: TMenuItem;
        N61: TMenuItem;
        N62: TMenuItem;
    N63: TMenuItem;
    N64: TMenuItem;
    New1: TMenuItem;
    New2: TMenuItem;
    N67: TMenuItem;
    N68: TMenuItem;
    New3: TMenuItem;
    N70: TMenuItem;
    n71: TMenuItem;
    N72: TMenuItem;
    N73: TMenuItem;
    n74: TMenuItem;
    n75: TMenuItem;
    n76: TMenuItem;
    n77: TMenuItem;
    N78: TMenuItem;
    mm_5100: TMenuItem;
    mm_5120: TMenuItem;
    N81: TMenuItem;
    mm_5140: TMenuItem;
    mm_5150: TMenuItem;
    mm_5130: TMenuItem;
    mm_5110: TMenuItem;
    QRCompositeReport1: TQRCompositeReport;
    N79: TMenuItem;
    N80: TMenuItem;
    N82: TMenuItem;
    N83: TMenuItem;
    N84: TMenuItem;
    N85: TMenuItem;
    Version1002221: TMenuItem;
    N87: TMenuItem;
    N88: TMenuItem;
    N10: TMenuItem;
    N86: TMenuItem;
    N69: TMenuItem;
    N65: TMenuItem;
    N66: TMenuItem;
    mm_999: TMenuItem;
        procedure mm_1000Click(Sender: TObject);
        procedure mm_1100Click(Sender: TObject);
        procedure mm_7000Click(Sender: TObject);
        procedure mm_7010Click(Sender: TObject);
        procedure mm_7020Click(Sender: TObject);
        procedure mm_7030Click(Sender: TObject);
        procedure mm_0900Click(Sender: TObject);
        procedure mm_1370Click(Sender: TObject);
        procedure mm_1110Click(Sender: TObject);
        procedure mm_1130Click(Sender: TObject);
        procedure mm_1140Click(Sender: TObject);
        procedure mm_1200Click(Sender: TObject);
        procedure mm_6600Click(Sender: TObject);
        procedure mm_6610Click(Sender: TObject);
        procedure mm_9000Click(Sender: TObject);
        procedure mm_9010Click(Sender: TObject);
        procedure mm_9020Click(Sender: TObject);
        procedure mm_9200Click(Sender: TObject);
        procedure mm_9210Click(Sender: TObject);
        procedure mm_9220Click(Sender: TObject);
        procedure mm_9230Click(Sender: TObject);
        procedure mm_9600Click(Sender: TObject);
        procedure mm_1120Click(Sender: TObject);
        procedure mm_1160Click(Sender: TObject);
        procedure mm_1340Click(Sender: TObject);
        procedure mm_1350Click(Sender: TObject);
        procedure mm_1360Click(Sender: TObject);
        procedure mm_3910Click(Sender: TObject);
        procedure mm_2100Click(Sender: TObject);
        procedure mm_2200Click(Sender: TObject);
        procedure mm_2290Click(Sender: TObject);
        procedure mm_2300Click(Sender: TObject);
        procedure mm_2310Click(Sender: TObject);
        procedure mm_2710Click(Sender: TObject);
        procedure mm_8030Click(Sender: TObject);
        procedure mm_1600Click(Sender: TObject);
        procedure mm_9800Click(Sender: TObject);
        procedure mm_2510Click(Sender: TObject);
        procedure mm_2520Click(Sender: TObject);
        procedure mm_2530Click(Sender: TObject);
        procedure mm_2540Click(Sender: TObject);
        procedure mm_3300Click(Sender: TObject);
        procedure mm_3400Click(Sender: TObject);
        procedure mm_2550Click(Sender: TObject);
        procedure mm_2560Click(Sender: TObject);
        procedure mm_2570Click(Sender: TObject);
        procedure mm_3500Click(Sender: TObject);
        procedure mm_3100Click(Sender: TObject);
        procedure mm_2750Click(Sender: TObject);
        procedure mm_2800Click(Sender: TObject);
        procedure mm_9100Click(Sender: TObject);
        procedure mm_2400Click(Sender: TObject);
        procedure mm_4000Click(Sender: TObject);
        procedure mm_5200Click(Sender: TObject);
        procedure mm_5210Click(Sender: TObject);
        procedure mm_5260Click(Sender: TObject);
        procedure mm_5220Click(Sender: TObject);
        procedure mm_5230Click(Sender: TObject);
        procedure mm_5240Click(Sender: TObject);
        procedure mm_5250Click(Sender: TObject);
        procedure mm_5300Click(Sender: TObject);
        procedure mm_5410Click(Sender: TObject);
        procedure mm_5420Click(Sender: TObject);
        procedure mm_5430Click(Sender: TObject);
        procedure mm_5440Click(Sender: TObject);
        procedure mm_5500Click(Sender: TObject);
        procedure mm_5510Click(Sender: TObject);
        procedure mm_5600Click(Sender: TObject);
        procedure mm_6200Click(Sender: TObject);
        procedure mm_6150Click(Sender: TObject);
        procedure mm_6170Click(Sender: TObject);
        procedure mm_6210Click(Sender: TObject);
        procedure mm_6020Click(Sender: TObject);
        procedure mm_6700Click(Sender: TObject);
        procedure mm_6990Click(Sender: TObject);
        procedure mm_6220Click(Sender: TObject);
        procedure mm_6100Click(Sender: TObject);
        procedure mm_6300Click(Sender: TObject);
        procedure mm_6230Click(Sender: TObject);
        procedure mm_6400Click(Sender: TObject);
        procedure mm_6450Click(Sender: TObject);
        procedure mm_1500Click(Sender: TObject);
        procedure mm_1150Click(Sender: TObject);
        procedure mm_8200Click(Sender: TObject);
        procedure mm_8230Click(Sender: TObject);
        procedure mm_8240Click(Sender: TObject);
        procedure mm_1113Click(Sender: TObject);
        procedure mm_1330Click(Sender: TObject);
        procedure mm_3200Click(Sender: TObject);
        procedure mm_8010Click(Sender: TObject);
        procedure mm_8020Click(Sender: TObject);
        procedure mm_8040Click(Sender: TObject);
        procedure mm_8050Click(Sender: TObject);
        procedure mm_8250Click(Sender: TObject);
        procedure mm_2810Click(Sender: TObject);
        procedure mm_8060Click(Sender: TObject);
        procedure mm_9040Click(Sender: TObject);
        procedure mm_9700Click(Sender: TObject);
        procedure mm_9110Click(Sender: TObject);
        procedure mm_3810Click(Sender: TObject);
        procedure mm_9900Click(Sender: TObject);
        procedure FormCreate(Sender: TObject);
        procedure FormActivate(Sender: TObject);
        procedure FormClose(Sender: TObject; var Action: TCloseAction);
        procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
        procedure mm_0200Click(Sender: TObject);
        procedure N34Click(Sender: TObject);
        procedure r1Click(Sender: TObject);
        procedure FormShow(Sender: TObject);
        procedure N36Click(Sender: TObject);
        procedure N38Click(Sender: TObject);
        procedure N39Click(Sender: TObject);
        procedure N41Click(Sender: TObject);
        procedure dnjf1Click(Sender: TObject);
        procedure N43Click(Sender: TObject);
        procedure N44Click(Sender: TObject);
        procedure N46Click(Sender: TObject);
        procedure N47Click(Sender: TObject);
        procedure N48Click(Sender: TObject);
        procedure N49Click(Sender: TObject);
        procedure N110Click(Sender: TObject);
        procedure N50Click(Sender: TObject);
        procedure N51Click(Sender: TObject);
        procedure N53Click(Sender: TObject);
        procedure N56Click(Sender: TObject);
        procedure N57Click(Sender: TObject);
        procedure N58Click(Sender: TObject);
        procedure N200420051Click(Sender: TObject);
        procedure N60Click(Sender: TObject);
        procedure N62Click(Sender: TObject);
    procedure N63Click(Sender: TObject);
    procedure N65Click(Sender: TObject);
    procedure N66Click(Sender: TObject);
    procedure New1Click(Sender: TObject);
    procedure New2Click(Sender: TObject);
    procedure N67Click(Sender: TObject);
    procedure N68Click(Sender: TObject);
    procedure New3Click(Sender: TObject);
    procedure N69Click(Sender: TObject);
    procedure N70Click(Sender: TObject);
    procedure n71Click(Sender: TObject);
    procedure N72Click(Sender: TObject);
    procedure N73Click(Sender: TObject);
    procedure n74Click(Sender: TObject);
    procedure n75Click(Sender: TObject);
    procedure n76Click(Sender: TObject);
    procedure n77Click(Sender: TObject);
    procedure mm_5100Click(Sender: TObject);
    procedure mm_5110Click(Sender: TObject);
    procedure mm_5120Click(Sender: TObject);
    procedure mm_5140Click(Sender: TObject);
    procedure mm_5150Click(Sender: TObject);
    procedure N80Click(Sender: TObject);
    procedure N83Click(Sender: TObject);
    procedure N85Click(Sender: TObject);
    procedure N86Click(Sender: TObject);
    procedure N88Click(Sender: TObject);
    procedure N10Click(Sender: TObject);
    private
      { Private declarations }
    public
      { Public declarations }
        FClientInstance: TFarProc;
        FPrevClientProc: TFarProc;
        procedure CreateParams(var Params: TcreateParams); override;
        //procedure ClientWndProc(var Message: TMessage);
        procedure FormCenterize(Sender: TForm);
    end;

var
    GBMAIN: TGBMAIN;

implementation

uses GBDMT, GB1000T, //GB1100T,
     GB7000T, GB7010T, GB7020T, GB7030T, GA0900T,
    GB1370T, //GB1110T,
    GB1130T, GB1140T, GB1200T, GB6600T, GB9000T, GB9010T,
    GB9020T, GB9200T, GB9210T, GB9220T, GB9230T, GB9600T, GB1120T, GB1160T,
    GB1340T, GB1350T, GB1360T, GB3910T, GB2100T, GB2290T, GB2300T, GB2310T,
    GB8030T, GB1600T, GB9800T, GB5200T, GB5240T, GB5220T, GB5300T, GB8200T,
    GB6200T, GB6150T, GB6170T, GB6210T, GB6010T, GB6700T, GB6990T, GB5440T,
    GB9700T, GB9110T, GB3810T, GB6610T, PCLASS1, GB2510T, GB4000T, GB8240T,
    GB1500T, GB2540T, GB2520T, GB2530T, GB3300T, GB3400T, GB2550T, GB2560T,
    GB2570T, GB3500T, GB3100T, GB2800T, GB9100T, GB2400T, GB6230T, GB6400T,
    GB6450T, GB6300T, GB1150T, GB2750T, GB5210T, GB5230T, GB5250T, GB5420T,
    GB6220T, GB8230T, GB8250T, GB2810T, GB5600T, GB5510T, GB5500T, GB5410T,
    GB5430T, GB1113T, GB6100T, GB9040T, GB9900T, GB8050T, GB8020T, GB3200T,
    GB8010T, GB8040T, GB1330T, GB0200T, GASPLHT, GB2710T, mutils, GB8260T,
    GB9990T, GB3920T, GB2291T, GB54401T, GB4900T, GB9910T, GB2301T, GB2500T,
    GB6200_1T, GB6201T, GB9980T, GB6111T, GB6112T, GB6113T, GB6114T, GB2571T,
    GB2101T, myQRPrev, GB7001T, GB9970T, GB9960T, GB2522T, GB2401T,
    GB0170T, GB6011T, GB5610T, GB5602T, GB2109T, GB3930T, GB3820T, GB0101T,
    GB0102T, GB11101T, GB2102T, GB6115T, GB6116T, GB7040T, GB7050T, GB2580T,
    GB2715T, GB9975T, GB9965T, GB9025T, GB9805T, GB6110T, GB6117T, GB5100T,
    GB5110T, GB5120T, GB5140T, GB5150T, GB9027T, GB9806T, GB7060T, GB5620T, GB9030T ,
    GB998AT, GB0802JT, GB201111T, GASPWRKTT, GB6119T, GB6120T, GB2103T,
  GB9701T, GB2013T, GB201112S;//GB2220T;
    //, GB2711T;

{$R *.dfm}

//procedure TGBMAIN.ClientWndProc(var Message: TMessage);
//begin
//end;

procedure TGBMAIN.CreateParams(var Params: TcreateParams);
begin
  inherited CreateParams(Params);
  //Params.WindowClass.Style := Cs_NoClose;
end;

procedure TGBMAIN.FormCenterize(Sender: TForm);
begin
  //if Sender.FormStyle = fsMDIChild then begin
  //  Sender.Left := ((Screen.Width - Sender.Width) div 2);
  //  Sender.Top := ((GBMAIN.ClientHeight - Sender.Height - 54) div 2);
  //end
  //else begin
  //  Sender.Left := ((Screen.Width - Sender.Width) div 2) + 2;
  //  Sender.Top := ((GBMAIN.ClientHeight - Sender.Height - 54) div 2) + 73;
  //end;
end;

procedure TGBMAIN.mm_1000Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB1000S = nil then
        begin
            GB1000S := TGB1000S.Create(Application);
            GB1000S.Show;
        end
        else
        begin
            GB1000S.WindowState := wsNormal;
            GB1000S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_1100Click(Sender: TObject);
begin
    {
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB1100S = nil then
        begin
            GB1100S := TGB1100S.Create(Application);
            GB1100S.Show;
        end
        else
        begin
            GB1100S.WindowState := wsNormal;
            GB1100S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
    }
end;

procedure TGBMAIN.mm_7000Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB7000S = nil then
        begin
            GB7000S := TGB7000S.Create(Application);
            GB7000S.Show;
        end
        else
        begin
            GB7000S.WindowState := wsNormal;
            GB7000S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_7010Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB7010S = nil then
        begin
            GB7010S := TGB7010S.Create(Application);
            GB7010S.Show;
        end
        else
        begin
            GB7010S.WindowState := wsNormal;
            GB7010S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_7020Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB7020S = nil then
        begin
            GB7020S := TGB7020S.Create(Application);
            GB7020S.Show;
        end
        else
        begin
            GB7020S.WindowState := wsNormal;
            GB7020S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_7030Click(Sender: TObject);
begin
    if GB7030S = nil then
    begin
        GB7030S := TGB7030S.Create(Application);
        GB7030S.Show;
    end
    else
    begin
        GB7030S.WindowState := wsNormal;
        GB7030S.Show;
    end;
end;

procedure TGBMAIN.mm_0900Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GA0900S = nil then
        begin
            GA0900S := TGA0900S.Create(Application);
            GA0900S.Show;
        end
        else
        begin
            GA0900S.WindowState := wsNormal;
            GA0900S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_1370Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB1370S = nil then
        begin
            GB1370S := TGB1370S.Create(Application);
            GB1370S.Show;
        end
        else
        begin
            GB1370S.WindowState := wsNormal;
            GB1370S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_1110Click(Sender: TObject);
begin
    {
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB1110S = nil then
        begin
            GB1110S := TGB1110S.Create(Application);
            GB1110S.Show;
        end
        else
        begin
            GB1110S.WindowState := wsNormal;
            GB1110S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
    }
end;

procedure TGBMAIN.mm_1130Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB1130S = nil then
        begin
            GB1130S := TGB1130S.Create(Application);
            GB1130S.Show;
        end
        else
        begin
            GB1130S.WindowState := wsNormal;
            GB1130S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_1140Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB1140S = nil then
        begin
            GB1140S := TGB1140S.Create(Application);
            GB1140S.Show;
        end
        else
        begin
            GB1140S.WindowState := wsNormal;
            GB1140S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_1200Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB1200S = nil then
        begin
            GB1200S := TGB1200S.Create(Application);
            GB1200S.Show;
        end
        else
        begin
            GB1200S.WindowState := wsNormal;
            GB1200S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_6600Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB6600S = nil then
        begin
            GB6600S := TGB6600S.Create(Application);
            GB6600S.Show;
        end
        else
        begin
            GB6600S.WindowState := wsNormal;
            GB6600S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_6610Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB6610S = nil then
        begin
            GB6610S := TGB6610S.Create(Application);
            GB6610S.Show;
        end
        else
        begin
            GB6610S.WindowState := wsNormal;
            GB6610S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_9000Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB9000S = nil then
        begin
            GB9000S := TGB9000S.Create(Application);
            GB9000S.Show;
        end
        else
        begin
            GB9000S.WindowState := wsNormal;
            GB9000S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_9010Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB9010S = nil then
        begin
            GB9010S := TGB9010S.Create(Application);
            GB9010S.Show;
        end
        else
        begin
            GB9010S.WindowState := wsNormal;
            GB9010S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_9020Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB9020S = nil then
        begin
            GB9020S := TGB9020S.Create(Application);
            GB9020S.Show;
        end
        else
        begin
            GB9020S.WindowState := wsNormal;
            GB9020S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_9200Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB9200S = nil then
        begin
            GB9200S := TGB9200S.Create(Application);

            {
            if (GB1110S <> nil) and
                (length(GB1110S.ed_Id.Text) > 0) then
            begin
                GB9200S.ed_Id.Text := GB1110S.ed_Id.Text;
                gb9200s.bbt_QueryClick(Sender);
            end
            else
            }
                GB9200S.Show;
        end
        else
        begin
            GB9200S.WindowState := wsNormal;
            GB9200S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_9210Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB9210S = nil then
        begin
            GB9210S := TGB9210S.Create(Application);
            GB9210S.Show;
        end
        else
        begin
            GB9210S.WindowState := wsNormal;
            GB9210S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_9220Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB9220S = nil then
        begin
            GB9220S := TGB9220S.Create(Application);
            GB9220S.Show;
        end
        else
        begin
            GB9220S.WindowState := wsNormal;
            GB9220S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_9230Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB9230S = nil then
        begin
            GB9230S := TGB9230S.Create(Application);
            GB9230S.Show;
        end
        else
        begin
            GB9230S.WindowState := wsNormal;
            GB9230S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_9600Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB9600S = nil then
        begin
            GB9600S := TGB9600S.Create(Application);
            GB9600S.Show;
        end
        else
        begin
            GB9600S.WindowState := wsNormal;
            GB9600S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_1120Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB1120S = nil then
        begin
            GB1120S := TGB1120S.Create(Application);


            if (GB11101S <> nil) and
                (length(GB11101S.ed_Id.Text) > 0) then
            begin
                GB1120S.ed_Id.Text := GB11101S.ed_Id.Text;
                gb1120s.bbt_QueryClick(Sender);
            end
            else
                GB1120S.Show;
        end
        else
        begin
            GB1120S.WindowState := wsNormal;
            GB1120S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_1160Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB1160S = nil then
        begin
            GB1160S := TGB1160S.Create(Application);
            GB1160S.Show;
        end
        else
        begin
            GB1160S.WindowState := wsNormal;
            GB1160S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_1340Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB1340S = nil then
        begin
            GB1340S := TGB1340S.Create(Application);
            GB1340S.Show;
        end
        else
        begin
            GB1340S.WindowState := wsNormal;
            GB1340S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_1350Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB1350S = nil then
        begin
            GB1350S := TGB1350S.Create(Application);
            GB1350S.Show;
        end
        else
        begin
            GB1350S.WindowState := wsNormal;
            GB1350S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_1360Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB1360S = nil then
        begin
            GB1360S := TGB1360S.Create(Application);
            GB1360S.Show;
        end
        else
        begin
            GB1360S.WindowState := wsNormal;
            GB1360S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_3910Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB3910S = nil then
        begin
            GB3910S := TGB3910S.Create(Application);
            GB3910S.Show;
        end
        else
        begin
            GB3910S.WindowState := wsNormal;
            GB3910S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_2100Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB2100S = nil then
        begin
            GB2100S := TGB2100S.Create(Application);
            GB2100S.Show;
        end
        else
        begin
            GB2100S.WindowState := wsNormal;
            GB2100S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_2200Click(Sender: TObject);
begin
   {  if GB7020S = nil then
     begin
       GB7020S := TGB7020S.Create(Application);
       GB7020S.Show;
     end
     else
     begin
       GB7020S.WindowState := wsNormal;
       GB7020S.Show;
     end;
     }
end;

procedure TGBMAIN.mm_2290Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB2290S = nil then
        begin
            GB2290S := TGB2290S.Create(Application);
            GB2290S.Show;
        end
        else
        begin
            GB2290S.WindowState := wsNormal;
            GB2290S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_2300Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB2300S = nil then
        begin
            GB2300S := TGB2300S.Create(Application);
            GB2300S.Show;
        end
        else
        begin
            GB2300S.WindowState := wsNormal;
            GB2300S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_2310Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB2310S = nil then
        begin
            GB2310S := TGB2310S.Create(Application);
            GB2310S.Show;
        end
        else
        begin
            GB2310S.WindowState := wsNormal;
            GB2310S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_2710Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB2710S = nil then
        begin
            GB2710S := TGB2710S.Create(Application);
            GB2710S.Show;
        end
        else
        begin
            GB2710S.WindowState := wsNormal;
            GB2710S.Show;
        end;
{
      if GB2711S = nil then
      begin
         GB2711S := TGB2711S.Create(Application);
         GB2711S.Show;
      end
      else
      begin
         GB2711S.WindowState := wsNormal;
         GB2711S.Show;
      end;
}
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_8030Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB8030S = nil then
        begin
            GB8030S := TGB8030S.Create(Application);
            GB8030S.Show;
        end
        else
        begin
            GB8030S.WindowState := wsNormal;
            GB8030S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_1600Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB1600S = nil then
        begin
            GB1600S := TGB1600S.Create(Application);
            GB1600S.Show;
        end
        else
        begin
            GB1600S.WindowState := wsNormal;
            GB1600S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_9800Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB9800S = nil then
        begin
            GB9800S := TGB9800S.Create(Application);
            GB9800S.Show;
        end
        else
        begin
            GB9800S.WindowState := wsNormal;
            GB9800S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_2510Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB2510S = nil then
        begin
            GB2510S := TGB2510S.Create(Application);
            GB2510S.Show;
        end
        else
        begin
            GB2510S.WindowState := wsNormal;
            GB2510S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_2520Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB2520S = nil then
        begin
            GB2520S := TGB2520S.Create(Application);
            GB2520S.Show;
        end
        else
        begin
            GB2520S.WindowState := wsNormal;
            GB2520S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_2530Click(Sender: TObject);
begin
{    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB2530S = nil then
        begin
            GB2530S := TGB2530S.Create(Application);
            GB2530S.Show;
        end
        else
        begin
            GB2530S.WindowState := wsNormal;
            GB2530S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
}
  try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB2013S = nil then
        begin
            GB2013S := TGB2013S.Create(Application);
            GB2013S.Show;
        end
        else
        begin
            GB2013S.WindowState := wsNormal;
            GB2013S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_2540Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB2540S = nil then
        begin
            GB2540S := TGB2540S.Create(Application);
            GB2540S.Show;
        end
        else
        begin
            GB2540S.WindowState := wsNormal;
            GB2540S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_3300Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB3300S = nil then
        begin
            GB3300S := TGB3300S.Create(Application);
            GB3300S.Show;
        end
        else
        begin
            GB3300S.WindowState := wsNormal;
            GB3300S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_3400Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB3400S = nil then
        begin
            GB3400S := TGB3400S.Create(Application);
            GB3400S.Show;
        end
        else
        begin
            GB3400S.WindowState := wsNormal;
            GB3400S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_2550Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB2550S = nil then
        begin
            GB2550S := TGB2550S.Create(Application);
            GB2550S.Show;
        end
        else
        begin
            GB2550S.WindowState := wsNormal;
            GB2550S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_2560Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB2560S = nil then
        begin
            GB2560S := TGB2560S.Create(Application);
            GB2560S.Show;
        end
        else
        begin
            GB2560S.WindowState := wsNormal;
            GB2560S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_2570Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB2570S = nil then
        begin
            GB2570S := TGB2570S.Create(Application);
            GB2570S.Show;
        end
        else
        begin
            GB2570S.WindowState := wsNormal;
            GB2570S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_3500Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB3500S = nil then
        begin
            GB3500S := TGB3500S.Create(Application);
            GB3500S.Show;
        end
        else
        begin
            GB3500S.WindowState := wsNormal;
            GB3500S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_3100Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB3100S = nil then
        begin
            GB3100S := TGB3100S.Create(Application);
            GB3100S.Show;
        end
        else
        begin
            GB3100S.WindowState := wsNormal;
            GB3100S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_2750Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB2750S = nil then
        begin
            GB2750S := TGB2750S.Create(Application);
            GB2750S.Show;
        end
        else
        begin
            GB2750S.WindowState := wsNormal;
            GB2750S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_2800Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB2800S = nil then
        begin
            GB2800S := TGB2800S.Create(Application);
            GB2800S.Show;
        end
        else
        begin
            GB2800S.WindowState := wsNormal;
            GB2800S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_9100Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB9100S = nil then
        begin
            GB9100S := TGB9100S.Create(Application);
            GB9100S.Show;
        end
        else
        begin
            GB9100S.WindowState := wsNormal;
            GB9100S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_2400Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB2400S = nil then
        begin
            GB2400S := TGB2400S.Create(Application);
            GB2400S.Show;
        end
        else
        begin
            GB2400S.WindowState := wsNormal;
            GB2400S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_4000Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB4000S = nil then
        begin
            GB4000S := TGB4000S.Create(Application);
            GB4000S.Show;
        end
        else
        begin
            GB4000S.WindowState := wsNormal;
            GB4000S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_5200Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB5200S = nil then
        begin
            GB5200S := TGB5200S.Create(Application);
            GB5200S.Show;
        end
        else
        begin
            GB5200S.WindowState := wsNormal;
            GB5200S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_5210Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB5210S = nil then
        begin
            GB5210S := TGB5210S.Create(Application);
            GB5210S.Show;
        end
        else
        begin
            GB5210S.WindowState := wsNormal;
            GB5210S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_5260Click(Sender: TObject);
begin
   (*
     if GB5260S = nil then
     begin
       GB5260S := TGB5260S.Create(Application);
       GB5260S.Show;
     end
     else
     begin
       GB5260S.WindowState := wsNormal;
       GB5260S.Show;
     end;
   *)
end;

procedure TGBMAIN.mm_5220Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB5220S = nil then
        begin
            GB5220S := TGB5220S.Create(Application);
            GB5220S.Show;
        end
        else
        begin
            GB5220S.WindowState := wsNormal;
            GB5220S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_5230Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB5230S = nil then
        begin
            GB5230S := TGB5230S.Create(Application);
            GB5230S.Show;
        end
        else
        begin
            GB5230S.WindowState := wsNormal;
            GB5230S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_5240Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB5240S = nil then
        begin
            GB5240S := TGB5240S.Create(Application);
            GB5240S.Show;
        end
        else
        begin
            GB5240S.WindowState := wsNormal;
            GB5240S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_5250Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB5250S = nil then
        begin
            GB5250S := TGB5250S.Create(Application);
            GB5250S.Show;
        end
        else
        begin
            GB5250S.WindowState := wsNormal;
            GB5250S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_5300Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB5300S = nil then
        begin
            GB5300S := TGB5300S.Create(Application);
            GB5300S.Show;
        end
        else
        begin
            GB5300S.WindowState := wsNormal;
            GB5300S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_5410Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB5410S = nil then
        begin
            GB5410S := TGB5410S.Create(Application);
            GB5410S.Show;
        end
        else
        begin
            GB5410S.WindowState := wsNormal;
            GB5410S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_5420Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB5420S = nil then
        begin
            GB5420S := TGB5420S.Create(Application);
            GB5420S.Show;
        end
        else
        begin
            GB5420S.WindowState := wsNormal;
            GB5420S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_5430Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB5430S = nil then
        begin
            GB5430S := TGB5430S.Create(Application);
            GB5430S.Show;
        end
        else
        begin
            GB5430S.WindowState := wsNormal;
            GB5430S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_5440Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB5440S = nil then
        begin
            GB5440S := TGB5440S.Create(Application);
            GB5440S.Show;
        end
        else
        begin
            GB5440S.WindowState := wsNormal;
            GB5440S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_5500Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB5500S = nil then
        begin
            GB5500S := TGB5500S.Create(Application);
            GB5500S.Show;
        end
        else
        begin
            GB5500S.WindowState := wsNormal;
            GB5500S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_5510Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB5510S = nil then
        begin
            GB5510S := TGB5510S.Create(Application);
            GB5510S.Show;
        end
        else
        begin
            GB5510S.WindowState := wsNormal;
            GB5510S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_5600Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB5600S = nil then
        begin
            GB5600S := TGB5600S.Create(Application);
            GB5600S.Show;
        end
        else
        begin
            GB5600S.WindowState := wsNormal;
            GB5600S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_6200Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
      (*
        if GB6200S = nil then
        begin
          GB6200S := TGB6200S.Create(Application);
          GB6200S.Show;
        end
        else
        begin
          GB6200S.WindowState := wsNormal;
          GB6200S.Show;
        end;
        Finally
          GASPLHS.Hide;
          GASPLHS.Free;
        end;
      *)
        if GB6201S = nil then
        begin
            GB6201S := TGB6201S.Create(Application);
            GB6201S.Show;
        end
        else
        begin
            GB6201S.WindowState := wsNormal;
            GB6201S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;

end;

procedure TGBMAIN.mm_6150Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB6114S = nil then
        begin
            GB6114S := TGB6114S.Create(Application);
            GB6114S.Show;
        end
        else
        begin
            GB6114S.WindowState := wsNormal;
            GB6114S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;

   {
     Try
       GASPLHS := TGASPLHS.create(Application);
       GASPLHS.Show;
       GASPLHS.Refresh;
     if GB6150S = nil then
     begin
       GB6150S := TGB6150S.Create(Application);
       GB6150S.Show;
     end
     else
     begin
       GB6150S.WindowState := wsNormal;
       GB6150S.Show;
     end;
     Finally
       GASPLHS.Hide;
       GASPLHS.Free;
     end;
   }
end;

procedure TGBMAIN.mm_6170Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB6170S = nil then
        begin
            GB6170S := TGB6170S.Create(Application);
            GB6170S.Show;
        end
        else
        begin
            GB6170S.WindowState := wsNormal;
            GB6170S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_6210Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB6210S = nil then
        begin
            GB6210S := TGB6210S.Create(Application);
            GB6210S.Show;
        end
        else
        begin
            GB6210S.WindowState := wsNormal;
            GB6210S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_6020Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;

        if GB6119S = nil then begin
            GB6119S := TGB6119S.Create(Application);
            GB6119S.Show;
        end
        else begin
            GB6119S.WindowState := wsNormal;
            GB6119S.Show;
        end;

    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
{
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;


        if GB0802JS = nil then begin
            GB0802JS := TGB0802JS.Create(Application);
            GB0802JS.Show;
        end
        else begin
            GB0802JS.WindowState := wsNormal;
            GB0802JS.Show;
        end;

    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
}
end;

procedure TGBMAIN.mm_6700Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB6700S = nil then
        begin
            GB6700S := TGB6700S.Create(Application);
            GB6700S.Show;
        end
        else
        begin
            GB6700S.WindowState := wsNormal;
            GB6700S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_6990Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
{
      if GB6112S = nil then
      begin
         GB6990S := TGB6990S.Create(Application);
         GB6990S.Show;
      end
      else
      begin
         GB6990S.WindowState := wsNormal;
         GB6990S.Show;
      end;
}
        if GB6112S = nil then
        begin
            GB6112S := TGB6112S.Create(Application);
            GB6112S.Show;
        end
        else
        begin
            GB6112S.WindowState := wsNormal;
            GB6112S.Show;
        end;

    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_6220Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB6220S = nil then
        begin
            GB6220S := TGB6220S.Create(Application);
            GB6220S.Show;
        end
        else
        begin
            GB6220S.WindowState := wsNormal;
            GB6220S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_6100Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB6100S = nil then
        begin
            GB6100S := TGB6100S.Create(Application);
            GB6100S.Show;
        end
        else
        begin
            GB6100S.WindowState := wsNormal;
            GB6100S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_6300Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB6300S = nil then
        begin
            GB6300S := TGB6300S.Create(Application);
            GB6300S.Show;
        end
        else
        begin
            GB6300S.WindowState := wsNormal;
            GB6300S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_6230Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB6230S = nil then
        begin
            GB6230S := TGB6230S.Create(Application);
            GB6230S.Show;
        end
        else
        begin
            GB6230S.WindowState := wsNormal;
            GB6230S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_6400Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB6400S = nil then
        begin
            GB6400S := TGB6400S.Create(Application);
            GB6400S.Show;
        end
        else
        begin
            GB6400S.WindowState := wsNormal;
            GB6400S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_6450Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB6450S = nil then
        begin
            GB6450S := TGB6450S.Create(Application);
            GB6450S.Show;
        end
        else
        begin
            GB6450S.WindowState := wsNormal;
            GB6450S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_1500Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB1500S = nil then
        begin
            GB1500S := TGB1500S.Create(Application);
            GB1500S.Show;
        end
        else
        begin
            GB1500S.WindowState := wsNormal;
            GB1500S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_1150Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB1150S = nil then
        begin
            GB1150S := TGB1150S.Create(Application);
            GB1150S.Show;
        end
        else
        begin
            GB1150S.WindowState := wsNormal;
            GB1150S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_8200Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB8200S = nil then
        begin
            GB8200S := TGB8200S.Create(Application);
            GB8200S.Show;
        end
        else
        begin
            GB8200S.WindowState := wsNormal;
            GB8200S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_8230Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB8230S = nil then
        begin
            GB8230S := TGB8230S.Create(Application);
            GB8230S.Show;
        end
        else
        begin
            GB8230S.WindowState := wsNormal;
            GB8230S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_8240Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB8240S = nil then
        begin
            GB8240S := TGB8240S.Create(Application);
            GB8240S.Show;
        end
        else
        begin
            GB8240S.WindowState := wsNormal;
            GB8240S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_1113Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB1113S = nil then
        begin
            GB1113S := TGB1113S.Create(Application);
            GB1113S.Show;
        end
        else
        begin
            GB1113S.WindowState := wsNormal;
            GB1113S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_1330Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB1330S = nil then
        begin
            GB1330S := TGB1330S.Create(Application);
            GB1330S.Show;
        end
        else
        begin
            GB1330S.WindowState := wsNormal;
            GB1330S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_3200Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB3200S = nil then
        begin
            GB3200S := TGB3200S.Create(Application);
            GB3200S.Show;
        end
        else
        begin
            GB3200S.WindowState := wsNormal;
            GB3200S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_8010Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB8010S = nil then
        begin
            GB8010S := TGB8010S.Create(Application);
            GB8010S.Show;
        end
        else
        begin
            GB8010S.WindowState := wsNormal;
            GB8010S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_8020Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB8020S = nil then
        begin
            GB8020S := TGB8020S.Create(Application);
            GB8020S.Show;
        end
        else
        begin
            GB8020S.WindowState := wsNormal;
            GB8020S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_8040Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB8040S = nil then
        begin
            GB8040S := TGB8040S.Create(Application);
            GB8040S.Show;
        end
        else
        begin
            GB8040S.WindowState := wsNormal;
            GB8040S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_8050Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB8050S = nil then
        begin
            GB8050S := TGB8050S.Create(Application);
            GB8050S.Show;
        end
        else
        begin
            GB8050S.WindowState := wsNormal;
            GB8050S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_8250Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB8250S = nil then
        begin
            GB8250S := TGB8250S.Create(Application);
            GB8250S.Show;
        end
        else
        begin
            GB8250S.WindowState := wsNormal;
            GB8250S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_2810Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB2810S = nil then
        begin
            GB2810S := TGB2810S.Create(Application);
            GB2810S.Show;
        end
        else
        begin
            GB2810S.WindowState := wsNormal;
            GB2810S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_8060Click(Sender: TObject);
begin
   {  if GB7020S = nil then
     begin
       GB7020S := TGB7020S.Create(Application);
       GB7020S.Show;
     end
     else
     begin
       GB7020S.WindowState := wsNormal;
       GB7020S.Show;
     end;
    }
end;

procedure TGBMAIN.mm_9040Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB9040S = nil then
        begin
            GB9040S := TGB9040S.Create(Application);
            GB9040S.Show;
        end
        else
        begin
            GB9040S.WindowState := wsNormal;
            GB9040S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_9700Click(Sender: TObject);
begin
 {   try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB9700S = nil then
        begin
            GB9700S := TGB9700S.Create(Application);
            GB9700S.Show;
        end
        else
        begin
            GB9700S.WindowState := wsNormal;
            GB9700S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
 }
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB9701S = nil then
        begin
            GB9701S := TGB9701S.Create(Application);
            GB9701S.Show;
        end
        else
        begin
            GB9701S.WindowState := wsNormal;
            GB9701S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;

end;

procedure TGBMAIN.mm_9110Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB9110S = nil then
        begin
            GB9110S := TGB9110S.Create(Application);
            GB9110S.Show;
        end
        else
        begin
            GB9110S.WindowState := wsNormal;
            GB9110S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_3810Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB3810S = nil then
        begin
            GB3810S := TGB3810S.Create(Application);
            GB3810S.Show;
        end
        else
        begin
            GB3810S.WindowState := wsNormal;
            GB3810S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.mm_9900Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB9900S = nil then
        begin
            GB9900S := TGB9900S.Create(Application);
            GB9900S.Show;
        end
        else
        begin
            GB9900S.WindowState := wsNormal;
            GB9900S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.FormCreate(Sender: TObject);
begin
     Prc_DateType_FormatSetting;
     
     //RegisterMyQRPreview;
     RegisterMyQRPreview(@QRCompositeReport1);
     fprevclientproc := pointer(getwindowlong(clienthandle, gwl_wndproc));
     SetWindowLong(clienthandle, gwl_wndproc, longint(fclientinstance));

     //FClientInstance := MakeObjectInstance(ClientWndProc);
     FPrevClientProc := Pointer(GetWindowLong(ClientHandle, GWL_WNDPROC));
     SetWindowLong(ClientHandle, GWL_WNDPROC, LongInt(FClientInstance));
end;

procedure TGBMAIN.FormActivate(Sender: TObject);
begin
     WindowState := wsMaximized;
end;

procedure TGBMAIN.FormClose(Sender: TObject; var Action: TCloseAction);
begin
     GBMAIN := nil;
     Action := caFree;
end;

procedure TGBMAIN.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
     GBDMS.ADOConnection1.Connected := False;
end;

procedure TGBMAIN.mm_0200Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Lbl_Message.Caption := '화면 로딩 중 입니다...';
        GASPLHS.Show;
        GASPLHS.Refresh;
      {
          if GB0200S = nil then
          begin
            GB0200S := TGB0200S.Create(Application);
            GB0200S.Show;
          end
          else
          begin
            GB0200S.WindowState := wsNormal;
            GB0200S.Show;
          end;
         }
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.N34Click(Sender: TObject);
begin
     Close;
end;

procedure TGBMAIN.r1Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB2522S = nil then
        begin
            GB2522S := TGB2522S.Create(Application);
            GB2522S.Show;
        end
        else
        begin
            GB2522S.WindowState := wsNormal;
            GB2522S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.FormShow(Sender: TObject);
begin
{
     if DataBaseString_Returnn_Value = 'jmis' then
        GBMAIN.Caption := GBMAIN.Caption + ' [' + GetUserIP + ' 사용자 : <' + s_Userid + '> [운영모드]'
     else
         GBMAIN.Caption := GBMAIN.Caption + ' [' + GetUserIP + ' 사용자 : <' + s_Userid + '> [테스트모드]';
}
  if GBDMS.ADONAme = 'DEV' then
     statusbar1.Color := clRed;

   if (GBDMS.DBName = 'DEV') then begin
      statusbar1.SimplePanel := True;
      statusbar1.SimpleText := 'BDE DEV';
   end;

   Caption := Caption + ' [' + GetUserIP + ' 사용자 : ' + s_Userid + ' '+ GBDMS.ADONAme+'/'+GBDMS.DBName;

end;

procedure TGBMAIN.N36Click(Sender: TObject);
begin
   (*  Try
       GASPLHS := TGASPLHS.create(Application);
       GASPLHS.Show;
       GASPLHS.Refresh;
     if GB8260S = nil then
     begin
       GB8260S := TGB8260S.Create(Application);
       GB8260S.Show;
     end
     else
     begin
       GB8260S.WindowState := wsNormal;
       GB8260S.Show;
     end;
     Finally
       GASPLHS.Hide;
       GASPLHS.Free;
     end;
   *)
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB54401S = nil then
        begin
            GB54401S := TGB54401S.Create(Application);
            GB54401S.Show;
        end
        else
        begin
            GB54401S.WindowState := wsNormal;
            GB54401S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.N38Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB9980S = nil then
        begin
            GB9980S := TGB9980S.Create(Application);
            GB9980S.Show;
        end
        else
        begin
            GB9980S.WindowState := wsNormal;
            GB9980S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;

end;

procedure TGBMAIN.N39Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB3920S = nil then
        begin
            GB3920S := TGB3920S.Create(Application);
            GB3920S.Show;
        end
        else
        begin
            GB3920S.WindowState := wsNormal;
            GB3920S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;

end;

procedure TGBMAIN.N41Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB4900S = nil then
        begin
            GB4900S := TGB4900S.Create(Application);
            GB4900S.Show;
        end
        else
        begin
            GB4900S.WindowState := wsNormal;
            GB4900S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.dnjf1Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB9910S = nil then
        begin
            GB9910S := TGB9910S.Create(Application);
            GB9910S.Show;
        end
        else
        begin
            GB9910S.WindowState := wsNormal;
            GB9910S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.N43Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB2301S = nil then
        begin
            GB2301S := TGB2301S.Create(Application);
            GB2301S.Show;
        end
        else
        begin
            GB2301S.WindowState := wsNormal;
            GB2301S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.N44Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB2500S = nil then
        begin
            GB2500S := TGB2500S.Create(Application);
            GB2500S.Show;
        end
        else
        begin
            GB2500S.WindowState := wsNormal;
            GB2500S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.N46Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB6111S = nil then
        begin
            GB6111S := TGB6111S.Create(Application);
            GB6111S.Show;
        end
        else
        begin
            GB6111S.WindowState := wsNormal;
            GB6111S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;

end;

procedure TGBMAIN.N47Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB6112S = nil then
        begin
            GB6112S := TGB6112S.Create(Application);
            GB6112S.Show;
        end
        else
        begin
            GB6112S.WindowState := wsNormal;
            GB6112S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.N48Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB6113S = nil then
        begin
            GB6113S := TGB6113S.Create(Application);
            GB6113S.Show;
        end
        else
        begin
            GB6113S.WindowState := wsNormal;
            GB6113S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.N49Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB2571S = nil then
        begin
            GB2571S := TGB2571S.Create(Application);
            GB2571S.Show;
        end
        else
        begin
            GB2571S.WindowState := wsNormal;
            GB2571S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.N110Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB2101S = nil then
        begin
            GB2101S := TGB2101S.Create(Application);
            GB2101S.Show;
        end
        else
        begin
            GB2101S.WindowState := wsNormal;
            GB2101S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;

end;

procedure TGBMAIN.N50Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB7001S = nil then
        begin
            GB7001S := TGB7001S.Create(Application);
            GB7001S.Show;
        end
        else
        begin
            GB7001S.WindowState := wsNormal;
            GB7001S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;

end;

procedure TGBMAIN.N51Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB9970S = nil then
        begin
            GB9970S := TGB9970S.Create(Application);
            GB9970S.Show;
        end
        else
        begin
            GB9970S.WindowState := wsNormal;
            GB9970S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.N53Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB9960S = nil then
        begin
            GB9960S := TGB9960S.Create(Application);
            GB9960S.Show;
        end
        else
        begin
            GB9960S.WindowState := wsNormal;
            GB9960S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.N56Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB2401S = nil then
        begin
            GB2401S := TGB2401S.Create(Application);
            GB2401S.Show;
        end
        else
        begin
            GB2401S.WindowState := wsNormal;
            GB2401S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;

end;

procedure TGBMAIN.N57Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB0170S = nil then
        begin
            GB0170S := TGB0170S.Create(Application);
            GB0170S.Show;
        end
        else
        begin
            GB0170S.WindowState := wsNormal;
            GB0170S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.N58Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB5610S = nil then
        begin
            GB5610S := TGB5610S.Create(Application);
            GB5610S.Show;
        end
        else
        begin
            GB5610S.WindowState := wsNormal;
            GB5610S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.N200420051Click(Sender: TObject);
begin
    if GB5602S = nil then
    begin
        GB5602S := TGB5602S.Create(Application);
        GB5602S.Show;
    end
    else
    begin
        GB5602S.WindowState := wsNormal;
        GB5602S.Show;
    end;

end;

procedure TGBMAIN.N60Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB2109S = nil then
        begin
            GB2109S := TGB2109S.Create(Application);
            GB2109S.Show;
        end
        else
        begin
            GB2109S.WindowState := wsNormal;
            GB2109S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.N62Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB3930S = nil then
        begin
            GB3930S := TGB3930S.Create(Application);
            GB3930S.Show;
        end
        else
        begin
            GB3930S.WindowState := wsNormal;
            GB3930S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.N63Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB3820S = nil then
        begin
            GB3820S := TGB3820S.Create(Application);
            GB3820S.Show;
        end
        else
        begin
            GB3820S.WindowState := wsNormal;
            GB3820S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.N65Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB0101S = nil then
        begin
            GB0101S := TGB0101S.Create(Application);
            GB0101S.Show;
        end
        else
        begin
            GB0101S.WindowState := wsNormal;
            GB0101S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.N66Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB0102S = nil then
        begin
            GB0102S := TGB0102S.Create(Application);
            GB0102S.Show;
        end
        else
        begin
            GB0102S.WindowState := wsNormal;
            GB0102S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.New1Click(Sender: TObject);
begin
   try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Show;
      GASPLHS.Refresh;
      if GB11101S = nil then begin
          GB11101S := TGB11101S.Create(Application);
          GB11101S.Show;
      end
      else begin
          GB11101S.WindowState := wsNormal;
          GB11101S.Show;
      end;
   finally
      GASPLHS.Hide;
      GASPLHS.Free;
   end;
end;

procedure TGBMAIN.New2Click(Sender: TObject);
begin
   try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Show;
      GASPLHS.Refresh;
      if GB2102S = nil then
      begin
         GB2102S := TGB2102S.Create(Application);
         GB2102S.Show;
      end
      else
      begin
         GB2102S.WindowState := wsNormal;
         GB2102S.Show;
      end;
   finally
      GASPLHS.Hide;
      GASPLHS.Free;
   end;

end;

procedure TGBMAIN.N67Click(Sender: TObject);
begin
   try
       GASPLHS := TGASPLHS.create(Application);
       GASPLHS.Show;
       GASPLHS.Refresh;
       if GB6115S = nil then
       begin
           GB6115S := TGB6115S.Create(Application);
           GB6115S.Show;
       end
       else
       begin
           GB6115S.WindowState := wsNormal;
           GB6115S.Show;
       end;
   finally
       GASPLHS.Hide;
       GASPLHS.Free;
   end;
end;

procedure TGBMAIN.N68Click(Sender: TObject);
begin
   try
       GASPLHS := TGASPLHS.create(Application);
       GASPLHS.Show;
       GASPLHS.Refresh;
       if GB7040S = nil then
       begin
           GB7040S := TGB7040S.Create(Application);
           GB7040S.Show;
       end
       else
       begin
           GB7040S.WindowState := wsNormal;
           GB7040S.Show;
       end;
   finally
       GASPLHS.Hide;
       GASPLHS.Free;
   end;
end;

procedure TGBMAIN.New3Click(Sender: TObject);
begin
   try
       GASPLHS := TGASPLHS.create(Application);
       GASPLHS.Show;
       GASPLHS.Refresh;
       if GB6116S = nil then
       begin
           GB6116S := TGB6116S.Create(Application);
           GB6116S.Show;
       end
       else
       begin
           GB6116S.WindowState := wsNormal;
           GB6116S.Show;
       end;
   finally
       GASPLHS.Hide;
       GASPLHS.Free;
   end;
end;

procedure TGBMAIN.N69Click(Sender: TObject);
begin
   try
       GASPLHS := TGASPLHS.create(Application);
       GASPLHS.Show;
       GASPLHS.Refresh;
       if GB7050S = nil then
       begin
           GB7050S := TGB7050S.Create(Application);
           GB7050S.Show;
       end
       else
       begin
           GB7050S.WindowState := wsNormal;
           GB7050S.Show;
       end;
   finally
       GASPLHS.Hide;
       GASPLHS.Free;
   end;
end;

procedure TGBMAIN.N70Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB2580S = nil then
        begin
            GB2580S := TGB2580S.Create(Application);
            GB2580S.Show;
        end
        else
        begin
            GB2580S.WindowState := wsNormal;
            GB2580S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.n71Click(Sender: TObject);
begin
   try
       GASPLHS := TGASPLHS.create(Application);
       GASPLHS.Show;
       GASPLHS.Refresh;
       if GB2715S = nil then
       begin
           GB2715S := TGB2715S.Create(Application);
           GB2715S.Show;
       end
       else
       begin
           GB2715S.WindowState := wsNormal;
           GB2715S.Show;
       end;
   finally
       GASPLHS.Hide;
       GASPLHS.Free;
   end;

end;

procedure TGBMAIN.N72Click(Sender: TObject);
begin
   try
       GASPLHS := TGASPLHS.create(Application);
       GASPLHS.Show;
       GASPLHS.Refresh;
       if GB9975S = nil then
       begin
           GB9975S := TGB9975S.Create(Application);
           GB9975S.Show;
       end
       else
       begin
           GB9975S.WindowState := wsNormal;
           GB9975S.Show;
       end;
   finally
       GASPLHS.Hide;
       GASPLHS.Free;
   end;

end;

procedure TGBMAIN.N73Click(Sender: TObject);
begin
   try
       GASPLHS := TGASPLHS.create(Application);
       GASPLHS.Show;
       GASPLHS.Refresh;
       if GB9965S = nil then
       begin
           GB9965S := TGB9965S.Create(Application);
           GB9965S.Show;
       end
       else
       begin
           GB9965S.WindowState := wsNormal;
           GB9965S.Show;
       end;
   finally
       GASPLHS.Hide;
       GASPLHS.Free;
   end;

end;

procedure TGBMAIN.n74Click(Sender: TObject);
begin
   try
       GASPLHS := TGASPLHS.create(Application);
       GASPLHS.Show;
       GASPLHS.Refresh;
       if GB9025S = nil then
       begin
           GB9025S := TGB9025S.Create(Application);
           GB9025S.Show;
       end
       else
       begin
           GB9025S.WindowState := wsNormal;
           GB9025S.Show;
       end;
   finally
       GASPLHS.Hide;
       GASPLHS.Free;
   end;

end;

procedure TGBMAIN.n75Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB9805S = nil then
        begin
            GB9805S := TGB9805S.Create(Application);
            GB9805S.Show;
        end
        else
        begin
            GB9805S.WindowState := wsNormal;
            GB9805S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.n76Click(Sender: TObject);
begin
   try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Show;
      GASPLHS.Refresh;
      if GB6110S = nil then
      begin
         GB6110S := TGB6110S.Create(Application);
         GB6110S.Show;
      end
      else
      begin
         GB6110S.WindowState := wsNormal;
         GB6110S.Show;
      end;
   finally
      GASPLHS.Hide;
      GASPLHS.Free;
   end;
end;

procedure TGBMAIN.n77Click(Sender: TObject);
begin
   try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Show;
      GASPLHS.Refresh;
      if GB6117S = nil then
      begin
         GB6117S := TGB6117S.Create(Application);
         GB6117S.Show;
      end
      else
      begin
         GB6117S.WindowState := wsNormal;
         GB6117S.Show;
      end;
   finally
      GASPLHS.Hide;
      GASPLHS.Free;
   end;
end;

procedure TGBMAIN.mm_5100Click(Sender: TObject);
begin
   try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Show;
      GASPLHS.Refresh;
      if GB5100S = nil then
      begin
         GB5100S := TGB5100S.Create(Application);
         GB5100S.Show;
      end
      else
      begin
         GB5100S.WindowState := wsNormal;
         GB5100S.Show;
      end;
   finally
      GASPLHS.Hide;
      GASPLHS.Free;
   end;
end;

procedure TGBMAIN.mm_5110Click(Sender: TObject);
begin
   try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Show;
      GASPLHS.Refresh;
      if GB5110S = nil then
      begin
         GB5110S := TGB5110S.Create(Application);
         GB5110S.Show;
      end
      else
      begin
         GB5110S.WindowState := wsNormal;
         GB5110S.Show;
      end;
   finally
      GASPLHS.Hide;
      GASPLHS.Free;
   end;

end;

procedure TGBMAIN.mm_5120Click(Sender: TObject);
begin
   try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Show;
      GASPLHS.Refresh;
      if GB5120S = nil then
      begin
         GB5120S := TGB5120S.Create(Application);
         GB5120S.Show;
      end
      else
      begin
         GB5120S.WindowState := wsNormal;
         GB5120S.Show;
      end;
   finally
      GASPLHS.Hide;
      GASPLHS.Free;
   end;

end;

procedure TGBMAIN.mm_5140Click(Sender: TObject);
begin
   try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Show;
      GASPLHS.Refresh;
      if GB5140S = nil then
      begin
         GB5140S := TGB5140S.Create(Application);
         GB5140S.Show;
      end
      else
      begin
         GB5140S.WindowState := wsNormal;
         GB5140S.Show;
      end;
   finally
      GASPLHS.Hide;
      GASPLHS.Free;
   end;

end;

procedure TGBMAIN.mm_5150Click(Sender: TObject);
begin
   try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Show;
      GASPLHS.Refresh;
      if GB5150S = nil then
      begin
         GB5150S := TGB5150S.Create(Application);
         GB5150S.Show;
      end
      else
      begin
         GB5150S.WindowState := wsNormal;
         GB5150S.Show;
      end;
   finally
      GASPLHS.Hide;
      GASPLHS.Free;
   end;

end;

procedure TGBMAIN.N80Click(Sender: TObject);
begin
   try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Show;
      GASPLHS.Refresh;
      if GB9027S = nil then
      begin
         GB9027S := TGB9027S.Create(Application);
         GB9027S.Show;
      end
      else
      begin
         GB9027S.WindowState := wsNormal;
         GB9027S.Show;
      end;
   finally
      GASPLHS.Hide;
      GASPLHS.Free;
   end;
end;

procedure TGBMAIN.N83Click(Sender: TObject);
begin
   try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Show;
      GASPLHS.Refresh;
      if GB9806S = nil then
      begin
         GB9806S := TGB9806S.Create(Application);
         GB9806S.Show;
      end
      else
      begin
         GB9806S.WindowState := wsNormal;
         GB9806S.Show;
      end;
   finally
      GASPLHS.Hide;
      GASPLHS.Free;
   end;
end;

procedure TGBMAIN.N85Click(Sender: TObject);
begin
   try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Show;
      GASPLHS.Refresh;
      if GB7060S = nil then
      begin
         GB7060S := TGB7060S.Create(Application);
         GB7060S.Show;
      end
      else
      begin
         GB7060S.WindowState := wsNormal;
         GB7060S.Show;
      end;
   finally
      GASPLHS.Hide;
      GASPLHS.Free;
   end;
end;

procedure TGBMAIN.N86Click(Sender: TObject);
begin
    try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB5620S = nil then
        begin
            GB5620S := TGB5620S.Create(Application);
            GB5620S.Show;
        end
        else
        begin
            GB5620S.WindowState := wsNormal;
            GB5620S.Show;
        end;
    finally
        GASPLHS.Hide;
        GASPLHS.Free;
    end;
end;

procedure TGBMAIN.N88Click(Sender: TObject);
begin
   try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Show;
      GASPLHS.Refresh;
      if GB9000S = nil then
      begin
         GB9030S := TGB9030S.Create(Application);
         GB9030S.Show;
      end
      else
      begin
         GB9030S.WindowState := wsNormal;
         GB9030S.Show;
      end;
   finally
      GASPLHS.Hide;
      GASPLHS.Free;
   end;
end;

procedure TGBMAIN.N10Click(Sender: TObject);
begin
     try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Show;
        GASPLHS.Refresh;
        if GB998AS = nil then
        begin
            GB998AS := TGB998AS.Create(Application);
            GB998AS.Show;
        end
        else
        begin
            GB998AS.WindowState := wsNormal;
            GB998AS.Show;
        end;
     finally
            GASPLHS.Hide;
            GASPLHS.Free;
     end;
end;

end.


