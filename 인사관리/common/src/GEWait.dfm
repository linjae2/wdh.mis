object GEWaitFrm: TGEWaitFrm
  Left = 722
  Top = 318
  BorderStyle = bsDialog
  Caption = #52376#47532' '#51473'...'
  ClientHeight = 78
  ClientWidth = 451
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  Position = poScreenCenter
  OnClose = FormClose
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Bevel1: TBevel
    Left = 0
    Top = 0
    Width = 451
    Height = 78
    Align = alClient
    Shape = bsFrame
  end
  object Label1: TLabel
    Left = 102
    Top = 18
    Width = 300
    Height = 16
    Caption = #51648#44552' '#54644#45817' '#51089#50629#51012' '#52376#47532#54616#44256' '#51080#49845#45768#45796'.'
    Color = clLime
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clPurple
    Font.Height = -16
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentColor = False
    ParentFont = False
    Transparent = True
  end
  object Label2: TLabel
    Left = 102
    Top = 45
    Width = 215
    Height = 16
    Caption = #51104#49884#47564' '#44592#45796#47140' '#51452#49901#49884#50724'...'
    Color = clLime
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clPurple
    Font.Height = -16
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentColor = False
    ParentFont = False
    Transparent = True
  end
  object Animate1: TAnimate
    Left = 31
    Top = 15
    Width = 48
    Height = 50
    CommonAVI = aviFindFile
    StopFrame = 23
  end
  object GW_1: TMemo
    Left = 346
    Top = 4
    Width = 95
    Height = 77
    ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
    Lines.Strings = (
      
        '<table style='#39'font-family:'#46027#50880';border-width:0px; border-color:#fff' +
        'fff; '#39' width="540px" cellpadding='#39'0'#39'>'
      '        <tr style='#39'height:20px;'#39'  >'
      
        '            <td style='#39'vertical-align:middle;'#39' width="520px">&nb' +
        'sp;</td>'
      '        </tr>'
      '        <tr >'
      
        '            <td style='#39'vertical-align:middle; '#39' width="520px">  ' +
        '              '
      
        '                <table style='#39' font-family:'#46027#50880';table-layout:fixed' +
        '; font-size:12pt; border-collapse:collapse;'#39' width="540" cellspa' +
        'cing='#39'0'#39' cellpadding='#39'0'#39'>'
      '                        <tr style='#39'height:60px;'#39'>'
      
        '                            <td width="60px" height="30px" style' +
        '='#39'vertical-align:middle; text-align:center; border-top:1px solid' +
        ' #000000;border-bottom:1px solid #000000;border-left:1px solid #' +
        '000000;border-right:1px solid #000000; '#39'><p style='#39'FONT-FAMILY:"' +
        #46027#50880'"; text-align:center;width:60px;font-size:10pt;'#39'>'#51064#51201'<br />'#49324#54637'</p' +
        '></td>'
      
        '                            <td width="520px" height="30px" styl' +
        'e='#39' vertical-align:middle;  border-top:1px solid #000000 ;border' +
        '-bottom:1px solid #000000;border-left:1px solid #000000;border-r' +
        'ight:1px solid #000000; '#39'>'
      
        '                                <table width="520" height="60" s' +
        'tyle='#39'font-family:'#46027#50880'; table-layout:fixed; font-size:12pt;border-' +
        'width:0px;  border-collapse:collapse; '#39' cellspacing='#39'0'#39' cellpadd' +
        'ing='#39'0'#39' >                                   '
      '                                    <tbody>'
      
        '                                        <tr style='#39'height:30px;'#39 +
        '>'
      
        '                                            <td width="40px" sty' +
        'le='#39'vertical-align:middle;'#39' ><p style="FONT-FAMILY: '#39#46027#50880#39'; TEXT-A' +
        'LIGN: center;font-size:10pt;">'#49548#49549' :</p></td>'
      
        '                                            <td width="120px" id' +
        '='#39'pposition'#39' style='#39'vertical-align:middle;'#39'><p style="FONT-FAMIL' +
        'Y: '#39#46027#50880#39'; TEXT-ALIGN: center;font-size:10pt;">@DEPT_NM</p></td>'
      
        '                                            <td width="70px" sty' +
        'le='#39'vertical-align:middle;'#39'><p style="FONT-FAMILY: '#39#46027#50880#39'; TEXT-AL' +
        'IGN: center;font-size:10pt;">'#51649#51333' :</p></td>'
      
        '                                            <td width="110px" id' +
        '='#39'poccupation'#39' style='#39'vertical-align:middle;'#39'><p style="FONT-FAM' +
        'ILY: '#39#46027#50880#39'; TEXT-ALIGN: center;font-size:10pt;">@JOBTYPE_NM</p></' +
        'td>'
      
        '                                            <td width="70px" sty' +
        'le='#39'vertical-align:middle;'#39'><p style="FONT-FAMILY: '#39#46027#50880#39'; TEXT-AL' +
        'IGN: center;font-size:10pt;">'#51649#44553' :</p> </td>'
      
        '                                            <td width="110px" id' +
        '='#39'pclass'#39' style='#39'Vertical-align:middle;'#39'><p style="FONT-FAMILY: ' +
        #39#46027#50880#39'; TEXT-ALIGN: center;font-size:10pt;">@POSRK__NM</p></td>'
      '                                        </tr>'
      
        '                                        <tr style='#39'height:30px;'#39 +
        '>'
      
        '                                            <td width="40px" sty' +
        'le='#39'vertical-align:middle;'#39'><p style="FONT-FAMILY: '#39#46027#50880#39'; TEXT-AL' +
        'IGN: center;font-size:10pt;">'#49457#47749' :</p></td>'
      
        '                                            <td width="120px" id' +
        '='#39'pname'#39' style='#39'vertical-align:middle;'#39'><p style="FONT-FAMILY: '#39 +
        #46027#50880#39'; TEXT-ALIGN: center;font-size:10pt;">@NM</p></td>'
      
        '                                            <td width="70px" sty' +
        'le='#39'vertical-align:middle;'#39'><p style="FONT-FAMILY: '#39#46027#50880#39'; TEXT-AL' +
        'IGN: center;font-size:10pt;">'#44060#51064#48264#54840' :</p> </td>'
      
        '                                            <td width="110px" id' +
        '='#39'pnum'#39' style='#39'vertical-align:middle;'#39'><p style="FONT-FAMILY: '#39#46027 +
        #50880#39'; TEXT-ALIGN: center;font-size:10pt;">@ID</p></td>'
      
        '                                            <td width="70px" sty' +
        'le='#39'vertical-align:middle;'#39'><p style="FONT-FAMILY: '#39#46027#50880#39'; TEXT-AL' +
        'IGN: center;font-size:10pt;">'#50672#46973#52376' :</p> </td>'
      
        '                                            <td width="110px" id' +
        '='#39'pphone'#39' style='#39'vertical-align:middle;'#39'><p style="FONT-FAMILY: ' +
        #39#46027#50880#39'; TEXT-ALIGN: center;font-size:10pt;">@INTEL</p></td>'
      '                                        </tr>'
      '                                    </tbody>'
      '                                </table>'
      '                            </td>'
      '                        </tr>'
      '                        <tr style='#39'height:60px;'#39'>'
      
        '                            <td width="60px" height="30px" style' +
        '='#39'vertical-align:middle;text-align:center; border-top:1px solid ' +
        '#000000;border-bottom:1px solid #000000;border-left:1px solid #0' +
        '00000;border-right:1px solid #000000;'#39'><p style='#39'FONT-FAMILY:"'#46027#50880 +
        '"; text-align:center;font-size:10pt;'#39'>'#44592#44036'</p></td>'
      
        '                            <td width="480px"height="30px" style' +
        '='#39'font-size:0pt; vertical-align:middle; border-top:1px solid #00' +
        '0000;border-bottom:1px solid #000000;border-left:1px solid #0000' +
        '00;border-right:1px solid #000000;'#39'>'
      
        '                                <table width="480" height="60" s' +
        'tyle='#39'font-family:'#46027#50880';font-size:12pt; border-width:0px; border-co' +
        'lor:#ffffff;  height:60px;'#39' cellspacing='#39'0'#39' cellpadding='#39'0'#39'>    ' +
        '                               '
      '                                    <tbody>'
      '                                        <tr style='#39'height:30px'#39'>'
      
        '                                            <td width="70px" id=' +
        #39'syear'#39' style='#39'vertical-align:middle; text-align:right;'#39'><p styl' +
        'e="FONT-FAMILY: '#39#46027#50880#39'; TEXT-ALIGN: right;font-size:10pt;">@SYY</p' +
        '></td>'
      
        '                                            <td width="40px" sty' +
        'le='#39'vertical-align:middle; text-align:right;'#39'><p style="FONT-FAM' +
        'ILY: '#39#46027#50880#39'; TEXT-ALIGN: center;font-size:10pt;">'#45380'</p></td>'
      
        '                                            <td width="50px" id=' +
        #39'smonth'#39' style='#39'vertical-align:middle; text-align:right;'#39'><p sty' +
        'le="FONT-FAMILY: '#39#46027#50880#39'; TEXT-ALIGN: right;font-size:10pt;">@SMM</' +
        'p></td>'
      
        '                                            <td width="40px" sty' +
        'le='#39'vertical-align:middle;text-align:center;'#39'><p style="FONT-FAM' +
        'ILY: '#39#46027#50880#39'; TEXT-ALIGN: center;font-size:10pt;">'#50900'</p></td>'
      
        '                                            <td width="50px" id=' +
        #39'sdate'#39' style='#39'vertical-align:middle; text-align:right;'#39'><p styl' +
        'e="FONT-FAMILY: '#39#46027#50880#39'; TEXT-ALIGN: right;font-size:10pt;">@SDD</p' +
        '></td>'
      
        '                                            <td width="90px" sty' +
        'le='#39'vertical-align:middle; text-align:left;'#39'><p style="FONT-FAMI' +
        'LY: '#39#46027#50880#39'; TEXT-ALIGN: center;font-size:10pt;">'#51068' '#48512#53552'</p></td>'
      
        '                                            <td width="40px" sty' +
        'le='#39'vertical-align:middle;'#39' rowspan='#39'2'#39'>( </td>'
      
        '                                            <td width="40px" id=' +
        #39'pterm'#39' style='#39'vertical-align:middle;text-align:center;'#39' rowspan' +
        '='#39'2'#39'><p style="FONT-FAMILY: '#39#46027#50880#39'; TEXT-ALIGN: center;font-size:1' +
        '0pt;">@DTE_CNT</p></td>'
      
        '                                            <td width="60px" sty' +
        'le='#39'vertical-align:middle;'#39' rowspan='#39'2'#39'><p style="FONT-FAMILY: '#39 +
        #46027#50880#39'; TEXT-ALIGN: center;font-size:10pt;"><p style="FONT-FAMILY: ' +
        #39#46027#50880#39'; TEXT-ALIGN: center;font-size:10pt;">) '#51068#44036'</p></td>'
      '                                        </tr>'
      '                                        <tr style='#39'height:30px'#39'>'
      
        '                                            <td width="70px" id=' +
        #39'eyear'#39' style='#39'vertical-align:middle; text-align:right;'#39'><p styl' +
        'e="FONT-FAMILY: '#39#46027#50880#39'; TEXT-ALIGN: right;font-size:10pt;">@EYY</p' +
        '></td>'
      
        '                                            <td width="40px" sty' +
        'le='#39'vertical-align:middle;text-align:right;'#39'><p style="FONT-FAMI' +
        'LY: '#39#46027#50880#39'; TEXT-ALIGN: center;font-size:10pt;">'#45380'</p></td>'
      
        '                                            <td width="50px" id=' +
        #39'emonth'#39' style='#39'vertical-align:middle;text-align:right;'#39'><p styl' +
        'e="FONT-FAMILY: '#39#46027#50880#39'; TEXT-ALIGN: right;font-size:10pt;">@EMM</p' +
        '></td>'
      
        '                                            <td width="40px" sty' +
        'le='#39'vertical-align:middle; text-align:center;'#39'><p style="FONT-FA' +
        'MILY: '#39#46027#50880#39'; TEXT-ALIGN: center;font-size:10pt;">'#50900'</p></td>'
      
        '                                            <td width="50px" id=' +
        #39'edate'#39' style='#39'vertical-align:middle; text-align:right;'#39'><p styl' +
        'e="FONT-FAMILY: '#39#46027#50880#39'; TEXT-ALIGN: right;font-size:10pt;">@EDD</p' +
        '></td>'
      
        '                                            <td width="90px" sty' +
        'le='#39'vertical-align:middle; text-align:left;'#39'><p style="FONT-FAMI' +
        'LY: '#39#46027#50880#39'; TEXT-ALIGN: center;font-size:10pt;">'#51068' '#44620#51648'</p></td>'
      '                                        </tr>'
      '                                    </tbody>'
      '                                </table>'
      '                            </td>'
      '                        </tr>'
      '                        <tr style='#39'height:45px;'#39'>'
      
        '                            <td width="60px" height:"45px"  styl' +
        'e='#39'vertical-align:middle; text-align:center; border-top:1px soli' +
        'd #000000;border-bottom:1px solid #000000;border-left:1px solid ' +
        '#000000;border-right:1px solid #000000;'#39'><p style='#39'FONT-FAMILY:"' +
        #46027#50880'"; text-align:center;font-size:10pt;'#39'>'#49324#50976'</p></td>'
      
        '                            <td width="480px" height:"45px" styl' +
        'e='#39'vertical-align:middle;text-align:left; border-top:1px solid #' +
        '000000;border-bottom:1px solid #000000;border-left:1px solid #00' +
        '0000;border-right:1px solid #000000;'#39'><p style="FONT-FAMILY: '#39#46027#50880 +
        #39'; TEXT-ALIGN: left;font-size:10pt;"></p>'
      
        '                                <table width="480" height="45" s' +
        'tyle='#39'font-family:'#46027#50880';font-size:12pt; border-width:0px; border-co' +
        'lor:#ffffff; height:50px;'#39' cellspacing='#39'0'#39' cellpadding='#39'0'#39'>     ' +
        '                              '
      '                                    <tbody>'
      '                                        <tr style='#39'height:45px'#39'>'
      
        '                                            <td width="450px" id' +
        '='#39'because'#39' style='#39'vertical-align:middle; text-align:left;'#39'><p st' +
        'yle="FONT-FAMILY: '#39#46027#50880#39'; TEXT-ALIGN: left;font-size:10pt;">&nbsp;' +
        '&nbsp;@RSN_NM</p></td>'
      '                                        </tr>'
      '                                    </tbody>'
      '                                </table>'
      '                            </td>'
      '                        </tr>'
      '                        <tr style='#39'height:45px;'#39'>'
      
        '                            <td width="60px" height:"45px"  styl' +
        'e='#39'vertical-align:middle;text-align:center; border-top:1px solid' +
        ' #000000;border-bottom:1px solid #000000;border-left:1px solid #' +
        '000000;border-right:1px solid #000000;'#39'><p style='#39'FONT-FAMILY:"'#46027 +
        #50880'"; text-align:center;font-size:10pt;'#39'>'#51201#50836'</p></td>'
      
        '                            <td width="480px" height:"45px" styl' +
        'e='#39'vertical-align:middle;text-align:left;border-top:1px solid #0' +
        '00000;border-bottom:1px solid #000000;border-left:1px solid #000' +
        '000;border-right:1px solid #000000;'#39'><p style="FONT-FAMILY: '#39#46027#50880#39 +
        '; TEXT-ALIGN: left;font-size:10pt;"></p>'
      
        '                                <table width="480" height="45" s' +
        'tyle='#39'font-family:'#46027#50880';font-size:12pt; border-width:0px; border-co' +
        'lor:#ffffff; height:50px; '#39' cellspacing='#39'0'#39' cellpadding='#39'0'#39'>    ' +
        '                               '
      '                                    <tbody>'
      '                                        <tr style='#39'height:45px'#39'>'
      
        '                                            <td width="450px" id' +
        '='#39'summary'#39' style='#39'vertical-align:middle; text-align:left;'#39'><p st' +
        'yle="FONT-FAMILY: '#39#46027#50880#39'; TEXT-ALIGN: left;font-size:10pt;">&nbsp;' +
        '&nbsp;@REM</p></td>'
      '                                        </tr>'
      '                                    </tbody>'
      '                                </table>'
      '                            </td>                            '
      '                        </tr>'
      '                </table>'
      '            </td>'
      '        </tr>'
      '        <tr>'
      
        '            <td width="540px" style='#39'vertical-align:middle;'#39' col' +
        'span='#39'2'#39'>'
      
        '                <table width="540px" style='#39'font-family: '#46027#50880'; fon' +
        't-size: 12pt; border-color:#ffffff; border-width:0px;'#39' cellspaci' +
        'ng='#39'0'#39' cellpadding='#39'0'#39'>'
      '                    <tr style='#39'height:10px;'#39'></tr>'
      '                    <tr style='#39'height:5px;'#39'>'
      
        '                    '#9'  <td width="150px" style='#39'vertical-align:m' +
        'iddle;'#39'>&nbsp;</td> '
      
        '                        <td width="250px" style='#39'vertical-align:' +
        'middle; text-align:right;'#39'><p style="FONT-FAMILY: '#39#46027#50880#39'; TEXT-ALI' +
        'GN: center;font-size:10pt;"> '#50948#50752' '#44057#51060' '#44540#53468#47484' '#48372#44256'('#49888#52397')'#54633#45768#45796'. </p></td>'
      
        '                        <td width="140px" style='#39'vertical-align:' +
        'middle;'#39'>&nbsp;</td>'
      '                    </tr>'
      '                </table>'
      '            </td>'
      '        </tr>'
      '        <tr>'
      
        '            <td width="540px" style='#39'vertical-align:middle;'#39' col' +
        'span='#39'2'#39'>'
      
        '                <table width="540px" style='#39'font-family: '#46027#50880'; fon' +
        't-size: 12pt; border-width:0px; border-color:#ffffff; '#39' cellspac' +
        'ing='#39'0'#39' cellpadding='#39'0'#39'>     '
      
        '                '#9'  <tr style='#39'height:5px;'#39'><td width="540px" sty' +
        'le='#39'vertical-align:middle;'#39' colspan='#39'8'#39'>&nbsp;</td></tr>        ' +
        '              '#9
      '                    <tr style='#39'height:10px;'#39'>'
      
        '                        <td width="150px" style='#39'vertical-align:' +
        'middle;'#39'>&nbsp;</td>'
      
        '                        <td width="50px" id='#39'dyear'#39' style='#39'verti' +
        'cal-align:middle; text-align:right;'#39'><p style="FONT-FAMILY: '#39#46027#50880#39 +
        '; TEXT-ALIGN: right;font-size:10pt;">@YEAR</p></td>'
      
        '                        <td width="20px" style='#39'vertical-align:m' +
        'iddle; text-align:left;'#39'><p style="FONT-FAMILY: '#39#46027#50880#39'; TEXT-ALIGN' +
        ': left;font-size:10pt;">&nbsp;'#45380'</p></td>'
      
        '                        <td width="50px" id='#39'dmonth'#39' style='#39'vert' +
        'ical-align:middle; text-align:right;'#39'><p style="FONT-FAMILY: '#39#46027#50880 +
        #39'; TEXT-ALIGN: right;font-size:10pt;">@MM</p></td>'
      
        '                        <td width="20px" style='#39'vertical-align:m' +
        'iddle; text-align:left;'#39'><p style="FONT-FAMILY: '#39#46027#50880#39'; TEXT-ALIGN' +
        ': left;font-size:10pt;">&nbsp;'#50900'</p></td>'
      
        '                        <td width="50px" id='#39'ddate'#39' style='#39'verti' +
        'cal-align:middle; text-align:right;'#39'><p style="FONT-FAMILY: '#39#46027#50880#39 +
        '; TEXT-ALIGN: right;font-size:10pt;">@DD</p></td>'
      
        '                        <td width="20px" style='#39'vertical-align:m' +
        'iddle; text-align:left;'#39'><p style="FONT-FAMILY: '#39#46027#50880#39'; TEXT-ALIGN' +
        ': left;font-size:10pt;">&nbsp;'#51068'</p></td>'
      
        '                        <td width="180px" style='#39'vertical-align:' +
        'middle;'#39'>&nbsp;</td>'
      '                    </tr>'
      '                </table>'
      '            </td>'
      '        </tr>'
      '        <tr>'
      
        '            <td width="540px" style='#39'vertical-align:middle;'#39' col' +
        'span='#39'2'#39'>'
      
        '                <table width="540px" style='#39'font-family: '#46027#50880'; fon' +
        't-size: 12pt;border-width:0px; '#39' cellspacing='#39'0'#39' cellpadding='#39'0'#39 +
        '>                '#9
      '                    <tbody>                 '#9
      '                    '#9'  <tr style='#39'height:5px;'#39'></tr>'
      '                        <tr style='#39'height:10px;'#39'>'
      
        '                        '#9'  <td width="200px" style='#39'vertical-ali' +
        'gn:middle;'#39'>&nbsp;</td> '
      
        '                            <td width="80px" style='#39'height:10px;' +
        ' vertical-align:middle;  text-align:right;'#39'><p style="FONT-FAMIL' +
        'Y: '#39#46027#50880#39'; TEXT-ALIGN: center;font-size:10pt;">'#49888' '#52397' '#51064' :&nbsp;&nbsp;' +
        '&nbsp;</p></td>'
      
        '                            <td width="90px" id='#39'applicant'#39' styl' +
        'e='#39'height:20px; vertical-align:middle;text-align:left;'#39'><p style' +
        '="FONT-FAMILY: '#39#46027#50880#39'; TEXT-ALIGN: left;font-size:10pt;">@NM</p></' +
        'td>'
      
        '                            <td width="170px" style='#39'height:10px' +
        '; vertical-align:middle; text-align:left;'#39'>&nbsp;</td>'
      '                        </tr>'
      '                    </tbody>'
      '                </table>'
      '            </td>'
      '        </tr>'
      '</table>')
    ScrollBars = ssBoth
    TabOrder = 1
    Visible = False
  end
  object GW_1_1: TMemo
    Left = 250
    Top = 1
    Width = 95
    Height = 77
    ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
    Lines.Strings = (
      
        '<table border="1" cellpadding="1" cellspacing="1" style="width: ' +
        '580px; border-collapse: collapse; margin: 0px auto;font-family: ' +
        #39#49436#50872#54620#44053#52404' L'#39',serif; font-size: 11pt;">'
      #9'<tbody>'
      '        <tr style="height:40px;">'
      
        #9#9#9'<td colspan="1" rowspan="2" style="font-size: 11pt;text-align' +
        ': center; width: 20%; padding-left: 7px;">'#51064#51201#49324#54637'</td>'
      
        #9#9#9'<td style="font-size: 11pt;border:0px;width: 30%;line-height:' +
        '2; padding-left: 7px; ">'
      #9#9#9'  '#49548#49549' : <span>@DEPT_NM</span>'
      #9#9#9'</td>'
      
        #9#9#9'<td style="font-size: 11pt;border:0px;width: 25%; text-align:' +
        'left;">'
      #9#9#9#9#51649#51333' : <span>@JOBTYPE_NM</span>'
      #9#9#9'</td>'
      
        #9#9#9'<td style="font-size: 11pt;border:0px;width: 25%;text-align: ' +
        'left;">'
      #9#9#9'  '#51649#44553' : <span>@POSRK__NM</span>'
      #9#9#9'</td>'
      #9#9'</tr>'
      #9#9'<tr style="height:20px;">'
      
        #9#9#9'<td style="font-size: 11pt;border:0px;width: 30%;font-size: 1' +
        '5px;line-height:2; padding-left: 7px;">'
      #9#9#9'  '#49457#47749' : <span>@NM</span>'
      #9#9'</td>'
      
        #9#9#9'<td colspan="2" style="font-size: 11pt;border:0px;;width: 50%' +
        '; text-align:left;">'
      #9#9#9'  '#44060#51064#48264#54840' : <span>@ID '
      #9#9'</td>'
      #9#9'</tr>'
      #9#9'<tr style="height:40px;">'
      
        #9#9#9'<td style="text-align: center;line-height:2;" rowspan="2">'#44592' '#44036 +
        '</td>'
      
        #9#9#9'<td colspan="3" rowspan="1" style="text-align: left;line-heig' +
        'ht:2; padding-left: 7px;">@SYY'#45380' @SMM'#50900' @SDD'#51068'</td>'
      #9#9'</tr>'
      '        <tr style="height:40px;">'
      
        '            <td colspan="3" rowspan="1" style="text-align: left;' +
        'line-height:2; padding-left: 7px;">@EYY'#45380' @EMM'#50900' @EDD'#51068' <span> (@DT' +
        'E_CNT'#51068#44036')</span></td>'
      '        </tr>'
      #9#9'<tr style="height:40px;">'
      #9#9#9'<td style="text-align: center;line-height:2;">'#55092#44032#44396#48516'</td>'
      
        #9#9#9'<td colspan="3" rowspan="1" style="text-align: left;line-heig' +
        'ht:2; padding-left: 7px;">@CLS_NM</td>'
      #9#9'</tr>'
      #9#9'<tr style="height:40px;">'
      #9#9#9'<td style="text-align: center;line-height:2;">'#55092#44032#49324#50976'</td>'
      
        #9#9#9'<td colspan="3" rowspan="1" style="text-align: left;line-heig' +
        'ht:2; padding-left: 7px;">@RSN_NM</td>'
      #9#9'</tr>'
      #9#9'<tr style="height:40px;">'
      #9#9#9'<td style="text-align: center;line-height:2;">'#51201' '#50836'</td>'
      
        #9#9#9'<td colspan="3" rowspan="1" style="text-align: left;line-heig' +
        'ht:2; padding-left: 7px;">@REM</td>'
      #9#9'</tr>'
      #9#9'<!--'#50500#47000#53076#46300#45716' '#51649#51217#51077#47141' '#54637#47785#51004#47196' id,class,free '#49549#49457#51012' '#48320#44221#54616#51648' '#47560#49901#49884#50724'-->'
      #9#9'<tr style="height:30px;">'
      
        #9#9#9'<td style="text-align: center;line-height:2;width: 70px;">'#54644#50808#52636 +
        #44397#50668#48512'</td>'
      
        #9#9#9'<td colspan="3" rowspan="1" id="gwuipopup_ForeignYN" class="F' +
        'IELD" free="" style="text-align: left;line-height:2; padding-lef' +
        't: 7px;">&nbsp;</td>'
      #9#9'</tr>'
      #9#9'<tr style="height:30px;">'
      
        #9#9#9'<td style="text-align: center;line-height:2;width: 70px;">'#54644#50808#52636 +
        #51077#44397#44592#44036'</td>'
      
        #9#9#9'<td colspan="3" rowspan="1" id="gwuipopup_ForeignDate" class=' +
        '"FIELD" free="" style="text-align: left;line-height:2; padding-l' +
        'eft: 7px;">&nbsp;</td>'
      #9#9'</tr>'
      #9#9'<tr style="height:30px;">'
      
        #9#9#9'<td style="text-align: center;line-height:2;width: 70px;">'#50672#46973#52376 +
        '</td>'
      
        #9#9#9'<td colspan="3" rowspan="1" id="gwuipopup_Yeonrac" class="FIE' +
        'LD" free="" style="text-align: left;line-height:2; padding-left:' +
        ' 7px;">&nbsp;</td>'
      #9#9'</tr>'
      #9#9'<tr style="height:30px;">'
      
        #9#9#9'<td style="text-align: center;line-height:2;width: 70px;">'#51064#49688#51064 +
        #44228#51088'</td>'
      
        #9#9#9'<td colspan="3" rowspan="1" id="gwuipopup_InsuPerson" class="' +
        'FIELD" free="" style="text-align: left;line-height:2; padding-le' +
        'ft: 7px;">&nbsp;</td>'
      #9#9'</tr>'
      #9#9'<tr style="height:30px;">'
      
        #9#9#9'<td style="text-align: center;line-height:2;width: 70px;">'#51064#49688#51064 +
        #44228' '#45236#50857'</td>'
      
        #9#9#9'<td colspan="3" rowspan="1" id="gwuipopup_InsuContent" class=' +
        '"FIELD" free="" style="text-align: left;line-height:2; padding-l' +
        'eft: 7px;">&nbsp;</td>'
      #9#9'</tr>'
      #9#9'<tr style="height:30px;">'
      
        #9#9#9'<td style="text-align: center;line-height:2;width: 70px;">'#52392#48512#49436 +
        #47448'</td>'
      
        #9#9#9'<td colspan="3" rowspan="1" id="gwuipopup_Chumbu" class="FIEL' +
        'D" free="" style="text-align: left;line-height:2; padding-left: ' +
        '7px;">&nbsp;</td>'
      #9#9'</tr>'
      #9'</tbody>'
      '</table>')
    ScrollBars = ssBoth
    TabOrder = 2
    Visible = False
  end
  object GW_1_2: TMemo
    Left = 218
    Top = 1
    Width = 95
    Height = 77
    ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
    Lines.Strings = (
      
        '    <table border="1" cellpadding="1" cellspacing="1" style="wid' +
        'th: 580px; border-collapse: collapse; margin: 0px auto; font-fam' +
        'ily:'#39#49436#50872#54620#44053#52404' L'#39',serif;">'
      '        <tbody>'
      '            <tr style="height:40px;">'
      
        '                <td colspan="1" rowspan="2" style="font-size: 11' +
        'pt;text-align: center; width: 20%; padding-left: 7px;">'#51064#51201#49324#54637'</td>'
      
        '                <td style="font-size: 11pt;border:0px;width: 30%' +
        ';line-height:2; padding-left: 7px; ">'
      '                  '#49548#49549' : <span>@DEPT_NM</span>'
      '                </td>'
      
        '                <td style="font-size: 11pt;border:0px;width: 25%' +
        '; text-align:left;">'
      '                    '#51649#51333' : <span>@JOBTYPE_NM</span>'
      '                </td>'
      
        '                <td style="font-size: 11pt;border:0px;width: 25%' +
        ';text-align: left;">'
      '                  '#51649#44553' : <span>@POSRK__NM</span>'
      '                </td>'
      '            </tr>'
      '            <tr style="height:20px;">'
      
        '                <td style="font-size: 11pt;border:0px;width: 30%' +
        ';font-size: 15px;line-height:2; padding-left: 7px;">'
      '                  '#49457#47749' : <span>@NM</span>'
      '            </td>'
      
        '                <td colspan="2" style="font-size: 11pt;border:0p' +
        'x;;width: 50%; text-align:left;">'
      '                  '#44060#51064#48264#54840' : <span>@ID '
      '            </td>'
      '            </tr>'
      '            <tr style="height:45px;">'
      
        '                <td style="font-size: 11pt;text-align: center;li' +
        'ne-height:2;" rowspan="2">'#44592' '#44036'</td>'
      
        '                <td colspan="3" rowspan="1" style="font-size: 11' +
        'pt;text-align: left;line-height:2; padding-left: 7px;">@SYY'#45380' @SM' +
        'M'#50900' @SDD'#51068'</td>'
      '            </tr>'
      '            <tr style="height:45px;">'
      
        '                <td colspan="3" rowspan="1" style="font-size: 11' +
        'pt;text-align: left;line-height:2; padding-left: 7px;">@EYY'#45380' @EM' +
        'M'#50900' @EDD'#51068'  <span> (@DTE_CNT'#51068#44036')</span></td>'
      '            </tr>'
      '            <tr style="height:45px;">'
      
        '                <td style="font-size: 11pt;text-align: center;li' +
        'ne-height:2;">'#44540#53468#44396#48516'</td>'
      
        '                <td colspan="3" rowspan="1" style="font-size: 11' +
        'pt;text-align: left;line-height:2; padding-left: 7px;">@CLS_NM</' +
        'td>'
      '            </tr>'
      '            <tr style="height:45px;">'
      
        '                <td style="font-size: 11pt;text-align: center;li' +
        'ne-height:2;">'#49324' '#50976'</td>'
      
        '                <td colspan="3" rowspan="1" style="font-size: 11' +
        'pt;text-align: left;line-height:2; padding-left: 7px;">@RSN_NM</' +
        'td>'
      '            </tr>'
      '            <tr style="height:45px;">'
      
        '                <td style="font-size: 11pt;text-align: center;li' +
        'ne-height:2;">'#51201' '#50836'</td>'
      
        '                <td colspan="3" rowspan="1" style="font-size: 11' +
        'pt;text-align: left;line-height:2; padding-left: 7px;">@REM</td>'
      '            </tr>'
      '            <!--'#50500#47000#53076#46300#45716' '#51649#51217#51077#47141' '#54637#47785#51004#47196' id,class,free '#49549#49457#51012' '#48320#44221#54616#51648' '#47560#49901#49884#50724'-->'
      '            <tr style="height:45px;">'
      
        '                <td style="font-size: 11pt;text-align: center;li' +
        'ne-height:2;width: 70px;">'#50672#46973#52376'</td>'
      
        '                <td colspan="3" rowspan="1" id="gwuipopup_Yeonra' +
        'c" class="FIELD" free="" style="font-size: 11pt;text-align: left' +
        ';line-height:2; padding-left: 7px;">&nbsp;</td>'
      '            </tr>'
      '            <tr style="height:45px;">'
      
        '                <td style="font-size: 11pt;text-align: center;li' +
        'ne-height:2;width: 70px;">'#51064#49688#51064#44228#51088'</td>'
      
        '                <td colspan="3" rowspan="1" id="gwuipopup_InsuPe' +
        'rson" class="FIELD" free="" style="font-size: 11pt;text-align: l' +
        'eft;line-height:2; padding-left: 7px;">&nbsp;</td>'
      '            </tr>'
      '            <tr style="height:45px;">'
      
        '                <td style="font-size: 11pt;text-align: center;li' +
        'ne-height:2;width: 70px;">'#51064#49688#51064#44228' '#45236#50857'</td>'
      
        '                <td colspan="3" rowspan="1" id="gwuipopup_InsuCo' +
        'ntent" class="FIELD" free="" style="font-size: 11pt;text-align: ' +
        'left;line-height:2; padding-left: 7px;">&nbsp;</td>'
      '            </tr>'
      '            <tr style="height:45px;">'
      
        '                <td style="font-size: 11pt;text-align: center;li' +
        'ne-height:2;width: 70px;">'#52392#48512#49436#47448'</td>'
      
        '                <td colspan="3" rowspan="1" id="gwuipopup_Chumbu' +
        '" class="FIELD" free="" style="font-size: 11pt;text-align: left;' +
        'line-height:2; padding-left: 7px;">&nbsp;</td>'
      '            </tr>'
      '        </tbody>'
      '    </table>')
    ScrollBars = ssBoth
    TabOrder = 3
    Visible = False
  end
  object GW_1_3: TMemo
    Left = 178
    Top = 1
    Width = 95
    Height = 77
    ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
    Lines.Strings = (
      
        '<table border="1" cellpadding="1" cellspacing="1" style="width: ' +
        '580px; border-collapse: collapse; margin: 0px auto; font-family:' +
        #39#49436#50872#54620#44053#52404' L'#39', Serif;">'
      #9'<tbody>'
      #9#9'<tr style="height:40px;">'
      
        #9#9#9'<td colspan="1" rowspan="2" style="font-size: 11pt;text-align' +
        ': center; width: 20%; padding-left: 7px;">'#51064#51201#49324#54637'</td>'
      
        #9#9#9'<td style="font-size: 11pt;border:0px;width: 30%;line-height:' +
        '2; padding-left: 7px; ">'
      #9#9#9'  '#49548#49549' : <span>@DEPT_NM</span>'
      #9#9#9'</td>'
      
        #9#9#9'<td style="font-size: 11pt;border:0px;width: 25%; text-align:' +
        'left;">'
      #9#9#9#9#51649#51333' : <span>@JOBTYPE_NM</span>'
      #9#9#9'</td>'
      
        #9#9#9'<td style="font-size: 11pt;border:0px;width: 25%;text-align: ' +
        'left;">'
      #9#9#9'  '#51649#44553' : <span>@POSRK__NM</span>'
      #9#9#9'</td>'
      #9#9'</tr>'
      #9#9'<tr style="height:20px;">'
      
        #9#9#9'<td style="font-size: 11pt;border:0px;width: 30%;font-size: 1' +
        '5px;line-height:2; padding-left: 7px;">'
      #9#9#9'  '#49457#47749' : <span>@NM</span>'
      #9#9'</td>'
      
        #9#9#9'<td colspan="2" style="font-size: 11pt;border:0px;;width: 50%' +
        '; text-align:left;">'
      #9#9#9'  '#44060#51064#48264#54840' : <span>@ID '
      #9#9'</td>'
      #9#9'</tr>'
      #9#9'<tr style="height:50px;">'
      
        #9#9#9'<td style="text-align: center;font-size:11pt;line-height:2;">' +
        #52636#51109#51068#51088'</td>'
      
        #9#9#9'<td colspan="3" rowspan="1" style="text-align: left;font-size' +
        ':11pt;line-height:2; padding-left: 7px;">@SYY'#45380' @SMM'#50900' @SDD'#51068' ~ @EY' +
        'Y'#45380' @EMM'#50900' @EDD'#51068' (@DTE_CNT'#51068#44036')</td>'
      #9#9'</tr>'
      #9#9'<tr style="height:50px;">'
      
        #9#9#9'<td style="text-align: center;font-size:11pt;line-height:2;">' +
        #44540#53468#44396#48516'</td>'
      
        #9#9#9'<td colspan="3" rowspan="1" style="text-align: left;font-size' +
        ':11pt;line-height:2; padding-left: 7px;">@CLS_NM</td>'
      #9#9'</tr>'
      #9#9'<tr style="height:50px;">'
      
        #9#9#9'<td style="text-align: center;font-size:11pt;line-height:2;">' +
        #49324' '#50976'</td>'
      
        #9#9#9'<td colspan="3" rowspan="1" style="text-align: left;font-size' +
        ':11pt;line-height:2; padding-left: 7px;">@RSN_NM</td>'
      #9#9'</tr>'
      #9#9'<tr style="height:50px;">'
      
        #9#9#9'<td style="text-align: center;font-size:11pt;line-height:2;">' +
        #51201' '#50836'</td>'
      
        #9#9#9'<td colspan="3" rowspan="1" style="text-align: left;font-size' +
        ':11pt;line-height:2; padding-left: 7px;">@REM</td>'
      #9#9'</tr>'
      #9#9'<!--'#50500#47000#53076#46300#45716' '#51649#51217#51077#47141' '#54637#47785#51004#47196' id,class,free '#49549#49457#51012' '#48320#44221#54616#51648' '#47560#49901#49884#50724'-->'
      #9#9'<tr style="height:50px;">'
      
        #9#9#9'<td style="text-align: center;font-size:11pt;line-height:2;wi' +
        'dth: 70px;">'#52636#51109#51648' '#48143' '#49884#44036'</td>'
      
        #9#9#9'<td colspan="3" rowspan="1" id="gwuipopup_Chuljang" class="FI' +
        'ELD" free="" style="text-align: left;font-size:11pt;line-height:' +
        '2; padding-left: 7px;">&nbsp;</td>'
      #9#9'</tr>'
      #9'</tbody>'
      '</table>')
    ScrollBars = ssBoth
    TabOrder = 4
    Visible = False
  end
  object GW_1_4: TMemo
    Left = 138
    Top = 1
    Width = 95
    Height = 77
    ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
    Lines.Strings = (
      
        '<table border="1" cellpadding="1" cellspacing="1" style="width: ' +
        '580px; border-collapse: collapse; margin: 0px auto;font-family:'#39 +
        #49436#50872#54620#44053#52404' L'#39',serif;">'
      #9'<tbody>'
      '        <tr style="height:40px;">'
      
        #9#9#9'<td colspan="1" rowspan="2" style="font-size: 11pt;text-align' +
        ': center; width: 20%; padding-left: 7px;">'#51064#51201#49324#54637'</td>'
      
        #9#9#9'<td style="font-size: 11pt;border:0px;width: 30%;line-height:' +
        '2; padding-left: 7px; ">'
      #9#9#9'  '#49548#49549' : <span>@DEPT_NM</span>'
      #9#9#9'</td>'
      
        #9#9#9'<td style="font-size: 11pt;border:0px;width: 25%; text-align:' +
        'left;">'
      #9#9#9#9#51649#51333' : <span>@JOBTYPE_NM</span>'
      #9#9#9'</td>'
      
        #9#9#9'<td style="font-size: 11pt;border:0px;width: 25%;text-align: ' +
        'left;">'
      #9#9#9'  '#51649#44553' : <span>@POSRK__NM</span>'
      #9#9#9'</td>'
      #9#9'</tr>'
      #9#9'<tr style="height:20px;">'
      
        #9#9#9'<td style="font-size: 11pt;border:0px;width: 30%;font-size: 1' +
        '5px;line-height:2; padding-left: 7px;">'
      #9#9#9'  '#49457#47749' : <span>@NM</span>'
      #9#9'</td>'
      
        #9#9#9'<td colspan="2" style="font-size: 11pt;border:0px;;width: 50%' +
        '; text-align:left;">'
      #9#9#9'  '#44060#51064#48264#54840' : <span>@ID '
      #9#9'</td>'
      #9#9'</tr>'
      #9#9'<tr style="height:35px;">'
      
        #9#9#9'<td style="font-size: 11pt;text-align: center;font-size:15px;' +
        'line-height:2;" rowspan="2">'#44592' '#44036'</td>'
      
        #9#9#9'<td colspan="3" rowspan="1" style="font-size: 11pt;text-align' +
        ': left;font-size:15px;line-height:2; padding-left: 7px;">@SYY'#45380' @' +
        'SMM'#50900' @SDD'#51068'</td>'
      #9#9'</tr>'
      '        <tr style="height:35px;">'
      
        '            <td colspan="3" rowspan="1" style="font-size: 11pt;t' +
        'ext-align: left;font-size:15px;line-height:2; padding-left: 7px;' +
        '">@EYY'#45380' @EMM'#50900' @EDD'#51068' <span>(@DTE_CNT'#51068#44036')</span></td>'
      '        </tr>'
      #9#9'<tr style="height:35px;">'
      
        #9#9#9'<td style="font-size: 11pt;text-align: center;font-size:15px;' +
        'line-height:2;">'#44540#53468#44396#48516'</td>'
      
        #9#9#9'<td colspan="3" rowspan="1" style="font-size: 11pt;text-align' +
        ': left;font-size:15px;line-height:2; padding-left: 7px;">@CLS_NM' +
        '</td>'
      #9#9'</tr>'
      #9#9'<tr style="height:35px;">'
      
        #9#9#9'<td style="font-size: 11pt;text-align: center;font-size:15px;' +
        'line-height:2;">'#49324' '#50976'</td>'
      
        #9#9#9'<td colspan="3" rowspan="1" style="font-size: 11pt;text-align' +
        ': left;font-size:15px;line-height:2; padding-left: 7px;">@RSN_NM' +
        '</td>'
      #9#9'</tr>'
      #9#9'<tr style="height:35px;">'
      
        #9#9#9'<td style="font-size: 11pt;text-align: center;font-size:15px;' +
        'line-height:2;">'#51201' '#50836'</td>'
      
        #9#9#9'<td colspan="3" rowspan="1" style="font-size: 11pt;text-align' +
        ': left;font-size:15px;line-height:2; padding-left: 7px;">@REM</t' +
        'd>'
      #9#9'</tr>'
      #9#9'<!--'#50500#47000#53076#46300#45716' '#51649#51217#51077#47141' '#54637#47785#51004#47196' id,class,free '#49549#49457#51012' '#48320#44221#54616#51648' '#47560#49901#49884#50724'-->'
      '        <tr style="height:35px;">'
      
        #9#9#9'<td style="font-size: 11pt;text-align: center;font-size:15px;' +
        'line-height:2;width: 70px;">'#51312#53748#49884#44036'</td>'
      
        #9#9#9'<td colspan="3" rowspan="1" id="gwuipopup_JotaeTime" class="F' +
        'IELD" free="" style="font-size: 11pt;text-align: left;font-size:' +
        '15px;line-height:2; padding-left: 7px;">&nbsp;</td>'
      #9#9'</tr>'
      #9#9'<tr style="height:35px;">'
      
        #9#9#9'<td style="font-size: 11pt;text-align: center;font-size:15px;' +
        'line-height:2;width: 70px;">'#50672#46973#52376'</td>'
      
        #9#9#9'<td colspan="3" rowspan="1" id="gwuipopup_Yeonrac" class="FIE' +
        'LD" free="" style="font-size: 11pt;text-align: left;font-size:15' +
        'px;line-height:2; padding-left: 7px;">&nbsp;</td>'
      #9#9'</tr>'
      '        <tr style="height:35px;">'
      
        #9#9#9'<td style="font-size: 11pt;text-align: center;font-size:15px;' +
        'line-height:2;width: 70px;">'#51064#49688#51064#44228#51088'</td>'
      
        #9#9#9'<td colspan="3" rowspan="1" id="gwuipopup_InsuPerson" class="' +
        'FIELD" free="" style="font-size: 11pt;text-align: left;font-size' +
        ':15px;line-height:2; padding-left: 7px;">&nbsp;</td>'
      #9#9'</tr>'
      '        <tr style="height:35px;">'
      
        #9#9#9'<td style="font-size: 11pt;text-align: center;font-size:15px;' +
        'line-height:2;width: 70px;">'#51064#49688#51064#44228' '#45236#50857'</td>'
      
        #9#9#9'<td colspan="3" rowspan="1" id="gwuipopup_InsuContent" class=' +
        '"FIELD" free="" style="font-size: 11pt;text-align: left;font-siz' +
        'e:15px;line-height:2; padding-left: 7px;">&nbsp;</td>'
      #9#9'</tr>'
      #9'</tbody>'
      '</table>')
    ScrollBars = ssBoth
    TabOrder = 5
    Visible = False
  end
  object GW_1_5: TMemo
    Left = 98
    Top = 1
    Width = 95
    Height = 77
    ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
    Lines.Strings = (
      
        '<table border="1" cellpadding="1" cellspacing="1" style="width: ' +
        '580px; border-collapse: collapse; margin: 0px auto; font-family:' +
        #39#49436#50872#54620#44053#52404' L'#39', Serif;">'
      #9'<tbody>'
      #9#9'<tr style="height:40px;">'
      
        #9#9#9'<td colspan="1" rowspan="2" style="font-size: 11pt;text-align' +
        ': center; width: 20%; padding-left: 7px;">'#51064#51201#49324#54637'</td>'
      
        #9#9#9'<td style="font-size: 11pt;border:0px;width: 30%;line-height:' +
        '2; padding-left: 7px; ">'
      #9#9#9'  '#49548#49549' : <span>@DEPT_NM</span>'
      #9#9#9'</td>'
      
        #9#9#9'<td style="font-size: 11pt;border:0px;width: 25%; text-align:' +
        'left;">'
      #9#9#9#9#51649#51333' : <span>@JOBTYPE_NM</span>'
      #9#9#9'</td>'
      
        #9#9#9'<td style="font-size: 11pt;border:0px;width: 25%;text-align: ' +
        'left;">'
      #9#9#9'  '#51649#44553' : <span>@POSRK__NM</span>'
      #9#9#9'</td>'
      #9#9'</tr>'
      #9#9'<tr style="height:20px;">'
      
        #9#9#9'<td style="font-size: 11pt;border:0px;width: 30%;font-size: 1' +
        '5px;line-height:2; padding-left: 7px;">'
      #9#9#9'  '#49457#47749' : <span>@NM</span>'
      #9#9'</td>'
      
        #9#9#9'<td colspan="2" style="font-size: 11pt;border:0px;;width: 50%' +
        '; text-align:left;">'
      #9#9#9'  '#44060#51064#48264#54840' : <span>@ID '
      #9#9'</td>'
      #9#9'</tr>'
      #9#9'<tr style="height:50px;">'
      
        #9#9#9'<td style="text-align: center;font-size:11pt;line-height:2;">' +
        #51648#44553#49324#50976'</td>'
      
        #9#9#9'<td colspan="3" rowspan="1" style="text-align: left;font-size' +
        ':11pt;line-height:2; padding-left: 7px;">@KJO_NM</td>'
      #9#9'</tr>'
      #9#9'<tr style="height:50px;">'
      
        #9#9#9'<td style="text-align: center;font-size:11pt;line-height:2;">' +
        #49888#52397#44552#50529'</td>'
      
        #9#9#9'<td colspan="3" rowspan="1" style="text-align: left;font-size' +
        ':11pt;line-height:2; padding-left: 7px;">@KJO_MONY</td>'
      #9#9'</tr>'
      #9#9'<!--'#50500#47000#53076#46300#45716' '#51649#51217#51077#47141' '#54637#47785#51004#47196' id,class,free '#49549#49457#51012' '#48320#44221#54616#51648' '#47560#49901#49884#50724'-->'
      #9#9'<tr style="height:50px;">'
      
        #9#9#9'<td style="text-align: center;font-size:11pt; width: 70px;">'#49464 +
        #48512#45236#50857'</td>'
      
        #9#9#9'<td colspan="3" rowspan="1" id="gwuipopup_SebuContent" class=' +
        '"FIELD" free="" style="text-align: left;font-size:15px;line-heig' +
        'ht:2; padding-left: 7px;">&nbsp;</td>'
      #9#9'</tr>'
      #9#9'<tr style="height:50px;">'
      
        #9#9#9'<td style="text-align: center;font-size:11pt; width: 70px;">'#52392 +
        #48512#49436#47448'</td>'
      
        #9#9#9'<td colspan="3" rowspan="1" id="gwuipopup_Chumbu" class="FIEL' +
        'D" free="" style="text-align: left;font-size:15px;line-height:2;' +
        ' padding-left: 7px;">&nbsp;</td>'
      #9#9'</tr>'
      #9'</tbody>'
      '</table>')
    ScrollBars = ssBoth
    TabOrder = 6
    Visible = False
  end
end
