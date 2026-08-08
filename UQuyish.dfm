object FQuyish: TFQuyish
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Buferdan ma'#39'lumot qo'#39'yish'
  ClientHeight = 541
  ClientWidth = 488
  Color = clBtnFace
  TransparentColor = True
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnClose = FormClose
  OnDestroy = FormDestroy
  OnShow = FormShow
  TextHeight = 17
  object C1: TcxCheckListBox
    Left = 20
    Top = 26
    Width = 450
    Height = 450
    EditValueFormat = cvfStatesString
    Items = <>
    ParentFont = False
    Style.BorderStyle = cbsOffice11
    Style.Font.Charset = DEFAULT_CHARSET
    Style.Font.Color = clWindowText
    Style.Font.Height = -15
    Style.Font.Name = 'Segoe UI'
    Style.Font.Style = []
    Style.IsFontAssigned = True
    TabOrder = 0
    TabWidth = 30
  end
  object dxPanel1: TdxPanel
    Left = 0
    Top = 491
    Width = 488
    Height = 50
    Align = alBottom
    Frame.Borders = [bTop]
    TabOrder = 1
    object cxButton1: TcxButton
      Left = 140
      Top = 9
      Width = 100
      Height = 30
      Caption = 'OK'
      ModalResult = 1
      TabOrder = 0
    end
    object cxButton2: TcxButton
      Left = 246
      Top = 9
      Width = 100
      Height = 30
      Caption = 'Bekor qilish'
      ModalResult = 2
      TabOrder = 1
    end
  end
end
