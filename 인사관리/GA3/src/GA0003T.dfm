object GA0003S: TGA0003S
  Left = 263
  Top = 175
  Width = 696
  Height = 480
  Caption = '교육관리'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsMDIForm
  Menu = MainMenu3
  OldCreateOrder = True
  Position = poScreenCenter
  WindowState = wsMaximized
  WindowMenu = Window1
  PixelsPerInch = 96
  TextHeight = 13
  object MainMenu3: TMainMenu
    Left = 48
    Top = 48
    object MenuItem4: TMenuItem
      Caption = '코드관리'
      object N0400: TMenuItem
        Caption = '교육코드관리'
        OnClick = N0400Click
      end
    end
    object MenuItem85: TMenuItem
      Caption = '교육관리'
      object MenuItem86: TMenuItem
        Caption = '교육과정등록'
        OnClick = MenuItem86Click
      end
      object MenuItem87: TMenuItem
        Caption = '교육과정관리'
        OnClick = MenuItem87Click
      end
      object MenuItem88: TMenuItem
        Caption = '-'
      end
      object MenuItem89: TMenuItem
        Caption = '교육신청'
        OnClick = MenuItem89Click
      end
      object MenuItem90: TMenuItem
        Caption = '교육승인(부서장)'
        OnClick = MenuItem90Click
      end
      object MenuItem91: TMenuItem
        Caption = '-'
      end
      object MenuItem92: TMenuItem
        Caption = '교육신청자관리'
        OnClick = MenuItem92Click
      end
      object MenuItem93: TMenuItem
        Caption = '교육성적관리'
        OnClick = MenuItem93Click
      end
      object MenuItem94: TMenuItem
        Caption = '개인별교육현황'
        OnClick = MenuItem94Click
      end
      object MenuItem95: TMenuItem
        Caption = '교육이수자현황'
        OnClick = MenuItem95Click
      end
    end
    object MenuItem96: TMenuItem
      Caption = '해외/위탁교육'
      object MenuItem97: TMenuItem
        Caption = '해외연수사항관리'
        OnClick = MenuItem97Click
      end
      object MenuItem98: TMenuItem
        Caption = '위탁교육자관리'
        OnClick = MenuItem98Click
      end
      object MenuItem99: TMenuItem
        Caption = '위탁교육자현황'
        OnClick = MenuItem99Click
      end
    end
    object MenuItem100: TMenuItem
      Caption = '원외/보수교육'
      object MenuItem101: TMenuItem
        Caption = '원외교육자관리'
        OnClick = MenuItem101Click
      end
      object MenuItem102: TMenuItem
        Caption = '보수교육이수자관리'
        OnClick = MenuItem102Click
      end
    end
    object Window1: TMenuItem
      Caption = 'Window'
      object N_Tile: TMenuItem
        Caption = '바둑판 배열'
        OnClick = N_TileClick
      end
      object N_CasCade: TMenuItem
        Caption = '계단식 배열'
        OnClick = N_CasCadeClick
      end
      object N_Arrange: TMenuItem
        Caption = '아이콘 정렬'
        OnClick = N_ArrangeClick
      end
      object N1: TMenuItem
        Caption = '-'
      end
      object N2: TMenuItem
        Caption = '모두 닫기'
        OnClick = N2Click
      end
    end
  end
end
