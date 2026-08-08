object FStream: TFStream
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Oqim'
  ClientHeight = 163
  ClientWidth = 514
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Segoe UI'
  Font.Style = []
  KeyPreview = True
  Position = poScreenCenter
  OnDestroy = FormDestroy
  TextHeight = 17
  object dxPanel1: TdxPanel
    Left = 0
    Top = 113
    Width = 514
    Height = 50
    Align = alBottom
    Frame.Borders = [bTop]
    TabOrder = 0
    ExplicitTop = 111
    object BOK: TcxButton
      Left = 154
      Top = 9
      Width = 100
      Height = 30
      Caption = 'OK'
      ModalResult = 1
      TabOrder = 0
    end
    object BNO: TcxButton
      Left = 260
      Top = 9
      Width = 100
      Height = 30
      Caption = 'Bekor qilish'
      ModalResult = 2
      TabOrder = 1
    end
  end
  object L1: TcxLabel
    Left = 16
    Top = 24
    AutoSize = False
    Caption = 'Nomi:'
    Properties.Alignment.Horz = taRightJustify
    Properties.Alignment.Vert = taVCenter
    Transparent = True
    Height = 29
    Width = 66
    AnchorX = 82
    AnchorY = 39
  end
  object cxLabel1: TcxLabel
    Left = 16
    Top = 59
    AutoSize = False
    Caption = 'Guruhlar:'
    Properties.Alignment.Horz = taRightJustify
    Properties.Alignment.Vert = taVCenter
    Transparent = True
    Height = 29
    Width = 66
    AnchorX = 82
    AnchorY = 74
  end
  object CGroups: TcxCheckComboBox
    Left = 96
    Top = 59
    Properties.EmptySelectionText = 'Guruh(lar) tanlanmagan!'
    Properties.DropDownRows = 25
    Properties.IncrementalFiltering = True
    Properties.Items = <>
    Style.TransparentBorder = False
    TabOrder = 3
    Width = 393
  end
  object EName: TcxDBTextEdit
    Left = 96
    Top = 24
    DataBinding.DataField = 'Name'
    DataBinding.DataSource = DM.DStreams
    TabOrder = 4
    Width = 393
  end
end
