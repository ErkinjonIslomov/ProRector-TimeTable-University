object FCount: TFCount
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Miqdor'
  ClientHeight = 119
  ClientWidth = 334
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnClose = FormClose
  OnDestroy = FormDestroy
  TextHeight = 17
  object dxPanel1: TdxPanel
    Left = 0
    Top = 69
    Width = 334
    Height = 50
    Align = alBottom
    Frame.Borders = [bTop]
    TabOrder = 1
    object cxButton1: TcxButton
      Left = 64
      Top = 9
      Width = 100
      Height = 30
      Caption = 'OK'
      ModalResult = 1
      TabOrder = 0
    end
    object cxButton2: TcxButton
      Left = 170
      Top = 9
      Width = 100
      Height = 30
      Caption = 'Bekor qilish'
      ModalResult = 2
      TabOrder = 1
    end
  end
  object l1: TcxLabel
    Left = 24
    Top = 24
    Caption = 'Kafedralar soni:'
    Transparent = True
  end
  object cxSpinEdit1: TcxSpinEdit
    Left = 176
    Top = 24
    TabOrder = 0
    OnKeyDown = cxSpinEdit1KeyDown
    Width = 100
  end
end
