unit GC7309T;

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
   myDialogs,
   StdCtrls,
   Buttons,
   DBCtrls,
   ComCtrls,
   ExtCtrls,
   Db,
   DBClient,
   Variants,
   Gauges,
   ADODB,
   Provider,
   Mask;

type
   TGC7309S = class(TForm)
      Panel1 : TPanel;
      Label2 : TLabel;
      ed_year : TEdit;
      UpDown2 : TUpDown;
      Label3 : TLabel;
      DBLCBoxCUFA : TDBLookupComboBox;
      rg1 : TRadioGroup;
      Label5 : TLabel;
      Panel3 : TPanel;
      Label1 : TLabel;
      cbo_acct_f : TComboBox;
      Label4 : TLabel;
      cbo_acct_t : TComboBox;
      Panel4 : TPanel;
      edMgtno : TEdit;
      edSeqNO : TEdit;
      Label6 : TLabel;
      Label7 : TLabel;
      cbx_asset_kbn : TComboBox;
      CDSet1 : TADOQuery;
      CDSET_SEQ : TADOQuery;
      pl_info : TPanel;
      Gauge1 : TGauge;
      Panel5 : TPanel;
      BitBtn2 : TBitBtn;
      bbtSave : TBitBtn;
      lbl_msg : TLabel;
      BitBtn1 : TBitBtn;
      BitBtn3 : TBitBtn;
      BitBtn4 : TBitBtn;
      BitBtn5 : TBitBtn;
      BitBtn6 : TBitBtn;
      BitBtn7 : TBitBtn;
      BitBtn8 : TBitBtn;
      BitBtn9 : TBitBtn;
      BitBtn10 : TBitBtn;
      BitBtn11 : TBitBtn;
      BitBtn12 : TBitBtn;
      procedure DBLCBoxCUFAClick(Sender : TObject);
      procedure BitBtn2Click(Sender : TObject);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure bbtSaveClick(Sender : TObject);
      procedure rg1Click(Sender : TObject);
      procedure cbo_acct_fChange(Sender : TObject);
      procedure FormShow(Sender : TObject);
      procedure DBLCBoxCUFAKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure cbx_asset_kbnKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
   private
      fWorkMonth : string;

      function Ucalculate1(acqprc, summony, pre_dprc_sum, asum : double; enduyr : integer; acct_cd, acq_dte, mgtno1, seqno1, end_yr : string) : double;
      function Ucalculate2(acqprc, summony, pre_dprc_sum, asum : double; enduyr : integer; acct_cd, acq_dte, mgtno1, seqno1, last_nm : string) : double;
      function Ucalculate3(acqprc, summony, pre_dprc_sum, asum : double; enduyr : integer; acct_cd, acq_dte, mgtno1, seqno1 : string) : double;

      function Ucalculate4(acqprc, summony, pre_dprc_sum, asum : double; remain_nm : integer; acct_cd, acq_dte, mgtno1, seqno1, last_nm : string) : double;

      function Ucalculate5(acqprc, summony, pre_dprc_sum, asum : double; enduyr : integer; acct_cd, acq_dte, mgtno1, seqno1, last_nm : string) : double;
      function Ucalculate6(acqprc, summony, pre_dprc_sum, asum : double; remain_nm : integer; acct_cd, acq_dte, mgtno1, seqno1, last_nm : string) : double;

      function DPRCCAL_FixedRate(acqprc, remain, asum : double; enduyr : integer) : double;
      function DPRC12CAL_FixedAmount(mgtno1, acqdte, seqno1 : string; yeardprc, asum : double) : double;
      function DPRC12CAL_FixedRate(mgtno1, acqdte, seqno1 : string; yeardprc, asum : double) : double;
      function GetDrate(enduyr : integer) : double;
      function fc_SavePro(cdSave : TADOQuery;
         smgtno, sseqno, sfis_yr, sfPrc, spdprc,
         sflag, supdt_dte, supdtps, sup_yd : string) : Boolean;
      //    function
          { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7309S : TGC7309S;

implementation

uses GC7DMT,
   Math,
   mUtils,
   gccommon;

{$R *.DFM}
//------------------------------------------------------------------------------

function TGC7309S.fc_SavePro(cdSave : TADOQuery;
   smgtno, sseqno, sfis_yr, sfPrc, spdprc,
   sflag, supdt_dte, supdtps, sup_yd : string) : Boolean;
begin
   if sflag = 'U' then
   begin
      with cdSave do
      begin
         sql.Clear;
         sql.Add('    UPDATE GCFADYDT  ');
         sql.Add('       SET           ');
         sql.Add('        ' + sfPrc + '  =   ' + spdprc + ', ');
         sql.Add('          UPDT_DTE      =   ''' + supdt_dte + ''',');
         sql.Add('          UPDTPS        =   ''' + supdtps + ''', ');
         sql.Add(' 	       UP_YD	       =   ''' + sup_yd + '''');
         sql.Add('    WHERE MGTNO 	       =   ''' + smgtno + '''');
         sql.Add('      AND SEQNO         =   ' + sseqno + '');
         sql.Add('      AND FIS_YR        =   ''' + sfis_yr + '''');
         //      MEMO1.Text := 'UPDATE ' + SQL.Text;
         ExecSQL;
      end;
   end
   else
      if sflag = 'I' then
   begin
      with cdSave do
      begin
         sql.Clear;
         sql.Add('    INSERT INTO GCFADYDT  ');
         sql.Add('                (         ');
         sql.Add('                  MGTNO,  ');
         sql.Add('                  SEQNO,  ');
         sql.Add('                  FIS_YR, ');
         sql.Add('              ' + sfPrc + '   ');
         sql.Add('           ) ');
         sql.Add('         VALUES (  ');
         sql.Add('                  ''' + smgtno + ''',');
         sql.Add('                  ' + sseqno + ',');
         sql.Add('     	           ''' + sfis_yr + '''');
         sql.Add('     	           ' + spdprc + ' ');
         sql.Add('     	    )  ');
         //      MEMO1.Text := 'INSERT ' + SQL.Text;
         ExecSQL;
      end;
   end;
end;
//------------------------------------------------------------------------------

procedure TGC7309S.DBLCBoxCUFAClick(Sender : TObject);
begin
   GC7DMS.pc_CDSET_ACC_pro(DBLCBoxCUFA.KeyValue);
   with GC7DMS.CDSET_ACC do
   begin
      First;
      cbo_acct_f.Clear;
      cbo_acct_t.Clear;
      while not EOF do
      begin
         cbo_acct_f.Items.Add(FieldbyName('acct_cd').AsString); // °èÁ¤°ú¸ñÄÚµå
         cbo_acct_t.Items.Add(FieldbyName('acct_cd').AsString); // °èÁ¤°ú¸ñÄÚµå
         Next;
      end;
   end;

end;

procedure TGC7309S.BitBtn2Click(Sender : TObject);
begin
   Close;
end;

procedure TGC7309S.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
end;

(****************************************************************************
   ÇÔ¼ö¸í : Ucalculate1
   °³¿ä   : Ãëµæ±Ý¾×ÀÇ 90%´Â (Ãëµæ±Ý¾×ÀÇ 10%°¡ ³²À»¶§°¡Áö´Â) ±Õµî»ó°¢
            ³ª¸ÓÁö 10%´Â 1000¿øÀ» ³²±â°í 36°³¿ù ±Õµî»ó°¢
   ÀÎ¼ö   : acqprc       : Ãëµæ±Ý¾×
            summony      : 1¿ù - Àü¿ù±îÁöÀÇ »ó°¢ºñ
            pre_dprc_sum : ±âÃÊ»ó°¢¾×
            asum         : 1¿ù - 11¿ù±îÁöÀÇ »ó°¢ºñ ÇÕ°è
            enduyr       : ³»¿ë³â¼ö
            acct_cd      : °èÁ¤°ú¸ñ
            acq_dte      : ÃëµæÀÏÀÚ
            mgtno1       : °ü¸®¹øÈ£
            seqno1       : seqno
            end_yr       : ¸¸·á³âµµ
   ¸®ÅÏ°ª : 1°³¿ù °¨°¡»ó°¢¾×
 ****************************************************************************)

function TGC7309S.Ucalculate1(acqprc, summony, pre_dprc_sum, asum : double; enduyr : integer;
   acct_cd, acq_dte, mgtno1, seqno1, end_yr : string) : double;
var
   remain : double;
   dmony : double;
   yeardprc : double;
begin
   dmony := 0;

   {Ãëµæ±Ý¾×ÀÇ 90%´Â (Ãëµæ±Ý¾×ÀÇ 10%°¡ ³²À»¶§°¡Áö´Â) ±Õµî»ó°¢
    ³ª¸ÓÁö 10%´Â 1000¿øÀ» ³²±â°í 36°³¿ù ±Õµî»ó°¢
    ¸¸·á³âµµ°¡ Á¸ÀçÇÏ¸é 10%·çÆ¾ (´Ü.°è»ê³â¿ùÀÌ <=¸¸·á³âµµ)
    ¸¸·á³âµµ°¡ Á¸Àç¾ÈÇÏ¸é 90%·çÆ¾}

   if end_yr = '0000' then
   begin
      { 90%
       1°³¿ù°¨°¡»ó°¢ºñ = (Ãëµæ±Ý¾× * 0.9) / (³»¿ë³â¼ö *12)
       1³â °¨°¡»ó°¢ºñ = (Ãëµæ±Ý¾×* 0.9) /³»¿ë³â¼ö}
      //ninemony := acqprc * 0.9;   // 90%
      dmony := (acqprc * 0.9) / (enduyr * 12);    // 1°³¿ù °¨°¡»ó°¢ºñ
      remain := acqprc - (pre_dprc_sum + summony); //ÀÜÁ¸°¡¾×  = Ãëµæ±Ý¾× - (±âÃÊ»ó°¢¾×+1¿ù - Àü¿ù±îÁöÀÇ »ó°¢ºñ)

      // ÀÜÁ¸°¡¾×ÀÌ Ãëµæ±Ý¾×ÀÇ 10%ÀÎÁö Ã¼Å©
      {//1127¼öÁ¤
      if ceil(acqprc * 0.1) = remain then
      begin
      result := 0;
      exit;
      end; }

      if Ceil(acqprc * 0.9) = pre_dprc_sum + summony then
      begin
         result := 0;
         exit;
      end;

      {  }
      //if ninemony - remain >= dmony then
      //if acqprc - remain >= dmony then
      //if ninemony - (remain - (acqprc * 0.1)) >= dmony then
      if remain - (acqprc * 0.1) >= dmony then
         if fWorkMonth <> '12' then
            result := dmony
         else
         begin
            //12¿ùÀÎ°æ¿ì 98.12.31ÀÌÀü ÃëµæºÐÀº °¨°¡»ó°¢°è»êÀ» Ãëµæ¿ùºÎÅÍ ÇÑ´Ù.
            if Copy(acq_dte, 1, 4) = ed_year.Text then
            begin
               yeardprc := (acqprc * 0.9) / enduyr; //1³âÄ¡ °¨°¡»ó°¢ºñ
               //(°ü¸®¹øÈ£, SEQ, °è»ê¿ù¼ö, 1³âÄ¡ °¨°¡»ó°¢ºñ, 1-11SUM)
               result := DPRC12CAL_FixedAmount(mgtno1, acq_dte, seqno1, yeardprc, asum); //Á¤¾×¹ý¿¡ ÀÇÇÑ 12¿ù´Þ °¨°¡»ó°¢ °è»ê·çÆ¾
            end
            else
            begin
               //12¿ù°è»ê = 1³âÄ¡ °¨°¡»ó°¢ - (1¿ù ~11¿ù)
               if Ceil(acqprc * 0.9) <= asum + pre_dprc_sum + (acqprc * 0.9) / (enduyr) - asum then
                  result := remain - (acqprc * 0.1)
               else
                  result := (acqprc * 0.9) / (enduyr) - asum;
            end;
         end
      else
         //result := ninemony - remain
         result := remain - (acqprc * 0.1);
      //to be done by BAE:
      //if result < 0 then result := 0

   end
   else
   begin
      {10%  (°¨°¡»ó°¢¸¸·á ´ÙÀ½ÇØºÎÅÍ Àû¿ë)
       1°³¿ù °¨°¡»ó°¢ºñ = (Ãëµæ±Ý¾×* 0.1 - 1000) /36
       1³â °¨°¡»ó°¢ºñ = (Ãëµæ±Ý¾× - 1000) /3
      }
      //{ÀÜÁ¸°¡¾× = Ãëµæ±Ý¾× - (±âÃÊ»ó°¢ºñ + 1¿ù ~ Àü¿ù±îÁöÀÇ »ó°¢ºñ ÇÕ°è)
      remain := acqprc - (pre_dprc_sum + summony); //ÀÜÁ¸°¡¾×

      result := 0;                                //ÀÜÁ¸°¡¾×ÀÌ 1000ÀÌ¸é 0À» UPDATE

      //(Ãëµæ°¡¾× * 10 %) = ÀÜÁ¸°¡¾× and  1000¿ø ÀÌÇÏ ±Ý¾×ÀÏ ¶§´Â 0¸¦ ¼ÂÆÃ   2000.01.10 ¼öÁ¤
      if (remain <= acqprc * 0.1) and (remain < 1000) then
         exit;

      // ÀÜÁ¸°¡¾×ÀÌ 1000¿øÀÌ ¾Æ´Ò¶§¸¸ °¨°¡»ó°¢°è»ê}
      //if remain <> 1000 then  1022ÀÏ¼öÁ¤

      // 19991208 ¼öÁ¤ --- pacom data ¿À·ù¸¦ 12¿ùÃ¼ Ã¼Å©
      if (remain < 1000) and (fWorkMonth <> '12') then
      begin
         exit;
      end;

      //if remain > 1000 then
      if remain <> 1000 then
      begin
         dmony := (acqprc * 0.1 - 1000) / (3 * 12);
         if remain <= (dmony + 1000) then
            result := remain - 1000
         else
            if fWorkMonth <> '12' then
            result := dmony
         else
         begin
            //12¿ùÀÎ°æ¿ì 98.12.31ÀÌÀü ÃëµæºÐÀº °¨°¡»ó°¢°è»êÀ» Ãëµæ¿ùºÎÅÍ ÇÑ´Ù.
            if copy(acq_dte, 1, 4) = ed_year.Text then
            begin
               yeardprc := (acqprc * 0.1 - 1000) / 3; //1³âÄ¡ °¨°¡»ó°¢ºñ = (Ãëµæ±Ý¾Ö - 1000)/3
               //(°ü¸®¹øÈ£, SEQ, °è»ê¿ù¼ö, 1³âÄ¡ °¨°¡»ó°¢ºñ, 1-11SUM)
               result := DPRC12CAL_FixedAmount(mgtno1, acq_dte, seqno1, yeardprc, asum); //Á¤¾×¹ý¿¡ ÀÇÇÑ 12¿ù´Þ °¨°¡»ó°¢ °è»ê·çÆ¾
            end
            else
            begin
               //12¿ù°è»ê = 1³âÄ¡ °¨°¡»ó°¢ - (1¿ù ~11¿ù)
               //result := (acqprc * 0.1 - 1000) / (enduyr) - asum;
               if StrToInt(ed_year.Text) - strtoint(end_yr) = 3 then
                  result := (acqprc - 1000) - asum - pre_dprc_sum
               else
                  result := (acqprc * 0.1 - 1000) / 3 - asum; //1022¼öÁ¤
            end;
         end;
      end;                                        // if remain <> 1000 then
   end;                                           // 10%
end;

(****************************************************************************
   ÇÔ¼ö¸í : Ucalculate2
   °³¿ä   : ÀÜÁ¸°¡¾× 1000ÀÏ¶§±îÁö ³»¿ë³â¼ö±îÁö ¸Å³â±Õµî»ó°¢
   ÀÎ¼ö   : acqprc       : Ãëµæ±Ý¾×
            summony      : 1¿ù - Àü¿ù±îÁöÀÇ »ó°¢ºñ
            pre_dprc_sum : ±âÃÊ»ó°¢¾×
            asum         : 1¿ù - 11¿ù±îÁöÀÇ »ó°¢ºñ ÇÕ°è
            enduyr       : ³»¿ë³â¼ö
            acct_cd      : °èÁ¤°ú¸ñ
            acq_dte      : ÃëµæÀÏÀÚ
            mgtno1       : °ü¸®¹øÈ£
            seqno1       : seqno
            last_nm      : ÃÖÁ¾°¨°¡»ó°¢ °è»ê¿ù
   ¸®ÅÏ°ª : 1°³¿ù °¨°¡»ó°¢¾×
 ****************************************************************************)

function TGC7309S.Ucalculate2(acqprc, summony, pre_dprc_sum, asum : double;
   enduyr : integer; acct_cd, acq_dte, mgtno1, seqno1, last_nm : string) : double;
var
   remain : double;
   dmony : double;
   yeardprc : double;
begin
   try
      dmony := 0;

      {À¯ÇüÀÚ»êÀÏ°æ¿ì
       1°³¿ù °¨°¡»ó°¢ºñ = (Ãëµæ±Ý¾× - 1000) / ³»¿ë³â¼ö *12
         1³â °¨°¡»ó°¢ºñ = (Ãëµæ±Ý¾× - 1000) /³»¿ë³â¼ö}

      remain := acqprc - (pre_dprc_sum + summony); // ÀÜÁ¸°¡¾× = Ãëµæ±Ý¾× - (±âÃÊ»ó°¢ºñ + 1¿ù ~ Àü¿ù±îÁöÀÇ »ó°¢ºñ ÇÕ°è)
      result := 0;

      //ÀÜÁ¸°¡¾×ÀÌ 1000ÀÌ¸é 0À» UPDATE
      if (remain <= 1000) then
      begin
         exit;
      end;

      // ÃÖÁ¾°¨°¡»ó°¢ °è»ê¿ù ÀÌÈÄÀÌ¸é = 0 ==> 1000¿øÀÌ»óÀÌ¸é
      // 2004³â 9¿ù·Î 1000¿ø Á¦¿ÜÇÑ±Ý¾×À¸·Î °¨°¡»ó°¢ÇØ¾ßÇÔ 2005-01-03(°­´ëÀÎ) À±¿øÆÈ°èÀå´Ô ¿äÃ»
      if last_nm < (ed_year.Text + FormatFloat('00', StrToInt(fWorkMonth))) then
      begin
         if (remain > 1000) and (ed_year.Text + FormatFloat('00', StrToInt(fWorkMonth)) = '200409') then
            result := remain - 1000;

         Exit;
      end;

      if remain <> 1000 then
      begin
         dmony := (acqprc - 1000) / (enduyr * 12); // 1°³¿ù °¨°¡»ó°¢ºñ
         if (remain <= (dmony + 1000)) or         //ÀÜÁ¸°¡¾× <= (1°³¿ù°¨°¡»ó°¢ºñ+1000) °Å³ª
         (last_nm = (ed_year.Text + FormatFloat('00', StrToInt(fWorkMonth)))) then //¸¶Áö¸· °¨°¡»ó°¢°è»ê¿ùÀÏ °æ¿ì °¨°¡»ó°¢ºñ=ÀÜÁ¸°¡¾×-1000
            result := remain - 1000
         else
            if fWorkMonth <> '12' then
            result := dmony
         else
         begin                                    //12¿ùÀÎ°æ¿ì 98.12.31ÀÌÀü ÃëµæºÐÀº °¨°¡»ó°¢°è»êÀ» Ãëµæ¿ùºÎÅÍ ÇÑ´Ù.
            if copy(acq_dte, 1, 4) = ed_year.Text then
            begin
               yeardprc := (acqprc - 1000) / (enduyr); //1³âÄ¡ °¨°¡»ó°¢ºñ = (Ãëµæ±Ý¾Ö - 1000)/³»¿ë³â¼ö
               //(°ü¸®¹øÈ£, SEQ, °è»ê¿ù¼ö, 1³âÄ¡ °¨°¡»ó°¢ºñ, 1-11SUM)
               result := DPRC12CAL_FixedAmount(mgtno1, acq_dte, seqno1, yeardprc, asum); //Á¤¾×¹ý¿¡ ÀÇÇÑ 12¿ù´Þ °¨°¡»ó°¢ °è»ê·çÆ¾
            end
            else
            begin
               //12¿ù°è»ê = 1³âÄ¡ °¨°¡»ó°¢ - (1¿ù ~11¿ù)
               result := (acqprc - 1000) / (enduyr) - asum;
            end;
         end;
      end;
   except
      on e : exception do
      begin
         ShowMessage(e.Message);
      end;
   end;
end;

(****************************************************************************
   ÇÔ¼ö¸í : Ucalculate6
   °³¿ä   : ÀÜÁ¸°¡¾× 0ÀÏ¶§±îÁö  ÀÜ¿©°³¿ù±îÁö ¸Å³â±Õµî»ó°¢(ÀÚº»Àû ÁöÃâ°Ç)
   ÀÎ¼ö   : acqprc       : Ãëµæ±Ý¾×
            summony      : 1¿ù - Àü¿ù±îÁöÀÇ »ó°¢ºñ
            pre_dprc_sum : ±âÃÊ»ó°¢¾×
            asum         : 1¿ù - 11¿ù±îÁöÀÇ »ó°¢ºñ ÇÕ°è
            remain_nm    : ÀÜ¿©°³¿ù¼ö
            acct_cd      : °èÁ¤°ú¸ñ
            acq_dte      : ÃëµæÀÏÀÚ
            mgtno1       : °ü¸®¹øÈ£
            seqno1       : seqno
            last_nm      : ÃÖÁ¾°¨°¡»ó°¢ °è»ê¿ù
   ¸®ÅÏ°ª : 1°³¿ù °¨°¡»ó°¢¾×
 ****************************************************************************)

function TGC7309S.Ucalculate6(acqprc, summony, pre_dprc_sum, asum : double;
   remain_nm : integer; acct_cd, acq_dte, mgtno1, seqno1, last_nm : string) : double;
var
   remain : double;
   dmony : double;
   yeardprc : double;
begin
   try
      dmony := 0;
      {1°³¿ù °¨°¡»ó°¢ºñ = (Ãëµæ±Ý¾×) / ÀÜ¿©°³¿ù¼ö
         1³â °¨°¡»ó°¢ºñ = (Ãëµæ±Ý¾×) / ³»¿ë³â¼ö}

      remain := acqprc - (pre_dprc_sum + summony); // ÀÜÁ¸°¡¾× = Ãëµæ±Ý¾× - (±âÃÊ»ó°¢ºñ + 1¿ù ~ Àü¿ù±îÁöÀÇ »ó°¢ºñ ÇÕ°è)
      result := 0;

      //ÀÜÁ¸°¡¾×ÀÌ 0ÀÌ¸é
      if (remain = 0) then
      begin
         exit;
      end;

      //ÃÖÁ¾°¨°¡»ó°¢ °è»ê¿ù ÀÌÈÄÀÌ¸é ³²Àº±Ý¾×À» ¸ðµÎ »ó°¢¾×À¸·Î..
      if last_nm < (ed_year.Text + FormatFloat('00', StrToInt(fWorkMonth))) then
      begin
         Result := Remain;
         Exit;
      end;

      //ÀÜÁ¸°¡¾×ÀÌ ³²¾ÆÀÖÀ¸¸é °¨°¡»ó°¢°è»ê}
      if remain > 0 then
      begin
         dmony := acqprc / remain_nm;             // 1°³¿ù °¨°¡»ó°¢ºñ
         if (remain <= dmony) or                  // ÀÜÁ¸°¡¾× <= (1°³¿ù°¨°¡»ó°¢ºñ) °Å³ª
         (last_nm = (ed_year.Text + FormatFloat('00', StrToInt(fWorkMonth)))) then // ¸¶Áö¸· °¨°¡»ó°¢°è»ê¿ùÀÏ °æ¿ì °¨°¡»ó°¢ºñ=ÀÜÁ¸°¡¾×
            result := remain
         else
            result := dmony;
      end;
   except
      on e : exception do
      begin
         ShowMessage(e.Message);
      end;
   end;
end;

(****************************************************************************
   ÇÔ¼ö¸í : Ucalculate5
   °³¿ä   : ¹«ÇüÀÚ»êÀÏ°æ¿ì ÀÜÁ¸°¡¾×ÀÌ 0ÀÏ¶§±îÁö ¸Å³â±Õµî»ó°¢
   ÀÎ¼ö   : acqprc       : Ãëµæ±Ý¾×
            summony      : 1¿ù - Àü¿ù±îÁöÀÇ »ó°¢ºñ
            pre_dprc_sum : ±âÃÊ»ó°¢¾×
            asum         : 1¿ù - 11¿ù±îÁöÀÇ »ó°¢ºñ ÇÕ°è
            enduyr       : ³»¿ë³â¼ö
            acct_cd      : °èÁ¤°ú¸ñ
            acq_dte      : ÃëµæÀÏÀÚ
            mgtno1       : °ü¸®¹øÈ£
            seqno1       : seqno
            last_nm      : ÃÖÁ¾°¨°¡»ó°¢ °è»ê¿ù
   ¸®ÅÏ°ª : 1°³¿ù °¨°¡»ó°¢¾×
 ****************************************************************************)

function TGC7309S.Ucalculate5(acqprc, summony, pre_dprc_sum, asum : double;
   enduyr : integer; acct_cd, acq_dte, mgtno1, seqno1, last_nm : string) : double;
var
   remain : double;
   dmony : double;
   yeardprc : double;
begin
   try
      dmony := 0;

      {¹«ÇüÀÚ»êÀÏ°æ¿ì
       1°³¿ù °¨°¡»ó°¢ºñ = (Ãëµæ±Ý¾×) / ³»¿ë³â¼ö *12
         1³â °¨°¡»ó°¢ºñ = (Ãëµæ±Ý¾×) /³»¿ë³â¼ö}

      remain := acqprc - (pre_dprc_sum + summony); // ÀÜÁ¸°¡¾× = Ãëµæ±Ý¾× - (±âÃÊ»ó°¢ºñ + 1¿ù ~ Àü¿ù±îÁöÀÇ »ó°¢ºñ ÇÕ°è)
      result := 0;

      //ÀÜÁ¸°¡¾×ÀÌ 0ÀÌ¸é 0À» UPDATE
      if (remain <= 0) then
      begin
         exit;
      end;

      //ÃÖÁ¾°¨°¡»ó°¢ °è»ê¿ù ÀÌÈÄÀÌ¸é = 0
      if last_nm < (ed_year.Text + FormatFloat('00', StrToInt(fWorkMonth))) then
      begin
         Exit;
      end;

      if remain <> 0 then
      begin
         dmony := (acqprc) / (enduyr * 12);       // 1°³¿ù °¨°¡»ó°¢ºñ
         if (remain <= (dmony)) or                //ÀÜÁ¸°¡¾× <= (1°³¿ù°¨°¡»ó°¢ºñ) °Å³ª
         (last_nm = (ed_year.Text + FormatFloat('00', StrToInt(fWorkMonth)))) then //¸¶Áö¸· °¨°¡»ó°¢°è»ê¿ùÀÏ °æ¿ì °¨°¡»ó°¢ºñ=ÀÜÁ¸°¡¾×
            result := remain
         else
            if fWorkMonth <> '12' then
            result := dmony
         else
         begin
            if copy(acq_dte, 1, 4) = ed_year.Text then
            begin
               yeardprc := (acqprc) / (enduyr);   //1³âÄ¡ °¨°¡»ó°¢ºñ = (Ãëµæ±Ý¾×)/³»¿ë³â¼ö
               //(°ü¸®¹øÈ£, SEQ, °è»ê¿ù¼ö, 1³âÄ¡ °¨°¡»ó°¢ºñ, 1-11SUM)
               result := DPRC12CAL_FixedAmount(mgtno1, acq_dte, seqno1, yeardprc, asum); //Á¤¾×¹ý¿¡ ÀÇÇÑ 12¿ù´Þ °¨°¡»ó°¢ °è»ê·çÆ¾
            end
            else
            begin
               //12¿ù°è»ê = 1³âÄ¡ °¨°¡»ó°¢ - (1¿ù ~11¿ù)
               result := (acqprc) / (enduyr) - asum;
            end;
         end;
      end;
   except
      on e : exception do
      begin
         ShowMessage(e.Message);
      end;
   end;
end;

(****************************************************************************
   ÇÔ¼ö¸í : Ucalculate4
   °³¿ä   : ÀÜÁ¸°¡¾× 1000ÀÏ¶§±îÁö  ÀÜ¿©°³¿ù±îÁö ¸Å³â±Õµî»ó°¢-¼­¿ï´ëº»¿ø¿¡¼­ Ä¡°úº´¿øºÐ¸®ÇÏ¸é¼­ ÀÌ¿ùµÈ ÀÚ»ê
   ÀÎ¼ö   : acqprc       : Ãëµæ±Ý¾×
            summony      : 1¿ù - Àü¿ù±îÁöÀÇ »ó°¢ºñ
            pre_dprc_sum : ±âÃÊ»ó°¢¾×
            asum         : 1¿ù - 11¿ù±îÁöÀÇ »ó°¢ºñ ÇÕ°è
            remain_nm    : ÀÜ¿©°³¿ù¼ö
            acct_cd      : °èÁ¤°ú¸ñ
            acq_dte      : ÃëµæÀÏÀÚ
            mgtno1       : °ü¸®¹øÈ£
            seqno1       : seqno
            last_nm      : ÃÖÁ¾°¨°¡»ó°¢ °è»ê¿ù
   ¸®ÅÏ°ª : 1°³¿ù °¨°¡»ó°¢¾×
 ****************************************************************************)

function TGC7309S.Ucalculate4(acqprc, summony, pre_dprc_sum, asum : double;
   remain_nm : integer; acct_cd, acq_dte, mgtno1, seqno1, last_nm : string) : double;
var
   remain : double;
   dmony : double;
   yeardprc : double;
begin
   dmony := 0;
   {1°³¿ù °¨°¡»ó°¢ºñ = (Ãëµæ±Ý¾× - 1000) / ÀÜ¿©°³¿ù¼ö
      1³â °¨°¡»ó°¢ºñ = (Ãëµæ±Ý¾× - 1000) /³»¿ë³â¼ö}

   remain := acqprc - (pre_dprc_sum + summony);   // ÀÜÁ¸°¡¾× = Ãëµæ±Ý¾× - (±âÃÊ»ó°¢ºñ + 1¿ù ~ Àü¿ù±îÁöÀÇ »ó°¢ºñ ÇÕ°è)
   result := 0;

   //ÀÜÁ¸°¡¾×ÀÌ 1000ÀÌ¸é 0
   if (remain <= 1000) then
   begin
      exit;
   end;

   //ÃÖÁ¾°¨°¡»ó°¢ °è»ê¿ù ÀÌÈÄÀÌ¸é   0
   if last_nm < (ed_year.Text + FormatFloat('00', StrToInt(fWorkMonth))) then
      Exit;

   //ÀÜÁ¸°¡¾×ÀÌ 1000¿øÀÌ ¾Æ´Ò¶§¸¸ °¨°¡»ó°¢°è»ê}
   if remain <> 1000 then
   begin
      dmony := (acqprc - 1000) / remain_nm;       // 1°³¿ù °¨°¡»ó°¢ºñ
      if (remain <= (dmony + 1000)) or            //ÀÜÁ¸°¡¾× <= (1°³¿ù°¨°¡»ó°¢ºñ+1000) °Å³ª
      (last_nm = (ed_year.Text + FormatFloat('00', StrToInt(fWorkMonth)))) then //¸¶Áö¸· °¨°¡»ó°¢°è»ê¿ùÀÏ °æ¿ì °¨°¡»ó°¢ºñ=ÀÜÁ¸°¡¾×-1000
         result := remain - 1000
      else
         result := dmony;
   end;
end;

(*------------------------------------------------------------------------------
ÇÔ¼ö¸í : DPRC12CAL_FixedAmount
°³¿ä   : Á¤¾×¹ýÀ¸·Î °è»ê½Ã 12¿ù °è»ê¾×À» ±¸ÇÏ´Â ÇÔ¼ö
ÀÎ¼ö   :  mgtno1 : °ü¸®¹øÈ£
          acqdte : ÃëµæÀÏÀÚ
          seqno1 : SEQNO
          yeardprc : ³â°£°¨°¡»ó°¢ºñ
          asum     : 1~11¿ù °¨°¡»ó°¢´©°è¾×
  ¸®ÅÏ°ª : 12¿ù °¨°¡»ó°¢¾×
------------------------------------------------------------------------------*)

function TGC7309S.DPRC12CAL_FixedAmount(mgtno1, acqdte, seqno1 : string;
   yeardprc, asum : double) : double;
begin
   try
      if seqno1 = '1' then
         // 12¿ù »ó°¢ºñ = (1³âÄ¡ /12 * °è»ê¿ù¼ö + 1) - (1¿ù ~11¿ù ÇÕ°è)
         result := (yeardprc / 12 * (12 - strtoint(copy(acqdte, 5, 2)) + 1)) - asum
      else
      begin
         {seqno°¡ 1ÀÌ ¾Æ´Ï¸é(ºÎ¼ÓÇ°ÀÌ¸é) --- ºÎ¼ÓÇ°ÀÌ main¹°Ç°°ú Ãëµæ³âÀÌ °°À» °æ¿ì main Ãëµæ¿ù°ú °°ÀÌ °è»ê 99.3 99.6 ==> 99.3
         ºÎ¼ÓÇ°ÀÌ main¹°Ç°°ú Ãëµæ³âÀÌ ´Ù¸¦ °æ¿ì ºÎ¼ÓÇ° Ãëµæ³âÀÇ 1¿ùºÎÅÍ °è»ê 98.3 99.5 ==>99.1}
         with CDSet_SEQ do
         begin                                    //seqno = 1ÀÎ°ÍÀÇ Ãëµæ³â ±¸ÇÑ´Ù.
            sql.Clear;
            sql.Add(' SELECT                              ');
            sql.Add('        ACQ_DTE                      ');
            sql.Add('   FROM GCFXASDT                     ');
            sql.Add('  WHERE                              ');
            sql.Add('        MGTNO = ''' + mgtno1 + '''   ');
            sql.Add('    AND SEQNO = 1                    ');
            open;
         end;

         if copy(CDSet_SEQ.FieldByName('ACQ_DTE').Asstring, 1, 4) = copy(acqdte, 1, 4) then
            //seqno1 = seqno2  12¿ù°è»ê = (1³âÄ¡ /12 * seqno = 1ÀÇ °è»ê¿ù¼ö + 1) - (1¿ù ~11¿ùÇÕ°è)
            result := (yeardprc / 12) * (12 - strtoint(copy(CDSet_SEQ.FieldByName('ACQ_DTE').Asstring, 5, 2)) + 1) - asum
         else
            //seqno1 <> seqno2
            result := yeardprc - asum;
      end;
   except
      on e : exception do
      begin
         ShowMessage(e.Message);
      end;
   end;
end;

(********************************************************************************
   ÇÔ¼ö¸í :  DPRC12CAL_FixedRate
   °³¿ä   :  Á¤·ü¹ýÀ¸·Î °è»ê½Ã 12¿ù °è»ê¾×À» ±¸ÇÏ´Â ÇÔ¼ö
   ÀÎ¼ö   :  mgtno1    : °ü¸®¹øÈ£
             acqdte    : ÃëµæÀÏÀÚ
             seqno1    : seqno
             yeardprc  : ³â°£°¨°¡»ó°¢ºñ
             asum      : (1¿ù~11¿ù »ó°¢ºñ ÇÕ°è)
  ¸®ÅÏ°ª : 12¿ù °¨°¡»ó°¢¾×
 ********************************************************************************)

function TGC7309S.DPRC12CAL_FixedRate(mgtno1, acqdte, seqno1 : string;
   yeardprc, asum : double) : double;
begin

   if seqno1 = '1' then
   begin
      if StrToInt(copy(acqdte, 5, 2)) < 7 then    // 1-6¿ùÃëµæºÐ  12¿ù »ó°¢ºñ = 1³âÄ¡»ó°¢ºñ - (1-11¿ùsum) 1³âÄ¡»ó°¢
         result := yeardprc - asum
      else                                        // 7- 12¿ù ÃëµæºÐ  12¿ù »ó°¢ºñ = 1³âÄ¡»ó°¢ºñ/2 - (1-11¿ùsum)   6°³¿ù»ó°¢
         result := yeardprc / 2 - asum;
   end
   else
   begin
      {seqno°¡ 1ÀÌ ¾Æ´Ï¸é(ºÎ¼ÓÇ°ÀÌ¸é) --- ºÎ¼ÓÇ°ÀÌ main¹°Ç°°ú Ãëµæ³âÀÌ °°À» °æ¿ì main Ãëµæ¿ù°ú °°ÀÌ °è»ê 99.3 99.6 ==> 99.3
      ºÎ¼ÓÇ°ÀÌ main¹°Ç°°ú Ãëµæ³âÀÌ ´Ù¸¦ °æ¿ì ºÎ¼ÓÇ° Ãëµæ³âÀÇ 1¿ùºÎÅÍ °è»ê 98.3 99.5 ==>99.1}

      with CDSet_SEQ do
      begin                                       //seqno = 1ÀÎ°ÍÀÇ Ãëµæ³â ±¸ÇÑ´Ù.
         sql.Clear;
         sql.Add(' SELECT                              ');
         sql.Add('        ACQ_DTE                      ');
         sql.Add('   FROM GCFXASDT                     ');
         sql.Add('  WHERE                              ');
         sql.Add('        MGTNO = ''' + mgtno1 + '''   ');
         sql.Add('    AND SEQNO = 1                    ');
         open;
      end;

      if Copy(CDSet_SEQ.FieldByName('ACQ_DTE').AsString, 1, 4) = Copy(acqdte, 1, 4) then
         // seqno1 = seqno2  12¿ù°è»ê = (1³âÄ¡ /12 * seqno = 1ÀÇ °è»ê¿ù¼ö + 1) - (1¿ù ~11¿ùÇÕ°è)
      begin
         if StrToInt(Copy(CDSet_SEQ.FieldByName('ACQ_DTE').AsString, 5, 2)) < 7 then
            result := yeardprc - asum
         else
            result := yeardprc / 2 - asum;
      end
      else
         // seqno1 <> seqno2
         result := yeardprc - asum;
   end;
end;

(****************************************************************************
   ÇÔ¼ö¸í : Ucalculate3
   °³¿ä   : ÀÜÁ¸°¡¾× 1000ÀÏ¶§±îÁö Á¤·ü¹ýÀ¸·Î °è»ê
   ÀÎ¼ö   : acqprc       : Ãëµæ±Ý¾×
            summony      : 1¿ù - Àü¿ù±îÁöÀÇ »ó°¢ºñ
            pre_dprc_sum : ±âÃÊ»ó°¢¾×
            asum         : 1¿ù - 11¿ù±îÁöÀÇ »ó°¢ºñ ÇÕ°è
            enduyr       : ³»¿ë³â¼ö
            acct_cd      : °èÁ¤°ú¸ñ
            acq_dte      : ÃëµæÀÏÀÚ
            mgtno1       : °ü¸®¹øÈ£
            seqno1       : seqno
   ¸®ÅÏ°ª : 1°³¿ù °¨°¡»ó°¢¾×
 ****************************************************************************)

function TGC7309S.Ucalculate3(acqprc, summony, pre_dprc_sum, asum : double; enduyr : integer;
   acct_cd, acq_dte, mgtno1, seqno1 : string) : double;
var
   remain, yeardprc, drate : double;
begin
   {ÀÜÁ¸°¡¾× = Ãëµæ±Ý¾× - (±âÃÊ»ó°¢ºñ + 1¿ù ~ Àü¿ù±îÁöÀÇ »ó°¢ºñ ÇÕ°è)
    ÀÜÁ¸°¡¾×ÀÌ 1000¿øÀÌ ¾Æ´Ò¶§¸¸ °¨°¡»ó°¢°è»ê}
   remain := (acqprc - pre_dprc_sum + summony);   //ÀÜÁ¸°¡¾×
   result := 0;                                   // ÀÜÁ¸°¡¾×ÀÌ 1000¿ø ÀÌ¸é °¨°¡»ó°¢ºñ 0¸¦ update

   if fWorkMonth <> '12' then
   begin
      if remain < 1000 then
         exit;                                    // -±Ý¾× ³ª¿Ã ¼ö ÀÖ´Ù.
      if remain <> 1000 then
         result := DPRCCAL_FixedRate(acqprc, remain, asum, enduyr); //Á¤·ü¹ý¿¡ ÀÇÇÑ °¨°¡»ó°¢°è»ê·çÆ¾
   end
   else
   begin
      (* °è»ê³âµµ ®gµæÀÚ»ê ÀÏ°æ¿ì *)
      if copy(acq_dte, 1, 4) = ed_year.Text then
      begin
         drate := GetDrate(enduyr);               //³»¿ë³â¼öº° °¨°¡»ó°¢À²±¸ÇÔ
         if drate <> 0 then
            yeardprc := acqprc * drate
         else
            yeardprc := (acqprc / enduyr);
         //(°ü¸®¹øÈ£, SEQ, °è»ê¿ù¼ö, 1³âÄ¡ °¨°¡»ó°¢ºñ, 1-11SUM)
         result := DPRC12CAL_FixedRate(mgtno1, acq_dte, seqno1, yeardprc, asum); //Á¤·ü¹ý¿¡ ÀÇÇÑ 12¿ù´Þ °¨°¡»ó°¢°è»ê·çÆ¾
      end
      else
      begin
         //12¿ù°è»ê = 1³âÄ¡ °¨°¡»ó°¢ - (1¿ù ~11¿ù)
         // 1³â °¨°¡»ó°¢ºñ = Ãëµæ±Ý¾× * »ó°¢À²
         result := DPRCCAL_FixedRate(acqprc, remain, asum, enduyr); //Á¤·ü¹ý¿¡ ÀÇÇÑ °¨°¡»ó°¢°è»ê·çÆ¾
      end;
   end;
end;

(****************************************************************
   ÇÔ¼ö¸í : GetDrate
   °³¿ä   : ³»¿ë³â¼öº° »ó°¢À²·Î °¨°¡»ó°¢À²±¸ÇÔ
   ÀÎ¼ö   : enduyr : ³»¿ë³â¼ö
   ¸®ÅÏ°ª : »ó°¢·ü
*****************************************************************)

function TGC7309S.GetDrate(enduyr : integer) : double;
begin
   result := 0;
   case enduyr of
      2 : result := 0.500;
      3 : result := 0.333;
      4 : result := 0.250;
      5 : result := 0.200;
      6 : result := 0.166;
      10 : result := 0.100;
      20 : result := 0.050;
      40 : result := 0.025;
   end;
end;

(***********************************************************************************
     ÇÔ¼ö¸í : DPRCCAL_FixedRate
     °³¿ä   : Á¤·ü¹ý¿¡ ÀÇÇÑ °¨°¡»ó°¢
     ÀÎ¼ö   : acqprc : Ãëµæ±Ý¾×
              remain : ÀÜÁ¸°¡¾× (Ãëµæ±Ý¾× - (±âÃÊ»ó°¢ºñ + 1¿ù ~ Àü¿ù±îÁöÀÇ »ó°¢ºñ ÇÕ°è) )
              asum   : 1¿ù - 11¿ù±îÁöÀÇ »ó°¢ºñ ÇÕ°è
              enduyt : ³»¿ë³â¼ö
     ¸®ÅÏ°ª :
 ***********************************************************************************)

function TGC7309S.DPRCCAL_FixedRate(acqprc, remain, asum : double; enduyr : integer) : double;
var
   drate, dmony : double;
begin
     //³»¿ë³â¼öº° »ó°¢À²·Î °¨°¡ »ó°¢°è»ê
     {1³â»ó°¢ºñ = Ãëµæ±Ý¾× * »ó°¢À²
      1´Þ»ó°¢ºñ = 1³â»ó°¢ºñ / 12
      if ÀÜÁ¸°¡¾× <= (¿ù»ó°¢ºñ + 1000) then ÀÜÁ¸°¡¾× - 1000 = »ó°¢¾×
      else »ó°¢¾×
     }

     drate := GetDrate(enduyr);                     //³»¿ë³â¼öº° »ó°¢À²·Î °¨°¡»ó°¢À²±¸ÇÔ

     {»ó°¢À²(drate)°¡ 0ÀÌ ¾Æ´Ñ °æ¿ì (³»¿ë³â¼ö°¡ 2,3,4,5,6,10,20,40ÀÎ °æ¿ì)
      1°³¿ù °¨°¡»ó°¢ºñ = (Ãëµæ±Ý¾× * »ó°¢·ü) /12

      »ó°¢À²(drate)°¡ 0ÀÎ °æ¿ì (¤Ñ³»¿ë³â¼ö°¡ 2,3,4,5,6,10,20,40°¡ ¾Æ´Ñ °æ¿ì)
      1°³¿ù °¨°¡»ó°¢ºñ = (Ãëµæ±Ý¾× /³»¿ë³â¼ö) /12
     }
     
     if drate <> 0 then begin
        dmony := (acqprc * drate) / 12;
        if remain <= (dmony + 1000) then
           result := remain - 1000
        else if fWorkMonth <> '12' then
             result := dmony
        else
            result := (acqprc * drate) - asum;       // 12¿ù °¨°¡»ó°¢¾×
     end

     else begin
          dmony := (acqprc / enduyr) / 12;
          if remain <= (dmony + 1000) then
             result := remain - 1000
          else if fWorkMonth <> '12' then
               result := dmony
          else
              result := (acqprc / enduyr) - asum;      // 12¿ù °¨°¡»ó°¢¾×
     end;
end;

//------------------------------------------------------------------------------

procedure TGC7309S.bbtSaveClick(Sender : TObject);
var
   lQuery : TADOQuery;
   llRc, sCnt : Integer;

   arrDPRC : array[1..12] of Double;

   liEnduYr, liInx, liPnx : integer;

   ldCalDprc, ldAcqPrc, ldPreMonthSum, ldPreDprcSum, ldCurrYrSum : double;

   lsAcct_cd, lsAcqDte, lsMgtNo, lsSeqNo, lsEndYr, lsUpdtDte, lsUpdtps : string;
   lsCalYYMM, lsFisYr, lsFisMon, lsDprcMon, lsPeriod : string;

   lsCapitalYN : string;                          // ÀÚº»Àû ÁöÃâ°Ç
   lsLastMM : string;                             //¸¶Áö¸· °¨°¡»ó°¢°è»ê¿ù  2004-08-17
   
   liRemainMM : Integer;                          //ÀÜ¿©°³¿ù¼ö 2004-08-17
   liSeqNo : integer;
begin
     try
        fWorkMonth := TBitBtn(Sender).Hint;
        
        //1 - 11¿ù±îÁö
        //Ã³ºÐÀÏÀÚ°¡ ÀÖ´Â·¹ÄÚµå(Æä±âÁ¦¿Ü) and Ãëµæ±Ý¾× <= 1000  (°³¹ßÆÀ ÁøÇàÇÑºÎºÐ)
        //Ã³ºÐÀÏÀÚ°¡ Áö³µÁö¸¸ ÀÜÁ¸°¡¾×ÀÌ 1000¿øº¸´Ù Å¬°æ¿ì
        //2004³â 9¿ù¿¡ 1000¿øÀ» ³²°ÜµÎ°í °¨°¡»ó°¢°è»ê 2005-01-13 (°­´ëÀÎ) À±¿øÆÈ°èÀå´Ô ¿äÃ»
        //¹«ÇüÀÚ»êµµ µî·ÏÇÏ¿© Ã³¸® - ¹«ÇüÀÚ»êÀº ÀÜÁ¸°¡¾×ÀÌ 0ÀÏ¶§±îÁö °¨°¡»ó°¢Ã³¸®ÇÔ (¿ø¹«°úÀ±¿øÆÈ°èÀå´Ô ¿äÃ» 2005-2-5)
        
        Screen.Cursor := crHourGlass;
        try
           lbl_msg.Caption := ed_year.Text + '³â ' + fWorkMonth + '¿ù' + ' °¨°¡»ó°¢°è»êÁØºñÁß.....';
           lbl_msg.Update;

           //°è»ê³â¿ù
           lsCalYYMM := ed_year.Text + FormatFloat('00', StrToInt(fWorkMonth));

           with CDSet1 do begin
                Close;
                SQL.Clear;
                SQL.Text := ' select  A.MGTNO                MGTNO,                                                                                         ' + #13#10
                          + '        (CASE WHEN ISNULL(A.CAPITALYN,''0'') = ''0'' THEN ' + #13#10
                          + '              isnull(A.REMAIN_MM,0) ' + #13#10
                          + '         ELSE ' + #13#10
                          + '              isnull(A.REMAIN_MM,B.ENDUYR*12) - (SELECT DATEDIFF(MONTH,  MIN(S.ACQ_DTE), CONVERT(DATETIME, A.ACQ_DTE)) ' + #13#10
                          + '                                                   FROM GCFXASDT S ' + #13#10
                          + '                                                  WHERE S.MGTNO = B.MGTNO) ' + #13#10
                          + '         END) REMAIN_MM, ' + #13#10
                          + '         substring(convert(varchar,dateadd(month, isnull(A.REMAIN_MM,B.ENDUYR*12)-1,convert(datetime, ' + #13#10
                          + '             (CASE WHEN ISNULL(A.CAPITALYN,''0'') = ''0'' THEN ' + #13#10
                          + '                   A.ACQ_DTE ' + #13#10
                          + '              ELSE ' + #13#10
                          + '                  (SELECT MIN(S.ACQ_DTE) ' + #13#10
                          + '                     FROM GCFXASDT S ' + #13#10
                          + '                    WHERE S.MGTNO = B.MGTNO) ' + #13#10
                          + '              END) ' + #13#10
                          + '         )),112),1,6)    LAST_MM, ' + #13#10
                          + '         A.SEQNO         SEQNO,           ' + #13#10
                          + '         B.ENDUYR        ENDUYR,          ' + #13#10
                          + '         A.ACCT_CD       ACCT_CD,         ' + #13#10
                          + '         A.ACQ_DTE       ACQ_DTE,         ' + #13#10
                          + '         A.DEAL_DTE      DEAL_DTE,        ' + #13#10
                          + '         A.ACQ_PRC       ACQ_PRC,         ' + #13#10
                          + '         C.PRE_DPRC_SUM  PRE_DPRC_SUM,    ' + #13#10
                          + '         C.DPRC01        DPRC01,          ' + #13#10
                          + '         C.DPRC02        DPRC02,          ' + #13#10
                          + '         C.DPRC03        DPRC03,          ' + #13#10
                          + '         C.DPRC04        DPRC04,          ' + #13#10
                          + '         C.DPRC05        DPRC05,          ' + #13#10
                          + '         C.DPRC06        DPRC06,          ' + #13#10
                          + '         C.DPRC07        DPRC07,          ' + #13#10
                          + '         C.DPRC08        DPRC08,          ' + #13#10
                          + '         C.DPRC09        DPRC09,          ' + #13#10
                          + '         C.DPRC10        DPRC10,          ' + #13#10
                          + '         C.DPRC11        DPRC11,          ' + #13#10
                          + '         C.DPRC12        DPRC12,          ' + #13#10
                          + '         C.END_YR        END_YR,          ' + #13#10
                          + '         ISNULL(A.CAPITALYN,''0'')     CAPITALYN        ' + #13#10
                          + '  from GCFXASDT A, GCFXASTT B, GCFADYDT C ' + #13#10
                          + ' where A.MGTNO = B.MGTNO                  ' + #13#10
                          + '   and A.MGTNO = C.MGTNO                  ' + #13#10
                          + '   and A.SEQNO = C.SEQNO                  ' + #13#10
                          + '   and ( (A.ACQ_PRC > 1000) or (A.ACQ_PRC <= 1000 and substring(A.ACQ_DTE,1,4) = ''' + ed_year.Text + ''')) ' + #13#10
                          + '   and (A.DEAL_DTE IS NULL or A.DEAL_DTE >= ''' + lsCalYYMM + ''' || ''01'')     ' + #13#10
                          + '   and C.FIS_YR    = ''' + ed_year.Text + '''                                    ' + #13#10
                          + '   and A.ACQ_DTE  <= ''' + lsCalYYMM + ''' || ''31''                             ' + #13#10
                          + '   and A.ACCT_CD NOT IN (''11325'', ''11341'', ''12442'',  ''12310'', ''12443'') ' + #13#10
                          + '   and B.ACCT_CD IN (select ACCT_CD        ' + #13#10
                          + '                       from GCFXMGDT       ' + #13#10
                          + '                      where COST_UNT LIKE ''' + Trim(VarToStr(DBLCBoxCUFA.KeyValue) + '%') + ''') ' + #13#10;

                (*±¸ºÐº° *)
                if rg1.ItemIndex = 1 then begin
                   (*°ü¸®¹øÈ£º°*)
                   if not TryStrToint(Trim(edSeqNo.text), liSeqNo) then
                      liSeqNo := 0;

                   if liSeqNo > 0 then begin
                      SQL.Text := SQL.Text
                                + '  and A.MGTNO = ''' + edMgtNo.text + ''' '
                                + '  and A.SEQNO = CONVERT(INTEGER, ''' + intTostr(liSeqNo) + ''')  ';
                   end
                   else begin
                        SQL.Text := SQL.Text
                                  + '  and A.MGTNO = ''' + edMgtNo.text + ''' ';
                   end;
                end

                (*°èÁ¤°ú¸ñº°*)
                else if rg1.ItemIndex = 0 then begin
                     SQL.Text := SQL.Text
                               + ' and B.ACCT_CD between isnull(rtrim(''' + cbo_acct_f.Text + '''),B.ACCT_CD)  '
                               + '                   and isnull(rtrim(''' + cbo_acct_t.Text + '''),B.ACCT_CD)  ';
                end;

                SQL.Text := SQL.Text + 'ORDER BY 1';

                SQLWriter(CDSet1);

                Open;

                if RecordCount = 0 then begin
                   Screen.Cursor := crDefault;

                   lbl_msg.Caption := EmptyStr;
                   lbl_msg.Update;

                   MessageDlgTimer('°è»êÇÒ ÀÚ·á°¡ ¾ø½À´Ï´Ù.');

                   Exit;
                end;
           end;

           Screen.Cursor := crHourGlass;
           lQuery := TADOQuery.Create(Application);
           lQuery.Connection := GC7DMS.ADOConnection1;
           llRc := begin_work(lQuery);

           with CDSet1 do begin
                ldCalDprc := 0;
                Gauge1.Minvalue := 1;
                Gauge1.Maxvalue := Recordcount;

                lbl_msg.Caption := ed_year.Text + '³â ' + fWorkMonth + '¿ù' + ' °¨°¡»ó°¢°è»êÁß.....';
                lbl_msg.Update;

                First;
                for liInx := 0 to Recordcount - 1 do begin
                    Gauge1.Progress := liInx;
                    lbl_msg.Caption := IntToStr(Recordcount) + 'Áß ' + IntToStr(liInx + 1) + '°ÇÂ°';
                    lbl_msg.Update;

                    lsMgtNo := FieldbyName('MGTNO').AsString; //°ü¸®¹øÈ£
                    lsSeqNo := FieldbyName('SEQNO').AsString; //ÀÏ·Ã¹øÈ£
                    lsFisYr := Trim(ed_year.Text);     //È¸°è³âµµ

                    lsFisMon := Trim(fWorkMonth);
                    lsFisMon := FormatFloat('00', StrToInt(lsFisMon));
                    lsDprcMon := Trim('DPRC' + lsFisMon); //°¨°¡»ó°¢ °è»ê¿ù ÇÊµå¸í

                    lsFisMon := FormatFloat('00', StrToInt(lsFisMon) + 1);

                    ldAcqPrc := FieldByName('ACQ_PRC').AsFloat; //Ãëµæ°¡¾×
                    liEnduYr := FieldByName('ENDUYR').AsInteger; //³»¿ë³â¼ö
                    ldPreDprcSum := FieldByName('PRE_DPRC_SUM').Asfloat; //±âÃÊ»ó°¢¾×
                    lsAcct_cd := FieldByName('ACCT_CD').AsString; //°èÁ¤
                    lsAcqDte := FieldByName('ACQ_DTE').AsString; //ÃëµæÀÏÀÚ
                    lsEndYr := FieldByName('END_YR').AsString; //¸¸·á³âµµ
                    lsLastMM := FieldByName('LAST_MM').AsString; //¸¶Áö¸· °¨°¡»ó°¢°è»ê¿ù  2004-08-17
                    liRemainMM := FieldByName('REMAIN_MM').AsInteger; //ÀÜ¿©°³¿ù¼ö             2004-08-17
                    
                    lsCapitalYN := FieldByName('CAPITALYN').AsString; //ÀÚº»ÀûÁöÃâ°Ç ±¸ºÐ°ª 0:ÀÏ¹Ý¸í¼¼°Ç 1:ÀÚº»ÀûÁöÃâ°Ç
                    
                    //°¨°¡»ó°¢¾× (1-12¿ùºÐ)
                    for liPnx := 1 to 12 do begin
                        lsPeriod := 'DPRC' + FormatFloat('00', liPnx);
                        arrDPRC[liPnx] := FieldByName(lsPeriod).AsFloat;
                    end;

                    ldPreMonthSum := 0;
                    for liPnx := 1 to StrToInt(lsFisMon) - 2 do begin
                        ldPreMonthSum := ldPreMonthSum + arrDPRC[liPnx]; // 1¿ù - Àü¿ù±îÁöÀÇ »ó°¢ºñ ÇÕ°è
                    end;

                    ldCurrYrSum := 0;
                    for liPnx := 1 to 11 do begin
                        ldCurrYrSum := ldCurrYrSum + arrDPRC[liPnx]; // 1¿ù - 11¿ù±îÁöÀÇ »ó°¢ºñ ÇÕ°è
                    end;

                    if (Trim(FieldByName('DEAL_DTE').AsString) <> '') and (Trim(FieldByName('DEAL_DTE').AsString) < (lsFisYr + lsFisMon)) then begin
                       ldCalDprc := 0                  //Ã³ºÐµÈ°ÍÀº 0¿ø
                    end
                    else begin
                         //¹«ÇüÀÚ»êÀÏ°æ¿ì 2005-02 °­´ëÀÎ
                         if Copy(Trim(lsAcct_cd), 1, 3) = '125' then begin
                            ldCalDprc := Ucalculate5(ldAcqPrc, ldPreMonthSum, ldPreDprcSum, ldCurrYrSum, liEnduYr, lsAcct_cd, lsAcqDte, lsMgtNo, lsSeqNo, lsLastMM);
                         end
                         else begin
                              if ldAcqPrc <= 1000 then begin
                                 ldCalDprc := 0            //Ãëµæ°¡¾×ÀÌ 1000ÀÌÇÏ  0¿ø
                              end

                              //ÀÜÁ¸°³¿ù¼ö(REMAIN_MM)¿¡ ¹«°üÇÏ°Ô °è»êÃ³¸®ÇÏµµ·Ï.
                              else begin
                                   if lsCapitalYN = '0' then begin
                                      //2004-09-01Ä¡°úº´¿ø ºÐ¸³ÈÄ ½Å±Ô±¸¸ÅÀÚ»ê - ³»¿ë³â¼ö¿¡ ÀÇÇÑ Á¤¾×¹ý
                                      ldCalDprc := Ucalculate2(ldAcqPrc, ldPreMonthSum, ldPreDprcSum, ldCurrYrSum, liEnduYr, lsAcct_cd, lsAcqDte, lsMgtNo, lsSeqNo, lsLastMM);
                                   end
                                   else begin
                                        //2005-11-29 ÀÚº»Àû ÁöÃâ·Î µî·ÏµÈ °Ç¿¡ ´ëÇÑ °¨°¡»ó°¢±Ý¾× °è»ê
                                        ldCalDprc := Ucalculate6(ldAcqPrc, ldPreMonthSum, ldPreDprcSum, ldCurrYrSum, liRemainMM, lsAcct_cd, lsAcqDte, lsMgtNo, lsSeqNo, lsLastMM);
                                   end
                              end
                         end
                    end;
                    
                    lsUpdtDte := FormatDateTime('yyyymmdd', Date);
                    lsUpdtps := gUserId;

                    if fc_SavePro(lQuery, lsMgtNo, lsSeqNo, lsFisYr, lsDprcMon, FloatToStr(Trunc(ldCalDprc)), 'U', lsUpdtDte, gUserId, lsCalYYMM) = False then begin
                       llRc := rollback_work(lQuery);
                       MessageDlg('¿¡·¯°¡ ¹ß»ýÇß½À´Ï´Ù.!!', mtError, [mbOK], 0);
                       lbl_msg.Caption := '°è»êÁß ¿¡·¯¹ß»ý.';
                       lbl_msg.Update;
                       lQuery.Destroy;
                       Cdset1.EnableControls;
                       Screen.Cursor := crDefault;
                       Gauge1.Progress := 0;
                       Exit;
                    end;

                    lbl_msg.Caption := ed_year.Text + '³â ' + lsFisMon + '¿ù' + ' °¨°¡»ó°¢ºÐÀ» ÀúÀåÇÏ°í ÀÖ½À´Ï´Ù.';
                    lbl_msg.Update;

                    Application.ProcessMessages;

                    Next;
                end;                                  //for
           end;                                     // with cdset1 do

           Cdset1.EnableControls;
           llRc := commit_work(lQuery);
           Cdset1.Close;
           lQuery.Destroy;
           Screen.Cursor := crDefault;
           Gauge1.Progress := 0;
           lbl_msg.Caption := '°è»ê¿Ï·á.';
           lbl_msg.Update;

           sleep(500);
           lbl_msg.Caption := 'ÀúÀåÀÌ ¼º°øÀûÀ¸·Î ÀÌ·ïÁ³½À´Ï´Ù.!!';
           sleep(500);
        finally
               lbl_msg.Caption := EmptyStr;

               Screen.Cursor := crDefault;
        end;
     except on e : exception do begin
               ShowMessage(e.Message);
            end;
     end;
end;

procedure TGC7309S.rg1Click(Sender : TObject);
begin
     case rg1.ItemIndex of
          0: begin
                  Panel3.Visible := True;
                  Panel4.Visible := False;
             end;
          1: begin
                  Panel3.Visible := False;
                  Panel4.Visible := True;
             end;
     end;
end;

procedure TGC7309S.cbo_acct_fChange(Sender : TObject);
begin
     if Cbo_Acct_T.Text = '' then
        Cbo_Acct_T.Text := Cbo_Acct_F.Text;
end;

procedure TGC7309S.FormShow(Sender : TObject);
begin
     ed_year.Text := syy;
     fWorkMonth := smm;
     GC7DMS.pc_CDSET_DEPT_pro;
     DBLCBoxCUFA.ListSource := GC7DMS.DS_DEPT;
     DBLCBoxCUFA.KeyValue := gUserDept;
     DBLCBoxCUFAClick(Sender);
end;

procedure TGC7309S.DBLCBoxCUFAKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
     if (Key = Vk_Back) or (Key = Vk_Delete) then
        TDBLookupComboBox(Sender).KeyValue := '';
end;

procedure TGC7309S.cbx_asset_kbnKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
     if Key = VK_DELETE then
        cbx_Asset_Kbn.ItemIndex := -1;
end;

end.
