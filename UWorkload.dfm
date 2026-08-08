object FWorkload: TFWorkload
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Yuklama'
  ClientHeight = 574
  ClientWidth = 624
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  TextHeight = 15
  object dxPanel1: TdxPanel
    Left = 0
    Top = 524
    Width = 624
    Height = 50
    Align = alBottom
    Frame.Borders = [bTop]
    TabOrder = 0
    object BOK: TcxButton
      Left = 209
      Top = 9
      Width = 100
      Height = 30
      Caption = 'OK'
      ModalResult = 1
      TabOrder = 0
    end
    object BCancel: TcxButton
      Left = 315
      Top = 9
      Width = 100
      Height = 30
      Caption = 'Bekor qilish'
      ModalResult = 2
      TabOrder = 1
    end
  end
  object cxButton1: TcxButton
    Left = 384
    Top = 32
    Width = 75
    Height = 25
    Caption = 'cxButton1'
    TabOrder = 1
    OnClick = cxButton1Click
  end
end
