object FTeacher: TFTeacher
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
    Top = 21
    Caption = 'O'#39'qituvchi nomi:'
    Transparent = True
  end
  object EName: TcxDBTextEdit
    Left = 153
    Top = 21
    DataBinding.DataField = 'Name'
    DataBinding.DataSource = DM.DTeachers
    TabOrder = 0
    Width = 312
  end
  object L4: TcxLabel
    Left = 24
    Top = 137
    Caption = 'Kafedra nomi:'
    Transparent = True
  end
  object CDepartament: TcxDBLookupComboBox
    Left = 153
    Top = 126
    DataBinding.DataField = 'DepartmentID'
    DataBinding.DataSource = DM.DTeachers
    Properties.CaseSensitiveSearch = True
    Properties.DropDownListStyle = lsFixedList
    Properties.DropDownRows = 25
    Properties.KeyFieldNames = 'ID'
    Properties.ListColumns = <
      item
        FieldName = 'Name'
      end>
    Properties.ListOptions.ShowHeader = False
    Properties.ListSource = DM.DDepartments
    TabOrder = 3
    Width = 277
  end
  object BWorkingHours: TcxButton
    Left = 365
    Top = 161
    Width = 100
    Height = 29
    Caption = 'Ish vaqti'
    OptionsImage.ImageIndex = 6
    OptionsImage.Images = DM.SmallImageList
    TabOrder = 5
    TabStop = False
    OnClick = BWorkingHoursClick
  end
  object cxButton4: TcxButton
    Left = 436
    Top = 126
    Width = 29
    Height = 29
    OptionsImage.ImageIndex = 7
    OptionsImage.Images = DM.SmallImageList
    PaintStyle = bpsGlyph
    TabOrder = 4
    OnClick = cxButton4Click
  end
  object L2: TcxLabel
    Left = 24
    Top = 56
    Caption = 'Qisqacha:'
    Transparent = True
  end
  object EShort: TcxDBTextEdit
    Left = 153
    Top = 56
    DataBinding.DataField = 'Short'
    DataBinding.DataSource = DM.DTeachers
    TabOrder = 1
    Width = 312
  end
  object L3: TcxLabel
    Left = 24
    Top = 91
    Caption = 'Izoh:'
    Transparent = True
  end
  object ENote: TcxDBTextEdit
    Left = 153
    Top = 91
    DataBinding.DataField = 'Note'
    DataBinding.DataSource = DM.DTeachers
    TabOrder = 2
    Width = 312
  end
  object CFreePeriod: TcxDBCheckBox
    Left = 153
    Top = 161
    Caption = 'Darchalarni hisobga olish'
    DataBinding.DataField = 'FreePeriod'
    DataBinding.DataSource = DM.DTeachers
    Style.TransparentBorder = False
    TabOrder = 6
    Transparent = True
  end
end
