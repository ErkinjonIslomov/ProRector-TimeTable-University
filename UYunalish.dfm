object FYunalish: TFYunalish
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Mutaxassislik'
  ClientHeight = 196
  ClientWidth = 484
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Segoe UI'
  Font.Style = []
  KeyPreview = True
  Position = poScreenCenter
  OnClose = FormClose
  OnDestroy = FormDestroy
  TextHeight = 17
  object dxPanel1: TdxPanel
    Left = 0
    Top = 146
    Width = 484
    Height = 50
    Align = alBottom
    Frame.Borders = [bTop]
    TabOrder = 3
    ExplicitTop = 128
    ExplicitWidth = 388
    object cxButton1: TcxButton
      Left = 139
      Top = 9
      Width = 100
      Height = 30
      Caption = 'OK'
      ModalResult = 1
      TabOrder = 0
    end
    object cxButton2: TcxButton
      Left = 245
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
    Caption = 'Nomi:'
    Transparent = True
  end
  object cxDBTextEdit1: TcxDBTextEdit
    Left = 115
    Top = 24
    DataBinding.DataField = 'Name'
    DataBinding.DataSource = DM.DYunalish
    TabOrder = 0
    Width = 350
  end
  object cxLabel2: TcxLabel
    Left = 24
    Top = 59
    Caption = 'Qisqacha:'
    Transparent = True
  end
  object cxDBTextEdit2: TcxDBTextEdit
    Left = 115
    Top = 59
    DataBinding.DataField = 'Short'
    DataBinding.DataSource = DM.DYunalish
    TabOrder = 1
    Width = 350
  end
  object cxLabel3: TcxLabel
    Left = 24
    Top = 94
    Caption = 'Shifr:'
    Transparent = True
  end
  object cxDBTextEdit3: TcxDBTextEdit
    Left = 115
    Top = 94
    DataBinding.DataField = 'Shifr'
    DataBinding.DataSource = DM.DYunalish
    TabOrder = 2
    Width = 350
  end
end
