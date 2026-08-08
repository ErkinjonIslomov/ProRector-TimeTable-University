object FDarsTuri: TFDarsTuri
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Dars turi'
  ClientHeight = 154
  ClientWidth = 434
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
    Top = 104
    Width = 434
    Height = 50
    Align = alBottom
    Frame.Borders = [bTop]
    TabOrder = 2
    ExplicitTop = 96
    ExplicitWidth = 388
    object cxButton1: TcxButton
      Left = 114
      Top = 9
      Width = 100
      Height = 30
      Caption = 'OK'
      ModalResult = 1
      TabOrder = 0
    end
    object cxButton2: TcxButton
      Left = 220
      Top = 9
      Width = 100
      Height = 30
      Caption = 'Bekor qilish'
      ModalResult = 2
      TabOrder = 1
    end
  end
  object cxLabel1: TcxLabel
    Left = 24
    Top = 24
    Caption = 'Nomi (masalan: Ma'#39'ruza):'
    Transparent = True
  end
  object cxDBTextEdit1: TcxDBTextEdit
    Left = 197
    Top = 23
    DataBinding.DataField = 'Name'
    DataBinding.DataSource = DM.DDarsTuri
    TabOrder = 0
    Width = 212
  end
  object cxLabel2: TcxLabel
    Left = 24
    Top = 58
    Caption = 'Qisqacha (Masalan: M):'
    Transparent = True
  end
  object cxDBTextEdit2: TcxDBTextEdit
    Left = 197
    Top = 58
    DataBinding.DataField = 'Short'
    DataBinding.DataSource = DM.DDarsTuri
    TabOrder = 3
    Width = 212
  end
end
