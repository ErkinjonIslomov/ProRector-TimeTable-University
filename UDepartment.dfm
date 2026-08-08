object FDepartment: TFDepartment
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Kafedra'
  ClientHeight = 157
  ClientWidth = 484
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  TextHeight = 17
  object dxPanel1: TdxPanel
    Left = 0
    Top = 107
    Width = 484
    Height = 50
    Align = alBottom
    Frame.Borders = [bTop]
    TabOrder = 2
    object BOK: TcxButton
      Left = 139
      Top = 9
      Width = 100
      Height = 30
      Caption = 'OK'
      ModalResult = 1
      TabOrder = 0
    end
    object BCancel: TcxButton
      Left = 245
      Top = 9
      Width = 100
      Height = 30
      Caption = 'Bekor qilish'
      ModalResult = 2
      TabOrder = 1
    end
  end
  object L1: TcxLabel
    Left = 24
    Top = 23
    Caption = 'Nomi:'
    Transparent = True
  end
  object EName: TcxDBTextEdit
    Left = 112
    Top = 23
    DataBinding.DataField = 'Name'
    DataBinding.DataSource = DM.DDepartments
    TabOrder = 0
    Width = 345
  end
  object L2: TcxLabel
    Left = 24
    Top = 58
    Caption = 'Qisqacha:'
    Transparent = True
  end
  object EShort: TcxDBTextEdit
    Left = 112
    Top = 58
    DataBinding.DataField = 'Short'
    DataBinding.DataSource = DM.DDepartments
    TabOrder = 1
    Width = 345
  end
end
