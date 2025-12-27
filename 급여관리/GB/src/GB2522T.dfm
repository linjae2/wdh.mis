object GB2522S: TGB2522S
  Left = 2278
  Top = 386
  BorderStyle = bsSingle
  Caption = 'GB2522S_'#44553#50668#47749#49464#49436' '#51204#49569
  ClientHeight = 386
  ClientWidth = 635
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  KeyPreview = True
  OldCreateOrder = True
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Panel4: TPanel
    Left = 0
    Top = 52
    Width = 635
    Height = 220
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 5
    object lblTo: TLabel
      Left = 78
      Top = 14
      Width = 62
      Height = 12
      Alignment = taRightJustify
      AutoSize = False
      Caption = #44060#51064#48264#54840':'
      FocusControl = edtTo
    end
    object lblSubject: TLabel
      Left = 78
      Top = 36
      Width = 62
      Height = 12
      Alignment = taRightJustify
      AutoSize = False
      Caption = #51228'  '#47785':'
      FocusControl = edtSubject
    end
    object edtTo: TEdit
      Left = 143
      Top = 10
      Width = 67
      Height = 20
      CharCase = ecUpperCase
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      TabOrder = 0
      OnKeyPress = edtToKeyPress
    end
    object edtSubject: TEdit
      Left = 143
      Top = 32
      Width = 226
      Height = 20
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      TabOrder = 1
    end
    object Memo1: TMemo
      Left = 0
      Top = 126
      Width = 635
      Height = 94
      Align = alBottom
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ScrollBars = ssBoth
      TabOrder = 2
    end
    object RadioGroup1: TRadioGroup
      Left = 3
      Top = 3
      Width = 73
      Height = 52
      Caption = #44396' '#48516
      ItemIndex = 0
      Items.Strings = (
        #51204#52404
        #44060#51064)
      TabOrder = 3
    end
    object Edit1: TEdit
      Left = 211
      Top = 10
      Width = 90
      Height = 20
      Color = clScrollBar
      Enabled = False
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      TabOrder = 4
    end
    object Edit2: TEdit
      Left = 302
      Top = 10
      Width = 104
      Height = 20
      Color = clScrollBar
      Enabled = False
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      TabOrder = 5
    end
    object Edit3: TEdit
      Left = 407
      Top = 10
      Width = 139
      Height = 20
      Color = clScrollBar
      Enabled = False
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      TabOrder = 6
    end
    object Memo2: TMemo
      Left = 104
      Top = 40
      Width = 89
      Height = 57
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      Lines.Strings = (
        'Memo2')
      ScrollBars = ssBoth
      TabOrder = 7
      Visible = False
    end
    object Email_Addr: TCheckBox
      Left = 488
      Top = 35
      Width = 57
      Height = 17
      Caption = #53580#49828#53944
      TabOrder = 8
    end
    object SGubn_Chk: TCheckBox
      Left = 374
      Top = 35
      Width = 107
      Height = 17
      Caption = '17'#51068#54028#44204#51649#44553#50668
      TabOrder = 9
      Visible = False
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 317
    Width = 635
    Height = 50
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 1
    object Gauge1: TGauge
      Left = 3
      Top = 7
      Width = 446
      Height = 36
      ForeColor = clRed
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      Progress = 0
    end
    object bbt_Preview: TBitBtn
      Left = 457
      Top = 15
      Width = 90
      Height = 25
      Caption = #47700#51068#51204#49569
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnClick = bbt_PrintClick
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFF148732037B1EFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF158D3C43A15F3395
        4CFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF2398521D
        924A179044118C3D3A9F5E80C19646A3622E9447FFFFFFFFFFFFC57D50C57D50
        BC733CBF793FC27D43C38045299B5B90CAA98DC8A58AC6A188C59E6AB68582C2
        9748A5661D7F29C57D50C57D50F8F3EEF5ECE4FBF5F0FBF7F1FBF7F3319F6394
        CDAD6FBA8E6BB88966B68561B38067B58283C2983CA05C048027C57D50FCF9F5
        ECD0BCF9E4D6FEECDFFEEBDF37A36B96CEB094CDAD91CBAA90CBA874BC908AC7
        A146A5680B8938C57D50C57D50FDFBF8F9E3D2ECCFB9F8E1D0FDE7D63DA56F3A
        A36E36A168329E6255AF7C91CBAA4FAB741B9047F7F2EBC57D50C57D50FDFBF9
        FDE9D8F9E1D0EBCAB3ECC5A7E3B698F7E7DDF7E8DEE3B69740A2685AB3812898
        57FCDFC6F8F3EDC57D50C57D50FDFBF9FDE8D7FDE6D4EDC6ABDCAA89F9ECE3FF
        FBF9FFFCFAF9EEE644A36D319F65FCDBC0FCDBC0F8F3EDC57D50C57D50FDFBF9
        FDE5D3F1CCB2E3B596F9EAE0FFF9F5FEF3EAFEF4EDFFFBF9F9EDE5E3B08DF0C1
        9EFCD7B7F8F3EDC57D50C57D50FDFBF9F1CDB1E3B596F9E9DEFEF7F1FDEDE1FE
        EFE4FEF1E7FEF3EAFFFAF7F9ECE3E2AE8AF0BC95F8F4ECC57D50C57D50FBF6F2
        E3B496F9E8DCFEF5EEFDE9DAFDEADCFDECDEFDEDE1FEEFE4FEF1E7FFFAF6F9EA
        E0E2AA85F1E4D9C57D50C57D50FDFAF8FCF5F1FFFCF9FFFCF9FFFCF9FFFCF9FF
        FCFAFFFCFAFFFCFAFFFCFBFFFDFBFFFDFCFBF6F3F8EFEAC57D50C57D50C57D50
        C57D50C57D50C57D50C57D50C57D50C57D50C57D50C57D50C57D50C57D50C57D
        50C57D50C57D50C57D50FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
    end
    object rec_jobtype_4: TMemo
      Left = 248
      Top = 3
      Width = 209
      Height = 47
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      Lines.Strings = (
        '<!-- rec_jobtype_4 '#45800#49884#44036'-->'
        ''
        '<html>'
        ''
        '<head>'
        
          '<meta http-equiv="content-type" content="text/html; charset=euc-' +
          'kr">'
        '<title>'#44553#50668#47749#49464#49436'</title>'
        '<meta name="generator" content="Namo WebEditor v5.0">'
        '<meta name="namo_guide" content="h14">'
        '<style type="text/css">'
        '<!--'
        '.style2 {font-size: 9pt}'
        '.style3 {'
        #9'font-size: 21pt;'
        #9'font-weight: bold;'
        '}'
        '-->'
        '</style>'
        '</head>'
        ''
        
          '<body bgcolor="white" text="black" link="blue" vlink="purple" al' +
          'ink="red">'
        '<div align="center">'
        '  <blockquote>&nbsp;</blockquote>'
        '  <table width="921" border="0" cellpadding="0" cellspacing="0">'
        '    <tr>'
        
          '      <td align="left"><div align="left"></div>        <table wi' +
          'dth="100%" height="78" border="0" cellpadding="0" cellspacing="0' +
          '">'
        '        <tr>'
        
          '          <td width="473" nowrap><div align="left" class="style3' +
          '"><span style="">@YEAR'#45380' &nbsp;@M'#50900' '#44553#50668' '#51648#44553' '#47749#49464#49436'</span></div></td>'
        
          '          <td width="440" align="right"><table width="415" cellp' +
          'adding="2" cellspacing="0" style="border-collapse:collapse;">'
        '            <tr>'
        
          '              <td width="65" style="border-width:1; border-color' +
          ':black; border-style:solid;">'
        
          '                <p class="style2"><strong><span style="">'#44060#51064' '#48264#54840'</' +
          'span></strong></p></td>'
        
          '              <td width="109" align="center" class="style2" styl' +
          'e="border-width:1; border-color:black; border-style:solid;">'
        '                <p class="style2">@ID</p></td>'
        
          '              <td width="58" style="border-width:1; border-color' +
          ':black; border-style:solid;" align="center">'
        
          '                <p class="style2"><strong><span style="">'#51649'&nbsp;' +
          '&nbsp;&nbsp;&nbsp;'#51333'</span></strong></p></td>'
        
          '              <td width="155" align="center" class="style2" styl' +
          'e="border-width:1; border-color:black; border-style:solid;">'
        '                <p class="style2">'#45800#49884#44036#44540#47924#51088'</p></td>'
        '            </tr>'
        '            <tr>'
        
          '              <td width="65" style="border-width:1; border-color' +
          ':black; border-style:solid;" align="center">'
        
          '                <p class="style2"><strong><span style="">'#49457' &nbsp' +
          ';&nbsp;&nbsp;'#47749'</span></strong></p></td>'
        
          '              <td width="109" align="center" class="style2" styl' +
          'e="border-width:1; border-color:black; border-style:solid;">'
        '                <p class="style2">@NM</p></td>'
        
          '              <td width="58" style="border-width:1; border-color' +
          ':black; border-style:solid;" align="center">'
        
          '                <p class="style2"><strong><span style="">'#44553'&nbsp;' +
          '&nbsp;&nbsp;&nbsp;'#54840'</span></strong></p></td>'
        
          '              <td width="155" align="center" class="style2" styl' +
          'e="border-width:1; border-color:black; border-style:solid;">'
        '                <p class="style2">@POSRK</p></td>'
        '            </tr>'
        '            <tr>'
        
          '              <td width="65" style="border-width:1; border-color' +
          ':black; border-style:solid;" align="center">'
        
          '                <p class="style2"><strong><span style="">'#49548'&nbsp;' +
          '&nbsp;&nbsp;&nbsp;'#49549'</span></strong></p></td>'
        
          '              <td width="334" colspan="3" style="border-width:1;' +
          ' border-color:black; border-style:solid;" align="center">'
        '                <p class="style2">@COST_UNT_NAME</p></td>'
        '            </tr>'
        '          </table></td>'
        '        </tr>'
        '      </table></td>'
        '    </tr>'
        '    <tr>'
        
          '      <td><table width="920" cellspacing="0" style="border-colla' +
          'pse:collapse;">'
        '        <tr height="20">'
        
          '          <td width="20" rowspan="8" nowrap bgcolor="black" styl' +
          'e="border-top-width:1; border-right-width:2; border-bottom-width' +
          ':1; border-left-width:1; border-color:black; border-style:solid;' +
          '">'
        
          '            <p><span style="font-size:9pt;"><font color="white">' +
          '&nbsp;'#51648' </font></span></p>'
        
          '            <p><span style="font-size:9pt;"><font color="white">' +
          '&nbsp;'#44553' </font></span></p>'
        
          '            <p><span style="font-size:9pt;"><font color="white">' +
          '&nbsp;'#45236'</font></span></p>'
        
          '            <p><span style="font-size:9pt;"><font color="white">' +
          '&nbsp;'#50669'</font></span></p></td>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;"> <span style="font-size:9pt;">'#44592#48376#44553#50668'</span></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p align="center" class="style2">&nbsp;</p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p align="center">&nbsp;</p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p align="center">&nbsp;</p></th>'
        
          '          <th width="100" height="76" rowspan="4" nowrap bgcolor' +
          '="#eeeeee" style="border-top-width:2; border-right-width:2; bord' +
          'er-bottom-width:2; border-left-width:2; border-color:black; bord' +
          'er-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;">'#44553#50668#52509#50529'<' +
          '/span></p></th>'
        '        </tr>'
        '        <tr height="20">'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span class="style2"><span style="' +
          '"></span></span></p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        '            <p align="center" class="style2">&nbsp;</p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        '            <p align="center">&nbsp;</p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        '            <p align="center">&nbsp;</p></th>'
        '        </tr>'
        '        <tr height="20">'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">&n' +
          'bsp; </th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        '            <p align="center">&nbsp;</p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        '            <p align="center">&nbsp;</p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        '            <p align="center">&nbsp;</p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        '            <p align="center">&nbsp;</p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        '            <p align="center" class="style2">&nbsp;</p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        '            <p align="center">&nbsp;</p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        '            <p align="center">&nbsp;</p></th>'
        '        </tr>'
        '        <tr height="20">'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:2; ' +
          'border-left-width:2; border-color:black; border-style:solid;">&n' +
          'bsp; </th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:2; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        '            <p align="center">&nbsp;</p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:2; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        '            <p align="center">&nbsp;</p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:2; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        '            <p align="center">&nbsp;</p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:2; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        '            <p align="center">&nbsp;</p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:2; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        '            <p align="center">&nbsp;</p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:2; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        '            <p align="center">&nbsp;</p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:2; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;">&nbsp' +
          ';</span></p></th>'
        '        </tr>'
        '        <tr height="20">'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:2; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;"> <span' +
          ' style="font-size:9pt;">@PYMT_BON</span></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:2; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;"> <span' +
          ' style="font-size:9pt;"></span></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:2; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right"><span style="font-size:9pt;"></span' +
          '></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:2; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right"><span style="font-size:9pt;"></span' +
          '></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:2; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right"><span style="font-size:9pt;"></span' +
          '></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:2; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right"><span style="font-size:9pt;">&nbsp;' +
          '</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:2; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right"><span style="font-size:9pt;">&nbsp;' +
          '</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:2; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right"><span style="font-size:9pt;">&nbsp;' +
          '</span></p></td>'
        
          '          <td width="100" height="77" rowspan="4" align="right" ' +
          'style="border-top-width:1; border-right-width:2; border-bottom-w' +
          'idth:2; border-left-width:2; border-color:black; border-style:so' +
          'lid;">'
        
          '            <p align="right"><span style="font-size:9pt;">@PY_T_' +
          'SUM</span></p></td>'
        '        </tr>'
        '        <tr height="20">'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;"> <span' +
          ' style="font-size:9pt;">&nbsp;<span style="font-size:9pt;"></spa' +
          'n></span></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right"><span style="font-size:9pt;">&nbsp;' +
          '<span style="font-size:9pt;"></span></span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right"><span style="font-size:9pt;"><span ' +
          'style="font-size:9pt;"></span></span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right"><span style="font-size:9pt;">&nbsp;' +
          '</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right"><span style="font-size:9pt;">&nbsp;' +
          '</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right"><span style="font-size:9pt;">&nbsp;' +
          '</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        '            <p align="right">&nbsp;</p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right"><span style="font-size:9pt;">&nbsp;' +
          '</span></p></td>'
        '        </tr>'
        '        <tr height="20">'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;"> <span' +
          ' style="font-size:9pt;">&nbsp;</span></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right"><span style="font-size:9pt;">&nbsp;' +
          '</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right"><span style="font-size:9pt;">&nbsp;' +
          '</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right"><span style="font-size:9pt;">&nbsp;' +
          '</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right"><span style="font-size:9pt;">&nbsp;' +
          '</span></span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right"><span style="font-size:9pt;">&nbsp;' +
          '</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right"><span style="font-size:9pt;">&nbsp;' +
          '</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        '            <p align="right">&nbsp;</p></td>'
        '        </tr>'
        '        <tr height="20">'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:2; bord' +
          'er-left-width:2; border-color:black; border-style:solid;"> <span' +
          ' style="font-size:9pt;">&nbsp;</span></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:2; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right"><span style="font-size:9pt;">&nbsp;' +
          '</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:2; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right"><span style="font-size:9pt;">&nbsp;' +
          '</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:2; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        '            <p align="right">&nbsp;</p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:2; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right"><span style="font-size:9pt;">&nbsp;' +
          '</span></p></td>'
        
          '            <td width="100" height="20" align="right" style="bor' +
          'der-top-width:1; border-right-width:2; border-bottom-width:2; bo' +
          'rder-left-width:2; border-color:black; border-style:solid;"> '
        '              <p align="right">&nbsp;</p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:2; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right"><span style="font-size:9pt;">&nbsp;' +
          '</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:2; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right"><span style="font-size:9pt;">&nbsp;' +
          '</span></p></td>'
        '        </tr>'
        '      </table></td>'
        '    </tr>'
        '    <tr>'
        '      <td>&nbsp;</td>'
        '    </tr>'
        '    <tr>'
        
          '      <td><table width="920" cellspacing="0" style="border-colla' +
          'pse:collapse;">'
        '        <tr height="20">'
        
          '          <td width="20" rowspan="8" bgcolor="black" style="bord' +
          'er-top-width:1; border-right-width:2; border-bottom-width:1; bor' +
          'der-left-width:1; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;"><font' +
          ' color="white">&nbsp;'#44277' </font></span></p>'
        
          '            <p align="center"><span style="font-size:9pt;"><font' +
          ' color="white">&nbsp;'#51228' </font></span></p>'
        
          '            <p align="center"><span style="font-size:9pt;"><font' +
          ' color="white">&nbsp;'#45236'</font></span></p>'
        
          '            <p align="center"><span style="font-size:9pt;"><font' +
          ' color="white">&nbsp;'#50669'</font></span></p></td>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;">'#44049#44540#49464'</span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;"></span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size: 9pt"></span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size: 9pt"></span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        
          '            <p><span style="font-size:9pt;">&nbsp;</span></p></t' +
          'h>'
        
          '          <th width="100" height="76" rowspan="4" nowrap bgcolor' +
          '="#eeeeee" style="border-top-width:3; border-right-width:1; bord' +
          'er-bottom-width:2; border-left-width:2; border-color:black; bord' +
          'er-style:solid;">'
        
          '            <p><span style="font-size:9pt;">'#44277' '#51228' '#50529' '#44228'</span></p></' +
          'th>'
        
          '          <th width="100" height="76" rowspan="4" nowrap bgcolor' +
          '="#eeeeee" style="border-top-width:3; border-right-width:2; bord' +
          'er-bottom-width:2; border-left-width:1; border-color:black; bord' +
          'er-style:solid;">'
        
          '            <p><span style="font-size:9pt;">'#49892' '#49688' '#47161' '#50529'</span></p></' +
          'th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;">'#49884#44036#44553'</span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        
          '            <p><span style="font-size:9pt;">'#52509#44540#47924#49884#44036'</span></p></th' +
          '>'
        '        </tr>'
        '        <tr height="20">'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;">'#51452#48124#49464'</span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;"></span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;"></span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;"></span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        
          '            <p><span style="font-size:9pt;">&nbsp;</span></p></t' +
          'h>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;"</span></p></th>'
        
          '          <th width="100" nowrap bgcolor="#eeeeee" style="border' +
          '-top-width:1; border-right-width:2; border-bottom-width:1; borde' +
          'r-left-width:2; border-color:black; border-style:solid;">'
        '            <p><span style="font-size:9pt;"></span></p></th>'
        '        </tr>'
        '        <tr height="20">'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;"></span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;"></span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;"></span></p></th>'
        
          '            <th width="100" height="20" nowrap bgcolor="#eeeeee"' +
          ' style="border-top-width:1; border-right-width:2; border-bottom-' +
          'width:1; border-left-width:2; border-color:black; border-style:s' +
          'olid;"> '
        '              <p>&nbsp;</p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        
          '            <p><span style="font-size:9pt;">&nbsp;</span></p></t' +
          'h>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;"></span></p></th>'
        
          '          <th width="100" nowrap bgcolor="#eeeeee" style="border' +
          '-top-width:1; border-right-width:2; border-bottom-width:1; borde' +
          'r-left-width:2; border-color:black; border-style:solid;">'
        '            <p>&nbsp;</p></th>'
        '        </tr>'
        '        <tr height="20">'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:2; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;"></span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:2; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;"></span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:2; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;"></span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:2; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p>&nbsp;</p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:2; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        
          '            <p><span style="font-size:9pt;">&nbsp;</span></p></t' +
          'h>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:2; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;"></span></p></th>'
        
          '          <th width="100" nowrap bgcolor="#eeeeee" style="border' +
          '-top-width:1; border-right-width:2; border-bottom-width:2; borde' +
          'r-left-width:2; border-color:black; border-style:solid;">'
        '            <p>&nbsp;</p></th>'
        '        </tr>'
        '        <tr height="20">'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:2; border-right-width:2; border-bottom-width:' +
          '1; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        
          '            <p><span style="font-size:9pt;">@CALC_GATAX</span></' +
          'p></td>'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:2; border-right-width:2; border-bottom-width:' +
          '1; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        
          '            <p><span style="font-size:9pt;">&nbsp;</span></p></t' +
          'd>'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:2; border-right-width:2; border-bottom-width:' +
          '1; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        '            <p><span style="font-size:9pt;"></span></p></td>'
        
          '            <td width="100" height="20" align="right" nowrap sty' +
          'le="border-top-width:2; border-right-width:2; border-bottom-widt' +
          'h:1; border-left-width:2; border-color:black; border-style:solid' +
          ';"> '
        
          '              <p><span style="font-size:9pt;">&nbsp;</span></p><' +
          '/td>'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:2; border-right-width:2; border-bottom-width:' +
          '1; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        
          '            <p><span style="font-size:9pt;">&nbsp;</span></p></t' +
          'd>'
        
          '          <td width="100" height="77" rowspan="4" align="right" ' +
          'nowrap style="border-top-width:2; border-right-width:1; border-b' +
          'ottom-width:3; border-left-width:2; border-color:black; border-s' +
          'tyle:solid;">'
        
          '            <p><span style="font-size:9pt;">@D_MONY_SUM</span></' +
          'p></td>'
        
          '          <td width="100" height="77" rowspan="4" align="right" ' +
          'nowrap style="border-top-width:2; border-right-width:2; border-b' +
          'ottom-width:3; border-left-width:1; border-color:black; border-s' +
          'tyle:solid;">'
        
          '            <p><span style="font-size:9pt;">@NETINCOM</span></p>' +
          '</td>'
        
          '          <td width="100" height="20" align="center" nowrap styl' +
          'e="border-top-width:2; border-right-width:2; border-bottom-width' +
          ':1; border-left-width:2; border-color:black; border-style:solid;' +
          '">'
        
          '            <p><span style="font-size:9pt;">@PTM_PTMPY</span></p' +
          '></td>'
        
          '          <td width="100" align="center" nowrap style="border-to' +
          'p-width:2; border-right-width:2; border-bottom-width:1; border-l' +
          'eft-width:2; border-color:black; border-style:solid;">'
        
          '            <p><span style="font-size:9pt;">@OT_PTM_WTM</span></' +
          'p></td>'
        '        </tr>'
        '        <tr height="20">'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:1; border-right-width:2; border-bottom-width:' +
          '1; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        
          '            <p><span style="font-size:9pt;">@CALC_RES</span></p>' +
          '</td>'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:1; border-right-width:2; border-bottom-width:' +
          '1; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        
          '            <p><span style="font-size:9pt;">&nbsp;</span></p></t' +
          'd>'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:1; border-right-width:2; border-bottom-width:' +
          '1; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        
          '            <p><span style="font-size:9pt;">&nbsp;</span></p></t' +
          'd>'
        
          '            <td width="100" height="20" align="right" nowrap sty' +
          'le="border-top-width:1; border-right-width:2; border-bottom-widt' +
          'h:1; border-left-width:2; border-color:black; border-style:solid' +
          ';"> '
        
          '              <p><span style="font-size:9pt;">&nbsp;</span></p><' +
          '/td>'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:1; border-right-width:2; border-bottom-width:' +
          '1; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        
          '            <p><span style="font-size:9pt;">&nbsp;</span></p></t' +
          'd>'
        
          '          <td width="100" height="20" align="center" nowrap styl' +
          'e="border-top-width:1; border-right-width:2; border-bottom-width' +
          ':1; border-left-width:2; border-color:black; border-style:solid;' +
          '">'
        '            <p><span style="font-size:9pt;"></span></p></td>'
        
          '          <td width="100" align="center" nowrap style="border-to' +
          'p-width:1; border-right-width:2; border-bottom-width:1; border-l' +
          'eft-width:2; border-color:black; border-style:solid;">'
        
          '            <p><span style="font-size:9pt;">&nbsp;</span></p></t' +
          'd>'
        '        </tr>'
        '        <tr height="20">'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:1; border-right-width:2; border-bottom-width:' +
          '1; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        '            <p><span style="font-size:9pt;"></span></p></td>'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:1; border-right-width:2; border-bottom-width:' +
          '1; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        
          '            <p><span style="font-size:9pt;">&nbsp;</span></p></t' +
          'd>'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:1; border-right-width:2; border-bottom-width:' +
          '1; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        
          '            <p><span style="font-size:9pt;">&nbsp;</span></p></t' +
          'd>'
        
          '            <td width="100" height="20" align="right" nowrap sty' +
          'le="border-top-width:1; border-right-width:2; border-bottom-widt' +
          'h:1; border-left-width:2; border-color:black; border-style:solid' +
          ';"> '
        
          '              <p><span style="font-size:9pt;">&nbsp;</span></p><' +
          '/td>'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:1; border-right-width:2; border-bottom-width:' +
          '1; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        
          '            <p><span style="font-size:9pt;">&nbsp;</span></p></t' +
          'd>'
        
          '          <td width="100" height="20" align="center" nowrap styl' +
          'e="border-top-width:1; border-right-width:2; border-bottom-width' +
          ':1; border-left-width:2; border-color:black; border-style:solid;' +
          '">'
        
          '            <p><span style="font-size:9pt;">&nbsp;</span></p></t' +
          'd>'
        
          '          <td width="100" align="center" nowrap style="border-to' +
          'p-width:1; border-right-width:2; border-bottom-width:1; border-l' +
          'eft-width:2; border-color:black; border-style:solid;">'
        
          '            <p><span style="font-size:9pt;">&nbsp;</span></p></t' +
          'd>'
        '        </tr>'
        '        <tr height="20">'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:1; border-right-width:2; border-bottom-width:' +
          '2; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        '            <p><span style="font-size:9pt;"></span></p></td>'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:1; border-right-width:2; border-bottom-width:' +
          '2; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        '            <p><span style="font-size:9pt;"></span></p></td>'
        
          '          <td width="100" style="border-top-width:1; border-righ' +
          't-width:2; border-bottom-width:2; border-left-width:2; border-co' +
          'lor:black; border-style:solid;" height="20" align="right" nowrap' +
          '>'
        
          '            <p><span style="font-size:9pt;">&nbsp;</span></p></t' +
          'd>'
        
          '          <td width="100" style="border-top-width:1; border-righ' +
          't-width:2; border-bottom-width:2; border-left-width:2; border-co' +
          'lor:black; border-style:solid;" height="20" align="right" nowrap' +
          '>'
        '            <p>&nbsp;</p></td>'
        
          '          <td width="100" style="border-top-width:1; border-righ' +
          't-width:2; border-bottom-width:2; border-left-width:2; border-co' +
          'lor:black; border-style:solid;" height="20" align="right" nowrap' +
          '>'
        
          '            <p><span style="font-size:9pt;">&nbsp;</span></p></t' +
          'd>'
        
          '          <td width="100" style="border-top-width:1; border-righ' +
          't-width:2; border-bottom-width:2; border-left-width:2; border-co' +
          'lor:black; border-style:solid;" height="20" align="center" nowra' +
          'p>'
        
          '            <p><span style="font-size:9pt;">&nbsp;</span></p></t' +
          'd>'
        
          '          <td width="100" style="border-top-width:1; border-righ' +
          't-width:2; border-bottom-width:2; border-left-width:2; border-co' +
          'lor:black; border-style:solid;" align="center" nowrap>'
        
          '            <p><span style="font-size:9pt;">&nbsp;</span></p></t' +
          'd>'
        '        </tr>'
        '      </table></td>'
        #9'</tr>'
        '    <tr>'
        #9'<!-- '#51064#45236#47704#53944' '#49324#51060#46916#44592' '#44036#44201#51648#51221' 106-->'
        
          '      <td height="106" valign="bottom"><table width="913" height' +
          '="42" border="0" cellpadding="0" cellspacing="0">'
        '        <tr>'
        '          <td height="29" colspan="2"> @DOC </td>'
        
          '          <td width="286" rowspan="2"> <div align="center"><img ' +
          'src="http://www.sdh.go.kr/img/logo.gif" width="255" height="49">' +
          '</div></td>'
        '        </tr>'
        '        <tr>'
        '          <td width="291">'#51008#54665#44396#51340#48264#54840' : @PY_BOOK_1 </td>'
        
          '          <td width="336" height="13"><strong><em>'#44480#54616#51032' '#45432#44256#50640' '#51652#49900#51004#47196' '#44048 +
          #49324#46300#47549#45768#45796'. </em></strong></td>'
        '          </tr>'
        '      </table></td>'
        '    </tr>'
        '  </table>'
        '</div>'
        '</body>'
        ''
        '</html>'
        ''
        ''
        ''
        '')
      ScrollBars = ssBoth
      TabOrder = 1
      Visible = False
    end
    object rec_YearPay: TMemo
      Left = 114
      Top = 3
      Width = 209
      Height = 47
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      Lines.Strings = (
        '<!-- '#50672#50900#52264'(rec_YearPay)-->'
        ''
        '<html>'
        ''
        '<head>'
        
          '<meta http-equiv="content-type" content="text/html; charset=euc-' +
          'kr">'
        '<title>'#44553#50668#47749#49464#49436'</title>'
        '<meta name="generator" content="Namo WebEditor v5.0">'
        '<meta name="namo_guide" content="h14">'
        '<style type="text/css">'
        '<!--'
        '.style2 {font-size: 9pt}'
        '.style3 {font-size: 9pt}'
        '.style8 {font-size: 8pt}'
        '-->'
        '</style>'
        '</head>'
        ''
        
          '<body bgcolor="white" text="black" link="blue" vlink="purple" al' +
          'ink="red">'
        '<br><br><br><br><br><br>'
        '<div align="center">'
        '  <table width="921" border="0" cellpadding="0" cellspacing="0">'
        '    <tr>'
        
          '      <td align="left"><div align="left"></div>        <table wi' +
          'dth="100%" height="78" border="0" cellpadding="0" cellspacing="0' +
          '">'
        '        <tr>'
        
          '          <td width="473" nowrap><div align="left"><span style="' +
          'font-size:21pt;"><b>@YEAR'#45380' &nbsp;'#50672#52264#49688#45817' '#51648#44553' '#47749#49464#49436'</b></span></div></t' +
          'd>'
        
          '          <td width="440" align="right"><table width="415" cellp' +
          'adding="2" cellspacing="0" style="border-collapse:collapse;">'
        '            <tr>'
        
          '              <td width="65" style="border-width:1; border-color' +
          ':black; border-style:solid;">'
        
          '                <p align="center" class="style2"><strong><span s' +
          'tyle="">'#44060#51064#48264#54840'</span></strong></p></td>'
        
          '              <td width="109" align="center" class="style2" styl' +
          'e="border-width:1; border-color:black; border-style:solid;">'
        '                <p class="style2">@ID</p></td>'
        
          '              <td width="58" style="border-width:1; border-color' +
          ':black; border-style:solid;" align="center">'
        
          '                <p class="style2"><strong><span style="">'#51649'&nbsp;' +
          '&nbsp;&nbsp;&nbsp;'#51333'</span></strong></p></td>'
        
          '              <td width="155" align="center" class="style2" styl' +
          'e="border-width:1; border-color:black; border-style:solid;">'
        '                <p class="style2">@JOBTYPE</p></td>'
        '            </tr>'
        '            <tr>'
        
          '              <td width="65" style="border-width:1; border-color' +
          ':black; border-style:solid;" align="center">'
        
          '                <p class="style2"><strong><span style="">'#49457'&nbsp;' +
          '&nbsp;&nbsp;&nbsp;'#47749'</span></strong></p></td>'
        
          '              <td width="109" align="center" class="style2" styl' +
          'e="border-width:1; border-color:black; border-style:solid;">'
        '                <p class="style2">@NM</p></td>'
        
          '              <td width="58" style="border-width:1; border-color' +
          ':black; border-style:solid;" align="center">'
        
          '                <p class="style2"><strong><span style="">'#51649'&nbsp;' +
          '&nbsp;&nbsp;&nbsp;'#44553'</span></strong></p></td>'
        
          '              <td width="155" align="center" class="style2" styl' +
          'e="border-width:1; border-color:black; border-style:solid;">'
        '                <p class="style2">@POSRK</p></td>'
        '            </tr>'
        '            <tr>'
        
          '              <td width="65" style="border-width:1; border-color' +
          ':black; border-style:solid;" align="center">'
        
          '                <p class="style2"><strong><span style="">'#49548'&nbsp;' +
          '&nbsp;&nbsp;&nbsp;'#49549'</span></strong></p></td>'
        
          '              <td width="334" colspan="3" style="border-width:1;' +
          ' border-color:black; border-style:solid;" align="center">'
        '                <p class="style2">@COST_UNT_NAME</p></td>'
        '            </tr>'
        '          </table></td>'
        '        </tr>'
        '      </table></td>'
        '    </tr>'
        '    <tr>'
        
          '      <td><table width="920" cellspacing="0" style="border-colla' +
          'pse:collapse;">'
        '        <tr height="20">'
        
          '          <td width="20" rowspan="8" nowrap bgcolor="black" styl' +
          'e="border-top-width:1; border-right-width:2; border-bottom-width' +
          ':1; border-left-width:1; border-color:black; border-style:solid;' +
          '">'
        
          '            <p><span style="font-size:9pt;"><font color="white">' +
          '&nbsp;'#51648' </font></span></p>'
        
          '            <p><span style="font-size:9pt;"><font color="white">' +
          '&nbsp;'#44553' </font></span></p>'
        
          '            <p><span style="font-size:9pt;"><font color="white">' +
          '&nbsp;'#45236'</font></span></p>'
        
          '            <p><span style="font-size:9pt;"><font color="white">' +
          '&nbsp;'#50669'</font></span></p></td>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;"> '
        '          '#9'<span class="style2">'#50672' '#52264' '#51068' '#49688'</span></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        
          '            <p align="center"><span style="font-size:9pt;">'#50672#52264#49324#50857#51068 +
          #49688'</span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p align="center">'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        
          '            <p align="center" class="style2"><span style=""></sp' +
          'an></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        
          '          <th width="100" height="76" rowspan="4" nowrap bgcolor' +
          '="#eeeeee" style="border-top-width:2; border-right-width:2; bord' +
          'er-bottom-width:1; border-left-width:2; border-color:black; bord' +
          'er-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;">'#44553#50668#52509#50529'<' +
          '/span></p></th>'
        '        </tr>'
        '        <tr height="20">'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;"> <' +
          'span style="font-size:9pt;"></span></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;">'#45572' '#51652' '#51068 +
          ' '#49688'</span></p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center" class="style2"><span style=""></sp' +
          'an></p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        '        </tr>'
        '        <tr height="20">'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;"> <' +
          'span style="font-size:9pt;"></span></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;">'#50672' '#52264' '#54633 +
          ' '#44228'</span></p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;">'#50672#52264#51648#44553#51068 +
          #49688'</span></p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center" class="style2"><span style="font-s' +
          'ize:9pt;"></span></p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;"><span' +
          ' style="font-size:9pt;"></span></p></th>'
        '        </tr>'
        '        <tr height="20">'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:2; ' +
          'border-left-width:2; border-color:black; border-style:solid;"></' +
          'th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:2; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:2; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;">'#50672' '#52264' '#49688 +
          ' '#45817'</span></p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:2; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:2; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span class="style2"></span></p></' +
          'th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:2; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:2; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:2; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;">&nbsp' +
          ';</span></p></th>'
        '        </tr>'
        '        <tr height="20">'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:2; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center" class="style3"><span style="">@OT_' +
          'YMDAY</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:2; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center" class="style3"><span style="">@OT_' +
          'NORMAL</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:2; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        '            <p align="center" class="style3">'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:2; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="">&nbsp' +
          ';</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:2; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style=""></spa' +
          'n></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:2; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="">&nbsp' +
          ';</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:2; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style=""><span' +
          ' style=""></span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:2; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="">&nbsp' +
          ';</span></p></td>'
        
          '          <td width="100" height="77" rowspan="4" align="right" ' +
          'style="border-top-width:1; border-right-width:2; border-bottom-w' +
          'idth:2; border-left-width:2; border-color:black; border-style:so' +
          'lid;">'
        
          '            <p align="right"><span style="font-size:9pt;">@PY_T_' +
          'SUM</span></p></td>'
        '        </tr>'
        '        <tr height="20">'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;"> <span' +
          ' style="font-size:9pt;">&nbsp;</span></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center" class="style3"><span style="">&nbs' +
          'p;@OT_OVR_TM</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="">&nbsp' +
          ';</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="">&nbsp' +
          ';</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="">&nbsp' +
          ';</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="">&nbsp' +
          ';</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style=""></spa' +
          'n></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="">&nbsp' +
          ';</span></p></td>'
        '        </tr>'
        '        <tr height="20">'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;"> <span' +
          ' style="font-size:9pt;">&nbsp;</span></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center" class="style3"><span style="">&nbs' +
          'p;@OT_YMHAP</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center" class="style3"><span style="">&nbs' +
          'p;@OT_YMJIGUB</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="">&nbsp' +
          ';</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="">&nbsp' +
          ';</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="">&nbsp' +
          ';</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="">&nbsp' +
          ';</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style=""></spa' +
          'n></p></td>'
        '        </tr>'
        '        <tr height="20">'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:2; bord' +
          'er-left-width:2; border-color:black; border-style:solid;"> </td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:2; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="">&nbsp' +
          ';</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:2; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="">&nbsp' +
          ';@NOREST_ALW</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:2; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style=""></spa' +
          'n></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:2; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="">&nbsp' +
          ';</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:2; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style=""></spa' +
          'n></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:2; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="">&nbsp' +
          ';</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:2; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style=""></p><' +
          '/td>'
        '        </tr>'
        '      </table></td>'
        '    </tr>'
        '    <tr>'
        '      <td>&nbsp;</td>'
        '    </tr>'
        '    <tr>'
        
          '      <td><table width="920" cellspacing="0" style="border-colla' +
          'pse:collapse;">'
        '        <tr height="20">'
        
          '          <td width="20" rowspan="8" bgcolor="black" style="bord' +
          'er-top-width:1; border-right-width:2; border-bottom-width:1; bor' +
          'der-left-width:1; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;"><font' +
          ' color="white">&nbsp;'#44277' </font></span></p>'
        
          '            <p align="center"><span style="font-size:9pt;"><font' +
          ' color="white">&nbsp;'#51228' </font></span></p>'
        
          '            <p align="center"><span style="font-size:9pt;"><font' +
          ' color="white">&nbsp;'#45236'</font></span></p>'
        
          '            <p align="center"><span style="font-size:9pt;"><font' +
          ' color="white">&nbsp;'#50669'</font></span></p></td>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        
          '            <p><span style="font-size:9pt;">'#44049'  '#44540'  '#49464'</span></p></' +
          'th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;"></span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;"></span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size: 9pt"></span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        
          '            <p><span style="font-size:9pt;">&nbsp;</span></p></t' +
          'h>'
        
          '          <th width="100" height="76" rowspan="4" nowrap bgcolor' +
          '="#eeeeee" style="border-top-width:3; border-right-width:1; bord' +
          'er-bottom-width:2; border-left-width:2; border-color:black; bord' +
          'er-style:solid;">'
        
          '            <p><span style="font-size:9pt;">'#44277' '#51228' '#50529' '#44228'</span></p></' +
          'th>'
        
          '          <th width="100" height="76" rowspan="4" nowrap bgcolor' +
          '="#eeeeee" style="border-top-width:3; border-right-width:2; bord' +
          'er-bottom-width:2; border-left-width:1; border-color:black; bord' +
          'er-style:solid;">'
        
          '            <p><span style="font-size:9pt;">'#49892' '#49688' '#47161' '#50529'</span></p></' +
          'th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;"></span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p>&nbsp;</p></th>'
        '        </tr>'
        '        <tr height="20">'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        
          '            <p><span style="font-size:9pt;">'#51452'  '#48124'  '#49464'</span></p></' +
          'th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;"></span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;"></span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;"></span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        
          '            <p><span style="font-size:9pt;">&nbsp;</span></p></t' +
          'h>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p>&nbsp;</p></th>'
        
          '          <th width="100" nowrap bgcolor="#eeeeee" style="border' +
          '-top-width:1; border-right-width:2; border-bottom-width:1; borde' +
          'r-left-width:2; border-color:black; border-style:solid;">'
        '            <p>&nbsp;</p></th>'
        '        </tr>'
        '        <tr height="20">'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        
          '            <p><span style="font-size:9pt;">'#44256' '#50857' '#48372' '#54744'</span></p></' +
          'th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;"></span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;"></span></p></th>'
        
          '            <th width="100" height="20" nowrap bgcolor="#eeeeee"' +
          ' style="border-top-width:1; border-right-width:2; border-bottom-' +
          'width:1; border-left-width:2; border-color:black; border-style:s' +
          'olid;"> '
        '              <p><span style="font-size:9pt;"></span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        
          '            <p><span style="font-size:9pt;">&nbsp;</span></p></t' +
          'h>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;"></span></p></th>'
        
          '          <th width="100" nowrap bgcolor="#eeeeee" style="border' +
          '-top-width:1; border-right-width:2; border-bottom-width:1; borde' +
          'r-left-width:2; border-color:black; border-style:solid;">'
        '            <p>&nbsp;</p></th>'
        '        </tr>'
        '        <tr height="20">'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:2; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        
          '            <p><span style="font-size:9pt;">'#52292#44428#44032#50517#47448'</span></p></th' +
          '>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:2; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;"></span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:2; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;"></span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:2; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p>&nbsp;</p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:2; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        
          '            <p><span style="font-size:9pt;">&nbsp;</span></p></t' +
          'h>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:2; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;"></span></p></th>'
        
          '          <th width="100" nowrap bgcolor="#eeeeee" style="border' +
          '-top-width:1; border-right-width:2; border-bottom-width:2; borde' +
          'r-left-width:2; border-color:black; border-style:solid;">'
        '            <p>&nbsp;</p></th>'
        '        </tr>                '
        '        <tr height="20">'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:2; border-right-width:2; border-bottom-width:' +
          '1; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        
          '            <p class="style3"><span style=""><span class="style3' +
          '">@CALC_GATAX</span></span></p></td>'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:2; border-right-width:2; border-bottom-width:' +
          '1; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        
          '            <p class="style3"><span style="">&nbsp;</span></p></' +
          'td>'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:2; border-right-width:2; border-bottom-width:' +
          '1; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        '            <p class="style3"><span style=""></span></p></td>'
        
          '            <td width="100" height="20" align="right" nowrap sty' +
          'le="border-top-width:2; border-right-width:2; border-bottom-widt' +
          'h:1; border-left-width:2; border-color:black; border-style:solid' +
          ';"> '
        
          '              <p class="style3"><span style="">&nbsp;</span></p>' +
          '</td>'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:2; border-right-width:2; border-bottom-width:' +
          '1; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        
          '            <p class="style3"><span style="">&nbsp;</span></p></' +
          'td>'
        
          '          <td width="100" height="77" rowspan="4" align="right" ' +
          'nowrap style="border-top-width:2; border-right-width:1; border-b' +
          'ottom-width:3; border-left-width:2; border-color:black; border-s' +
          'tyle:solid;">'
        
          '            <p class="style2"><span style="">@D_MONY_SUM</span><' +
          '/p></td>'
        
          '          <td width="100" height="77" rowspan="4" align="right" ' +
          'nowrap style="border-top-width:2; border-right-width:2; border-b' +
          'ottom-width:3; border-left-width:1; border-color:black; border-s' +
          'tyle:solid;">'
        
          '            <p><span style="font-size:9pt;">@NETINCOM</span></p>' +
          '</td>'
        
          '          <td width="100" height="20" align="center" nowrap clas' +
          's="style3" style="border-top-width:2; border-right-width:2; bord' +
          'er-bottom-width:1; border-left-width:2; border-color:black; bord' +
          'er-style:solid;">'
        '            <p class="style3"><span style=""></span></p></td>'
        
          '          <td width="100" align="center" nowrap class="style3" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p class="style3">&nbsp;</p></td>'
        '        </tr>'
        '        <tr height="20">'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:1; border-right-width:2; border-bottom-width:' +
          '1; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        
          '            <p class="style3"><span style="">@CALC_RES</span></p' +
          '></td>'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:1; border-right-width:2; border-bottom-width:' +
          '1; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        
          '            <p class="style3"><span style="">&nbsp;</span></p></' +
          'td>'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:1; border-right-width:2; border-bottom-width:' +
          '1; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        
          '            <p class="style3"><span style="">&nbsp;</span></p></' +
          'td>'
        
          '            <td width="100" height="20" align="right" nowrap sty' +
          'le="border-top-width:1; border-right-width:2; border-bottom-widt' +
          'h:1; border-left-width:2; border-color:black; border-style:solid' +
          ';"> '
        
          '              <p class="style3"><span style="">&nbsp;</span></p>' +
          '</td>'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:1; border-right-width:2; border-bottom-width:' +
          '1; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        
          '            <p class="style3"><span style="">&nbsp;</span></p></' +
          'td>'
        
          '          <td width="100" height="20" align="center" nowrap clas' +
          's="style3" style="border-top-width:1; border-right-width:2; bord' +
          'er-bottom-width:1; border-left-width:2; border-color:black; bord' +
          'er-style:solid;">'
        '            <p class="style3">&nbsp;</p></td>'
        
          '          <td width="100" align="center" nowrap class="style3" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        
          '            <p class="style3"><span style="">&nbsp;</span></p></' +
          'td>'
        '        </tr>'
        '        <tr height="20">'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:1; border-right-width:2; border-bottom-width:' +
          '1; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        
          '            <p class="style3"><span style="">@EMP_INS</span></p>' +
          '</td>'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:1; border-right-width:2; border-bottom-width:' +
          '1; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        
          '            <p class="style3"><span style="">&nbsp;</span></p></' +
          'td>'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:1; border-right-width:2; border-bottom-width:' +
          '1; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        
          '            <p class="style3"><span style="">&nbsp;</span></p></' +
          'td>'
        
          '            <td width="100" height="20" align="right" nowrap sty' +
          'le="border-top-width:1; border-right-width:2; border-bottom-widt' +
          'h:1; border-left-width:2; border-color:black; border-style:solid' +
          ';"> '
        
          '              <p class="style3"><span style="">&nbsp;&nbsp;</spa' +
          'n></p></td>'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:1; border-right-width:2; border-bottom-width:' +
          '1; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        
          '            <p class="style3"><span style="">&nbsp;</span></p></' +
          'td>'
        
          '          <td width="100" height="20" align="center" nowrap clas' +
          's="style3" style="border-top-width:1; border-right-width:2; bord' +
          'er-bottom-width:1; border-left-width:2; border-color:black; bord' +
          'er-style:solid;">'
        
          '            <p class="style3"><span style="">&nbsp;</span></p></' +
          'td>'
        
          '          <td width="100" align="center" nowrap class="style3" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        
          '            <p class="style3"><span style="">&nbsp;</span></p></' +
          'td>'
        '        </tr>        '
        '        <tr height="20">'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:1; border-right-width:2; border-bottom-width:' +
          '2; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        
          '            <p class="style3"><span style="">@CREDIT_FS</span></' +
          'p></td>'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:1; border-right-width:2; border-bottom-width:' +
          '2; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        '            <p class="style3"><span style=""></span></p></td>'
        
          '          <td width="100" style="border-top-width:1; border-righ' +
          't-width:2; border-bottom-width:2; border-left-width:2; border-co' +
          'lor:black; border-style:solid;" height="20" align="right" nowrap' +
          '>'
        
          '            <p class="style3"><span style="">&nbsp;</span></p></' +
          'td>'
        
          '          <td width="100" style="border-top-width:1; border-righ' +
          't-width:2; border-bottom-width:2; border-left-width:2; border-co' +
          'lor:black; border-style:solid;" height="20" align="right" nowrap' +
          '>'
        '            <p><span class="style3"></span></p></td>'
        
          '          <td width="100" style="border-top-width:1; border-righ' +
          't-width:2; border-bottom-width:2; border-left-width:2; border-co' +
          'lor:black; border-style:solid;" height="20" align="right" nowrap' +
          '>'
        
          '            <p class="style3"><span style="">&nbsp;</span></p></' +
          'td>'
        
          '          <td width="100" height="20" align="center" nowrap clas' +
          's="style3" style="border-top-width:1; border-right-width:2; bord' +
          'er-bottom-width:2; border-left-width:2; border-color:black; bord' +
          'er-style:solid;">'
        
          '            <p class="style3"><span style="">&nbsp;</span></p></' +
          'td>'
        
          '          <td width="100" align="center" nowrap class="style3" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:2; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        
          '            <p class="style3"><span style="">&nbsp;</span></p></' +
          'td>'
        '        </tr>        '
        '      </table></td>'
        '    </tr>'
        '    <tr>'
        
          '      <td height="106"><table width="913" height="42" border="0"' +
          ' cellpadding="0" cellspacing="0">'
        '        <tr>'
        '          <td height="29" colspan="2"> @DOC </td>'
        
          '          <td width="251" rowspan="2"> <div align="center"><img ' +
          'src="http://www.sdh.go.kr/img/logo.gif" width="255" height="49">' +
          '  </div></td>'
        '        </tr>'
        '        <tr>'
        '          <td width="291">'#51008#54665#44396#51340#48264#54840' : @PY_BOOK_1</td>'
        
          '          <td width="371" height="13"><strong><em>'#44480#54616#51032' '#45432#44256#50640' '#51652#49900#51004#47196' '#44048 +
          #49324#46300#47549#45768#45796'. </em></strong></td>'
        '          </tr>'
        '      </table></td>'
        '    </tr>'
        '  </table>'
        '</div>'
        '</body>'
        ''
        '</html>')
      ScrollBars = ssBoth
      TabOrder = 5
      Visible = False
    end
    object rec_jobtype_3: TMemo
      Left = 114
      Top = 19
      Width = 151
      Height = 47
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      Lines.Strings = (
        '<!--  rec_jobtype_3 '#55148#47581#44540#47196'-->'
        ''
        '<html>'
        ''
        '<head>'
        
          '<meta http-equiv="content-type" content="text/html; charset=euc-' +
          'kr">'
        '<title>'#44553#50668#47749#49464#49436'</title>'
        '<meta name="generator" content="Namo WebEditor v5.0">'
        '<meta name="namo_guide" content="h14">'
        '<style type="text/css">'
        '<!--'
        '.style2 {font-size: 9pt}'
        '.style3 {font-size: 7pt}'
        '.style4 {font-size: 8pt}'
        '-->'
        '</style>'
        '</head>'
        ''
        
          '<body bgcolor="white" text="black" link="blue" vlink="purple" al' +
          'ink="red">'
        '<div align="center">'
        '  <table width="921" border="0" cellpadding="0" cellspacing="0">'
        '    <tr>'
        
          '      <td align="left"><div align="left"></div>        <table wi' +
          'dth="100%" height="78" border="0" cellpadding="0" cellspacing="0' +
          '">'
        '        <tr>'
        
          '          <td width="473" nowrap><div align="left"><span style="' +
          'font-size:21pt;"><b>@YEAR'#45380' &nbsp;@M'#50900' '#44553#50668' '#51648#44553' '#47749#49464#49436'</b></span></div><' +
          '/td>'
        
          '          <td width="440" align="right"><table width="415" cellp' +
          'adding="2" cellspacing="0" style="border-collapse:collapse;">'
        '            <tr>'
        
          '              <td width="65" style="border-width:1; border-color' +
          ':black; border-style:solid;">'
        
          '                <p class="style2"><strong><span style="">'#44060#51064' '#48264#54840'</' +
          'span></strong></p></td>'
        
          '              <td width="109" align="center" class="style2" styl' +
          'e="border-width:1; border-color:black; border-style:solid;">'
        '                <p class="style2">@ID</p></td>'
        
          '              <td width="58" style="border-width:1; border-color' +
          ':black; border-style:solid;" align="center">'
        
          '                <p class="style2"><strong><span style="">'#51649'&nbsp;' +
          '&nbsp;&nbsp;&nbsp;'#51333'</span></strong></p></td>'
        
          '              <td width="155" align="center" class="style2" styl' +
          'e="border-width:1; border-color:black; border-style:solid;">'
        '                <p class="style2">@JOBTYPE</p></td>'
        '            </tr>'
        '            <tr>'
        
          '              <td width="65" style="border-width:1; border-color' +
          ':black; border-style:solid;" align="center">'
        
          '                <p class="style2"><strong><span style="">'#49457' &nbsp' +
          ';&nbsp;&nbsp;'#47749'</span></strong></p></td>'
        
          '              <td width="109" align="center" class="style2" styl' +
          'e="border-width:1; border-color:black; border-style:solid;">'
        '                <p class="style2">@NM</p></td>'
        
          '              <td width="58" style="border-width:1; border-color' +
          ':black; border-style:solid;" align="center">'
        
          '                <p class="style2"><strong><span style="">'#51649'&nbsp;' +
          '&nbsp;&nbsp;&nbsp;'#44553'</span></strong></p></td>'
        
          '              <td width="155" align="center" class="style2" styl' +
          'e="border-width:1; border-color:black; border-style:solid;">'
        '                <p class="style2">@POSRK</p></td>'
        '            </tr>'
        '            <tr>'
        
          '              <td width="65" style="border-width:1; border-color' +
          ':black; border-style:solid;" align="center">'
        
          '                <p class="style2"><strong><span style="">'#49548'&nbsp;' +
          '&nbsp;&nbsp;&nbsp;'#49549'</span></strong></p></td>'
        
          '              <td width="334" colspan="3" style="border-width:1;' +
          ' border-color:black; border-style:solid;" align="center">'
        '                <p class="style2">@COST_UNT_NAME</p></td>'
        '            </tr>'
        '          </table></td>'
        '        </tr>'
        '      </table></td>'
        '    </tr>'
        '    <tr>'
        
          '      <td><table width="920" cellspacing="0" style="border-colla' +
          'pse:collapse;">'
        '        <tr height="20">'
        
          '          <td width="20" rowspan="8" nowrap bgcolor="black" styl' +
          'e="border-top-width:1; border-right-width:2; border-bottom-width' +
          ':1; border-left-width:1; border-color:black; border-style:solid;' +
          '">'
        
          '            <p><span style="font-size:9pt;"><font color="white">' +
          '&nbsp;'#51648' </font></span></p>'
        
          '            <p><span style="font-size:9pt;"><font color="white">' +
          '&nbsp;'#44553' </font></span></p>'
        
          '            <p><span style="font-size:9pt;"><font color="white">' +
          '&nbsp;'#45236'</font></span></p>'
        
          '            <p><span style="font-size:9pt;"><font color="white">' +
          '&nbsp;'#50669'</font></span></p></td>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;"> <span style="font-size:9pt;">'#44592#48376#44553#50668'</span></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        
          '            <p align="center"><span style="font-size:9pt;">'#51452#50976#44553#49688#45817 +
          '</span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        
          '            <p align="center"><span style="font-size:9pt;">'#50900#52264#49688#45817'<' +
          '/span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        
          '            <p align="center"><span style="font-size:9pt;">'#44368#53685#44553#49885#48708 +
          '</span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        
          '            <p align="center"><span style="font-size:9pt;">'#44288#47532#48152#51109#49688 +
          #45817'</span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p align="center" class="style2"></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        
          '          <th width="100" height="76" rowspan="4" nowrap bgcolor' +
          '="#eeeeee" style="border-top-width:2; border-right-width:2; bord' +
          'er-bottom-width:2; border-left-width:2; border-color:black; bord' +
          'er-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;">'#44553#50668#52509#50529'<' +
          '/span></p></th>'
        '        </tr>'
        '        <tr height="20">'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;"> <' +
          'span style="font-size:9pt;"></span></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center" class="style2"><span style=""></sp' +
          'an></p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        '        </tr>'
        '        <tr height="20">'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;"> <' +
          'span style="font-size:9pt;"></span></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center" class="style2"><span style=""></sp' +
          'an></p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        '        </tr>'
        '        <tr height="20">'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:2; ' +
          'border-left-width:2; border-color:black; border-style:solid;"> <' +
          'span style="font-size:9pt;"></span></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:2; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:2; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:2; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:2; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:2; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:2; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        '        </tr>'
        '        <tr height="20">'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:2; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;"> <span' +
          ' style="font-size:9pt;">@PYMT_BON</span></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:2; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="font-si' +
          'ze:9pt;">&nbsp;@NOREST_ALW</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:2; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="font-si' +
          'ze:9pt;">&nbsp;</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:2; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="font-si' +
          'ze:9pt;">&nbsp;@TRAF_SPRT_M</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:2; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="font-si' +
          'ze:9pt;">&nbsp;@LDR_ALW</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:2; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="font-si' +
          'ze:9pt;">&nbsp;</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:2; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="">&nbsp' +
          ';</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:2; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="font-si' +
          'ze:9pt;">&nbsp;</span></p></td>'
        
          '          <td width="100" height="77" rowspan="4" align="right" ' +
          'style="border-top-width:1; border-right-width:2; border-bottom-w' +
          'idth:2; border-left-width:2; border-color:black; border-style:so' +
          'lid;">'
        
          '            <p align="right"><span style="font-size:9pt;">@PY_T_' +
          'SUM</span></p></td>'
        '        </tr>'
        '        <tr height="20">'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;"> <span' +
          ' style="font-size:9pt;">&nbsp;</span></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="font-si' +
          'ze:9pt;">&nbsp;</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="font-si' +
          'ze:9pt;">&nbsp;</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="font-si' +
          'ze:9pt;">&nbsp;</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="font-si' +
          'ze:9pt;">&nbsp;</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="font-si' +
          'ze:9pt;">&nbsp;</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="font-si' +
          'ze:9pt;">&nbsp;</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="font-si' +
          'ze:9pt;">&nbsp;</span></p></td>'
        '        </tr>'
        '        <tr height="20">'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;"> <span' +
          ' style="font-size:9pt;">&nbsp;</span></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="font-si' +
          'ze:9pt;">&nbsp;</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="font-si' +
          'ze:9pt;">&nbsp;</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="font-si' +
          'ze:9pt;">&nbsp;</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="font-si' +
          'ze:9pt;">&nbsp;</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="font-si' +
          'ze:9pt;">&nbsp;</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="font-si' +
          'ze:9pt;">&nbsp;</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="font-si' +
          'ze:9pt;">&nbsp;</span></p></td>'
        '        </tr>'
        '        <tr height="20">'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:2; bord' +
          'er-left-width:2; border-color:black; border-style:solid;"> <span' +
          ' style="font-size:9pt;">&nbsp;</span></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:2; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="font-si' +
          'ze:9pt;">&nbsp;</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:2; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="font-si' +
          'ze:9pt;">&nbsp;</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:2; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="font-si' +
          'ze:9pt;">&nbsp;</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:2; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="font-si' +
          'ze:9pt;">&nbsp;</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:2; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="font-si' +
          'ze:9pt;">&nbsp;</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:2; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="font-si' +
          'ze:9pt;">&nbsp;</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:2; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="font-si' +
          'ze:9pt;">&nbsp;</span></p></td>'
        '        </tr>'
        '      </table></td>'
        '    </tr>'
        '    <tr>'
        '      <td>&nbsp;</td>'
        '    </tr>'
        '    <tr>'
        
          '      <td><table width="920" cellspacing="0" style="border-colla' +
          'pse:collapse;">'
        '        <tr height="20">'
        
          '          <td width="20" rowspan="8" bgcolor="black" style="bord' +
          'er-top-width:1; border-right-width:2; border-bottom-width:1; bor' +
          'der-left-width:1; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;"><font' +
          ' color="white">&nbsp;'#44277' </font></span></p>'
        
          '            <p align="center"><span style="font-size:9pt;"><font' +
          ' color="white">&nbsp;'#51228' </font></span></p>'
        
          '            <p align="center"><span style="font-size:9pt;"><font' +
          ' color="white">&nbsp;'#45236'</font></span></p>'
        
          '            <p align="center"><span style="font-size:9pt;"><font' +
          ' color="white">&nbsp;'#50669'</font></span></p></td>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;">'#44256#50857#48372#54744'</span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;">'#44049#44540#49464'</span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;"></span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;"></span></p></th>'
        
          '            <th width="100" height="20" nowrap bgcolor="#eeeeee"' +
          ' style="border-top-width:2; border-right-width:2; border-bottom-' +
          'width:1; border-left-width:2; border-color:black; border-style:s' +
          'olid;"> '
        
          '              <p><span style="font-size:9pt;">&nbsp;</span></p><' +
          '/th>'
        
          '          <th width="100" height="76" rowspan="4" nowrap bgcolor' +
          '="#eeeeee" style="border-top-width:3; border-right-width:1; bord' +
          'er-bottom-width:2; border-left-width:2; border-color:black; bord' +
          'er-style:solid;">'
        
          '            <p><span style="font-size:9pt;">'#44277' '#51228' '#50529' '#44228'</span></p></' +
          'th>'
        
          '          <th width="100" height="76" rowspan="4" nowrap bgcolor' +
          '="#eeeeee" style="border-top-width:3; border-right-width:2; bord' +
          'er-bottom-width:2; border-left-width:1; border-color:black; bord' +
          'er-style:solid;">'
        
          '            <p><span style="font-size:9pt;">'#49892' '#49688' '#47161' '#50529'</span></p></' +
          'th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;"></span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;"></span></p></th>'
        '        </tr>'
        '        <tr height="20">'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;">'#44148#44053#48372#54744'</span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;">'#51452#48124#49464'</span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;"></span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;"></span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        
          '            <p><span style="font-size:9pt;">&nbsp;</span></p></t' +
          'h>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;"></span></p></th>'
        
          '          <th width="100" nowrap bgcolor="#eeeeee" style="border' +
          '-top-width:1; border-right-width:2; border-bottom-width:1; borde' +
          'r-left-width:2; border-color:black; border-style:solid;">'
        '            <p><span style="font-size:9pt;"></span></p></th>'
        '        </tr>'
        '        <tr height="20">'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        
          '            <p><span style="font-size:9pt;">'#51109#44592#50836#50577#48372#54744'</span></p></t' +
          'h>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;"></span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;"></span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size: 9pt"></span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        
          '            <p><span style="font-size:9pt;">&nbsp;</span></p></t' +
          'h>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;"></span></p></th>'
        
          '          <th width="100" nowrap bgcolor="#eeeeee" style="border' +
          '-top-width:1; border-right-width:2; border-bottom-width:1; borde' +
          'r-left-width:2; border-color:black; border-style:solid;">'
        '            <p>&nbsp;</p></th>'
        '        </tr>'
        '        <tr height="20">'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:2; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;">'#44397#48124#50672#44552'</span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:2; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;"></span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:2; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;"></span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:2; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;"></span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:2; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        
          '            <p><span style="font-size:9pt;">&nbsp;</span></p></t' +
          'h>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:2; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;"></span></p></th>'
        
          '          <th width="100" nowrap bgcolor="#eeeeee" style="border' +
          '-top-width:1; border-right-width:2; border-bottom-width:2; borde' +
          'r-left-width:2; border-color:black; border-style:solid;">'
        '            <p>&nbsp;</p></th>'
        '        </tr>'
        '        <tr height="20">'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:2; border-right-width:2; border-bottom-width:' +
          '1; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        
          '            <p class="style3"><span style="font-size:9pt;">&nbsp' +
          ';@EMP_INS</span></p></td>'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:2; border-right-width:2; border-bottom-width:' +
          '1; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        
          '            <p class="style3"><span style="font-size:9pt;">&nbsp' +
          ';@CALC_GATAX</span></p></td>'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:2; border-right-width:2; border-bottom-width:' +
          '1; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        
          '            <p class="style3"><span style="font-size:9pt;">&nbsp' +
          ';</span></p></td>'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:2; border-right-width:2; border-bottom-width:' +
          '1; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        
          '            <p class="style3"><span style="font-size:9pt;">&nbsp' +
          ';</span></p></td>'
        
          '            <td width="100" height="20" align="right" nowrap sty' +
          'le="border-top-width:2; border-right-width:2; border-bottom-widt' +
          'h:1; border-left-width:2; border-color:black; border-style:solid' +
          ';"> '
        
          '              <p><span style="font-size:9pt;">&nbsp;&nbsp;</span' +
          '></p></td>'
        
          '          <td width="100" height="77" rowspan="4" align="right" ' +
          'nowrap style="border-top-width:2; border-right-width:1; border-b' +
          'ottom-width:3; border-left-width:2; border-color:black; border-s' +
          'tyle:solid;">'
        
          '            <p class="style4"><span style="font-size:9pt;">&nbsp' +
          ';@D_MONY_SUM</span></p></td>'
        
          '          <td width="100" height="77" rowspan="4" align="right" ' +
          'nowrap style="border-top-width:2; border-right-width:2; border-b' +
          'ottom-width:3; border-left-width:1; border-color:black; border-s' +
          'tyle:solid;">'
        
          '            <p><span style="font-size:9pt;">@NETINCOM</span></p>' +
          '</td>'
        
          '          <td width="100" height="20" align="center" nowrap styl' +
          'e="border-top-width:2; border-right-width:2; border-bottom-width' +
          ':1; border-left-width:2; border-color:black; border-style:solid;' +
          '">'
        
          '            <p class="style3"><span style="font-size:9pt;">&nbsp' +
          ';</span></p></td>'
        
          '          <td width="100" align="center" nowrap style="border-to' +
          'p-width:2; border-right-width:2; border-bottom-width:1; border-l' +
          'eft-width:2; border-color:black; border-style:solid;">'
        
          '            <p class="style3"><span style="font-size:9pt;">&nbsp' +
          ';</span></p></td>'
        '        </tr>'
        '        <tr height="20">'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:1; border-right-width:2; border-bottom-width:' +
          '1; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        
          '            <p class="style3"><span style="font-size:9pt;">&nbsp' +
          ';@SPARE_2</span></p></td>'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:1; border-right-width:2; border-bottom-width:' +
          '1; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        
          '            <p class="style3"><span style="font-size:9pt;">&nbsp' +
          ';@CALC_RES</span></p></td>'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:1; border-right-width:2; border-bottom-width:' +
          '1; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        
          '            <p class="style3"><span style="font-size:9pt;">&nbsp' +
          ';</span></p></td>'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:1; border-right-width:2; border-bottom-width:' +
          '1; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        
          '            <p class="style3"><span style="font-size:9pt;">&nbsp' +
          ';</span></p></td>'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:1; border-right-width:2; border-bottom-width:' +
          '1; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        
          '            <p><span style="font-size:9pt;">&nbsp;</span></p></t' +
          'd>'
        
          '          <td width="100" height="20" align="center" nowrap styl' +
          'e="border-top-width:1; border-right-width:2; border-bottom-width' +
          ':1; border-left-width:2; border-color:black; border-style:solid;' +
          '">'
        
          '            <p class="style3"><span style="font-size:9pt;">&nbsp' +
          ';</span></p></td>'
        
          '          <td width="100" align="center" nowrap style="border-to' +
          'p-width:1; border-right-width:2; border-bottom-width:1; border-l' +
          'eft-width:2; border-color:black; border-style:solid;">'
        
          '            <p class="style3"><span style="font-size:9pt;">&nbsp' +
          ';</span></p></td>'
        '        </tr>'
        '        <tr height="20">'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:1; border-right-width:2; border-bottom-width:' +
          '1; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        
          '            <p class="style3"><span style="font-size:9pt;">&nbsp' +
          ';@SPARE_1</span></p></td>'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:1; border-right-width:2; border-bottom-width:' +
          '1; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        
          '            <p class="style3"><span style="font-size:9pt;">&nbsp' +
          ';</span></p></td>'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:1; border-right-width:2; border-bottom-width:' +
          '1; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        
          '            <p class="style3"><span style="font-size:9pt;">&nbsp' +
          ';</span></p></td>'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:1; border-right-width:2; border-bottom-width:' +
          '1; border-left-width:2; border-color:black; border-style:solid;"' +
          '> '
        
          '            <p class="style3"><span style="font-size:9pt;">&nbsp' +
          ';</span></p></td>'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:1; border-right-width:2; border-bottom-width:' +
          '1; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        
          '            <p><span style="font-size:9pt;">&nbsp;</span></p></t' +
          'd>'
        
          '          <td width="100" height="20" align="center" nowrap styl' +
          'e="border-top-width:1; border-right-width:2; border-bottom-width' +
          ':1; border-left-width:2; border-color:black; border-style:solid;' +
          '">'
        
          '            <p class="style3"><span style="font-size:9pt;">&nbsp' +
          ';</span></p></td>'
        
          '          <td width="100" align="center" nowrap style="border-to' +
          'p-width:1; border-right-width:2; border-bottom-width:1; border-l' +
          'eft-width:2; border-color:black; border-style:solid;">'
        
          '            <p><span style="font-size:9pt;">&nbsp;</span></p></t' +
          'd>'
        '        </tr>'
        '        <tr height="20">'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:1; border-right-width:2; border-bottom-width:' +
          '2; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        
          '            <p class="style3"><span style="font-size:9pt;">&nbsp' +
          ';@NPEN_MONY</span></p></td>'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:1; border-right-width:2; border-bottom-width:' +
          '2; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        
          '            <p class="style3"><span style="font-size:9pt;">&nbsp' +
          ';</span></p></td>'
        
          '          <td width="100" style="border-top-width:1; border-righ' +
          't-width:2; border-bottom-width:2; border-left-width:2; border-co' +
          'lor:black; border-style:solid;" height="20" align="right" nowrap' +
          '>'
        
          '            <p class="style3"><span style="font-size:9pt;">&nbsp' +
          ';</span></p></td>'
        
          '          <td width="100" style="border-top-width:1; border-righ' +
          't-width:2; border-bottom-width:2; border-left-width:2; border-co' +
          'lor:black; border-style:solid;" height="20" align="right" nowrap' +
          '> '
        
          '            <p class="style3"><span style="font-size:9pt;">&nbsp' +
          ';</span></p></td>'
        
          '          <td width="100" style="border-top-width:1; border-righ' +
          't-width:2; border-bottom-width:2; border-left-width:2; border-co' +
          'lor:black; border-style:solid;" height="20" align="right" nowrap' +
          '>'
        
          '            <p><span style="font-size:9pt;">&nbsp;</span></p></t' +
          'd>'
        
          '          <td width="100" style="border-top-width:1; border-righ' +
          't-width:2; border-bottom-width:2; border-left-width:2; border-co' +
          'lor:black; border-style:solid;" height="20" align="center" nowra' +
          'p>'
        
          '            <p class="style3"><span style="font-size:9pt;">&nbsp' +
          ';</span></p></td>'
        
          '          <td width="100" style="border-top-width:1; border-righ' +
          't-width:2; border-bottom-width:2; border-left-width:2; border-co' +
          'lor:black; border-style:solid;" align="center" nowrap>'
        
          '            <p><span style="font-size:9pt;">&nbsp;</span></p></t' +
          'd>'
        '        </tr>'
        '      </table></td>'
        #9'</tr>'
        '    <tr>'
        #9'<!-- '#51064#45236#47704#53944' '#49324#51060#46916#44592' '#44036#44201#51648#51221' 106-->'
        
          '      <td height="106" valign="bottom"><table width="913" height' +
          '="42" border="0" cellpadding="0" cellspacing="0">'
        '        <tr>'
        '          <td height="29" colspan="2"> @DOC </td>'
        
          '          <td width="286" rowspan="2"> <div align="center"></div' +
          '></td>'
        '        </tr>'
        '        <tr>'
        '          <td width="291">'#51008#54665#44396#51340#48264#54840' : @PY_BOOK_1 </td>'
        
          '          <td width="336" height="13"><strong><em>'#44480#54616#51032' '#45432#44256#50640' '#51652#49900#51004#47196' '#44048 +
          #49324#46300#47549#45768#45796'. </em></strong></td>'
        '          </tr>'
        '      </table></td>'
        '    </tr>'
        '  </table>'
        '</div>'
        '</body>'
        ''
        '</html>'
        ''
        '')
      ScrollBars = ssBoth
      TabOrder = 4
      Visible = False
    end
    object rec_jobtype_2: TMemo
      Left = 15
      Top = 19
      Width = 209
      Height = 47
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      Lines.Strings = (
        '<!-- rec_jobtype_2 '#53945#49688#52824#47308#51649' -->'
        ''
        '<html>'
        ''
        '<head>'
        
          '<meta http-equiv="content-type" content="text/html; charset=euc-' +
          'kr">'
        '<title>'#44553#50668#47749#49464#49436'</title>'
        '<meta name="generator" content="Namo WebEditor v5.0">'
        '<meta name="namo_guide" content="h14">'
        '<style type="text/css">'
        '<!--'
        '.style2 {font-size: 9pt}'
        '.style3 {font-size: 7pt}'
        '.style4 {font-size: 8pt}'
        '-->'
        '</style>'
        '</head>'
        ''
        
          '<body bgcolor="white" text="black" link="blue" vlink="purple" al' +
          'ink="red">'
        '<div align="center">'
        '  <table width="921" border="0" cellpadding="0" cellspacing="0">'
        '    <tr>'
        
          '      <td align="left"><div align="left"></div>        <table wi' +
          'dth="100%" height="78" border="0" cellpadding="0" cellspacing="0' +
          '">'
        '        <tr>'
        
          '          <td width="473" nowrap><div align="left"><span style="' +
          'font-size:21pt;"><b>@YEAR'#45380' &nbsp;@M'#50900' '#44553#50668' '#51648#44553' '#47749#49464#49436'</b></span></div><' +
          '/td>'
        
          '          <td width="440" align="right"><table width="415" cellp' +
          'adding="2" cellspacing="0" style="border-collapse:collapse;">'
        '            <tr>'
        
          '              <td width="65" style="border-width:1; border-color' +
          ':black; border-style:solid;">'
        
          '                <p class="style2"><strong><span style="">'#44060#51064' '#48264#54840'</' +
          'span></strong></p></td>'
        
          '              <td width="109" align="center" class="style2" styl' +
          'e="border-width:1; border-color:black; border-style:solid;">'
        '                <p class="style2">@ID</p></td>'
        
          '              <td width="58" style="border-width:1; border-color' +
          ':black; border-style:solid;" align="center">'
        
          '                <p class="style2"><strong><span style="">'#51649'&nbsp;' +
          '&nbsp;&nbsp;&nbsp;'#51333'</span></strong></p></td>'
        
          '              <td width="155" align="center" class="style2" styl' +
          'e="border-width:1; border-color:black; border-style:solid;">'
        '                <p class="style2">@JOBTYPE</p></td>'
        '            </tr>'
        '            <tr>'
        
          '              <td width="65" style="border-width:1; border-color' +
          ':black; border-style:solid;" align="center">'
        
          '                <p class="style2"><strong><span style="">'#49457' &nbsp' +
          ';&nbsp;&nbsp;'#47749'</span></strong></p></td>'
        
          '              <td width="109" align="center" class="style2" styl' +
          'e="border-width:1; border-color:black; border-style:solid;">'
        '                <p class="style2">@NM</p></td>'
        
          '              <td width="58" style="border-width:1; border-color' +
          ':black; border-style:solid;" align="center">'
        
          '                <p class="style2"><strong><span style="">'#51649'&nbsp;' +
          '&nbsp;&nbsp;&nbsp;'#44553'</span></strong></p></td>'
        
          '              <td width="155" align="center" class="style2" styl' +
          'e="border-width:1; border-color:black; border-style:solid;">'
        '                <p class="style2">@POSRK</p></td>'
        '            </tr>'
        '            <tr>'
        
          '              <td width="65" style="border-width:1; border-color' +
          ':black; border-style:solid;" align="center">'
        
          '                <p class="style2"><strong><span style="">'#49548'&nbsp;' +
          '&nbsp;&nbsp;&nbsp;'#49549'</span></strong></p></td>'
        
          '              <td width="334" colspan="3" style="border-width:1;' +
          ' border-color:black; border-style:solid;" align="center">'
        '                <p class="style2">@COST_UNT_NAME</p></td>'
        '            </tr>'
        '          </table></td>'
        '        </tr>'
        '      </table></td>'
        '    </tr>'
        '    <tr>'
        
          '      <td><table width="920" cellspacing="0" style="border-colla' +
          'pse:collapse;">'
        '        <tr height="20">'
        
          '          <td width="20" rowspan="8" nowrap bgcolor="black" styl' +
          'e="border-top-width:1; border-right-width:2; border-bottom-width' +
          ':1; border-left-width:1; border-color:black; border-style:solid;' +
          '">'
        
          '            <p><span style="font-size:9pt;"><font color="white">' +
          '&nbsp;'#51648' </font></span></p>'
        
          '            <p><span style="font-size:9pt;"><font color="white">' +
          '&nbsp;'#44553' </font></span></p>'
        
          '            <p><span style="font-size:9pt;"><font color="white">' +
          '&nbsp;'#45236'</font></span></p>'
        
          '            <p><span style="font-size:9pt;"><font color="white">' +
          '&nbsp;'#50669'</font></span></p></td>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;"> '
        #9#9'  <span style="font-size:9pt;">'#44592#48376#44553#50668'</span></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <span style="font-size:9pt;">'#47749#51208#55092#44032#48708'</span></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <span style="font-size:9pt;">'#50668#47492#55092#44032#48708'</span></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        
          '            <p align="center"><span style="font-size:9pt;">'#50672#52264#49688#45817'<' +
          '/span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        
          '            <p align="center"><span style="font-size:9pt;">'#49440#53469#51201#48373#51648 +
          #49688#45817'</span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        
          '            <p align="center"><span style="font-size:9pt;">'#44553#50668#51312#51221#50529 +
          '</span></p></th>          '
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        
          '          <th width="100" height="76" rowspan="4" nowrap bgcolor' +
          '="#eeeeee" style="border-top-width:2; border-right-width:2; bord' +
          'er-bottom-width:2; border-left-width:2; border-color:black; bord' +
          'er-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;">'#44553#50668#52509#50529'<' +
          '/span></p></th>'
        '        </tr>'
        '        <tr height="20">'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;"> <' +
          'span style="font-size:9pt;">'#51221#44592'/'#53945#48324#49345#50668'</span></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        '            <span style="font-size:9pt;"></span></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center" class="style2"><span style=""></sp' +
          'an></p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        '        </tr>'
        '        <tr height="20">'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;"> <' +
          'span style="font-size:9pt;"></span></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        '            <span style="font-size:9pt;"></span></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center" class="style2"><span style=""></sp' +
          'an></p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        '        </tr>'
        '        <tr height="20">'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:2; ' +
          'border-left-width:2; border-color:black; border-style:solid;"> '
        #9#9'  <span style="font-size:9pt;"></span></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:2; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:2; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        '            <span style="font-size:9pt;"></span></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:2; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:2; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:2; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:2; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        
          '          <th width="100" height="20" bgcolor="#eeeeee" style="b' +
          'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
          'border-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;"></spa' +
          'n></p></th>'
        '        </tr>'
        '        <tr height="20">'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:2; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;"> '
        #9#9'  <span style="font-size:9pt;">@PYMT_BON</span></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:2; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="font-si' +
          'ze:9pt;">&nbsp;@TVAC_BON</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:2; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        '            <span style="font-size:9pt;">@STVAC_BON</span></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:2; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="font-si' +
          'ze:9pt;">&nbsp;@NOREST_ALW</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:2; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="font-si' +
          'ze:9pt;">&nbsp;@WFARE_ALW</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:2; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="font-si' +
          'ze:9pt;">&nbsp;@OTHER_PY3</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:2; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="">&nbsp' +
          ';</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:2; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="font-si' +
          'ze:9pt;">&nbsp;</span></p></td>'
        
          '          <td width="100" height="77" rowspan="4" align="right" ' +
          'style="border-top-width:1; border-right-width:2; border-bottom-w' +
          'idth:2; border-left-width:2; border-color:black; border-style:so' +
          'lid;">'
        
          '            <p align="right"><span style="font-size:9pt;">@PY_T_' +
          'SUM</span></p></td>'
        '        </tr>'
        '        <tr height="20">'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;"> <span' +
          ' style="font-size:9pt;">&nbsp;@BNS</span></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="font-si' +
          'ze:9pt;">&nbsp;</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        '            <span style="font-size:9pt;">&nbsp;</span></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="font-si' +
          'ze:9pt;">&nbsp;</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="font-si' +
          'ze:9pt;">&nbsp;</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="font-si' +
          'ze:9pt;">&nbsp;</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="font-si' +
          'ze:9pt;">&nbsp;</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="font-si' +
          'ze:9pt;">&nbsp;</span></p></td>'
        '        </tr>'
        '        <tr height="20">'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;"> <span' +
          ' style="font-size:9pt;">&nbsp;</span></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="font-si' +
          'ze:9pt;">&nbsp;</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        '            <span style="font-size:9pt;">&nbsp;</span></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="font-si' +
          'ze:9pt;">&nbsp;</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="font-si' +
          'ze:9pt;">&nbsp;</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="font-si' +
          'ze:9pt;">&nbsp;</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="font-si' +
          'ze:9pt;">&nbsp;</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="font-si' +
          'ze:9pt;">&nbsp;</span></p></td>'
        '        </tr>'
        '        <tr height="20">'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:2; bord' +
          'er-left-width:2; border-color:black; border-style:solid;"> <span' +
          ' style="font-size:9pt;">&nbsp;</span></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:2; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="font-si' +
          'ze:9pt;">&nbsp;</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:2; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        '            <span style="font-size:9pt;">&nbsp;</span></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:2; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="font-si' +
          'ze:9pt;">&nbsp;</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:2; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="font-si' +
          'ze:9pt;">&nbsp;</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:2; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="font-si' +
          'ze:9pt;">&nbsp;</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:2; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="font-si' +
          'ze:9pt;">&nbsp;</span></p></td>'
        
          '          <td width="100" height="20" align="right" style="borde' +
          'r-top-width:1; border-right-width:2; border-bottom-width:2; bord' +
          'er-left-width:2; border-color:black; border-style:solid;">'
        
          '            <p align="right" class="style3"><span style="font-si' +
          'ze:9pt;">&nbsp;</span></p></td>'
        '        </tr>'
        '      </table></td>'
        '    </tr>'
        '    <tr>'
        '      <td>&nbsp;</td>'
        '    </tr>'
        '    <tr>'
        
          '      <td><table width="920" cellspacing="0" style="border-colla' +
          'pse:collapse;">'
        '        <tr height="20">'
        
          '          <td width="20" rowspan="8" bgcolor="black" style="bord' +
          'er-top-width:1; border-right-width:2; border-bottom-width:1; bor' +
          'der-left-width:1; border-color:black; border-style:solid;">'
        
          '            <p align="center"><span style="font-size:9pt;"><font' +
          ' color="white">&nbsp;'#44277' </font></span></p>'
        
          '            <p align="center"><span style="font-size:9pt;"><font' +
          ' color="white">&nbsp;'#51228' </font></span></p>'
        
          '            <p align="center"><span style="font-size:9pt;"><font' +
          ' color="white">&nbsp;'#45236'</font></span></p>'
        
          '            <p align="center"><span style="font-size:9pt;"><font' +
          ' color="white">&nbsp;'#50669'</font></span></p></td>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;">'#44256#50857#48372#54744'</span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;">'#44049#44540#49464'</span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;">'#44592#53440#44277#51228'</span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;"></span></p></th>'
        
          '          <th width="100" height="76" rowspan="4" nowrap bgcolor' +
          '="#eeeeee" style="border-top-width:3; border-right-width:1; bord' +
          'er-bottom-width:2; border-left-width:2; border-color:black; bord' +
          'er-style:solid;">'
        
          '            <p><span style="font-size:9pt;">'#44277' '#51228' '#50529' '#44228'</span></p></' +
          'th>'
        
          '          <th width="100" height="76" rowspan="4" nowrap bgcolor' +
          '="#eeeeee" style="border-top-width:3; border-right-width:2; bord' +
          'er-bottom-width:2; border-left-width:1; border-color:black; bord' +
          'er-style:solid;">'
        
          '            <p><span style="font-size:9pt;">'#49892' '#49688' '#47161' '#50529'</span></p></' +
          'th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:0; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;"> '
        
          '             <p><span style="font-size:9pt;">&nbsp</span></p></t' +
          'h>            '#9
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:0; border-bottom-wi' +
          'dth:1; border-left-width:0; border-color:black; border-style:sol' +
          'id;">'
        
          '            <p><span style="font-size:9pt;">'#8251' '#49328#52636#44540#44144'</span></p></t' +
          'h>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:2; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:0; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;"></span></p></th>'
        '        </tr>'
        '        <tr height="20">'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;">'#44148#44053#48372#54744'</span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;">'#51452#48124#49464'</span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        
          '            <p><span style="font-size:9pt;">'#52292#44428#50517#47448#44552'</span></p></th' +
          '>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;"></span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;">'#49688#45225#44592#44036'</span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;">'#49688#45225#50529'</span></p></th>'
        
          '          <th width="100" nowrap bgcolor="#eeeeee" style="border' +
          '-top-width:1; border-right-width:2; border-bottom-width:1; borde' +
          'r-left-width:2; border-color:black; border-style:solid;">'
        '            <p><span style="font-size:9pt;">'#48708#44256'</span></p></th>'
        '        </tr>'
        '        <tr height="20">'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        
          '            <p><span style="font-size:9pt;">'#51109#44592#50836#50577#48372#54744'</span></p></t' +
          'h>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;"></span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;"></span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size: 9pt"></span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        
          '            <p><span style="font-size:9pt;">&nbsp;</span></p></t' +
          'h>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:1; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;"></span></p></th>'
        
          '          <th width="100" nowrap bgcolor="#eeeeee" style="border' +
          '-top-width:1; border-right-width:2; border-bottom-width:1; borde' +
          'r-left-width:2; border-color:black; border-style:solid;">'
        '            <p>&nbsp;</p></th>'
        '        </tr>'
        '        <tr height="20">'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:2; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;">'#44397#48124#50672#44552'</span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:2; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;"></span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:2; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;"></span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:2; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;"></span></p></th>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:2; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        
          '            <p><span style="font-size:9pt;">&nbsp;</span></p></t' +
          'h>'
        
          '          <th width="100" height="20" nowrap bgcolor="#eeeeee" s' +
          'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
          'dth:2; border-left-width:2; border-color:black; border-style:sol' +
          'id;">'
        '            <p><span style="font-size:9pt;"></span></p></th>'
        
          '          <th width="100" nowrap bgcolor="#eeeeee" style="border' +
          '-top-width:1; border-right-width:2; border-bottom-width:2; borde' +
          'r-left-width:2; border-color:black; border-style:solid;">'
        '            <p>&nbsp;</p></th>'
        '        </tr>'
        '        <tr height="20">'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:2; border-right-width:2; border-bottom-width:' +
          '1; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        
          '            <p class="style3"><span style="font-size:9pt;">&nbsp' +
          ';@EMP_INS</span></p></td>'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:2; border-right-width:2; border-bottom-width:' +
          '1; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        
          '            <p class="style3"><span style="font-size:9pt;">&nbsp' +
          ';@CALC_GATAX</span></p></td>'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:2; border-right-width:2; border-bottom-width:' +
          '1; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        
          '            <p class="style3"><span style="font-size:9pt;">&nbsp' +
          ';@OTH_D_MN1</span></p></td>'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:2; border-right-width:2; border-bottom-width:' +
          '1; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        
          '            <p class="style3"><span style="font-size:9pt;">&nbsp' +
          ';</span></p></td>'
        
          '          <td width="100" height="77" rowspan="4" align="right" ' +
          'nowrap style="border-top-width:2; border-right-width:1; border-b' +
          'ottom-width:3; border-left-width:2; border-color:black; border-s' +
          'tyle:solid;">'
        
          '            <p class="style4"><span style="font-size:9pt;">&nbsp' +
          ';@D_MONY_SUM</span></p></td>'
        
          '          <td width="100" height="77" rowspan="4" align="right" ' +
          'nowrap style="border-top-width:2; border-right-width:2; border-b' +
          'ottom-width:3; border-left-width:1; border-color:black; border-s' +
          'tyle:solid;">'
        
          '            <p><span style="font-size:9pt;">@NETINCOM</span></p>' +
          '</td>            '#9
        
          '          <td width="100" height="20" align="center" nowrap styl' +
          'e="border-top-width:2; border-right-width:2; border-bottom-width' +
          ':1; border-left-width:2; border-color:black; border-style:solid;' +
          '"> '
        
          '            <p class="style3"><span style="font-size:9pt;">@RCT_' +
          'DTE</span></p></td>            '#9
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:2; border-right-width:2; border-bottom-width:' +
          '1; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        
          '            <p class="style4"><span style="font-size:9pt;">@RCT_' +
          'AMT</span></p></td>'
        
          '          <td width="100" align="left" nowrap style="border-top-' +
          'width:2; border-right-width:2; border-bottom-width:1; border-lef' +
          't-width:2; border-color:black; border-style:solid;">'
        
          '            <p class="style3"><span style="font-size:9pt;">@REMA' +
          'RK</span></p></td>'
        '        </tr>'
        '        <tr height="20">'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:1; border-right-width:2; border-bottom-width:' +
          '1; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        
          '            <p class="style3"><span style="font-size:9pt;">&nbsp' +
          ';@SPARE_2</span></p></td>'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:1; border-right-width:2; border-bottom-width:' +
          '1; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        
          '            <p class="style3"><span style="font-size:9pt;">&nbsp' +
          ';@CALC_RES</span></p></td>'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:1; border-right-width:2; border-bottom-width:' +
          '1; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        
          '            <p class="style3"><span style="font-size:9pt;">&nbsp' +
          ';@CREDIT_FS</span></p></td>'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:1; border-right-width:2; border-bottom-width:' +
          '1; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        
          '            <p class="style3"><span style="font-size:9pt;">&nbsp' +
          ';</span></p></td>'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:1; border-right-width:2; border-bottom-width:' +
          '1; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        
          '            <p><span style="font-size:9pt;">&nbsp;</span></p></t' +
          'd>'
        
          '          <td width="100" height="20" align="center" nowrap styl' +
          'e="border-top-width:1; border-right-width:2; border-bottom-width' +
          ':1; border-left-width:2; border-color:black; border-style:solid;' +
          '">'
        
          '            <p class="style3"><span style="font-size:9pt;">&nbsp' +
          ';</span></p></td>'
        
          '          <td width="100" align="center" nowrap style="border-to' +
          'p-width:1; border-right-width:2; border-bottom-width:1; border-l' +
          'eft-width:2; border-color:black; border-style:solid;">'
        
          '            <p class="style3"><span style="font-size:9pt;">&nbsp' +
          ';</span></p></td>'
        '        </tr>'
        '        <tr height="20">'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:1; border-right-width:2; border-bottom-width:' +
          '1; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        
          '            <p class="style3"><span style="font-size:9pt;">&nbsp' +
          ';@SPARE_1</span></p></td>'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:1; border-right-width:2; border-bottom-width:' +
          '1; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        
          '            <p class="style3"><span style="font-size:9pt;">&nbsp' +
          ';</span></p></td>'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:1; border-right-width:2; border-bottom-width:' +
          '1; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        
          '            <p class="style3"><span style="font-size:9pt;">&nbsp' +
          ';</span></p></td>'
        
          '            <td width="100" height="20" align="right" nowrap sty' +
          'le="border-top-width:1; border-right-width:2; border-bottom-widt' +
          'h:1; border-left-width:2; border-color:black; border-style:solid' +
          ';"> '
        
          '              <p class="style3"><span style="font-size:9pt;">&nb' +
          'sp;</span></p></td>'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:1; border-right-width:2; border-bottom-width:' +
          '1; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        
          '            <p><span style="font-size:9pt;">&nbsp;</span></p></t' +
          'd>'
        
          '          <td width="100" height="20" align="center" nowrap styl' +
          'e="border-top-width:1; border-right-width:2; border-bottom-width' +
          ':1; border-left-width:2; border-color:black; border-style:solid;' +
          '">'
        
          '            <p class="style3"><span style="font-size:9pt;">&nbsp' +
          ';</span></p></td>'
        
          '          <td width="100" align="center" nowrap style="border-to' +
          'p-width:1; border-right-width:2; border-bottom-width:1; border-l' +
          'eft-width:2; border-color:black; border-style:solid;">'
        
          '            <p><span style="font-size:9pt;">&nbsp;</span></p></t' +
          'd>'
        '        </tr>'
        '        <tr height="20">'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:1; border-right-width:2; border-bottom-width:' +
          '2; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        
          '            <p class="style3"><span style="font-size:9pt;">&nbsp' +
          ';@NPEN_MONY</span></p></td>'
        
          '          <td width="100" height="20" align="right" nowrap style' +
          '="border-top-width:1; border-right-width:2; border-bottom-width:' +
          '2; border-left-width:2; border-color:black; border-style:solid;"' +
          '>'
        
          '            <p class="style3"><span style="font-size:9pt;">&nbsp' +
          ';</span></p></td>'
        
          '          <td width="100" style="border-top-width:1; border-righ' +
          't-width:2; border-bottom-width:2; border-left-width:2; border-co' +
          'lor:black; border-style:solid;" height="20" align="right" nowrap' +
          '>'
        
          '            <p class="style3"><span style="font-size:9pt;">&nbsp' +
          ';</span></p></td>'
        
          '            <td width="100" style="border-top-width:1; border-ri' +
          'ght-width:2; border-bottom-width:2; border-left-width:2; border-' +
          'color:black; border-style:solid;" height="20" align="right" nowr' +
          'ap> '
        
          '              <p class="style3"><span style="font-size:9pt;">&nb' +
          'sp;</span></p></td>'
        
          '          <td width="100" style="border-top-width:1; border-righ' +
          't-width:2; border-bottom-width:2; border-left-width:2; border-co' +
          'lor:black; border-style:solid;" height="20" align="right" nowrap' +
          '>'
        
          '            <p><span style="font-size:9pt;">&nbsp;</span></p></t' +
          'd>'
        
          '          <td width="100" style="border-top-width:1; border-righ' +
          't-width:2; border-bottom-width:2; border-left-width:2; border-co' +
          'lor:black; border-style:solid;" height="20" align="center" nowra' +
          'p>'
        
          '            <p class="style3"><span style="font-size:9pt;">&nbsp' +
          ';</span></p></td>'
        
          '          <td width="100" style="border-top-width:1; border-righ' +
          't-width:2; border-bottom-width:2; border-left-width:2; border-co' +
          'lor:black; border-style:solid;" align="center" nowrap>'
        
          '            <p><span style="font-size:9pt;">&nbsp;</span></p></t' +
          'd>'
        '        </tr>'
        '      </table></td>'
        #9'</tr>'
        '    <tr>'
        #9'<!-- '#51064#45236#47704#53944' '#49324#51060#46916#44592' '#44036#44201#51648#51221' 106-->'
        
          '      <td height="106" valign="bottom"><table width="913" height' +
          '="42" border="0" cellpadding="0" cellspacing="0">'
        '        <tr>'
        '          <td height="29" colspan="2"> @DOC </td>'
        
          '          <td width="286" rowspan="2"> <div align="center"><img ' +
          'src="http://www.sdh.go.kr/img/logo.gif" width="255" height="49">' +
          '</div></td>'
        '        </tr>'
        '        <tr>'
        '          <td width="291">'#51008#54665#44396#51340#48264#54840' : @PY_BOOK_1 </td>'
        
          '          <td width="336" height="13"><strong><em>'#44480#54616#51032' '#45432#44256#50640' '#51652#49900#51004#47196' '#44048 +
          #49324#46300#47549#45768#45796'. </em></strong></td>'
        '          </tr>'
        '      </table></td>'
        '    </tr>'
        '  </table>'
        '</div>'
        '</body>'
        ''
        '</html>'
        ''
        '')
      ScrollBars = ssBoth
      TabOrder = 3
      Visible = False
    end
    object rec_jobtype_1: TMemo
      Left = -1
      Top = 3
      Width = 209
      Height = 47
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      Lines.Strings = (
        '<!-- rec_jobtype_1 '#51068#48152#51649'-->'
        '<!doctype html>'
        '<html lang="ko" data-dark="false">'
        '  <head> '
        
          '    <!-- meta http-equiv="content-type" content="text/html; char' +
          'set=euc-kr" /-->'
        
          '    <!-- meta http-equiv="Content-Type" content="text/html; char' +
          'set=UTF-8" -->'
        
          '    <meta http-equiv="Content-Type" content="text/html; charset=' +
          'euc-kr">'
        '    <meta name="robots" content="index,nofollow"> '
        ''
        '    <title>'#44553#50668#47749#49464#49436'</title>'
        '<style type="text/css">'
        '  table.pay  {'
        '    background: white;'
        '    font-size: 8pt;'
        '   }'
        '  table.pay th    {'
        '    font-size: 9pt; font-weight: bold;'
        '    padding:5px 0px;'
        '    background-color: #4E4E4E;'
        '    color: white'
        '   }'
        '  table.pay td    {'
        '  '#9
        '    padding-top: 5px;'
        '    padding-bottom: 2px;'
        '   }'
        '  '
        '  table.pay td.ctx    {'
        '  '#9'text-align:right;'
        '    padding-right:25px;'
        '    background-color: white;'
        '   }'
        '   '
        '  table.pay td.ctx1    {'
        '  '#9'text-align:right;'
        '    padding-right:5px;'
        '    background-color: white;'
        '   }'
        ''
        '  table.pay td.ctx2    {'
        '    padding-right:0px;'
        '    background-color: white;'
        '   }'
        '  '
        '  td.pay_title    {'
        '  '#9'text-align:right;'
        '    font-weight: bold;'
        '    padding-right:10px;'
        '    background-color: #EEDEEE'
        '   }'
        '   '
        '  td.wrk_title    {'
        '    font-weight: bold;'
        '    padding-left:10px;'
        '    background-color: #E0ECEE'
        '   }'
        '   '
        '  .ct_header{font-size: 18pt; font-weight: bold; }'
        '  .ct_title {font-size: 9pt; font-weight: bold; }'
        '  '
        '  .tmg {padding-left: 10pt; }'
        '  '
        '  td span    {'
        '    font-size: 7pt;'
        '    padding-left:10px;'
        '  }'
        ''
        '</style>'
        '</head>'
        
          '<body bgcolor="white" text="black" link="blue" vlink="purple" al' +
          'ink="red">'
        '<div align="center">'
        '<table width="700" border="0" cellpadding="0" cellspacing="0">'
        '  <tr><td width="700" align="left"><div align="left"></div>'
        
          '    <table width="99%" height="79" border="0" cellpadding="0" ce' +
          'llspacing="0">'
        
          '      <tr><td width="672" height="79" align="center" nowrap clas' +
          's="ct_header">@YEAR'#45380' &nbsp;@M'#50900' '#44553#50668' '#51648#44553' '#47749#49464#49436'</td></tr>'
        '      </table></td></tr>'
        ''
        '  <tr><td>'
        
          '    <table width="673" border="0" cellpadding="2" cellspacing="0' +
          '">'
        '        <tr>'
        
          '          <td width="79" align="center" class="ct_title">'#44060#51064' '#48264#54840'</' +
          'td>'
        '          <td width="140" align="left" class="ct_title">@ID</td>'
        
          '          <td width="70" align="center" class="ct_title">'#49457'&nbsp;' +
          '&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;'#47749'</td>'
        '          <td width="118" align="left" class="ct_title">@NM</td>'
        
          '          <td width="77" align="center" class="ct_title">'#49548'&nbsp;' +
          '&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;'#49549'</td>'
        
          '    <td width="200" align="left" class="ct_title">@COST_UNT_NAME' +
          '</td>'
        
          '        </tr>                                                   ' +
          '             '
        
          '        <tr>                                                    ' +
          '             '
        
          '          <td width="79" align="center" class="ct_title">'#51649'&nbsp;' +
          '&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;'#51333'</td>'
        
          '          <td colspan="3" align="left" class="ct_title">@JOBTYPE' +
          '</td>'
        
          '          <td width="77" align="center" class="ct_title">'#51649'&nbsp;' +
          '&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;'#44553'</td>'
        
          '          <td width="200" align="left" class="ct_title">@POSRK</' +
          'td>'
        
          '        </tr>                                                   ' +
          '             '
        '    </table>'
        '    <br></td></tr>'
        '  <tr><td valign=top>'
        
          '    <table width="100%" border="0" cellpadding="0" cellspacing="' +
          '0">'
        '      <tr><td width=50% align=left valign=top rowspan=2>'
        
          '        <table class=pay  border="0" width=95% cellpadding="0" c' +
          'ellspacing="0">'
        
          '        '#9'<tr><th height=20 width="158">'#51648' '#44553' '#45236' '#50669'</th><th>'#51648' '#44553' '#50529'</th' +
          '></tr>'
        ''
        '          <tr><td class="pay_title">'#44592#48376#44553#50668'</td>'
        '    '#9#9#9#9#9'<td class="ctx">@PYMT_BON</td></tr>'
        ''
        '          <tr><td class="pay_title">'#51109#50528#51064#51652#47308'('#51648#50896')'#49688#45817'</td>'
        '    '#9#9#9#9#9'<td class="ctx">@OTH5_ALW</td></tr>'
        ''
        '          <tr><td class="pay_title">'#51649#51228#49688#45817'</td>'
        '    '#9#9#9#9#9'<td class="ctx">@DUTY_ALW</td></tr>'
        ''
        '          <tr><td class="pay_title">'#44032#51313#49688#45817'</td>'
        '    '#9#9#9#9#9'<td class="ctx">@FAMLY_ALW</td></tr>'
        ''
        '          <tr><td class="pay_title">'#49884#44036#50808#49688#45817'</td>'
        '    '#9#9#9#9#9'<td class="ctx">@OT_ALW</td></tr>'
        ''
        '          <tr><td class="pay_title">'#55092#51068#44540#47924#49688#45817'</td>'
        '    '#9#9#9#9#9'<td class="ctx">@HOLI_ALW</td></tr>'
        ''
        '          <tr><td class="pay_title">'#50672#50900#52264#49688#45817'</td>'
        '    '#9#9#9#9#9'<td class="ctx">@NOREST_ALW</td></tr>'
        ''
        '          <tr><td class="pay_title">'#54665#49324#51648#50896#49688#45817'</td>'
        '    '#9#9#9#9#9'<td class="ctx">@SDAY_ALW</td></tr>'
        ''
        '          <tr><td class="pay_title">'#49373#55092#44277#51228'</td>'
        '    '#9#9#9#9#9'<td class="ctx">@OTH_D_MN2</td></tr>'
        ''
        '          <tr><td class="pay_title">'#49457#44284#44553'</td>'
        '    '#9#9#9#9#9'<td class="ctx">@BNS</td></tr>'
        ''
        '          <tr><td class="pay_title">'#53945#48324#49345#50668'</td>'
        '    '#9#9#9#9#9'<td class="ctx">@SPC_BNS</td></tr>'
        ''
        '          <tr><td class="pay_title">'#47749#51208#54952#46020#48708'</td>'
        '    '#9#9#9#9#9'<td class="ctx">@TVAC_BON</td></tr>'
        ''
        '          <tr><td class="pay_title">'#50668#47492#55092#44032#48708'</td>'
        '    '#9#9#9#9#9'<td class="ctx">@STVAC_BON</td></tr>'
        ''
        '          <tr><td class="pay_title">'#49440#53469#51201#48373#51648'</td>'
        '    '#9#9#9#9#9'<td class="ctx">@WFARE_ALW</td></tr>'
        ''
        '          <tr><td class="pay_title">'#44592#48376#44553#50668#49548#44553#50529'</td>'
        '    '#9#9#9#9#9'<td class="ctx">@OTHER_PY3</td></tr>'
        ''
        '          <tr><td class="pay_title">'#49884#44036#50808' '#48143'<br>'#55092#51068#44540#47924#49688#45817#49548#44553#50529'</td>'
        '    '#9#9#9#9#9'<td class="ctx">&nbsp;</td></tr>'
        ''
        '          <tr><td class="pay_title">'#51109#44592#44540#49549#49688#45817'</td>'
        '    '#9#9#9#9#9'<td class="ctx">@LTERM_ALW</td></tr>'
        ''
        '          <tr><td class="pay_title">'#44201#47140#44552'</td>'
        '    '#9#9#9#9#9'<td class="ctx">@INCENTIVE</td></tr>'
        ''
        '          <tr><td class="pay_title">'#44592#53440#51032#49688#45817'</td>'
        '    '#9#9#9#9#9'<td class="ctx">@nchMNTR_ALW</td></tr>'
        ''
        '          <tr><td class="pay_title">'#51088#44592#44060#48156#48708'</td>'
        '    '#9#9#9#9#9'<td class="ctx">@SELF_DEVELOP</td></tr>'
        ''
        '          <tr><td class="pay_title">'#49345#50668#49688#45817'</td>'
        '    '#9#9#9#9#9'<td class="ctx">@BNS_ALW</td></tr>'
        '          <tr><td class="pay_title">&nbsp;</td>'
        '    '#9#9#9#9#9'<td class="ctx">&nbsp;</td></tr>'
        '          <tr><td class="pay_title">&nbsp;</td>'
        '    '#9#9#9#9#9'<td class="ctx">&nbsp;</td></tr>'
        '          <tr><td class="pay_title">&nbsp;</td>'
        '    '#9#9#9#9#9'<td class="ctx">&nbsp;</td></tr>'
        ''
        '          <tr><td height=120>&nbsp;</td>'
        '    '#9#9#9#9#9'<td>&nbsp;</td></tr>'
        ''
        
          '          <tr><td height=40 width="158" class="pay_title" style=' +
          '"border-top:solid 1px">'#44553#50668#52509#50529'</td>'
        
          '    '#9#9#9#9#9'<td class="ctx" style="border-top:solid 1px">@PY_T_SUM<' +
          '/td></tr>'
        '  </table></td>'
        '  '
        '      <td width=50% align=right valign=top>'
        
          '        <table class=pay border="0" width=95% cellpadding="0" ce' +
          'llspacing="0">'
        
          '        '#9'<tr><th height=20 width="158">'#44277' '#51228' '#45236' '#50669'</th><th>'#44277' '#51228' '#50529'</th' +
          '></tr>'
        ''
        '          <tr><td class="pay_title">'#49548#46301#49464'</td>'
        '    '#9#9#9#9#9'<td class="ctx">@CALC_GATAX</td></tr>'
        ''
        '          <tr><td class="pay_title">'#51452#48124#49464'</td>'
        '    '#9#9#9#9#9'<td class="ctx">@CALC_RES</td></tr>'
        ''
        '          <tr><td class="pay_title">'#44148#44053#48372#54744'</td>'
        '    '#9#9#9#9#9'<td class="ctx">@SPARE_2</td></tr>'
        ''
        '          <tr><td class="pay_title">'#51109#44592#50836#50577#48372#54744'</td>'
        '    '#9#9#9#9#9'<td class="ctx">@SPARE_1</td></tr>'
        ''
        '          <tr><td class="pay_title">'#44397#48124#50672#44552'</td>'
        '    '#9#9#9#9#9'<td class="ctx">@NPEN_MONY</td></tr>'
        ''
        '          <tr><td class="pay_title">'#44256#50857#48372#54744'</td>'
        '    '#9#9#9#9#9'<td class="ctx">@EMP_INS</td></tr>'
        ''
        '          <tr><td class="pay_title">'#52292#44428#50517#47448#44552'</td>'
        '    '#9#9#9#9#9'<td class="ctx">@CREDIT_FS</td></tr>'
        ''
        '          <tr><td class="pay_title">'#44592#53440#44277#51228'</td>'
        '    '#9#9#9#9#9'<td class="ctx">@OTH_D_MN1</td></tr>'
        ''
        '          <tr><td class="pay_title">'#44148#44053#48372#54744#50672#47568#51221#49328'</td>'
        '    '#9#9#9#9'<td class="ctx">&nbsp;</td></tr>'
        ''
        '          <tr><td class="pay_title">'#50672#47568#51221#49328#49548#46301#49464'</td>'
        '    '#9#9#9#9#9'<td class="ctx">@RETCOM_ALW</td></tr>'
        ''
        '          <tr><td class="pay_title">'#50672#47568#51221#49328#51452#48124#49464'</td>'
        '    '#9#9#9#9#9'<td class="ctx">@RETCOM_D_MN</td></tr>'
        ''
        '          <tr><td class="pay_title">&nbsp;</td>'
        '    '#9#9#9#9#9'<td class="ctx">&nbsp;</td></tr>'
        '          <tr><td class="pay_title">&nbsp;</td>'
        '    '#9#9#9#9#9'<td class="ctx">&nbsp;</td></tr>'
        '          <tr><td height=40 class="pay_title">'#44277#51228#50529#44228'</td>'
        '    '#9#9#9#9#9'<td class="ctx">@D_MONY_SUM</td></tr>'
        ''
        '          <tr><td height=5></td>'
        '    '#9#9#9#9#9'<td></td></tr>'
        ''
        
          '    '#9#9#9'<tr><td height=25 width="158" class="pay_title" style="bo' +
          'rder-top:solid 1px">'#49892#49688#47161#50529'</td>'
        
          '    '#9#9#9#9#9'<td class="ctx" style="border-top:solid 1px">@NETINCOM<' +
          '/td></tr>'
        ''
        '          <tr><td colspan=2>&nbsp;</td></tr>'
        '          <tr><td class="ctx2" colspan=2 >'
        
          '          '#9'<table width=100% height=100% border=0 cellpadding="0' +
          '" cellspacing="0">'
        
          '          '#9#9'<tr><td class="wrk_title tmg" colspan=4>'#51648#44553#51068' : @PAYDT' +
          ' </td></tr>'
        
          '          '#9#9'<tr><td class="wrk_title tmg" width=180px>'#49884#44036#50808#44540#47924'</td>' +
          '<td class="ctx1" width=100px>@#OT '#49884#44036'</td>'
        
          '          '#9#9#9#9'<td                       width=180px>&nbsp;</td><' +
          'td              width=100px>&nbsp;</td></tr>'
        '          '#9#9#9#9#9
        
          '          '#9'  <tr><td class="wrk_title tmg" width=180px>'#55092#51068#44540#47924'</td>' +
          '<td class="ctx1" width=100px>@#BT '#49884#44036'</td>'
        
          '          '#9#9#9#9'<td class="wrk_title tmg" width=180px>'#50556#44036#44540#47924'</td><td' +
          ' class="ctx1" width=100px>@#NT '#49884#44036'</td></tr>'
        '          '#9#9#9#9#9
        '          '#9'  <tr><td colspan=4><B>'#50672#51109#44540#47924#49688#45817' '#51648#44553#44592#51456' </B>: <BR>'
        
          '          '#9'  '#9'<span>&nbsp;'#49884#44036#50808#49688#45817' : '#53685#49345#51076#44552' '#247' 209('#49884#44036') '#215' 1.5('#44032#49328') '#215' '#49884#44036#50808 +
          #49884#44036'</span><BR/>'
        
          '          '#9'  '#9'<span>&nbsp;'#55092#51068#44540#47924#49688#45817': '#53685#49345#51076#44552' '#247' 209('#49884#44036') '#215' 1.5('#44032#49328') '#215' '#55092#51068#44540 +
          #47924#49884#44036'</span><BR/>'
        
          '          '#9'  '#9'<span>&nbsp;&nbsp;&nbsp;('#55092#51068#44540#47924' 8'#49884#44036' '#51060#49345#51032' '#44221#50864' 8'#49884#44036' '#52488#44284' '#49884#44036 +
          ' 2.0('#44032#49328')'#51201#50857')</span><BR/>'
        
          '          '#9'  '#9'<span>&nbsp;'#50556#44036#44540#47924#49688#45817': '#53685#49345#51076#44552' '#247' 209('#49884#44036') '#215' 1.5('#44032#49328') '#215' '#50556#44036#44540 +
          #47924#49884#44036'</span><BR/>'
        '          '#9#9#9#9'</td></tr>'
        '          '#9'</table>'
        '          </td></tr>'
        ''
        #9#9#9#9#9'<tr><td colspan=2>&nbsp;</td></tr>'
        
          '          <tr><td colspan=2 style="text-align:left">'#51008#54665#44396#51340#48264#54840' : @PY' +
          '_BOOK_1</td></tr>'
        '          <tr><td>&nbsp;</td>'
        '    <td>&nbsp;</td></tr>'
        '  </table></td>'
        '      </tr>'
        '      <tr><td valign=bottom align=center>'
        
          '        <table width=85% height=100% border=0 cellpadding="0" ce' +
          'llspacing="0">'
        
          '        <tr><td height=200 valign=top style="font-size:9pt;">@DO' +
          'C</td></tr>'
        '        <tr><td>&nbsp;</td></tr></table>'
        '    </table></td></tr>'
        ''
        '    <tr><td height=100>'
        
          '        <table width=100% height=100% border=0 cellpadding="0" c' +
          'ellspacing="0">'
        '        <tr><td>&nbsp;</td><td align=right>'
        
          '    <span style="font-size:8pt;"><strong><em>'#8251' '#44480#54616#51032' '#45432#44256#50640' '#51652#49900#51004#47196' '#44048#49324#46300#47549 +
          #45768#45796'.</em></strong></span><br><br>'
        
          '          <!-- img src="http://www.sdh.go.kr/img/logo.gif" width' +
          '="255" height="49" --></td></tr>'
        '        </table>'
        '    </td></tr>'
        '</table>'
        '</body>'
        '</html>')
      ScrollBars = ssBoth
      TabOrder = 2
      Visible = False
    end
    object rec_jobtype_10: TMemo
      Left = 63
      Top = 3
      Width = 170
      Height = 47
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      Lines.Strings = (
        
          '<!-- rec_jobtype_10 '#51068#48152#51649'('#49436#50872#45824#54617#44368#52824#44284#48337#50896' '#54028#44204#51649', '#54028#44204#51649' 17'#51068' '#44553#50668#47749#49464#49436'(SEND_GB = '#39 +
          'Y'#39'))-->'
        '<html><head>'
        
          '<meta http-equiv="content-type" content="text/html; charset=euc-' +
          'kr">'
        '<title>'#44553#50668#47749#49464#49436'</title>'
        '<style type="text/css">'
        '<!--'
        '.ct_header{font-size: 18pt; font-weight: bold; }'
        '.ct_title {font-size: 9pt; font-weight: bold; }'
        ''
        'table.pay  {'
        '  background: white;'
        '  font-size: 8pt;'
        ' }'
        'table.pay th    {'
        '  font-size: 9pt; font-weight: bold;'
        '  padding:5px 0px;'
        
          '  border-width=1px 1px 1px 1px; border-style=solid; border-color' +
          ': black;'
        '  background-color: #4E4E4E;'
        '  color: white'
        ' }'
        ''
        'table.pay td    {'
        '  text-align=right;'
        '  padding-top:4px;'
        ' }'
        ''
        'td.ctx    {'
        '  padding-right:45px;'
        
          '  border-width=0px 1px 1px 0px; border-style=solid; border-color' +
          ': black;'
        '  background-color: white;'
        ' }'
        ''
        'td.pay_title    {'
        '  font-weight: bold;'
        '  padding-right:10px;'
        
          '  border-width=0px 1px 1px 1px; border-style=solid; border-color' +
          ': black;'
        '  background-color: #EEDEEE'
        ' }'
        ''
        ''
        '-->'
        '</style>'
        '</head>'
        ''
        
          '<body bgcolor="white" text="black" link="blue" vlink="purple" al' +
          'ink="red">'
        '<div align="center">'
        '<table width="676" border="0" cellpadding="0" cellspacing="0">'
        '  <tr><td width="676" align="left"><div align="left"></div>'
        
          '         <table width="99%" height="79" border="0" cellpadding="' +
          '0" cellspacing="0">'
        
          '            <tr><td width="672" height="79" align="center" nowra' +
          'p class="ct_header">@YEAR'#45380' &nbsp;@M'#50900' '#44553#50668' '#51648#44553' '#47749#49464#49436'</td></tr>'
        '         </table>'
        '      </td>'
        '  </tr>'
        '  <tr><td>'
        
          '         <table width="673" border="0" cellpadding="2" cellspaci' +
          'ng="0">'
        '            <tr>'
        
          '              <td width="79" align="center" class="ct_title">'#44060#51064' ' +
          #48264#54840'</td>'
        
          '              <td width="140" align="left" class="ct_title">@ID<' +
          '/td>'
        
          '              <td width="70" align="center" class="ct_title">'#49457'&n' +
          'bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;'#47749'</td>'
        
          '              <td width="118" align="left" class="ct_title">@NM<' +
          '/td>'
        
          '              <td width="77" align="center" class="ct_title">'#49548'&n' +
          'bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;'#49549'</td>'
        
          '    '#9'     <td width="200" align="left" class="ct_title">@COST_UN' +
          'T_NAME</td>'
        
          '           </tr>                                                ' +
          '                '
        
          '           <tr>                                                 ' +
          '                '
        
          '             <td width="79" align="center" class="ct_title">'#51649'&nb' +
          'sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;'#51333'</td>'
        
          '             <td colspan="3" align="left" class="ct_title">@JOBT' +
          'YPE</td>'
        
          '             <td width="77" align="center" class="ct_title">'#51649'&nb' +
          'sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;'#44553'</td>'
        
          '             <td width="200" align="left" class="ct_title">@POSR' +
          'K</td>'
        
          '          </tr>                                                 ' +
          '               '
        '         </table>'
        '         <br>'
        '       </td>'
        '  </tr>'
        '  <tr><td valign=top>'
        
          '         <table width="100%" border="0" cellpadding="0" cellspac' +
          'ing="0">'
        '            <tr><td width=50% align=left valign=top rowspan=2>'
        
          '                  <table class=pay width=95% cellpadding="0" cel' +
          'lspacing="0">'
        '                     <tr>'
        #9'                       <th height=20 width="158">'#51648' '#44553' '#45236' '#50669'</th>'
        #9'                       <th>'#51648' '#44553' '#50529'</th></tr>'
        '                     <tr><td class="pay_title">'#44592#51456#44592#48376#44553'</td>'
        #9'                       <td class="ctx">@PYMT_BON</td>'
        #9'                   </tr>'
        '                      <tr><td class="pay_title">&nbsp;</td>'
        #9'                        <td class="ctx">&nbsp;</td>'
        #9'                    </tr>'#9'                   '
        '                     <tr><td class="pay_title">'#45733#47141#44553'</td>'
        '                         <td class="ctx">@nchSPEC_ALW</td>'
        '                     </tr>'
        '                     <tr><td class="pay_title">'#51312#51221#44553'</td>'
        #9'                       <td class="ctx">@nchOTH1_ALW</td>'
        #9'                   </tr>'
        '                      <tr><td class="pay_title">&nbsp;</td>'
        #9'                        <td class="ctx">&nbsp;</td>'
        #9'                    </tr>'#9'                   '
        '                     <tr><td class="pay_title">'#51221#44592#49345#50668'</td>'
        #9'                       <td class="ctx">@BNS</td>'
        #9'                   </tr>'
        '                     <tr><td class="pay_title">'#53945#48324#49345#50668'</td>'
        #9'                       <td class="ctx">@SPC_BNS</td>'
        #9'                   </tr>'
        '                     <tr><td class="pay_title">'#47749#51208#54952#46020#48708'</td>'
        #9'                       <td class="ctx">@TVAC_BON</td>'
        #9'                   </tr>'
        '                     <tr><td class="pay_title">'#54952#46020#55092#44032#48708'</td>'
        #9'                       <td class="ctx">@nchTVAC_BON</td>'
        #9'                   </tr>'
        '                      <tr><td class="pay_title">'#51649#52293#49688#45817'</td>'
        #9'                        <td class="ctx">@DUTY_ALW</td>'
        #9'                    </tr>'
        '                      <tr><td class="pay_title">'#50629#47924#51648#50896#48708'</td>'
        #9'                        <td class="ctx">@nchSP_C_ALW</td>'
        #9'                    </tr>'
        '                      <tr><td class="pay_title">'#50629#47924#48372#51312#48708'</td>'
        #9'                        <td class="ctx">@nchPRMT_ALW</td>'
        #9'                    </tr>'
        '                      <tr><td class="pay_title">'#44032#44228#51648#50896#48708'</td>'
        #9'                        <td class="ctx">@nchPTRAIN_MN</td>'
        #9'                    </tr>'
        '                      <tr><td class="pay_title">'#44553#49885#48372#51312#48708'</td>'
        #9'                        <td class="ctx">@nchMEAL_SPRT_M</td>'
        #9'                    </tr>'
        '                      <tr><td class="pay_title">'#44368#53685#48372#51312#48708'</td>'
        #9'                        <td class="ctx">@nchTRAF_SPRT_M</td>'
        #9'                    </tr>'
        '                      <tr><td class="pay_title">'#44032#51313#49688#45817'</td>'
        #9'                        <td class="ctx">@FAMLY_ALW</td>'
        #9'                    </tr>'
        '                      <tr><td class="pay_title">'#51109#44592#44540#49549#49688#45817'</td>'
        #9'                        <td class="ctx">@LTERM_ALW</td>'
        #9'                    </tr>'
        '                      <tr><td class="pay_title">'#44592#53440#51032#49688#45817'</td>'
        #9'                        <td class="ctx">@nchMNTR_ALW</td></tr>'
        '                      <tr><td class="pay_title">&nbsp;</td>'
        #9'                        <td class="ctx">&nbsp;</td></tr>'
        '                      <tr><td class="pay_title">&nbsp;</td>'
        #9'                        <td class="ctx">&nbsp;</td></tr>'
        '                      <tr><td class="pay_title">&nbsp;</td>'
        #9'                        <td class="ctx">&nbsp;</td></tr>'
        '                      <tr><td class="pay_title">&nbsp;</td>'
        #9'                        <td class="ctx">&nbsp;</td></tr>'
        '                      <tr><td class="pay_title">&nbsp;</td>'
        #9'                        <td class="ctx">&nbsp;</td></tr>'
        '                      <tr><td height=120>&nbsp;</td>'
        #9'                        <td>&nbsp;</td></tr>'
        
          '                      <tr><td height=40 width="158" class="pay_t' +
          'itle" style="border-top:solid 1px">'#44553#50668#52509#50529'</td>'
        
          #9'                        <td class="ctx" style="border-top:solid' +
          ' 1px">@PY_T_SUM</td>'
        #9'                    </tr>'
        #9'                </table>'
        #9'              </td>'
        '                <td width=50% align=right valign=top>'
        
          '                  <table class=pay width=95% cellpadding="0" cel' +
          'lspacing="0">'
        '                      <tr><th height=20 width="158">'#44277' '#51228' '#45236' '#50669'</th>'
        #9'                        <th>'#44277' '#51228' '#50529'</th>'
        #9'                    </tr>'
        '                      <tr><td class="pay_title">'#49548#46301#49464'</td>'
        #9'                        <td class="ctx">@CALC_GATAX</td></tr>'
        '                      <tr><td class="pay_title">'#51452#48124#49464'</td>'
        #9'                        <td class="ctx">@CALC_RES</td>'
        #9'                    </tr>'
        '                      <tr><td class="pay_title">&nbsp;</td>'
        #9'                        <td class="ctx">&nbsp;</td>'
        #9'                    </tr>'#9'                      '
        '                      <tr><td class="pay_title">'#44148#44053#48372#54744'</td>'
        #9'                        <td class="ctx">@nchCAREINS_MN</td>'
        #9'                    </tr>'
        '                      <tr><td class="pay_title">'#44256#50857#48372#54744'</td>'
        #9'                        <td class="ctx">@EMP_INS</td>'
        #9'                    </tr>'
        '                      <tr><td class="pay_title">'#49324#54617#50672#44552'</td>'
        #9'                        <td class="ctx">@NPEN_MONY</td>'
        #9'                    </tr>'
        '                      <tr><td class="pay_title">&nbsp;</td>'
        #9'                        <td class="ctx">&nbsp;</td>'
        #9'                    </tr>'#9'  '
        '                      <tr><td class="pay_title">'#44368#50896#44277#51228#44552'</td>'
        #9'                        <td class="ctx">@nchTEACH_MN</td>'
        #9'                    </tr>'
        '                      <tr><td class="pay_title">'#44368#50896#44277#51228#45824#52636'</td>'
        #9'                        <td class="ctx">@nchTEACH_LND</td></tr>'
        '                      <tr><td class="pay_title">'#45432#51312#54924#48708'</td>'
        #9'                        <td class="ctx">@nchUNFEE_DED</td>'
        #9'                    </tr>'
        '                      <tr><td class="pay_title">&nbsp;</td>'
        #9'                        <td class="ctx">&nbsp;</td>'
        #9'                    </tr>'#9'                      '
        '                      <tr><td class="pay_title">'#50672#47568#51221#49328#49548#46301#49464'</td>'
        #9'                        <td class="ctx">@RETCOM_ALW</td>'
        #9'                    </tr>'
        '                      <tr><td class="pay_title">'#50672#47568#51221#49328#51452#48124#49464'</td>'
        #9'                        <td class="ctx">@RETCOM_D_MN</td>'
        #9'                    </tr>'
        '                      <tr><td class="pay_title">&nbsp;</td>'
        #9'                        <td class="ctx">&nbsp;</td>'
        #9'                    </tr>'
        '                      <tr><td class="pay_title">&nbsp;</td>'
        #9'                        <td class="ctx">&nbsp;</td>'
        #9'                    </tr>'
        '                   '#9'                    '
        
          '                      <tr><td height=40 class="pay_title">'#44277#51228#50529#44228'</' +
          'td>'
        #9'                        <td class="ctx">@D_MONY_SUM</td>'
        #9'                    </tr>'
        '                      <tr><td height=20>&nbsp;</td>'
        #9'                        <td>&nbsp;</td>'
        #9'                    </tr>'
        
          '                  '#9'  <tr><td height=40 width="158" class="pay_ti' +
          'tle" style="border-top:solid 1px">'#49892#49688#47161#50529'</td>'
        
          #9'                        <td class="ctx" style="border-top:solid' +
          ' 1px">@NETINCOM</td>'
        #9'                    </tr>'
        '                      <tr><td>&nbsp;</td>'
        #9'                        <td>&nbsp;</td>'
        #9'                    </tr>'
        
          '                      <tr><td colspan=2 style="text-align:left">' +
          #51008#54665#44396#51340#48264#54840' : @PY_BOOK_1</td>'
        '                      </tr>'
        '                      <tr><td>&nbsp;</td>'
        #9'                        <td>&nbsp;</td>'
        #9'                    </tr>'
        #9'                </table>'
        #9'              </td>'
        '           </tr>'
        '           <tr><td valign=bottom align=center>'
        
          '                 <table width=85% height=100% border=0 cellpaddi' +
          'ng="0" cellspacing="0">'
        
          '                    <tr><td height=200 valign=top style="font-si' +
          'ze:9pt;">@DOC</td>'
        '                    </tr>'
        '                 </table>'
        '         </table>'
        '       </td>'
        '  </tr>'
        '  <tr><td height=10>'
        
          '        <table width=100% height=100% border=0 cellpadding="0" c' +
          'ellspacing="0">'
        '           <tr><td align=right>'
        
          ' '#9'             <span style="font-size:8pt;"><strong><em>'#8251' '#44480#54616#51032' '#45432#44256 +
          #50640' '#51652#49900#51004#47196' '#44048#49324#46300#47549#45768#45796'.</em></strong></span><br><br>'
        
          '               <!-- img src="http://www.sdh.go.kr/img/logo.gif" ' +
          'width="255" height="49" --></td></tr>'
        '        </table>'
        '      </td>'
        '  </tr>'
        '</table>'
        '</body>'
        '</html>')
      ScrollBars = ssBoth
      TabOrder = 6
      Visible = False
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 272
    Width = 635
    Height = 45
    Hint = #44060#51064#48324' '#44553#50668' '#47749#49464#49436#50640' '#52636#47141#46112' '#45236#50857#51012' '#51077#47141#54616#49464#50836'.'
    Align = alBottom
    BevelInner = bvLowered
    ParentShowHint = False
    ShowHint = True
    TabOrder = 2
    object Label2: TLabel
      Left = 124
      Top = 12
      Width = 52
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Caption = #47700#49464#51648
      Color = clBlack
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object ed_Comment: TEdit
      Left = 177
      Top = 12
      Width = 380
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 200
      ParentFont = False
      TabOrder = 0
    end
    object cbxMsg: TComboBox
      Left = 13
      Top = 12
      Width = 98
      Height = 20
      Style = csDropDownList
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 12
      TabOrder = 1
      OnChange = cbxMsgChange
      Items.Strings = (
        #51204#52404
        #49345#50668#44552
        #53945#48324#49345#50668#44552
        #50672#50900#52264#49688#45817
        #47749#51208#55092#44032#48708
        #50668#47492#55092#44032#48708)
    end
    object rec_jobtype_1_backup: TMemo
      Left = 399
      Top = -10
      Width = 209
      Height = 47
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      Lines.Strings = (
        '<!-- rec_jobtype_1 '#51068#48152#51649'-->'
        '<html><head>'
        
          '<meta http-equiv="content-type" content="text/html; charset=euc-' +
          'kr">'
        '<title>'#44553#50668#47749#49464#49436'</title>'
        '<style type="text/css">'
        '<!--'
        '.ct_header{font-size: 18pt; font-weight: bold; }'
        '.ct_title {font-size: 9pt; font-weight: bold; }'
        ''
        'table.pay  {'
        '  background: white;'
        '  font-size: 8pt;'
        ' }'
        'table.pay th    {'
        '  font-size: 9pt; font-weight: bold;'
        '  padding:5px 0px;'
        
          '  border-width=1px 1px 1px 1px; border-style=solid; border-color' +
          ': black;'
        '  background-color: #4E4E4E;'
        '  color: white'
        ' }'
        ''
        'table.pay td    {'
        '  text-align=right;'
        '  padding-top:4px;'
        ' }'
        ''
        'td.ctx    {'
        '  padding-right:45px;'
        
          '  border-width=0px 1px 1px 0px; border-style=solid; border-color' +
          ': black;'
        '  background-color: white;'
        ' }'
        ''
        'td.pay_title    {'
        '  font-weight: bold;'
        '  padding-right:10px;'
        
          '  border-width=0px 1px 1px 1px; border-style=solid; border-color' +
          ': black;'
        '  background-color: #EEDEEE'
        ' }'
        ''
        ''
        '-->'
        '</style>'
        '</head>'
        ''
        
          '<body bgcolor="white" text="black" link="blue" vlink="purple" al' +
          'ink="red">'
        '<div align="center">'
        '<table width="676" border="0" cellpadding="0" cellspacing="0">'
        '  <tr><td width="676" align="left"><div align="left"></div>'
        
          '    <table width="99%" height="79" border="0" cellpadding="0" ce' +
          'llspacing="0">'
        
          '      <tr><td width="672" height="79" align="center" nowrap clas' +
          's="ct_header">@YEAR'#45380' &nbsp;@M'#50900' '#44553#50668' '#51648#44553' '#47749#49464#49436'</td></tr>'
        '      </table></td>'
        '  </tr>'
        '  <tr><td>'
        
          '    <table width="673" border="0" cellpadding="2" cellspacing="0' +
          '">'
        '        <tr>'
        
          '          <td width="79" align="center" class="ct_title">'#44060#51064' '#48264#54840'</' +
          'td>'
        '          <td width="140" align="left" class="ct_title">@ID</td>'
        
          '          <td width="70" align="center" class="ct_title">'#49457'&nbsp;' +
          '&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;'#47749'</td>'
        '          <td width="118" align="left" class="ct_title">@NM</td>'
        
          '          <td width="77" align="center" class="ct_title">'#49548'&nbsp;' +
          '&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;'#49549'</td>'
        
          #9'  <td width="200" align="left" class="ct_title">@COST_UNT_NAME<' +
          '/td>'
        
          '        </tr>                                                   ' +
          '             '
        
          '        <tr>                                                    ' +
          '             '
        
          '          <td width="79" align="center" class="ct_title">'#51649'&nbsp;' +
          '&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;'#51333'</td>'
        
          '          <td colspan="3" align="left" class="ct_title">@JOBTYPE' +
          '</td>'
        
          '          <td width="77" align="center" class="ct_title">'#51649'&nbsp;' +
          '&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;'#44553'</td>'
        
          '          <td width="200" align="left" class="ct_title">@POSRK</' +
          'td>'
        
          '        </tr>                                                   ' +
          '             '
        '    </table>'
        '    <br></td></tr>'
        '  <tr><td valign=top>'
        
          '    <table width="100%" border="0" cellpadding="0" cellspacing="' +
          '0">'
        '      <tr><td width=50% align=left valign=top rowspan=2>'
        
          '        <table class=pay width=95% cellpadding="0" cellspacing="' +
          '0"><tr>'
        #9'  <th height=20 width="158">'#51648' '#44553' '#45236' '#50669'</th>'
        #9'  <th>'#51648' '#44553' '#50529'</th></tr>'
        ''
        '          <tr><td class="pay_title">'#44592#48376#44553#50668'</td>'
        #9'  <td class="ctx">@PYMT_BON</td></tr>'
        ''
        '          <tr><td class="pay_title">'#51109#50528#51064#51652#47308'('#51648#50896')'#49688#45817'</td>'
        #9'  <td class="ctx">@OTH5_ALW</td></tr>'
        ''
        '          <tr><td class="pay_title">'#51649#51228#49688#45817'</td>'
        #9'  <td class="ctx">@DUTY_ALW</td></tr>'
        ''
        '          <tr><td class="pay_title">'#44032#51313#49688#45817'</td>'
        #9'  <td class="ctx">@FAMLY_ALW</td></tr>'
        ''
        '          <tr><td class="pay_title">'#49884#44036#50808#49688#45817'</td>'
        #9'  <td class="ctx">@OT_ALW</td></tr>'
        ''
        '          <tr><td class="pay_title">'#55092#51068#44540#47924#49688#45817'</td>'
        #9'  <td class="ctx">@HOLI_ALW</td></tr>'
        ''
        '          <tr><td class="pay_title">'#50672#50900#52264#49688#45817'</td>'
        #9'  <td class="ctx">@NOREST_ALW</td></tr>'
        ''
        '          <tr><td class="pay_title">'#54665#49324#51648#50896#49688#45817'</td>'
        #9'  <td class="ctx">@SDAY_ALW</td></tr>'
        ''
        '          <tr><td class="pay_title">'#49373#55092#44277#51228'</td>'
        #9'  <td class="ctx">@OTH_D_MN2</td></tr>'
        ''
        '          <tr><td class="pay_title">'#49457#44284#44553'</td>'
        #9'  <td class="ctx">@BNS</td></tr>'
        ''
        '          <tr><td class="pay_title">'#53945#48324#49345#50668'</td>'
        #9'  <td class="ctx">@SPC_BNS</td></tr>'
        ''
        '          <tr><td class="pay_title">'#47749#51208#54952#46020#48708'</td>'
        #9'  <td class="ctx">@TVAC_BON</td></tr>'
        ''
        '          <tr><td class="pay_title">'#50668#47492#55092#44032#48708'</td>'
        #9'  <td class="ctx">@STVAC_BON</td></tr>'
        ''
        '          <tr><td class="pay_title">'#49440#53469#51201#48373#51648'</td>'
        #9'  <td class="ctx">@WFARE_ALW</td></tr>'
        ''
        '          <tr><td class="pay_title">'#44592#48376#44553#50668#49548#44553#50529'</td>'
        #9'  <td class="ctx">@OTHER_PY3</td></tr>'
        ''
        '          <tr><td class="pay_title">'#49884#44036#50808' '#48143'<br>'#55092#51068#44540#47924#49688#45817#49548#44553#50529'</td>'
        #9'  <td class="ctx">&nbsp;</td></tr>'
        ''
        '          <tr><td class="pay_title">'#51109#44592#44540#49549#49688#45817'</td>'
        #9'  <td class="ctx">@LTERM_ALW</td></tr>'
        '          <tr><td class="pay_title">&nbsp;</td>'
        #9'  <td class="ctx">&nbsp;</td></tr>'
        '          <tr><td class="pay_title">&nbsp;</td>'
        #9'  <td class="ctx">&nbsp;</td></tr>'
        '          <tr><td class="pay_title">&nbsp;</td>'
        #9'  <td class="ctx">&nbsp;</td></tr>'
        ''
        '          <tr><td class="pay_title">&nbsp;</td>'
        #9'  <td class="ctx">&nbsp;</td></tr>'
        '          <tr><td class="pay_title">&nbsp;</td>'
        #9'  <td class="ctx">&nbsp;</td></tr>'
        '          <tr><td class="pay_title">&nbsp;</td>'
        #9'  <td class="ctx">&nbsp;</td></tr>'
        '          <tr><td class="pay_title">&nbsp;</td>'
        #9'  <td class="ctx">&nbsp;</td></tr>'
        ''
        '          <tr><td height=120>&nbsp;</td>'
        #9'  <td>&nbsp;</td></tr>'
        ''
        
          '          <tr><td height=40 width="158" class="pay_title" style=' +
          '"border-top:solid 1px">'#44553#50668#52509#50529'</td>'
        
          #9'  <td class="ctx" style="border-top:solid 1px">@PY_T_SUM</td></' +
          'tr>'
        #9'</table></td>'
        '      <td width=50% align=right valign=top>'
        
          '        <table class=pay width=95% cellpadding="0" cellspacing="' +
          '0"><tr>'
        #9'  <th height=20 width="158">'#44277' '#51228' '#45236' '#50669'</th>'
        #9'  <th>'#44277' '#51228' '#50529'</th></tr>'
        ''
        '          <tr><td class="pay_title">'#49548#46301#49464'</td>'
        #9'  <td class="ctx">@CALC_GATAX</td></tr>'
        ''
        '          <tr><td class="pay_title">'#51452#48124#49464'</td>'
        #9'  <td class="ctx">@CALC_RES</td></tr>'
        ''
        '          <tr><td class="pay_title">'#44148#44053#48372#54744'</td>'
        #9'  <td class="ctx">@SPARE_2</td></tr>'
        ''
        '          <tr><td class="pay_title">'#51109#44592#50836#50577#48372#54744'</td>'
        #9'  <td class="ctx">@SPARE_1</td></tr>'
        ''
        '          <tr><td class="pay_title">'#44397#48124#50672#44552'</td>'
        #9'  <td class="ctx">@NPEN_MONY</td></tr>'
        ''
        '          <tr><td class="pay_title">'#44256#50857#48372#54744'</td>'
        #9'  <td class="ctx">@EMP_INS</td></tr>'
        ''
        '          <tr><td class="pay_title">'#52292#44428#50517#47448#44552'</td>'
        #9'  <td class="ctx">@CREDIT_FS</td></tr>'
        ''
        '          <tr><td class="pay_title">'#44592#53440#44277#51228'</td>'
        #9'  <td class="ctx">@OTH_D_MN1</td></tr>'
        ''
        '          <tr><td class="pay_title">'#44148#44053#48372#54744#50672#47568#51221#49328'</td>'
        #9'  <td class="ctx">&nbsp;</td></tr>'
        ''
        '          <tr><td class="pay_title">'#50672#47568#51221#49328#49548#46301#49464'</td>'
        #9'  <td class="ctx">@RETCOM_ALW</td></tr>'
        ''
        '          <tr><td class="pay_title">'#50672#47568#51221#49328#51452#48124#49464'</td>'
        #9'  <td class="ctx">@RETCOM_D_MN</td></tr>'
        ''
        '          <tr><td class="pay_title">&nbsp;</td>'
        #9'  <td class="ctx">&nbsp;</td></tr>'
        '          <tr><td class="pay_title">&nbsp;</td>'
        #9'  <td class="ctx">&nbsp;</td></tr>'
        '          <tr><td height=40 class="pay_title">'#44277#51228#50529#44228'</td>'
        #9'  <td class="ctx">@D_MONY_SUM</td></tr>'
        ''
        '          <tr><td height=20>&nbsp;</td>'
        #9'  <td>&nbsp;</td></tr>'
        ''
        
          #9'  <tr><td height=40 width="158" class="pay_title" style="border' +
          '-top:solid 1px">'#49892#49688#47161#50529'</td>'
        
          #9'  <td class="ctx" style="border-top:solid 1px">@NETINCOM</td></' +
          'tr>'
        ''
        '          <tr><td>&nbsp;</td>'
        #9'  <td>&nbsp;</td></tr>'
        
          '          <tr><td colspan=2 style="text-align:left">'#51008#54665#44396#51340#48264#54840' : @PY' +
          '_BOOK_1</td></tr>'
        '          <tr><td>&nbsp;</td>'
        #9'  <td>&nbsp;</td></tr>'
        #9'</table></td>'
        '      </tr>'
        '      <tr><td valign=bottom align=center>'
        
          '        <table width=85% height=100% border=0 cellpadding="0" ce' +
          'llspacing="0">'
        
          '        <tr><td height=200 valign=top style="font-size:9pt;">@DO' +
          'C</td></tr>'
        '        <tr><td>&nbsp;</td></tr></table>'
        '    </table></td></tr>'
        ''
        '    <tr><td height=100>'
        
          '        <table width=100% height=100% border=0 cellpadding="0" c' +
          'ellspacing="0">'
        '        <tr><td>&nbsp;</td><td align=right>'
        
          ' '#9'  <span style="font-size:8pt;"><strong><em>'#8251' '#44480#54616#51032' '#45432#44256#50640' '#51652#49900#51004#47196' '#44048#49324#46300#47549 +
          #45768#45796'.</em></strong></span><br><br>'
        
          '          <img src="http://www.sdh.go.kr/img/logo.gif" width="25' +
          '5" height="49"></td></tr>'
        '        </table>'
        '    </td></tr>'
        '</table>'
        '</body>'
        '</html>')
      ScrollBars = ssBoth
      TabOrder = 2
      Visible = False
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 367
    Width = 635
    Height = 19
    Panels = <>
  end
  object Panel3: TPanel
    Left = 0
    Top = 12
    Width = 635
    Height = 11
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 3
    Visible = False
    object RzGroupBox1: TRzGroupBox
      Left = 216
      Top = 4
      Width = 330
      Height = 46
      FlatColor = clNavy
      FlatColorAdjustment = 130
      TabOrder = 0
      Visible = False
      object Label42: TLabel
        Left = 6
        Top = 22
        Width = 57
        Height = 12
        Alignment = taRightJustify
        AutoSize = False
        Caption = #51648#44553#53076#46300
      end
      object Label45: TLabel
        Left = 168
        Top = 22
        Width = 57
        Height = 12
        Alignment = taRightJustify
        AutoSize = False
        Caption = #51648#44553#48337#50896
      end
      object dblcbx_Pycd: TDBLookupComboBox
        Left = 65
        Top = 18
        Width = 91
        Height = 20
        Hint = 'Delete key'#47484' '#45572#47476#47732' '#44050#51060' Clear'#46121#45768#45796'.'
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'SMAGRP_CD'
        ListField = 'KOR_NM'
        ListSource = GBDMS.DS_Py_Kind
        ParentShowHint = False
        ShowHint = True
        TabOrder = 0
        OnClick = dblcbx_PycdClick
        OnKeyDown = dblcbx_PycdKeyDown
      end
      object dblcbx_Hospi_Cls: TDBLookupComboBox
        Left = 227
        Top = 18
        Width = 96
        Height = 20
        Hint = 'Delete key'#47484' '#45572#47476#47732' '#44050#51060' Clear'#46121#45768#45796'.'
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'CCD'
        ListField = 'CODNAME'
        ListSource = GBDMS.DataSource101
        ParentShowHint = False
        ShowHint = True
        TabOrder = 1
        OnClick = dblcbx_Hospi_ClsClick
        OnKeyDown = dblcbx_Hospi_ClsKeyDown
      end
    end
    object rg_Print_File: TRzRadioGroup
      Left = 103
      Top = -4
      Width = 206
      Height = 46
      Caption = ' '#52636#47141#45824#49345' FILE '
      Columns = 3
      Ctl3D = True
      FlatColor = clNavy
      FlatColorAdjustment = 130
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = []
      GradientColorStyle = gcsMSOffice
      ItemFrameColor = 8409372
      ItemHotTrack = True
      ItemHighlightColor = 2203937
      ItemIndex = 0
      Items.Strings = (
        #50900#44553#50668' '
        #49548#44553#48516' '
        #50672#50900#52264' ')
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 1
      Visible = False
      OnClick = rg_Jobtype1Click
    end
  end
  object rec_Total: TMemo
    Left = 114
    Top = 289
    Width = 209
    Height = 47
    ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
    Lines.Strings = (
      '<html>'
      ''
      '<head>'
      
        '<meta http-equiv="content-type" content="text/html; charset=euc-' +
        'kr">'
      '<title>'#44553#50668#47749#49464#49436'</title>'
      '<meta name="generator" content="Namo WebEditor v5.0">'
      '<meta name="namo_guide" content="h14">'
      '<style type="text/css">'
      '<!--'
      '.style2 {font-size: 9pt}'
      '.style3 {font-size: 7pt}'
      '.style12 {'
      #9'font-size: 18pt;'
      #9'font-weight: bold;'
      '}'
      '.style13 {font-size: 10pt}'
      '.style14 {font-size: 8pt}'
      '-->'
      '</style>'
      '</head>'
      ''
      
        '<body bgcolor="white" text="black" link="blue" vlink="purple" al' +
        'ink="red">'
      '<div align="center">'
      '<table width="676" border="0" cellpadding="0" cellspacing="0">'
      '  <tr>'
      '    <td width="676" align="left"><div align="left"></div>'
      
        '        <table width="99%" height="79" border="0" cellpadding="0' +
        '" cellspacing="0">'
      '          <tr>'
      
        '            <td width="672" height="79" nowrap><div align="cente' +
        'r" class="style12">'
      '              <p>@YEAR'#45380' &nbsp;@M'#50900' '#44553#50668' '#51648#44553' '#47749#49464#49436'</p>'
      '              </div></td>'
      '          </tr>'
      '      </table></td>'
      '  </tr>'
      '  <tr>'
      '    <td align=""><div align=""></div>'
      
        '    <table width="673" cellpadding="2" cellspacing="0" style="bo' +
        'rder-collapse:collapse;">'
      '        <tr>'
      
        '          <td width="79" style="border-width:0; border-color:bla' +
        'ck; border-style:solid;">'
      
        '            <p align="center" class="style2"><strong><span style' +
        '="">'#44060#51064' '#48264#54840'</span></strong></p></td>'
      
        '          <td width="140" align="left" class="style2" style="bor' +
        'der-width:0; border-color:black; border-style:solid;">'
      
        '            <p class="style2"><span class="style2"><strong><span' +
        ' style="">&nbsp;&nbsp;@ID</span></strong></span></p></td>'
      
        '          <td width="70" align="center" class="style2" style="bo' +
        'rder-width:0; border-color:black; border-style:solid;"><strong><' +
        'span style="">'#49457'&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;'#47749'</span></str' +
        'ong></td>'
      
        '          <td width="118" align="left" class="style2" style="bor' +
        'der-width:0; border-color:black; border-style:solid;"><span clas' +
        's="style2"><strong><span style="">&nbsp;&nbsp@NM</span></strong>' +
        '</span></td>'
      
        '          <td width="77" style="border-width:0; border-color:bla' +
        'ck; border-style:solid;" align="center">'
      
        '            <p class="style2"><strong><span style="">'#49548'&nbsp;&nbs' +
        'p;&nbsp;&nbsp;&nbsp;&nbsp;'#49549'</span></strong></p></td>'
      
        '          <td width="200" align="left" class="style2" style="bor' +
        'der-width:0; border-color:black; border-style:solid;">'
      
        '            <p class="style2"><span class="style2"><strong><span' +
        ' style="">&nbsp;&nbsp@COST_UNT_NAME</span></strong></span></td>'
      '        </tr>'
      '        <tr>'
      
        '          <td width="79" style="border-width:0; border-color:bla' +
        'ck; border-style:solid;" align="center">'
      
        '            <p class="style2"><strong><span style="">'#51649'&nbsp;&nbs' +
        'p;&nbsp;&nbsp;&nbsp;&nbsp;'#51333'</span></strong></p></td>'
      
        '          <td colspan="3" align="left" class="style2" style="bor' +
        'der-width:0; border-color:black; border-style:solid;">'
      
        '            <p class="style2"><strong><span style="">&nbsp;&nbsp' +
        '@JOBTYPE</span></strong></p></td>'
      
        '          <td width="77" style="border-width:0; border-color:bla' +
        'ck; border-style:solid;" align="center">'
      
        '            <p class="style2"><strong><span style="">'#44553'&nbsp;&nbs' +
        'p;&nbsp;&nbsp;&nbsp;&nbsp'#54840'</span></strong></p></td>'
      
        '          <td width="200" align="left" class="style2" style="bor' +
        'der-width:0; border-color:black; border-style:solid;">'
      
        '            <p class="style2"><strong><span style="">&nbsp;&nbsp' +
        '@POSRK / @PYSTEP</span></strong></p></td>'
      '        </tr>'
      '    </table>'
      '    <br></td>'
      '  </tr>'
      '  <tr>'
      
        '    <td><table width="674" cellspacing="0" style="border-collaps' +
        'e:collapse;">'
      '        <tr height="11">'
      
        '          <td width="154" nowrap bordercolor="#FFFFFF" bgcolor="' +
        'black" style="border-top-width:1; border-right-width:1; border-b' +
        'ottom-width:0; border-left-width:1; border-color:black; border-s' +
        'tyle:solid;" collspan="52">'
      
        '            <p align="center"><strong><span style="font-size:9pt' +
        ';"><font color="white">'#51648'&nbsp;'#44553'&nbsp;'#45236' '#50669'</font></span></strong><' +
        '/p>'
      
        '          <th width="158" height="20" nowrap bordercolor="#FFFFF' +
        'F" bgcolor="black" style="border-top-width:1; border-right-width' +
        ':1; border-bottom-width:0; border-left-width:1; border-color:bla' +
        'ck; border-style:solid;">'
      
        '            <p><span style="font-size:9pt;"><font color="white">' +
        #51648'&nbsp;'#44553'&nbsp;'#50529'</font></span></p>'
      
        '          <th width="34" height="20" nowrap  style="border-top-w' +
        'idth:0; border-right-width:2; border-bottom-width:0; border-left' +
        '-width:2; border-color:black; border-style:solid;">'
      '            <p align="center">&nbsp;</p></th>'
      
        '          <th width="158" height="20" nowrap bordercolor="#FFFFF' +
        'F" bgcolor="black" style="border-top-width:1; border-right-width' +
        ':1; border-bottom-width:1; border-left-width:1; border-color:bla' +
        'ck; border-style:solid;">'
      
        '            <p><span style="font-size:9pt;"><font color="white">' +
        #44277' '#51228' '#45236' '#50669'</font></span></p>'
      
        '          <th width="158" height="20" nowrap bordercolor="#FFFFF' +
        'F" bgcolor="black" style="border-top-width:1; border-right-width' +
        ':1; border-bottom-width:1; border-left-width:1; border-color:bla' +
        'ck; border-style:solid;">'
      
        '            <p><span style="font-size:9pt;"><font color="white">' +
        #44277'</font><font color="white">&nbsp;'#51228'&nbsp;'#50529'</font></span></p>    ' +
        '    </tr>'
      '        <tr height="11">'
      
        '          <th width="154" height="11" nowrap bgcolor="#eeeeee" s' +
        'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
        'dth:1; border-left-width:2; border-color:black; border-style:sol' +
        'id;"> <div align="right"><span style="font-size:8pt;">'#44592#48376#44553#50668'</span' +
        '></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@PYMT_BON</span></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"><d' +
        'iv align="right"><span style="font-size:8pt;">'#44049#44540#49464'</span></div></' +
        'th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@CALC_GATAX</span></div></td>'
      '        </tr>'
      '        <tr height="11">'
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#51221#44592#49345#50668'</span></div>' +
        '</th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@BNS</span></div></td>'
      
        '          <th width="34" height="11"  style="border-top-width:0;' +
        ' border-right-width:2; border-bottom-width:0; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"><d' +
        'iv align="right"><span style="font-size:8pt;">'#51452#48124#49464'</span></div></' +
        'th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@CALC_RES</span></div></td>'
      '        </tr>'
      '        <tr height="11">'
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#53945#48324#49345#50668'</span></div>' +
        '</th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"> <div align="right">' +
        '<span style="font-size:8pt;">@SPC_BNS</span></div></td>'
      
        '          <th width="34" height="11"  style="border-top-width:0;' +
        ' border-right-width:2; border-bottom-width:0; border-left-width:' +
        '2; border-color:black; border-style:solid;"> <div align="right">' +
        '<span style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"><d' +
        'iv align="right"><div align="right"><span style="font-size:8pt;"' +
        '>'#44148#44053#48372#54744'</span></div></th>'
      
        '          <td width="158" height="1" style="border-top-width:1; ' +
        'border-right-width:2; border-bottom-width:1; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><d' +
        'iv align="right"><span style="font-size:8pt;">@CAREINS_MN</span>' +
        '</div></td>'
      '        </tr>'
      '        <tr height="11">'
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#51221#44540#49688#45817'</span></div>' +
        '</th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@ATT_ALW</span></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"><d' +
        'iv align="right"><span style="font-size:8pt;">'#44397#48124#50672#44552'</span></div><' +
        '/th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@NPEN_MONY</span></div></td>'
      '        </tr>'
      '        <tr height="11">'
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#44592#47568#49688#45817'</span></div>' +
        '</th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@INCNTIV</span></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"><d' +
        'iv align="right"><span style="font-size:8pt;">'#44256#50857#48372#54744'</span></div><' +
        '/th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@EMP_INS</span></div></td>'
      '        </tr>'
      '        <tr height="11">'
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#44032#44228#51648#50896#48708'</span></div' +
        '></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@PTRAIN_MN</span></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"><d' +
        'iv align="right"><span style="font-size:8pt;">'#44368#50896#44277#51228'</span></div><' +
        '/th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@TEACH_MN</span></div></td>'
      '        </tr>'
      '        <tr height="11">'
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#54952#46020#55092#44032#48708'</span></div' +
        '></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@TVAC_BON</span></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"><d' +
        'iv align="right"><span style="font-size:8pt;">'#44368#50896#45824#52636#49345#54872'</span></div' +
        '></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@TEACH_LND</span></div></td>'
      '        </tr>'
      '        <tr height="11">'
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#45824#48124#51648#50896#48708'</span></div' +
        '></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@OTH1_ALW</span></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"><d' +
        'iv align="right"><span style="font-size:8pt;">'#47560#51012#44552#44256#49345#54872'</span></div' +
        '></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@VILBNK_RPY</span></div></td>'
      '        </tr>'
      '        <tr height="11">'
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#50629#47924#51648#50896#48708'</span></div' +
        '></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@SP_C_ALW</span></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"><d' +
        'iv align="right"><span style="font-size:8pt;">'#45432#46041#51312#54633#48708'</span></div>' +
        '</th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@UNFEE_DED</span></div></td>'
      '        </tr>'
      '        <tr height="11">'
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#50629#47924#48372#51312#48708'</span></div' +
        '></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@PRMT_ALW</span></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"><d' +
        'iv align="right"><span style="font-size:8pt;">'#51452#52264#48708'</span></div></' +
        'th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@PARKI_DED</span></div></td>'
      '        </tr>'
      '        <tr height="11">'
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#51649#52293#49688#45817'</span></div>' +
        '</th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@DUTY_ALW</span></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"><d' +
        'iv align="right"><span style="font-size:8pt;">'#51221#49328#50696#52824#44552'</span></div>' +
        '</th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@DEPOSIT</span></div></td>'
      '        </tr>'
      '        <tr height="11">'
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#51109#44592#44540#49549#49688#45817'</span></di' +
        'v></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@LTERM_ALW</span></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"><d' +
        'iv align="right"><span style="font-size:8pt;">'#52292#44428#50517#47448#44552'</span></div>' +
        '</th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@CREDIT_FS</span></div></td>'
      '        </tr>'
      '        <tr height="11">'
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#44032#44228#48372#51312#49688#45817'</span></di' +
        'v></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@LVSPRT_ALW</span></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"><d' +
        'iv align="right"><span style="font-size:8pt;">'#44368#49688#49345#51312#54924#48708'</span></div' +
        '></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@OTH_INLAB</span></div></td>'
      '        </tr>'
      '        <tr height="11">'
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#44592#49696#49688#45817'</span></div>' +
        '</th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@TECH_ALW</span></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"><d' +
        'iv align="right"><span style="font-size:8pt;">'#51204#44277#51032#54924#48708'</span></div>' +
        '</th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@OTH_TENNIS</span></div></td>'
      '        </tr>'
      '        <tr height="11">'
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#48324#51221#49688#45817'</span></div>' +
        '</th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@SPEC_ALW</span></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"><d' +
        'iv align="right"><span style="font-size:8pt;">'#54980#50896#54924#48708'</span></div><' +
        '/th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@LFUND_DED</span></div></td>'
      '        </tr>'
      '        <tr height="11">'
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#50948#54744#49688#45817'</span></div>' +
        '</th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@DNGR_ALW</span></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"><d' +
        'iv align="right"><span style="font-size:8pt;">'#54632#52632#54924#48708'</span></div><' +
        '/th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@HAMSU_DED</span></div></td>'
      '        </tr>'
      '        <tr height="11">'
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#44032#51313#49688#45817'</span></div>' +
        '</th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@FAMLY_ALW</span></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"><d' +
        'iv align="right"><span class="style14">'#45432#51312#44592#44552'</span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@CON_TRT_ALW</span></div></td>'
      '        </tr>'
      '        <tr height="11">'
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#52636#45225#49688#45817'</span></div>' +
        '</th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@MNTR_ALW</span></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"><d' +
        'iv align="right"><span style="font-size:8pt;"></span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></td>'
      '        </tr>'
      '        <tr height="11">'
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#44553#49885#48372#51312#48708'</span></div' +
        '></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@MEAL_SPRT_M</span></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"><d' +
        'iv align="right"><span style="font-size:8pt;"></span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></td>'
      '        </tr>'
      '        <tr height="11">'
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#44368#53685#48372#51312#48708'</span></div' +
        '></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@TRAF_SPRT_M</span></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"><d' +
        'iv align="right"><span style="font-size:8pt;"></span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></td>'
      '        </tr>'
      '        <tr height="11">'
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#51473#44256#54617#48708'</span></div>' +
        '</th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@TEEN_FEE</span></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"><d' +
        'iv align="right"><span style="font-size:8pt;"></span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></td>'
      '        </tr>'
      '        <tr height="11">'
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#45824#54617#54617#48708'</span></div>' +
        '</th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@UNIV_SPRT</span></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"><d' +
        'iv align="right"><span style="font-size:8pt;"></span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></td>'
      '        </tr>'
      '        <tr height="11">'
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#48708#49436#49688#45817'</span></div>' +
        '</th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@SEC_ALW</span></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="20" bgcolor="#eeeeee" rowspan=' +
        '"2" style="border-top-width:1; border-right-width:2; border-bott' +
        'om-width:1; border-left-width:2; border-color:black; border-styl' +
        'e:solid;"><div align="center" class="style13"><span style="font-' +
        'size:9pt;">'#44277#51228#50529#44228'</span></div></th>'
      
        '          <td width="158" height="20" rowspan="2" style="border-' +
        'top-width:1; border-right-width:2; border-bottom-width:1; border' +
        '-left-width:2; border-color:black; border-style:solid;"><div ali' +
        'gn="right"><span style="font-size:9pt;">@D_MONY_SUM</span></div>' +
        '</td>'
      '        </tr>'
      '        <tr height="11">'
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#45824#50864#49688#45817'</span></div>' +
        '</th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@DWOO_ALW</span></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      '        </tr>'
      '        <tr height="11">'
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#44048#49324#49688#45817'</span></div>' +
        '</th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@AUDT_ALW</span></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:0; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:0; border-bottom-width:0; border-left-width:' +
        '0; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:0; border-bottom-width:0; border-left-width:' +
        '0; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></td>'
      '        </tr>'
      '        <tr height="11">'
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#55092#51068#49688#45817'</span></div>' +
        '</th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@HOLI_ALW</span></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:0; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" style="border-top-width:0;' +
        ' border-right-width:0; border-bottom-width:1; border-left-width:' +
        '0; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:0;' +
        ' border-right-width:0; border-bottom-width:1; border-left-width:' +
        '0; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></td>'
      '        </tr>'
      '        <tr height="11">'
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#49884#44036#50808#49688#45817'</span></div' +
        '></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@OT_ALW</span></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="20" bgcolor="#eeeeee" rowspan=' +
        '"2" style="border-top-width:1; border-right-width:2; border-bott' +
        'om-width:1; border-left-width:2; border-color:black; border-styl' +
        'e:solid;"><div align="center" class="style13"><span style="font-' +
        'size:9pt;">'#49892#49688#47161#50529'</span></div></th>'
      
        '          <td width="158" height="20" rowspan="2" style="border-' +
        'top-width:1; border-right-width:2; border-bottom-width:1; border' +
        '-left-width:2; border-color:black; border-style:solid;"><div ali' +
        'gn="right"><span style="font-size:9pt;">@NETINCOM</span></div></' +
        'td>'
      '        </tr>'
      '        <tr height="11">'
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#50556#44036#44540#47924#49688#45817'</span></di' +
        'v></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@NGT_ALW</span></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      '        </tr>'
      '        <tr height="11">'
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#53685#49345#50556#44540#49688#45817'</span></di' +
        'v></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@NNGT_ALW</span></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:0; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:0; border-bottom-width:0; border-left-width:' +
        '0; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:0; border-bottom-width:0; border-left-width:' +
        '0; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></td>'
      '        </tr>'
      '        <tr height="11">'
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#50556#44036#44032#49328#44552'</span></div' +
        '></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@COO_TRT_ALW</span></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:0; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th height="11" colspan="2" bgcolor="#eeeeee" style="b' +
        'order-top-width:0; border-right-width:0; border-bottom-width:0; ' +
        'border-left-width:0; border-color:black; border-style:solid;font' +
        '-size:9pt;"><div align="left"><span style="font-size:8pt;"><span' +
        ' class="style14">'#51008#54665#44396#51340#48264#54840' : @PY_BOOK_1</span></span></div></th>'
      '        </tr>'
      '        <tr height="11">'
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#47749#51208#44540#47924#49688#45817'</span></di' +
        'v></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@TVAC_WKALW</span></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:0; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" style="border-top-width:0;' +
        ' border-right-width:0; border-bottom-width:0; border-left-width:' +
        '0; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:0;' +
        ' border-right-width:0; border-bottom-width:0; border-left-width:' +
        '0; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></td>'
      '        </tr>'
      '        <tr height="11">'
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#45817#51649#48708'</span></div><' +
        '/th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@ONWTCH_MN</span></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:0; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" style="border-top-width:0;' +
        ' border-right-width:0; border-bottom-width:1; border-left-width:' +
        '0; border-color:black; border-style:solid;"><div align="left"><s' +
        'pan style="font-size:8pt;"><span class="style14">'#8251#50672#51109#44540#47924#45236#50669'</span><' +
        '/span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:0;' +
        ' border-right-width:0; border-bottom-width:1; border-left-width:' +
        '0; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></td>'
      '        </tr>'
      '        <tr height="11">'
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#44048#51221#49688#45817'</span></div>' +
        '</th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@OTHER_PY1</span></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"><d' +
        'iv align="right"><span style="font-size:8pt;"><span class="style' +
        '14">'#55092#51068#44540#47924#51068#49688'</span></span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@OT_HOL_WK</span></div></td>'
      '        </tr>'
      '        <tr height="11">'
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#51652#47308#49688#45817'</span></div>' +
        '</th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@TRT_ALW</span></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"><d' +
        'iv align="right"><span style="font-size:8pt;">'#49884#44036#50808' '#49884#44036'</span></div' +
        '></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@OT_OVR_TM</span></div></td>'
      '        </tr>'
      '        <tr height="11">'
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#49440#53469#51652#47308#49688#45817'</span></di' +
        'v></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@PRTRT_ALW</span></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"><d' +
        'iv align="right"><span style="font-size:8pt;">'#50556#44036#44540#47924#49884#44036'</span></div' +
        '></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@OT_NGT_TM</span></div></td>'
      '        </tr>'
      '        <tr height="11">'
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#49440#53469#51652#47308#50672#44396#48708'</span></d' +
        'iv></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@PROF_RSRCH</span></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"><d' +
        'iv align="right"><span style="font-size:8pt;">'#53685#49345#50556#44540#49884#44036'</span></div' +
        '></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@OT_NORMAL</span></div></td>'
      '        </tr>'
      '        <tr height="11">'
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#50672#44396#48372#51312#48708'</span></div' +
        '></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@RSRCH_ALW</span></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"><d' +
        'iv align="right"><span style="font-size:8pt;">'#47749#51208#44540#47924#49884#44036'</span></div' +
        '></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@OT_TM1</span></div></td>'
      '        </tr>'
      '        <tr height="11">'
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#44397#44256#50672#44396#48372#51312#48708'</span></d' +
        'iv></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@LDR_ALW</span></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"><d' +
        'iv align="right"><span style="font-size:8pt;">'#50556#44036#44540#47924#51068#49688'</span></div' +
        '></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@OT_TM3</span></div></td>'
      '        </tr>'
      '        <tr height="11">'
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#51652#47308#44288#47144#50672#44396#48708'</span></d' +
        'iv></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@FX_EDU_S</span></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:0; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:0; border-bottom-width:0; border-left-width:' +
        '0; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:0; border-bottom-width:0; border-left-width:' +
        '0; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></td>'
      '        </tr>'
      '        <tr height="11">'
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#44368#49688#49457#44284#44553'</span></div' +
        '></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@PROF_DENBN</span></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:0; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" style="border-top-width:0;' +
        ' border-right-width:0; border-bottom-width:0; border-left-width:' +
        '0; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:0;' +
        ' border-right-width:0; border-bottom-width:0; border-left-width:' +
        '0; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></td>'
      '        </tr>'
      '        <tr height="11">'
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#53664#50836#51652#47308#49688#45817'</span></di' +
        'v></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@UNFEE_MN</span></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:0; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" style="border-top-width:0;' +
        ' border-right-width:0; border-bottom-width:0; border-left-width:' +
        '0; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:0;' +
        ' border-right-width:0; border-bottom-width:0; border-left-width:' +
        '0; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></td>'
      '        </tr>'
      '        <tr height="11">'
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#44368#51088#48708'</span></div><' +
        '/th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@TEXT_RSRCH</span></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:0; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th height="11" colspan = "2" style="border-top-width:' +
        '0; border-right-width:0; border-bottom-width:0; border-left-widt' +
        'h:0; border-color:black; border-style:solid;"><div align="right"' +
        '><span style="font-size:8pt;"></span></div></th>'
      '        </tr>'
      '        <tr height="11">'
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#48393#44553#51312#51221#49688#45817'</span></di' +
        'v></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@NT_TEACH_S</span></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:0; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" style="border-top-width:0;' +
        ' border-right-width:0; border-bottom-width:0; border-left-width:' +
        '0; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:0;' +
        ' border-right-width:0; border-bottom-width:0; border-left-width:' +
        '0; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></td>'
      '        </tr>'
      '        <tr height="11">'
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#48372#44148#49688#45817'</span></div>' +
        '</th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@OTH2_ALW</span></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:0; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" style="border-top-width:0;' +
        ' border-right-width:0; border-bottom-width:0; border-left-width:' +
        '0; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:0;' +
        ' border-right-width:0; border-bottom-width:0; border-left-width:' +
        '0; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></td>'
      '        </tr>'
      '        <tr height="11">'
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#49373#55092#44277#51228'</span></div>' +
        '</th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">-@OTH_D_MN2</span></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:0; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" style="border-top-width:0;' +
        ' border-right-width:0; border-bottom-width:0; border-left-width:' +
        '0; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:0;' +
        ' border-right-width:0; border-bottom-width:0; border-left-width:' +
        '0; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></td>'
      '        </tr>'
      '        <tr height="11">'
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#50629#47924#50672#44396#49688#45817'</span></di' +
        'v></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@SP_P_ALW</span></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:0; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" style="border-top-width:0;' +
        ' border-right-width:0; border-bottom-width:0; border-left-width:' +
        '0; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:0;' +
        ' border-right-width:0; border-bottom-width:0; border-left-width:' +
        '0; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></td>'
      '        </tr>'
      '        <tr height="11">'
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#48372#50977#49688#45817'</span></div>' +
        '</th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@HEALTH_ALW</span></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:0; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th height="11" colspan = "2" style="border-top-width:' +
        '0; border-right-width:0; border-bottom-width:0; border-left-widt' +
        'h:0; border-color:black; border-style:solid;"><div align="right"' +
        '><span style="font-size:8pt;"></span></div></th>'
      '        </tr>'
      #9#9
      '        <tr height="11">'
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#44592#53440#51648#44553'</span></div>' +
        '</th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@OTHER_PY2</span></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:0; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th height="11" colspan = "2" style="border-top-width:' +
        '0; border-right-width:0; border-bottom-width:0; border-left-widt' +
        'h:0; border-color:black; border-style:solid;"><div align="right"' +
        '><span style="font-size:8pt;"><strong><em>'#8251' '#44480#54616#51032' '#45432#44256#50640' '#51652#49900#51004#47196' '#44048#49324#46300#47549#45768#45796'.' +
        '</em></strong></span></div></th>'
      '        </tr>'
      '        <tr height="11">'
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#50672#52264#48372#51204#49688#45817'</span></di' +
        'v></th>'
      
        '          <td width="158" height="11" align="right" style="borde' +
        'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
        'er-left-width:2; border-color:black; border-style:solid;"><div a' +
        'lign="right"><span style="font-size:8pt;">@NOREST_ALW</span></di' +
        'v></td>'#9#9'  '
      
        '          <td width="34" height="11" align="right" style="border' +
        '-top-width:0; border-right-width:0; border-bottom-width:0; borde' +
        'r-left-width:2; border-color:black; border-style:solid;"><div al' +
        'ign="right"><span style="font-size:8pt;"></span></div></th>'
      
        '          <td  height="11" align="right" rowspan="4"colspan = "2' +
        '" style="border-top-width:0; border-right-width:0; border-bottom' +
        '-width:0; border-left-width:0; border-color:black; border-style:' +
        'solid;"><div align="right"><span class="style3"><img src="http:/' +
        '/www.snudh.or.kr/img/tt_logo.gif" width="316" height="61"></span' +
        '></div>'
      '          </tr>'
      '        <tr height="11">'
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#50672#52264#49688#45817'</span></div>' +
        '</th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@NPEN_DCSN</span></div></td>'
      
        '          <td width="34" height="11" align="right" style="border' +
        '-top-width:0; border-right-width:0; border-bottom-width:0; borde' +
        'r-left-width:2; border-color:black; border-style:solid;"><div al' +
        'ign="right"><span style="font-size:8pt;"></span></div></th>'
      '        </tr>'
      '        <tr height="11">'
      
        '          <th width="154" height="11" bgcolor="#eeeeee" rowspan ' +
        '= "2" style="border-top-width:1; border-right-width:2; border-bo' +
        'ttom-width:1; border-left-width:2; border-color:black; border-st' +
        'yle:solid;"> <div align="center"><span style="font-size:9pt;">'#44553#50668 +
        #52509#44228'</span></div></th>'#9#9
      
        '          <td width="158" height="11" rowspan="2" style="border-' +
        'top-width:1; border-right-width:2; border-bottom-width:1; border' +
        '-left-width:2; border-color:black; border-style:solid;"><div ali' +
        'gn="right"><span style="font-size:9pt;">@PY_T_SUM</span></div></' +
        'td>'#9#9'  '
      
        '          <td width="34" height="18" align="right" style="border' +
        '-top-width:0; border-right-width:0; border-bottom-width:0; borde' +
        'r-left-width:2; border-color:black; border-style:solid;"><div al' +
        'ign="right"><span style="font-size:8pt;"></span></div></th>'
      '        </tr>'
      '        <tr height="11">'
      ''
      
        '          <td width="34" height="16" align="right" style="border' +
        '-top-width:0; border-right-width:0; border-bottom-width:0; borde' +
        'r-left-width:2; border-color:black; border-style:solid;">'
      '            <p align="right" class="style3">&nbsp;</p></td>'
      
        '        </tr>'#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9 +
        #9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9
      '    </table></td>'
      '  </tr>'
      '</table>'
      '</body>'
      '</html>'
      '')
    ScrollBars = ssBoth
    TabOrder = 6
    Visible = False
  end
  object rec_Total2: TMemo
    Left = 114
    Top = 336
    Width = 209
    Height = 47
    ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
    Lines.Strings = (
      '<html>'
      ''
      '<head>'
      
        '<meta http-equiv="content-type" content="text/html; charset=euc-' +
        'kr">'
      '<title>'#44553#50668#47749#49464#49436'</title>'
      '<meta name="generator" content="Namo WebEditor v5.0">'
      '<meta name="namo_guide" content="h14">'
      '<style type="text/css">'
      '<!--'
      '.style2 {font-size: 9pt}'
      '.style3 {font-size: 7pt}'
      '.style12 {'
      #9'font-size: 18pt;'
      #9'font-weight: bold;'
      '}'
      '.style13 {font-size: 10pt}'
      '.style14 {font-size: 8pt}'
      '-->'
      '</style>'
      '</head>'
      ''
      
        '<body bgcolor="white" text="black" link="blue" vlink="purple" al' +
        'ink="red">'
      '<div align="center">'
      '<table width="676" border="0" cellpadding="0" cellspacing="0">'
      '  <tr>'
      '    <td width="676" align="left"><div align="left"></div>'
      
        '        <table width="99%" height="79" border="0" cellpadding="0' +
        '" cellspacing="0">'
      '          <tr>'
      
        '            <td width="672" height="79" nowrap><div align="cente' +
        'r" class="style12">'
      '              <p>@YEAR'#45380' &nbsp;@M'#50900' '#44553#50668' '#51648#44553' '#47749#49464#49436'</p>'
      '              </div></td>'
      '          </tr>'
      '      </table></td>'
      '  </tr>'
      '  <tr>'
      '    <td align=""><div align=""></div>'
      
        '    <table width="673" cellpadding="2" cellspacing="0" style="bo' +
        'rder-collapse:collapse;">'
      '        <tr>'
      
        '          <td width="79" style="border-width:0; border-color:bla' +
        'ck; border-style:solid;">'
      
        '            <p align="center" class="style2"><strong><span style' +
        '="">'#44060#51064' '#48264#54840'</span></strong></p></td>'
      
        '          <td width="140" align="left" class="style2" style="bor' +
        'der-width:0; border-color:black; border-style:solid;">'
      
        '            <p class="style2"><span class="style2"><strong><span' +
        ' style="">&nbsp;&nbsp;@ID</span></strong></span></p></td>'
      
        '          <td width="70" align="center" class="style2" style="bo' +
        'rder-width:0; border-color:black; border-style:solid;"><strong><' +
        'span style="">'#49457'&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;'#47749'</span></str' +
        'ong></td>'
      
        '          <td width="118" align="left" class="style2" style="bor' +
        'der-width:0; border-color:black; border-style:solid;"><span clas' +
        's="style2"><strong><span style="">&nbsp;&nbsp@NM</span></strong>' +
        '</span></td>'
      
        '          <td width="77" style="border-width:0; border-color:bla' +
        'ck; border-style:solid;" align="center">'
      
        '            <p class="style2"><strong><span style="">'#49548'&nbsp;&nbs' +
        'p;&nbsp;&nbsp;&nbsp;&nbsp;'#49549'</span></strong></p></td>'
      
        '          <td width="200" align="left" class="style2" style="bor' +
        'der-width:0; border-color:black; border-style:solid;">'
      
        '            <p class="style2"><span class="style2"><strong><span' +
        ' style="">&nbsp;&nbsp@COST_UNT_NAME</span></strong></span></td>'
      
        '        </tr>                                                   ' +
        '             '
      
        '        <tr>                                                    ' +
        '             '
      
        '          <td width="79" style="border-width:0; border-color:bla' +
        'ck; border-style:solid;" align="center">'
      
        '            <p class="style2"><strong><span style="">'#51649'&nbsp;&nbs' +
        'p;&nbsp;&nbsp;&nbsp;&nbsp;'#51333'</span></strong></p></td>'
      
        '          <td colspan="3" align="left" class="style2" style="bor' +
        'der-width:0; r-color:black; border-style:solid;">'
      
        '            <p class="style2"><strong><span style="">&nbsp;&nbsp' +
        '@JOBTYPE</span></strong></p></td>'
      
        '          <td width="77" style="border-width:0; border-color:bla' +
        'ck; border-style:solid;" align="center">'
      
        '            <p class="style2"><strong><span style="">'#44553'&nbsp;&nbs' +
        'p;&nbsp;&nbsp;&nbsp;&nbsp'#54840'</span></strong></p></td>'
      
        '          <td width="200" align="left" class="style2" style="bor' +
        'der-width:0; border-color:black; border-style:solid;">'
      
        '            <p class="style2"><strong><span style="">&nbsp;&nbsp' +
        '@POSRK / @PYSTEP</span></strong></p></td>'
      
        '        </tr>                                                   ' +
        '             '
      
        '    </table>                                                    ' +
        '             '
      
        '    <br></td>                                                   ' +
        '             '
      
        '  </tr>                                                         ' +
        '             '
      
        '  <tr>                                                          ' +
        '             '
      
        '    <td><table width="674" cellspacing="0" style="border-collaps' +
        'e:collapse;">'
      
        '        <tr height="11">                                        ' +
        '             '
      
        '          <td width="154" nowrap bordercolor="#FFFFFF" bgcolor="' +
        'black" style="border-top-width:1; border-right-width:1; border-b' +
        'ottom-width:0; border-left-width:1; border-color:black; border-s' +
        'tyle:solid;" collspan="52">'
      
        '            <p align="center"><strong><span style="font-size:9pt' +
        ';"><font color="white">'#51648'&nbsp;'#44553'&nbsp;'#45236' '#50669'</font></span></strong><' +
        '/p>'
      
        '          <th width="158" height="20" nowrap bordercolor="#FFFFF' +
        'F" bgcolor="black" style="border-top-width:1; border-right-width' +
        ':1; border-bottom-width:0; border-left-width:1; border-color:bla' +
        'ck; border-style:solid;">'
      
        '            <p><span style="font-size:9pt;"><font color="white">' +
        #51648'&nbsp;'#44553'&nbsp;'#50529'&nbsp;</font></span></p>'
      
        '          <th width="34" height="20" nowrap  style="border-top-w' +
        'idth:0; border-right-width:2; border-bottom-width:0; border-left' +
        '-width:2; border-color:black; border-style:solid;">'
      
        '            <p align="center">&nbsp;</p></th>                   ' +
        '             '
      
        '          <th width="158" height="20" nowrap bordercolor="#FFFFF' +
        'F" bgcolor="black" style="border-top-width:1; border-right-width' +
        ':1; border-bottom-width:1; border-left-width:1; border-color:bla' +
        'ck; border-style:solid;">'
      
        '            <p><span style="font-size:9pt;"><font color="white">' +
        #44277' '#51228' '#45236' '#50669'</font></span></p>'
      
        '          <th width="158" height="20" nowrap bordercolor="#FFFFF' +
        'F" bgcolor="black" style="border-top-width:1; border-right-width' +
        ':1; border-bottom-width:1; border-left-width:1; border-color:bla' +
        'ck; border-style:solid;">'
      
        '            <p><span style="font-size:9pt;"><font color="white">' +
        #44277'</font><font color="white">&nbsp;'#51228'&nbsp;'#50529'</font></span></p>    ' +
        '    </tr>'
      
        '        <tr height="11">                                        ' +
        '             '
      
        '          <th width="154" height="11" nowrap bgcolor="#eeeeee" s' +
        'tyle="border-top-width:1; border-right-width:2; border-bottom-wi' +
        'dth:1; border-left-width:2; border-color:black; border-style:sol' +
        'id;"> <div align="right"><span style="font-size:8pt;">'#44592#48376#44553#50668'&nbsp;' +
        '&nbsp;</span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@PYMT_BON&nbsp;&nbsp;&nbsp;&nbsp;&nb' +
        'sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span>' +
        '</div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"><d' +
        'iv align="right"><span style="font-size:8pt;">'#44049#44540#49464'&nbsp;&nbsp;</s' +
        'pan></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@CALC_GATAX&nbsp;&nbsp;&nbsp;&nbsp;&' +
        'nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</spa' +
        'n></div></td>'
      
        '        </tr>                                                   ' +
        '             '
      
        '        <tr height="11">                                        ' +
        '             '
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#51221#44592#49345#50668'&nbsp;&nbsp;<' +
        '/span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@BNS&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n' +
        'bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span></div' +
        '></td>'
      
        '          <th width="34" height="11"  style="border-top-width:0;' +
        ' border-right-width:2; border-bottom-width:0; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"><d' +
        'iv align="right"><span style="font-size:8pt;">'#51452#48124#49464'&nbsp;&nbsp;</s' +
        'pan></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@CALC_RES&nbsp;&nbsp;&nbsp;&nbsp;&nb' +
        'sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span>' +
        '</div></td>'
      
        '        </tr>                                                   ' +
        '             '
      
        '        <tr height="11">                                        ' +
        '             '
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#53945#48324#49345#50668'&nbsp;&nbsp;<' +
        '/span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"> <div align="right">' +
        '<span style="font-size:8pt;">@SPC_BNS&nbsp;&nbsp;&nbsp;&nbsp;&nb' +
        'sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span>' +
        '</div></td>'
      
        '          <th width="34" height="11"  style="border-top-width:0;' +
        ' border-right-width:2; border-bottom-width:0; border-left-width:' +
        '2; border-color:black; border-style:solid;"> <div align="right">' +
        '<span style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"><d' +
        'iv align="right"><div align="right"><span style="font-size:8pt;"' +
        '>'#44148#44053#48372#54744'&nbsp;&nbsp;</span></div></th>'
      
        '          <td width="158" height="1" style="border-top-width:1; ' +
        'border-right-width:2; border-bottom-width:1; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><d' +
        'iv align="right"><span style="font-size:8pt;">@CAREINS_MN&nbsp;&' +
        'nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp' +
        ';&nbsp;&nbsp;</span></div></td>'
      
        '        </tr>                                                   ' +
        '             '
      
        '        <tr height="11">                                        ' +
        '             '
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#51221#44540#49688#45817'&nbsp;&nbsp;<' +
        '/span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@ATT_ALW&nbsp;&nbsp;&nbsp;&nbsp;&nbs' +
        'p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span><' +
        '/div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"><d' +
        'iv align="right"><span style="font-size:8pt;">'#44397#48124#50672#44552'&nbsp;&nbsp;</' +
        'span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@NPEN_MONY&nbsp;&nbsp;&nbsp;&nbsp;&n' +
        'bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span' +
        '></div></td>'
      
        '        </tr>                                                   ' +
        '             '
      
        '        <tr height="11">                                        ' +
        '             '
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#44592#47568#49688#45817'&nbsp;&nbsp;<' +
        '/span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@INCNTIV&nbsp;&nbsp;&nbsp;&nbsp;&nbs' +
        'p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span><' +
        '/div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"><d' +
        'iv align="right"><span style="font-size:8pt;">'#44256#50857#48372#54744'&nbsp;&nbsp;</' +
        'span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@EMP_INS&nbsp;&nbsp;&nbsp;&nbsp;&nbs' +
        'p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span><' +
        '/div></td>'
      
        '        </tr>                                                   ' +
        '             '
      
        '        <tr height="11">                                        ' +
        '             '
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#44032#44228#51648#50896#48708'&nbsp;&nbsp;' +
        '</span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@PTRAIN_MN&nbsp;&nbsp;&nbsp;&nbsp;&n' +
        'bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span' +
        '></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"><d' +
        'iv align="right"><span style="font-size:8pt;">'#44368#50896#44277#51228'&nbsp;&nbsp;</' +
        'span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@TEACH_MN&nbsp;&nbsp;&nbsp;&nbsp;&nb' +
        'sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span>' +
        '</div></td>'
      
        '        </tr>                                                   ' +
        '             '
      
        '        <tr height="11">                                        ' +
        '             '
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#54952#46020#55092#44032#48708'&nbsp;&nbsp;' +
        '</span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@TVAC_BON&nbsp;&nbsp;&nbsp;&nbsp;&nb' +
        'sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span>' +
        '</div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"><d' +
        'iv align="right"><span style="font-size:8pt;">'#44368#50896#45824#52636#49345#54872'&nbsp;&nbsp;' +
        '</span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@TEACH_LND&nbsp;&nbsp;&nbsp;&nbsp;&n' +
        'bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span' +
        '></div></td>'
      
        '        </tr>                                                   ' +
        '             '
      
        '        <tr height="11">                                        ' +
        '             '
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#45824#48124#51648#50896#48708'&nbsp;&nbsp;' +
        '</span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@OTH1_ALW&nbsp;&nbsp;&nbsp;&nbsp;&nb' +
        'sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span>' +
        '</div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"><d' +
        'iv align="right"><span style="font-size:8pt;">'#47560#51012#44552#44256#49345#54872'&nbsp;&nbsp;' +
        '</span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@VILBNK_RPY&nbsp;&nbsp;&nbsp;&nbsp;&' +
        'nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</spa' +
        'n></div></td>'
      
        '        </tr>                                                   ' +
        '             '
      
        '        <tr height="11">                                        ' +
        '             '
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#50629#47924#51648#50896#48708'&nbsp;&nbsp;' +
        '</span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@SP_C_ALW&nbsp;&nbsp;&nbsp;&nbsp;&nb' +
        'sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span>' +
        '</div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"><d' +
        'iv align="right"><span style="font-size:8pt;">'#45432#46041#51312#54633#48708'&nbsp;&nbsp;<' +
        '/span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@UNFEE_DED&nbsp;&nbsp;&nbsp;&nbsp;&n' +
        'bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span' +
        '></div></td>'
      
        '        </tr>                                                   ' +
        '             '
      
        '        <tr height="11">                                        ' +
        '             '
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#50629#47924#48372#51312#48708'&nbsp;&nbsp;' +
        '</span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@PRMT_ALW&nbsp;&nbsp;&nbsp;&nbsp;&nb' +
        'sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span>' +
        '</div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"><d' +
        'iv align="right"><span style="font-size:8pt;">'#51452#52264#48708'&nbsp;&nbsp;</s' +
        'pan></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@PARKI_DED&nbsp;&nbsp;&nbsp;&nbsp;&n' +
        'bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span' +
        '></div></td>'
      
        '        </tr>                                                   ' +
        '             '
      
        '        <tr height="11">                                        ' +
        '             '
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#51649#52293#49688#45817'&nbsp;&nbsp;<' +
        '/span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@DUTY_ALW&nbsp;&nbsp;&nbsp;&nbsp;&nb' +
        'sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span>' +
        '</div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"><d' +
        'iv align="right"><span style="font-size:8pt;">'#51221#49328#50696#52824#44552'&nbsp;&nbsp;<' +
        '/span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@DEPOSIT&nbsp;&nbsp;&nbsp;&nbsp;&nbs' +
        'p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span><' +
        '/div></td>'
      
        '        </tr>                                                   ' +
        '             '
      
        '        <tr height="11">                                        ' +
        '             '
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#51109#44592#44540#49549#49688#45817'&nbsp;&nbsp' +
        ';</span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@LTERM_ALW&nbsp;&nbsp;&nbsp;&nbsp;&n' +
        'bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span' +
        '></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"><d' +
        'iv align="right"><span style="font-size:8pt;">'#52292#44428#50517#47448#44552'&nbsp;&nbsp;<' +
        '/span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@CREDIT_FS&nbsp;&nbsp;&nbsp;&nbsp;&n' +
        'bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span' +
        '></div></td>'
      
        '        </tr>                                                   ' +
        '             '
      
        '        <tr height="11">                                        ' +
        '             '
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#44032#44228#48372#51312#49688#45817'&nbsp;&nbsp' +
        ';</span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@LVSPRT_ALW&nbsp;&nbsp;&nbsp;&nbsp;&' +
        'nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</spa' +
        'n></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"><d' +
        'iv align="right"><span style="font-size:8pt;">'#44368#49688#49345#51312#54924#48708'&nbsp;&nbsp;' +
        '</span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@OTH_INLAB&nbsp;&nbsp;&nbsp;&nbsp;&n' +
        'bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span' +
        '></div></td>'
      
        '        </tr>                                                   ' +
        '             '
      
        '        <tr height="11">                                        ' +
        '             '
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#44592#49696#49688#45817'&nbsp;&nbsp;<' +
        '/span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@TECH_ALW&nbsp;&nbsp;&nbsp;&nbsp;&nb' +
        'sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span>' +
        '</div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"><d' +
        'iv align="right"><span style="font-size:8pt;">'#51204#44277#51032#54924#48708'&nbsp;&nbsp;<' +
        '/span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@OTH_TENNIS&nbsp;&nbsp;&nbsp;&nbsp;&' +
        'nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</spa' +
        'n></div></td>'
      
        '        </tr>                                                   ' +
        '             '
      
        '        <tr height="11">                                        ' +
        '             '
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#48324#51221#49688#45817'&nbsp;&nbsp;<' +
        '/span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@SPEC_ALW&nbsp;&nbsp;&nbsp;&nbsp;&nb' +
        'sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span>' +
        '</div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"><d' +
        'iv align="right"><span style="font-size:8pt;">'#54980#50896#54924#48708'&nbsp;&nbsp;</' +
        'span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@LFUND_DED&nbsp;&nbsp;&nbsp;&nbsp;&n' +
        'bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span' +
        '></div></td>'
      
        '        </tr>                                                   ' +
        '             '
      
        '        <tr height="11">                                        ' +
        '             '
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#50948#54744#49688#45817'&nbsp;&nbsp;<' +
        '/span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@DNGR_ALW&nbsp;&nbsp;&nbsp;&nbsp;&nb' +
        'sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span>' +
        '</div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"><d' +
        'iv align="right"><span style="font-size:8pt;">'#54632#52632#54924#48708'&nbsp;&nbsp;</' +
        'span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@HAMSU_DED&nbsp;&nbsp;&nbsp;&nbsp;&n' +
        'bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span' +
        '></div></td>'
      
        '        </tr>                                                   ' +
        '             '
      
        '        <tr height="11">                                        ' +
        '             '
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#44032#51313#49688#45817'&nbsp;&nbsp;<' +
        '/span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@FAMLY_ALW&nbsp;&nbsp;&nbsp;&nbsp;&n' +
        'bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span' +
        '></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"><d' +
        'iv align="right"><span class="style14">'#45432#51312#44592#44552'&nbsp;&nbsp;</span></' +
        'div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@CON_TRT_ALW&nbsp;&nbsp;&nbsp;&nbsp;' +
        '&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</sp' +
        'an></div></td>'
      
        '        </tr>                                                   ' +
        '             '
      
        '        <tr height="11">                                        ' +
        '             '
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#52636#45225#49688#45817'&nbsp;&nbsp;<' +
        '/span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@MNTR_ALW&nbsp;&nbsp;&nbsp;&nbsp;&nb' +
        'sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span>' +
        '</div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"><d' +
        'iv align="right"><span style="font-size:8pt;"></span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></td>'
      
        '        </tr>                                                   ' +
        '             '
      
        '        <tr height="11">                                        ' +
        '             '
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#44553#49885#48372#51312#48708'&nbsp;&nbsp;' +
        '</span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@MEAL_SPRT_M&nbsp;&nbsp;&nbsp;&nbsp;' +
        '&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</sp' +
        'an></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"><d' +
        'iv align="right"><span style="font-size:8pt;"></span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></td>'
      
        '        </tr>                                                   ' +
        '             '
      
        '        <tr height="11">                                        ' +
        '             '
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#44368#53685#48372#51312#48708'&nbsp;&nbsp;' +
        '</span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@TRAF_SPRT_M&nbsp;&nbsp;&nbsp;&nbsp;' +
        '&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</sp' +
        'an></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"><d' +
        'iv align="right"><span style="font-size:8pt;"></span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></td>'
      
        '        </tr>                                                   ' +
        '             '
      
        '        <tr height="11">                                        ' +
        '             '
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#51473#44256#54617#48708'&nbsp;&nbsp;<' +
        '/span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@TEEN_FEE&nbsp;&nbsp;&nbsp;&nbsp;&nb' +
        'sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span>' +
        '</div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"><d' +
        'iv align="right"><span style="font-size:8pt;"></span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></td>'
      
        '        </tr>                                                   ' +
        '             '
      
        '        <tr height="11">                                        ' +
        '             '
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#45824#54617#54617#48708'&nbsp;&nbsp;<' +
        '/span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@UNIV_SPRT&nbsp;&nbsp;&nbsp;&nbsp;&n' +
        'bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span' +
        '></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"><d' +
        'iv align="right"><span style="font-size:8pt;"></span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></td>'
      
        '        </tr>                                                   ' +
        '             '
      
        '        <tr height="11">                                        ' +
        '             '
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#48708#49436#49688#45817'&nbsp;&nbsp;<' +
        '/span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@SEC_ALW&nbsp;&nbsp;&nbsp;&nbsp;&nbs' +
        'p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span><' +
        '/div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="20" bgcolor="#eeeeee" rowspan=' +
        '"2" style="border-top-width:1; border-right-width:2; border-bott' +
        'om-width:1; border-left-width:2; border-color:black; border-styl' +
        'e:solid;"><div align="center" class="style13"><span style="font-' +
        'size:9pt;">'#44277#51228#50529#44228'&nbsp;&nbsp;</span></div></th>'
      
        '          <td width="158" height="20" rowspan="2" style="border-' +
        'top-width:1; border-right-width:2; border-bottom-width:1; border' +
        '-left-width:2; border-color:black; border-style:solid;"><div ali' +
        'gn="right"><span style="font-size:9pt;">@D_MONY_SUM&nbsp;&nbsp;&' +
        'nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp' +
        ';&nbsp;</span></div></td>'
      
        '        </tr>                                                   ' +
        '             '
      
        '        <tr height="11">                                        ' +
        '             '
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#45824#50864#49688#45817'&nbsp;&nbsp;<' +
        '/span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@DWOO_ALW&nbsp;&nbsp;&nbsp;&nbsp;&nb' +
        'sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span>' +
        '</div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '        </tr>                                                   ' +
        '             '
      
        '        <tr height="11">                                        ' +
        '             '
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#44048#49324#49688#45817'&nbsp;&nbsp;<' +
        '/span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@AUDT_ALW&nbsp;&nbsp;&nbsp;&nbsp;&nb' +
        'sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span>' +
        '</div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:0; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:0; border-bottom-width:0; border-left-width:' +
        '0; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:0; border-bottom-width:0; border-left-width:' +
        '0; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></td>'
      
        '        </tr>                                                   ' +
        '             '
      
        '        <tr height="11">                                        ' +
        '             '
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#55092#51068#49688#45817'&nbsp;&nbsp;<' +
        '/span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@HOLI_ALW&nbsp;&nbsp;&nbsp;&nbsp;&nb' +
        'sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span>' +
        '</div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:0; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" style="border-top-width:0;' +
        ' border-right-width:0; border-bottom-width:1; border-left-width:' +
        '0; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:0;' +
        ' border-right-width:0; border-bottom-width:1; border-left-width:' +
        '0; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></td>'
      
        '        </tr>                                                   ' +
        '             '
      
        '        <tr height="11">                                        ' +
        '             '
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#49884#44036#50808#49688#45817'&nbsp;&nbsp;' +
        '</span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@OT_ALW&nbsp;&nbsp;&nbsp;&nbsp;&nbsp' +
        ';&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span></' +
        'div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="20" bgcolor="#eeeeee" rowspan=' +
        '"2" style="border-top-width:1; border-right-width:2; border-bott' +
        'om-width:1; border-left-width:2; border-color:black; border-styl' +
        'e:solid;"><div align="center" class="style13"><span style="font-' +
        'size:9pt;">'#49892#49688#47161#50529'&nbsp;&nbsp;</span></div></th>'
      
        '          <td width="158" height="20" rowspan="2" style="border-' +
        'top-width:1; border-right-width:2; border-bottom-width:1; border' +
        '-left-width:2; border-color:black; border-style:solid;"><div ali' +
        'gn="right"><span style="font-size:9pt;">@NETINCOM&nbsp;&nbsp;&nb' +
        'sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&' +
        'nbsp;</span></div></td>'
      
        '        </tr>                                                   ' +
        '             '
      
        '        <tr height="11">                                        ' +
        '             '
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#50556#44036#44540#47924#49688#45817'&nbsp;&nbsp' +
        ';</span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@NGT_ALW&nbsp;&nbsp;&nbsp;&nbsp;&nbs' +
        'p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span><' +
        '/div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '        </tr>                                                   ' +
        '             '
      
        '        <tr height="11">                                        ' +
        '             '
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#53685#49345#50556#44540#49688#45817'&nbsp;&nbsp' +
        ';</span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@NNGT_ALW&nbsp;&nbsp;&nbsp;&nbsp;&nb' +
        'sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span>' +
        '</div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:0; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:0; border-bottom-width:0; border-left-width:' +
        '0; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:0; border-bottom-width:0; border-left-width:' +
        '0; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></td>'
      
        '        </tr>                                                   ' +
        '             '
      
        '        <tr height="11">                                        ' +
        '             '
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#50556#44036#44032#49328#44552'&nbsp;&nbsp;' +
        '</span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@COO_TRT_ALW&nbsp;&nbsp;&nbsp;&nbsp;' +
        '&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</sp' +
        'an></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:0; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th height="11" colspan="2" bgcolor="#eeeeee" style="b' +
        'order-top-width:0; border-right-width:0; border-bottom-width:0; ' +
        'border-left-width:0; border-color:black; border-style:solid;font' +
        '-size:9pt;"><div align="left"><span style="font-size:8pt;"><span' +
        ' class="style14">'#51008#54665#44396#51340#48264#54840' : @PY_BOOK_1</span></span></div></th>'
      
        '        </tr>                                                   ' +
        '             '
      
        '        <tr height="11">                                        ' +
        '             '
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#47749#51208#44540#47924#49688#45817'&nbsp;&nbsp' +
        ';</span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@TVAC_WKALW&nbsp;&nbsp;&nbsp;&nbsp;&' +
        'nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</spa' +
        'n></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:0; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" style="border-top-width:0;' +
        ' border-right-width:0; border-bottom-width:0; border-left-width:' +
        '0; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:0;' +
        ' border-right-width:0; border-bottom-width:0; border-left-width:' +
        '0; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></td>'
      
        '        </tr>                                                   ' +
        '             '
      
        '        <tr height="11">                                        ' +
        '             '
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#45817#51649#48708'&nbsp;&nbsp;</' +
        'span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@ONWTCH_MN&nbsp;&nbsp;&nbsp;&nbsp;&n' +
        'bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span' +
        '></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:0; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" style="border-top-width:0;' +
        ' border-right-width:0; border-bottom-width:1; border-left-width:' +
        '0; border-color:black; border-style:solid;"><div align="left"><s' +
        'pan style="font-size:8pt;"><span class="style14">'#8251#50672#51109#44540#47924#45236#50669'&nbsp;&n' +
        'bsp;</span></span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:0;' +
        ' border-right-width:0; border-bottom-width:1; border-left-width:' +
        '0; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></td>'
      
        '        </tr>                                                   ' +
        '             '
      
        '        <tr height="11">                                        ' +
        '             '
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#44048#51221#49688#45817'&nbsp;&nbsp;<' +
        '/span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@OTHER_PY1&nbsp;&nbsp;&nbsp;&nbsp;&n' +
        'bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span' +
        '></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"><d' +
        'iv align="right"><span style="font-size:8pt;"><span class="style' +
        '14">'#55092#51068#44540#47924#51068#49688'&nbsp;&nbsp;</span></span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@OT_HOL_WK&nbsp;&nbsp;&nbsp;&nbsp;&n' +
        'bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span' +
        '></div></td>'
      
        '        </tr>                                                   ' +
        '             '
      
        '        <tr height="11">                                        ' +
        '             '
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#51652#47308#49688#45817'&nbsp;&nbsp;<' +
        '/span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@TRT_ALW&nbsp;&nbsp;&nbsp;&nbsp;&nbs' +
        'p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span><' +
        '/div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"><d' +
        'iv align="right"><span style="font-size:8pt;">'#49884#44036#50808' '#49884#44036'&nbsp;&nbsp;' +
        '</span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@OT_OVR_TM&nbsp;&nbsp;&nbsp;&nbsp;&n' +
        'bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span' +
        '></div></td>'
      
        '        </tr>                                                   ' +
        '             '
      
        '        <tr height="11">                                        ' +
        '             '
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#49440#53469#51652#47308#49688#45817'&nbsp;&nbsp' +
        ';</span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@PRTRT_ALW&nbsp;&nbsp;&nbsp;&nbsp;&n' +
        'bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span' +
        '></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"><d' +
        'iv align="right"><span style="font-size:8pt;">'#50556#44036#44540#47924#49884#44036'&nbsp;&nbsp;' +
        '</span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@OT_NGT_TM&nbsp;&nbsp;&nbsp;&nbsp;&n' +
        'bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span' +
        '></div></td>'
      
        '        </tr>                                                   ' +
        '             '
      
        '        <tr height="11">                                        ' +
        '             '
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#49440#53469#51652#47308#50672#44396#48708'&nbsp;&nbs' +
        'p;</span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@PROF_RSRCH&nbsp;&nbsp;&nbsp;&nbsp;&' +
        'nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</spa' +
        'n></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"><d' +
        'iv align="right"><span style="font-size:8pt;">'#53685#49345#50556#44540#49884#44036'&nbsp;&nbsp;' +
        '</span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@OT_NORMAL&nbsp;&nbsp;&nbsp;&nbsp;&n' +
        'bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span' +
        '></div></td>'
      
        '        </tr>                                                   ' +
        '             '
      
        '        <tr height="11">                                        ' +
        '             '
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#50672#44396#48372#51312#48708'&nbsp;&nbsp;' +
        '</span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@RSRCH_ALW&nbsp;&nbsp;&nbsp;&nbsp;&n' +
        'bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span' +
        '></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"><d' +
        'iv align="right"><span style="font-size:8pt;">'#47749#51208#44540#47924#49884#44036'&nbsp;&nbsp;' +
        '</span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@OT_TM1&nbsp;&nbsp;&nbsp;&nbsp;&nbsp' +
        ';&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span></' +
        'div></td>'
      
        '        </tr>                                                   ' +
        '             '
      
        '        <tr height="11">                                        ' +
        '             '
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#44397#44256#50672#44396#48372#51312#48708'&nbsp;&nbs' +
        'p;</span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@LDR_ALW&nbsp;&nbsp;&nbsp;&nbsp;&nbs' +
        'p;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span><' +
        '/div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:2; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"><d' +
        'iv align="right"><span style="font-size:8pt;">'#50556#44036#44540#47924#51068#49688'&nbsp;&nbsp;' +
        '</span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@OT_TM3&nbsp;&nbsp;&nbsp;&nbsp;&nbsp' +
        ';&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span></' +
        'div></td>'
      
        '        </tr>                                                   ' +
        '             '
      
        '        <tr height="11">                                        ' +
        '             '
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#51652#47308#44288#47144#50672#44396#48708'&nbsp;&nbs' +
        'p;</span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@FX_EDU_S&nbsp;&nbsp;&nbsp;&nbsp;&nb' +
        'sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span>' +
        '</div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:0; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:0; border-bottom-width:0; border-left-width:' +
        '0; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:0; border-bottom-width:0; border-left-width:' +
        '0; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></td>'
      
        '        </tr>                                                   ' +
        '             '
      
        '        <tr height="11">                                        ' +
        '             '
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#44368#49688#49457#44284#44553'&nbsp;&nbsp;' +
        '</span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@PROF_DENBN&nbsp;&nbsp;&nbsp;&nbsp;&' +
        'nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</spa' +
        'n></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:0; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" style="border-top-width:0;' +
        ' border-right-width:0; border-bottom-width:0; border-left-width:' +
        '0; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:0;' +
        ' border-right-width:0; border-bottom-width:0; border-left-width:' +
        '0; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></td>'
      
        '        </tr>                                                   ' +
        '             '
      
        '        <tr height="11">                                        ' +
        '             '
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#53664#50836#51652#47308#49688#45817'&nbsp;&nbsp' +
        ';</span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@UNFEE_MN&nbsp;&nbsp;&nbsp;&nbsp;&nb' +
        'sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span>' +
        '</div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:0; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" style="border-top-width:0;' +
        ' border-right-width:0; border-bottom-width:0; border-left-width:' +
        '0; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:0;' +
        ' border-right-width:0; border-bottom-width:0; border-left-width:' +
        '0; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></td>'
      
        '        </tr>                                                   ' +
        '             '
      
        '        <tr height="11">                                        ' +
        '             '
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#44368#51088#48708'&nbsp;&nbsp;</' +
        'span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@TEXT_RSRCH&nbsp;&nbsp;&nbsp;&nbsp;&' +
        'nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</spa' +
        'n></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:0; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th height="11" colspan = "2" style="border-top-width:' +
        '0; border-right-width:0; border-bottom-width:0; border-left-widt' +
        'h:0; border-color:black; border-style:solid;"><div align="right"' +
        '><span style="font-size:8pt;"></span></div></th>'
      
        '        </tr>                                                   ' +
        '             '
      
        '        <tr height="11">                                        ' +
        '             '
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#48393#44553#51312#51221#49688#45817'&nbsp;&nbsp' +
        ';</span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@NT_TEACH_S&nbsp;&nbsp;&nbsp;&nbsp;&' +
        'nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</spa' +
        'n></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:0; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" style="border-top-width:0;' +
        ' border-right-width:0; border-bottom-width:0; border-left-width:' +
        '0; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:0;' +
        ' border-right-width:0; border-bottom-width:0; border-left-width:' +
        '0; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></td>'
      
        '        </tr>                                                   ' +
        '             '
      
        '        <tr height="11">                                        ' +
        '             '
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#48372#44148#49688#45817'&nbsp;&nbsp;<' +
        '/span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@OTH2_ALW&nbsp;&nbsp;&nbsp;&nbsp;&nb' +
        'sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span>' +
        '</div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:0; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" style="border-top-width:0;' +
        ' border-right-width:0; border-bottom-width:0; border-left-width:' +
        '0; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:0;' +
        ' border-right-width:0; border-bottom-width:0; border-left-width:' +
        '0; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></td>'
      
        '        </tr>                                                   ' +
        '             '
      
        '        <tr height="11">                                        ' +
        '             '
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#49373#55092#44277#51228'&nbsp;&nbsp;<' +
        '/span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">-@OTH_D_MN2&nbsp;&nbsp;&nbsp;&nbsp;&' +
        'nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</spa' +
        'n></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:0; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" style="border-top-width:0;' +
        ' border-right-width:0; border-bottom-width:0; border-left-width:' +
        '0; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:0;' +
        ' border-right-width:0; border-bottom-width:0; border-left-width:' +
        '0; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></td>'
      
        '        </tr>                                                   ' +
        '             '
      
        '        <tr height="11">                                        ' +
        '             '
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#50629#47924#50672#44396#49688#45817'&nbsp;&nbsp' +
        ';</span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@SP_P_ALW&nbsp;&nbsp;&nbsp;&nbsp;&nb' +
        'sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span>' +
        '</div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:0; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th width="158" height="11" style="border-top-width:0;' +
        ' border-right-width:0; border-bottom-width:0; border-left-width:' +
        '0; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:0;' +
        ' border-right-width:0; border-bottom-width:0; border-left-width:' +
        '0; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;"></span></div></td>'
      
        '        </tr>                                                   ' +
        '             '
      
        '        <tr height="11">                                        ' +
        '             '
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#48372#50977#49688#45817'&nbsp;&nbsp;<' +
        '/span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@HEALTH_ALW&nbsp;&nbsp;&nbsp;&nbsp;&' +
        'nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</spa' +
        'n></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:0; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th height="11" colspan = "2" style="border-top-width:' +
        '0; border-right-width:0; border-bottom-width:0; border-left-widt' +
        'h:0; border-color:black; border-style:solid;"><div align="right"' +
        '><span style="font-size:8pt;"></span></div></th>'
      
        '        </tr>                                                   ' +
        '             '
      #9#9'                                                             '
      
        '        <tr height="11">                                        ' +
        '             '
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#44592#53440#51648#44553'&nbsp;&nbsp;<' +
        '/span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@OTHER_PY2&nbsp;&nbsp;&nbsp;&nbsp;&n' +
        'bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span' +
        '></div></td>'
      
        '          <th width="34" height="11" style="border-top-width:0; ' +
        'border-right-width:0; border-bottom-width:0; border-left-width:2' +
        '; border-color:black; border-style:solid;"><div align="right"><s' +
        'pan style="font-size:8pt;"></span></div></th>'
      
        '          <th height="11" colspan = "2" style="border-top-width:' +
        '0; border-right-width:0; border-bottom-width:0; border-left-widt' +
        'h:0; border-color:black; border-style:solid;"><div align="right"' +
        '><span style="font-size:8pt;"><strong><em>'#8251' '#44480#54616#51032' '#45432#44256#50640' '#51652#49900#51004#47196' '#44048#49324#46300#47549#45768#45796'.' +
        '</em></strong></span></div></th>'
      
        '        </tr>                                                   ' +
        '             '
      
        '        <tr height="11">                                        ' +
        '             '
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#50672#52264#48372#51204#49688#45817'&nbsp;&nbsp' +
        ';</span></div></th>'
      
        '          <td width="158" height="11" align="right" style="borde' +
        'r-top-width:1; border-right-width:2; border-bottom-width:1; bord' +
        'er-left-width:2; border-color:black; border-style:solid;"><div a' +
        'lign="right"><span style="font-size:8pt;">@NOREST_ALW&nbsp;&nbsp' +
        ';&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb' +
        'sp;&nbsp;</span></div></td>'#9#9'  '
      
        '          <td width="34" height="11" align="right" style="border' +
        '-top-width:0; border-right-width:0; border-bottom-width:0; borde' +
        'r-left-width:2; border-color:black; border-style:solid;"><div al' +
        'ign="right"><span style="font-size:8pt;"></span></div></th>'
      
        '          <td  height="11" align="right" rowspan="4"colspan = "2' +
        '" style="border-top-width:0; border-right-width:0; border-bottom' +
        '-width:0; border-left-width:0; border-color:black; border-style:' +
        'solid;"><div align="right"><span class="style3"><img src="http:/' +
        '/www.snudh.or.kr/img/tt_logo.gif" width="316" height="61"></span' +
        '></div>'
      
        '          </tr>                                                 ' +
        '             '
      
        '        <tr height="11">                                        ' +
        '             '
      
        '          <th width="154" height="11" bgcolor="#eeeeee" style="b' +
        'order-top-width:1; border-right-width:2; border-bottom-width:1; ' +
        'border-left-width:2; border-color:black; border-style:solid;"> <' +
        'div align="right"><span style="font-size:8pt;">'#50672#52264#49688#45817'&nbsp;&nbsp;<' +
        '/span></div></th>'
      
        '          <td width="158" height="11" style="border-top-width:1;' +
        ' border-right-width:2; border-bottom-width:1; border-left-width:' +
        '2; border-color:black; border-style:solid;"><div align="right"><' +
        'span style="font-size:8pt;">@NPEN_DCSN&nbsp;&nbsp;&nbsp;&nbsp;&n' +
        'bsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</span' +
        '></div></td>'
      
        '          <td width="34" height="11" align="right" style="border' +
        '-top-width:0; border-right-width:0; border-bottom-width:0; borde' +
        'r-left-width:2; border-color:black; border-style:solid;"><div al' +
        'ign="right"><span style="font-size:8pt;"></span></div></th>'
      
        '        </tr>                                                   ' +
        '             '
      
        '        <tr height="11">                                        ' +
        '             '
      
        '          <th width="154" height="11" bgcolor="#eeeeee" rowspan ' +
        '= "2" style="border-top-width:1; border-right-width:2; border-bo' +
        'ttom-width:1; border-left-width:2; border-color:black; border-st' +
        'yle:solid;"> <div align="center"><span style="font-size:9pt;">'#44553#50668 +
        #52509#44228'&nbsp;&nbsp;</span></div></th>'#9#9
      
        '          <td width="158" height="11" rowspan="2" style="border-' +
        'top-width:1; border-right-width:2; border-bottom-width:1; border' +
        '-left-width:2; border-color:black; border-style:solid;"><div ali' +
        'gn="right"><span style="font-size:9pt;">@PY_T_SUM&nbsp;&nbsp;&nb' +
        'sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&' +
        'nbsp;</span></div></td>'#9#9'  '
      
        '          <td width="34" height="18" align="right" style="border' +
        '-top-width:0; border-right-width:0; border-bottom-width:0; borde' +
        'r-left-width:2; border-color:black; border-style:solid;"><div al' +
        'ign="right"><span style="font-size:8pt;"></span></div></th>'
      
        '        </tr>                                                   ' +
        '             '
      
        '        <tr height="11">                                        ' +
        '             '
      
        '                                                                ' +
        '             '
      
        '          <td width="34" height="16" align="right" style="border' +
        '-top-width:0; border-right-width:0; border-bottom-width:0; borde' +
        'r-left-width:2; border-color:black; border-style:solid;">'
      
        '            <p align="right" class="style3">&nbsp;</p></td>     ' +
        '             '
      
        '        </tr>'#9#9#9#9#9#9#9#9#9'   '#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9 +
        #9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9#9
      
        '    </table></td>                                               ' +
        '             '
      
        '  </tr>                                                         ' +
        '             '
      
        '</table>                                                        ' +
        '             '
      
        '</body>                                                         ' +
        '             '
      
        '</html>                                                         ' +
        '             '
      
        '                                                                ' +
        '             '
      
        '                                                                ' +
        '             '
      
        '                                                                ' +
        '             '
      
        '                                                                ' +
        '             '
      
        '                                                                ' +
        '             '
      
        '                                                                ' +
        '             '
      
        '                                                                ' +
        '             '
      
        '                                                                ' +
        '             '
      
        '                                                                ' +
        '             '
      
        '                                                                ' +
        '             '
      
        '                                                                ' +
        '             '
      
        '                                                                ' +
        '             '
      
        '                                                                ' +
        '             '
      
        '                                                                ' +
        '             '
      
        '                                                                ' +
        '             '
      
        '                                                                ' +
        '                '
      
        '                                                                ' +
        '             '
      
        '                                                                ' +
        '             '
      
        '                                                                ' +
        '             '
      
        '                                                                ' +
        '             '
      
        '                                                                ' +
        '             '
      
        '                                                                ' +
        '             '
      
        '                                                                ' +
        '             '
      
        '                                                                ' +
        '             '
      
        '                                                                ' +
        '             '
      
        '                                                                ' +
        '             '
      
        '                                                                ' +
        '                '
      
        '                                                                ' +
        '             '
      
        '                                                                ' +
        '             '
      
        '                                                                ' +
        '             '
      
        '                                                                ' +
        '             '
      
        '                                                                ' +
        '             '
      
        '                                                                ' +
        '             '
      
        '                                                                ' +
        '             '
      
        '                                                                ' +
        '             '
      
        '                                                                ' +
        '             '
      
        '                                                                ' +
        '             '
      
        '                                                                ' +
        '             '
      
        '                                                                ' +
        '             ')
    ScrollBars = ssBoth
    TabOrder = 7
    Visible = False
  end
  object Panel5: TPanel
    Left = 0
    Top = 0
    Width = 635
    Height = 12
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 0
    Visible = False
    object rg_Jobtype1: TRzRadioGroup
      Left = 7
      Top = 15
      Width = 538
      Height = 40
      Caption = ' '
      Columns = 5
      Ctl3D = True
      FlatColor = clNavy
      FlatColorAdjustment = 130
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = []
      GradientColorStyle = gcsMSOffice
      ItemFrameColor = 8409372
      ItemHotTrack = True
      ItemHighlightColor = 2203937
      ItemIndex = 0
      Items.Strings = (
        #51068#48152#51649'     '
        #53945#49688#52489#53441#51649'     '
        #45800#49884#44036' I('#47560#52712#44284')     '
        #45800#49884#44036' II     '
        #55148#47581#44540#47196'   ')
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 1
      Visible = False
      OnChanging = rg_Jobtype1Changing
      OnClick = rg_Jobtype1Click
    end
    object RzPanel3: TRzPanel
      Left = 6
      Top = 2
      Width = 90
      Height = 22
      Caption = #51204#49569#45824#49345
      Color = clHotLight
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      Visible = False
    end
  end
  object Memo3: TMemo
    Left = 558
    Top = 0
    Width = 73
    Height = 73
    ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
    Lines.Strings = (
      'Memo3')
    TabOrder = 8
    Visible = False
  end
  object bbt_Exit: TBitBtn
    Left = 461
    Top = 2
    Width = 90
    Height = 25
    Caption = #45803#44592
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 9
    OnClick = bbt_Exit1Click
    Glyph.Data = {
      36030000424D3603000000000000360000002800000010000000100000000100
      18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFECF2F6CCDBE8A5C1D680A7
      C56394B8165E931D63979999997171715454545151514F4F4F4C4C4C4A4A4A47
      474745454525679D3274A83D7CAF4784B54E8ABA3E7EAD206598FFFFFFFFFFFF
      585858A2A2A2A2A2A2A3A3A3A4A4A4A4A4A4A5A5A52F6FA578ABD278ABD373A7
      D169A0CD407FAE23679AFFFFFFFFFFFF5C5C5CA1A1A13C7340A0A1A1A3A3A3A3
      A3A3A4A4A43674AA7DAFD45B9AC95495C75896C84180AE26699DFFFFFFFFFFFF
      606060A0A0A03D7641367139A2A2A2A2A2A2A3A3A33D79B082B3D7629FCC5A9A
      C95E9BCA4381AF2C6DA037823E347E3B3179372E7534499150468F4C39733DA1
      A1A1A2A2A2457EB488B7D967A3CF619ECC639FCC4583B13171A43B874289CB92
      84C88D80C6887BC38377C17F478F4D3B743FA1A1A14C84BA8DBBDB6EA8D166A6
      D15FB4DF4785B13775A93E8B468FCE997DC68778C38173C07C74C07C79C28149
      904F547F575489BF94BFDD75ADD463B8E14BD4FF428BB83D7AAD41904A94D29F
      91D09A8DCD9689CB9284C88D519858417C469F9F9F5A8EC498C3E07CB3D774AF
      D65EC4ED4B88B3457FB244944D42914B3F8D483D89455DA4655AA06145834B9E
      9E9E9E9E9E6092C99EC7E283B8DA7DB4D77EB3D74F89B44B84B7FFFFFFFFFFFF
      7777779A9A9A3D8A45498A4F9C9C9C9D9D9D9D9D9D6696CCA2CBE389BDDC83B9
      DA84B9DA518BB55289BCFFFFFFFFFFFF7A7A7A999999529159999A999B9B9B9C
      9C9C9C9C9C6C9AD0A7CEE58FC1DF89BDDC8BBDDC538DB65A8EC2FFFFFFFFFFFF
      7D7D7D9999999999999A9A9A9A9A9A9B9B9B9B9B9B6F9DD3AAD1E7ABD1E798C7
      E191C2DE568FB76093C6FFFFFFFFFFFF8080807E7E7E7C7C7C7A7A7A77777775
      7575727272719ED46F9ED687B2DCABD3E8A9D0E65890B86797CBFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF84ACDC6D9C
      D485B1DA5A91B96D9CCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB1CAE86C9CD3709ED2}
  end
  object Panel6: TPanel
    Left = 0
    Top = 23
    Width = 635
    Height = 29
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 10
    object cbxList: TComboBox
      Left = 176
      Top = 7
      Width = 277
      Height = 20
      Hint = 'Delete key'#47484' '#45572#47476#47732' '#44050#51060' Clear'#46121#45768#45796'.'
      Style = csDropDownList
      DropDownCount = 15
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 12
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnEnter = cbxListEnter
      OnKeyDown = cbxListKeyDown
    end
    object spbt_YM: TSpinButton
      Left = 157
      Top = 8
      Width = 15
      Height = 19
      DownGlyph.Data = {
        BA000000424DBA00000000000000420000002800000009000000060000000100
        1000030000007800000000000000000000000000000000000000007C0000E003
        00001F000000E03DE03DE03DE03DE03DE03DE03DE03DE03D0300E03DE03DE03D
        E03D0000E03DE03DE03DE03D0004E03DE03DE03D000000000000E03DE03DE03D
        B602E03DE03D00000000000000000000E03DE03DD400E03D0000000000000000
        000000000000E03DE800E03DE03DE03DE03DE03DE03DE03DE03DE03DC681}
      TabOrder = 1
      UpGlyph.Data = {
        BA000000424DBA00000000000000420000002800000009000000060000000100
        1000030000007800000000000000000000000000000000000000007C0000E003
        00001F000000E03DE03DE03DE03DE03DE03DE03DE03DE03D0500E03D00000000
        00000000000000000000E03DE800E03DE03D00000000000000000000E03DE03D
        6B00E03DE03DE03D000000000000E03DE03DE03D0800E03DE03DE03DE03D0000
        E03DE03DE03DE03DE800E03DE03DE03DE03DE03DE03DE03DE03DE03DC781}
      OnDownClick = spbt_YMDownClick
      OnUpClick = spbt_YMUpClick
    end
    object mskYM: TMaskEdit
      Left = 97
      Top = 7
      Width = 61
      Height = 20
      Cursor = crIBeam
      EditMask = '!9999-!99;0;_'
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 7
      TabOrder = 2
      Text = '199907'
      OnEnter = mskYMEnter
      OnKeyDown = mskYMKeyDown
    end
    object RzPanel1: TRzPanel
      Left = 6
      Top = 5
      Width = 90
      Height = 22
      Caption = #51648#44553#45380#50900
      Color = clHotLight
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
    end
  end
  object CDSet_List: TADOQuery
    ParamCheck = False
    Parameters = <>
    Left = 312
  end
  object SMTP: TIdSMTP
    MaxLineAction = maException
    ReadTimeout = 0
    RecvBufferSize = 8192
    Host = '172.16.90.154'
    Port = 25
    AuthenticationType = atNone
    Password = 'rkdhsdkdl@~!'
    Username = 'Administrator'
    Left = 264
    Top = 92
  end
  object OpenDialog1: TOpenDialog
    Left = 232
    Top = 92
  end
  object IdMsgSend: TIdMessage
    AttachmentEncoding = 'MIME'
    BccList = <>
    CCList = <>
    ContentType = 'text/plain'
    Encoding = meMIME
    Recipients = <>
    ReplyTo = <>
    Left = 196
    Top = 92
  end
  object CDSet1: TADOQuery
    Connection = GBDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    ParamCheck = False
    Parameters = <>
    SQL.Strings = (
      
        '   SELECT          /*'#44553#50668#51068#51088'*/                    A.PY_DT          ' +
        '       PY_DT,'
      
        '                   /*'#44060#51064#48264#54840'*/                    A.ID             ' +
        '       ID,'
      
        '                   /*'#51649#51333#53076#46300'*/                    A.JOBTYPE_CD     ' +
        '       JOBTYPE_CD,'
      
        '                   /*'#49457#47749'*/                        A.NM           ' +
        '         NM,'
      
        '                   /*'#51452#48124#46321#47197#48264#54840'*/                A.SSN              ' +
        '     SSN,'
      
        '                   /*'#51649#51333#44396#48516'*/                    A.JOBTYPE1_CD    ' +
        '       JOBTYPE1_CD,'
      
        '                   /*'#51649#44553#53076#46300'*/                    A.POSRK_CD       ' +
        '       POSRK_CD,'
      
        '                   /*'#52572#49888#54840#48393'*/                    A.NEW_PYSTEP     ' +
        '       NEW_PYSTEP,'
      
        '                   /*'#44396#54840#48393'*/                      A.OLD_PYSTEP    ' +
        '        OLD_PYSTEP,'
      
        '                   /*'#54924#44228#45800#50948#53076#46300'*/                A.COST_UNT_CD      ' +
        '     COST_UNT_CD,'
      
        '                                                   B.DEPT_NM    ' +
        '           DEPT_CD,'
      
        '                   /*'#51648#44553#51008#54665#53076#46300'1*/               A.PY_BNK_CD1       ' +
        '     PY_BNK_CD1,'
      
        '                   /*'#44553#50668#51060#52404#53685#51109#48264#54840'1*/           A.PY_BOOK_1          ' +
        '   PY_BOOK_1,'
      
        '                   /*'#51648#44553#51008#54665#53076#46300'2*/               A.PY_BNK_CD2       ' +
        '     PY_BNK_CD2,'
      
        '                   /*'#44553#50668#51060#52404#53685#51109#48264#54840'2*/           A.PY_BOOK_2          ' +
        '   PY_BOOK_2,'
      
        '                   /*'#48376#48393'*/                        A.PYMT_BON     ' +
        '         PYMT_BON,'
      
        '                   /*'#51649#52293#49688#45817'*/                    A.DUTY_ALW       ' +
        '       DUTY_ALW,'
      
        '                   /*'#51649#47924#49688#45817'*/                    A.JOB_ALW        ' +
        '       JOB_ALW,'
      
        '                   /*'#51652#47308#49688#45817'*/                    A.TRT_ALW        ' +
        '       TRT_ALW,'
      
        '                   /*'#51648#51221#51652#47308#49688#45817'*/                A.PRTRT_ALW        ' +
        '     PRTRT_ALW,'
      
        '                   /*'#44592#49696#49688#45817'*/                    A.TECH_ALW       ' +
        '       TECH_ALW,'
      
        '                   /*'#52636#45225#49688#45817'*/                    A.MNTR_ALW       ' +
        '       MNTR_ALW,'
      
        '                   /*'#48324#51221#49688#45817'*/                    A.SPEC_ALW       ' +
        '       SPEC_ALW,'
      
        '                   /*'#44048#49324#49688#45817'*/                    A.AUDT_ALW       ' +
        '       AUDT_ALW,'
      
        '                   /*'#48708#49436#49688#45817'*/                    A.SEC_ALW        ' +
        '       SEC_ALW,'
      
        '                   /*'#48152#51109#49688#45817'*/                    A.LDR_ALW        ' +
        '       LDR_ALW,'
      
        '                   /*'#51221#50529#49688#45817'*/                    A.FXMN_ALW       ' +
        '       FXMN_ALW,'
      
        '                   /*'#51109#44592#44540#49549#49688#45817'*/                A.LTERM_ALW        ' +
        '     LTERM_ALW,'
      
        '                   /*'#44032#44228#48372#51312#49688#45817'*/                A.LVSPRT_ALW       ' +
        '     LVSPRT_ALW,'
      
        '                   /*'#44553#49885#48372#51312#48708'*/                  A.MEAL_SPRT_M     ' +
        '      MEAL_SPRT_M,'
      
        '                   /*'#44368#53685#48372#51312#48708'*/                  A.TRAF_SPRT_M     ' +
        '      TRAF_SPRT_M,'
      
        '                   /*'#44032#51313#49688#45817'*/                    A.FAMLY_ALW      ' +
        '       FAMLY_ALW,'
      
        '                   /*'#50948#54744#49688#45817'*/                    A.DNGR_ALW       ' +
        '       DNGR_ALW,'
      
        '                   /*'#45824#50864#49688#45817'*/                    A.DWOO_ALW       ' +
        '       DWOO_ALW,'
      
        '                   /*'#44592#53440#49688#45817'1*/                   A.OTH1_ALW       ' +
        '       OTH1_ALW,'
      
        '                   /*'#44592#53440#49688#45817'2*/                   A.OTH2_ALW       ' +
        '       OTH2_ALW,'
      
        '                   /*'#44592#53440#49688#45817'3*/                   A.OTH3_ALW       ' +
        '       OTH3_ALW,'
      
        '                   /*'#44592#53440#51648#44553'1*/                   A.OTHER_PY1      ' +
        '       OTHER_PY1,'
      
        '                   /*'#44592#53440#51648#44553'2*/                   A.OTHER_PY2      ' +
        '       OTHER_PY2,'
      
        '                   /*'#51473#44256#54617#51088#44552'*/                  A.TEEN_FEE        ' +
        '      TEEN_FEE,'
      
        '                   /*'#45824#54617#54617#51088#44552'*/                  A.UNIV_SPRT       ' +
        '      UNIV_SPRT,'
      
        '                   /*'#50629#47924#48372#51312#48708'*/                  A.PRMT_ALW        ' +
        '      PRMT_ALW,'
      
        '                   /*'#55092#51068#44540#47924#49688#45817'*/                A.HOLI_ALW         ' +
        '     HOLI_ALW,'
      
        '                   /*'#49884#44036#50808#49688#45817'*/                  A.OT_ALW          ' +
        '      OT_ALW,'
      
        '                   /*'#50556#44036#44540#47924#49688#45817'*/                A.NGT_ALW          ' +
        '     NGT_ALW,'
      
        '                   /*'#53685#49345#50556#44540#49688#45817'*/                A.NNGT_ALW         ' +
        '     NNGT_ALW,'
      
        '                   /*'#49884#44036#51228#49884#44036#44553'*/                A.PTM_PTMPY        ' +
        '     PTM_PTMPY,'
      
        '                   /*'#49884#44036#51228#65327#65332#49688#45817'*/              A.PTM_OTPY          ' +
        '    PTM_OTPY ,'
      
        '                   /*'#49345#50668#44552'*/                      A.BNS           ' +
        '        BNS,'
      
        '                   /*'#53945#48324#49345#50668#44552'*/                  A.SPC_BNS         ' +
        '      SPC_BNS,'
      
        '                   /*'#52404#47141#45800#47144#48708'*/                  A.PTRAIN_MN       ' +
        '      PTRAIN_MN,'
      
        '                   /*'#51221#44540#49688#45817'*/                    A.ATT_ALW        ' +
        '       ATT_ALW,'
      
        '                   /*'#49457#44284#44553'*/                      A.INCNTIV       ' +
        '        INCNTIV,'
      
        '                   /*'#50672#50900#52264#49688#45817'*/                  A.NOREST_ALW      ' +
        '      NOREST_ALW ,'
      
        '                   /*'#44553#50668#44049#44540#49464'*/                  A.PY_GATAX        ' +
        '      PY_GATAX,'
      
        '                   /*'#44553#50668#49464#50529#44277#51228'*/                A.PY_TAX_D         ' +
        '     PY_TAX_D,'
      
        '                   /*'#44553#50668#44592#44552#52636#50672#44552'*/              A.PY_FUND_MN        ' +
        '    PY_FUND_MN,'
      
        '                   /*'#44049#44540#49464#51669#49688#50529'*/                A.PY_GATAX_C       ' +
        '     PY_GATAX_C,'
      
        '                   /*'#44553#50668#51452#48124#49464'*/                  A.PY_RES_TAX      ' +
        '      PY_RES_TAX,'
      
        '                   /*'#49345#50668#44049#44540#49464'*/                  A.BNS_GATAX       ' +
        '      BNS_GATAX,'
      
        '                   /*'#49345#50668#49464#50529#44277#51228'*/                A.BNS_TAX_D        ' +
        '     BNS_TAX_D,'
      
        '                   /*'#49345#50668#44592#44552#52636#50672'*/                A.BNS_FUND_MN      ' +
        '     BNS_FUND_MN,'
      
        '                   /*'#49345#50668#44036#44553#49464#51669#49688'*/              A.BNS_GATAX_C       ' +
        '    BNS_GATAX_C,'
      
        '                   /*'#49345#50668#51452#48124#49464'*/                  A.BNS_RES_TAX     ' +
        '      BNS_RES_TAX,'
      
        '                   /*'#51116#54805#51200#52629'*/                    A.JAEH_SVG       ' +
        '       JAEH_SVG,'
      
        '                   /*'#44540#47196#51088#51109#44592#51200#52629'*/              A.WKER_SVG          ' +
        '    WKER_SVG,'
      
        '                   /*'#45453#50612#52492#53945#48324#49464'*/                A.RURAL_TAX        ' +
        '     RURAL_TAX,'
      
        '                   /*'#48708#44284#49464'*/                      A.EXEMPT        ' +
        '        EXEMPT,'
      
        '                   /*'#44368#50896#44277#51228#44552'*/                  A.TEACH_MN        ' +
        '      TEACH_MN ,'
      
        '                   /*'#44368#50896#44277#51228#45824#52636'*/                A.TEACH_LND        ' +
        '     TEACH_LND,'
      
        '                   /*'#44397#48124#50672#44552'*/                    A.NPEN_MONY      ' +
        '       NPEN_MONY,'
      
        '                   /*'#51032#47308#48372#54744#47308'*/                  A.CAREINS_MN      ' +
        '      CAREINS_MN,'
      
        '                   /*'#47560#51020#44552#44256#49345#54872'*/                A.VILBNK_RPY       ' +
        '     VILBNK_RPY,'
      
        '                   /*'#45432#51312#54924#48708'*/                    A.UNFEE_DED      ' +
        '       UNFEE_DED,'
      
        '                   /*'#44592#49689#49324#48708'*/                    A.DON_DED        ' +
        '       DON_DED,'
      
        '                   /*'#51109#44592#48156#51204#44592#44552'*/                A.LFUND_DED        ' +
        '     LFUND_DED,'
      
        '                   /*'#44036#54840#54801#54924#48708'*/                  A.ASCN_DED        ' +
        '      ASCN_DED,'
      
        '                   /*'#54632#49688#54924#48708'*/                    A.HAMSU_DED      ' +
        '       HAMSU_DED,'
      
        '                   /*'#51452#52264#50836#44552'*/                    A.PARKI_DED      ' +
        '       PARKI_DED,'
      
        '                   /*'#51008#54665#45824#52636#49345#54872'*/                A.BNKLN_DED        ' +
        '     BNKLN_DED,'
      
        '                   /*'#44592#48512#44552'*/                      A.DONAT_MONY    ' +
        '        DONAT_MONY,'
      
        '                   /*'#44592#53440#53580#45768#49828'*/                  A.OTH_TENNIS      ' +
        '      OTH_TENNIS,'
      
        '                   /*'#44592#53440#51032#44397'*/                    A.OTH_DR         ' +
        '       OTH_DR,'
      
        '                   /*'#44592#53440#45236#44284#51076#49345'*/                A.OTH_INLAB        ' +
        '     OTH_INLAB,'
      
        '                   /*'#44368#49688#54801#51032#54924#48708'*/                CASE A.OTH_INLAB WH' +
        'EN 25000'
      
        '                                                                ' +
        '    THEN 5000'
      
        '                                                                ' +
        '    ELSE 0 END   OTH_INLAB1,'
      
        '                   /*'#51076#49345#44368#49688#54924#48708'*/                CASE A.OTH_INLAB WH' +
        'EN 25000'
      
        '                                                                ' +
        '    THEN 10000'
      
        '                                                                ' +
        '    ELSE 0 END   OTH_INLAB2,'
      
        '                   /*'#44368#49688#49345#51312#54924#48708'*/                CASE A.OTH_INLAB WH' +
        'EN 25000'
      
        '                                                                ' +
        '    THEN 10000'
      
        '                                                                ' +
        '    ELSE 0 END   OTH_INLAB3,'
      
        '                   /*'#44592#53440#44277#51228#44552#50529'1*/               A.OTH_D_MN1        ' +
        '     OTH_D_MN1,'
      
        '                   /*'#44592#53440#44277#51228#44552#50529'2*/               A.OTH_D_MN2        ' +
        '     OTH_D_MN2,'
      
        '                   /*'#51221#49328#50696#52824#44552'*/                  A.DEPOSIT         ' +
        '      DEPOSIT,'
      
        '                   /*'#46020#49436#51105#51648#45824'*/                  A.BOOK_MAGA       ' +
        '      BOOK_MAGA,'
      
        '                   /*'#44256#50857#48372#54744'*/                    A.EMP_INS        ' +
        '       EMP_INS,'
      
        '                   /*'#49328#51116#48372#54744'*/                    A.INDI_INS       ' +
        '       INDI_INS,'
      
        '                   /*'#44277#51228#50529#44228'*/                    A.D_MONY_SUM     ' +
        '       D_MONY_SUM,'
      
        '                   /*'#44553#50668#52509#50529'*/                    A.PY_T_SUM       ' +
        '       PY_T_SUM,'
      
        '                   /*'#49892#49688#47161#50529'*/                    A.NETINCOM       ' +
        '       NETINCOM,'
      
        '                   /*'#52292#44428#44032#50517#47448'*/                  A.CREDIT_FS       ' +
        '      CREDIT_FS,'
      
        '                   /*'#45817#51649#48708'*/                      A.ONWTCH_MN     ' +
        '        ONWTCH_MN,'
      
        '                   /*'#47749#51208#55092#44032#48708'*/                  A.TVAC_BON        ' +
        '      TVAC_BON,'
      
        '                   /*'#50672#44396#48372#51312#48708'*/                  A.RSRCH_ALW       ' +
        '      RSRCH_ALW,'
      
        '                   /*'#44397#44256#44368#50896#48372#51312'*/                A.NT_TEACH_S       ' +
        '     NT_TEACH_S,'
      
        '                   /*'#51221#50529#44368#50977#51648#50896#48708'*/              A.FX_EDU_S          ' +
        '    FX_EDU_S,'
      
        '                   /*'#44368#51116#50672#44396#48708'*/                  A.TEXT_RSRCH      ' +
        '      TEXT_RSRCH,'
      
        '                   /*'#44368#49688#51649#50672#44396#48708'*/                A.PROF_RSRCH       ' +
        '     PROF_RSRCH,'
      
        '                   /*'#44368#49688#51649#52824#44284#49457#44284#44553'*/            A.PROF_DENBN         ' +
        '   PROF_DENBN,'
      
        '                   /*'#47749#51208#44540#47924#49688#45817'*/                A.TVAC_WKALW       ' +
        '     TVAC_WKALW,'
      
        '                   /*'#48324#51221#51649#52293#49688#45817'*/                A.SP_C_ALW         ' +
        '     SP_C_ALW,'
      
        '                   /*'#48324#51221#50629#47924#48372#51312#49688#45817'*/            A.SP_P_ALW           ' +
        '   SP_P_ALW,'
      
        '                   /*'#48324#51221#51204#47928#51649#49688#45817'*/              A.SP_E_ALW          ' +
        '    SP_E_ALW,'
      
        '                   /*'#53685#49345#51076#44552'*/                    A.NORMAL_SAL     ' +
        '       NORMAL_SAL,'
      
        '                   /*'#53945#44540#55092#51068#44540#47924#51068#49688'*/            A.OT_HOL_WK          ' +
        '   OT_HOL_WK,'
      
        '                   /*'#53945#44540#49884#44036#50808#44540#47924#49884#44036'*/          A.OT_OVR_TM           ' +
        '  OT_OVR_TM,'
      
        '                   /*'#53945#44540#50556#44036#44540#47924#49884#44036'*/            A.OT_NGT_TM          ' +
        '   OT_NGT_TM,'
      
        '                   /*'#53945#44540#53685#49345#50556#44540'*/                A.OT_NORMAL        ' +
        '     OT_NORMAL,'
      
        '                   /*'#53945#44540#47749#51208#44540#47924'*/                A.OT_TM1           ' +
        '     OT_TM1,'
      
        '                   /*'#53945#44540#49884#44036#51228#51452#55092#51068#49884#44036#49688'*/      A.OT_TM2                ' +
        'OT_TM2,'
      
        '                   /*'#53945#44540#49884#44036#51228#51452#55092#51068#49884#44036#49688'*/      A.OT_TM3                ' +
        'OT_TM3,'
      
        '                   /*'#53945#44540#49884#44036#51228#51452#55092#51068#49884#44036#49688'*/      A.TRA_SPRT_ALW          ' +
        'TRA_SPRT_ALW,'
      
        '                   /*'#53945#44540#49884#44036#51228#51452#55092#51068#49884#44036#49688'*/      A.COO_TRT_ALW           ' +
        'COO_TRT_ALW,'
      
        '                   /*'#53945#44540#49884#44036#51228#51452#55092#51068#49884#44036#49688'*/      A.RETCOM_D_MN           ' +
        'RETCOM_D_MN,'
      
        '                                                   A.RETCOM_ALW ' +
        '           RETCOM_ALW,'
      
        '                   /* sort '#49692#49436' */                 B.SERIALNO     ' +
        '         SERIALNO'
      '     FROM GBMOSALT A, CCDEPART B'
      '    WHERE 1    =    1'
      '      AND A.PY_DT = '#39'20041230'#39
      '      AND A.PY_CD = '#39'2'#39
      '      AND A.HOSPI_CLS = '#39'1'#39
      '      AND A.JOBTYPE1_CD = '#39'1'#39
      '      AND B.DEPT_CD =* A.COST_UNT_CD'
      '      AND (A.PY_T_SUM + A.ONWTCH_MN) > 0'
      '      ORDER BY DEPT_CD')
    Left = 280
  end
end
