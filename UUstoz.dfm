object FUstoz: TFUstoz
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Professor-o'#39'qituvchi'
  ClientHeight = 258
  ClientWidth = 484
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
    Top = 208
    Width = 484
    Height = 50
    Align = alBottom
    Frame.Borders = [bTop]
    TabOrder = 11
    ExplicitTop = 187
    ExplicitWidth = 503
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
    Top = 21
    Caption = 'O'#39'qituvchi nomi:'
    Transparent = True
  end
  object cxDBTextEdit1: TcxDBTextEdit
    Left = 153
    Top = 21
    DataBinding.DataField = 'Name'
    DataBinding.DataSource = DM.DUstoz
    TabOrder = 0
    Width = 312
  end
  object cxLabel2: TcxLabel
    Left = 24
    Top = 137
    Caption = 'Kafedra nomi:'
    Transparent = True
  end
  object CYunalish: TcxDBLookupComboBox
    Left = 153
    Top = 126
    DataBinding.DataField = 'KafedraID'
    DataBinding.DataSource = DM.DUstoz
    Properties.CaseSensitiveSearch = True
    Properties.DropDownListStyle = lsFixedList
    Properties.DropDownRows = 25
    Properties.KeyFieldNames = 'ID'
    Properties.ListColumns = <
      item
        FieldName = 'Name'
      end>
    Properties.ListOptions.ShowHeader = False
    Properties.ListSource = DM.DKafedra
    TabOrder = 5
    Width = 277
  end
  object cxButton3: TcxButton
    Left = 365
    Top = 161
    Width = 100
    Height = 29
    Caption = 'Ish vaqti'
    OptionsImage.ImageIndex = 6
    OptionsImage.Images = DM.SmallImageList
    TabOrder = 8
    TabStop = False
    OnClick = cxButton3Click
  end
  object cxButton4: TcxButton
    Left = 436
    Top = 126
    Width = 29
    Height = 29
    OptionsImage.ImageIndex = 7
    OptionsImage.Images = DM.SmallImageList
    PaintStyle = bpsGlyph
    TabOrder = 6
    OnClick = cxButton4Click
  end
  object cxLabel5: TcxLabel
    Left = 24
    Top = 56
    Caption = 'Qisqacha:'
    Transparent = True
  end
  object cxDBTextEdit2: TcxDBTextEdit
    Left = 153
    Top = 56
    DataBinding.DataField = 'Short'
    DataBinding.DataSource = DM.DUstoz
    TabOrder = 1
    Width = 312
  end
  object cxLabel6: TcxLabel
    Left = 24
    Top = 91
    Caption = 'Izoh:'
    Transparent = True
  end
  object cxDBTextEdit3: TcxDBTextEdit
    Left = 153
    Top = 91
    DataBinding.DataField = 'Izoh'
    DataBinding.DataSource = DM.DUstoz
    TabOrder = 3
    Width = 312
  end
  object cxDBCheckBox1: TcxDBCheckBox
    Left = 153
    Top = 161
    Caption = 'Darchalarni hisobga olish'
    DataBinding.DataField = 'Darcha'
    DataBinding.DataSource = DM.DUstoz
    Style.TransparentBorder = False
    TabOrder = 9
    Transparent = True
  end
end
