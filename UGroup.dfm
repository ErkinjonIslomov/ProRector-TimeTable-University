object FGroup: TFGroup
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Guruh'
  ClientHeight = 226
  ClientWidth = 514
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
    Top = 176
    Width = 514
    Height = 50
    Align = alBottom
    Frame.Borders = [bTop]
    TabOrder = 5
    object BOK: TcxButton
      Left = 154
      Top = 9
      Width = 100
      Height = 30
      Caption = 'OK'
      ModalResult = 1
      TabOrder = 0
      OnClick = BOKClick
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
    Left = 24
    Top = 24
    Caption = 'Nomi:'
    Transparent = True
  end
  object EName: TcxDBTextEdit
    Left = 136
    Top = 23
    DataBinding.DataField = 'Name'
    DataBinding.DataSource = DM.DGroups
    TabOrder = 0
    Width = 353
  end
  object L2: TcxLabel
    Left = 24
    Top = 58
    Caption = 'Mutaxassislik:'
    Transparent = True
  end
  object CMajor: TcxDBLookupComboBox
    Left = 136
    Top = 58
    DataBinding.DataField = 'MajorID'
    DataBinding.DataSource = DM.DGroups
    Properties.CaseSensitiveSearch = True
    Properties.DropDownListStyle = lsFixedList
    Properties.DropDownRows = 25
    Properties.KeyFieldNames = 'ID'
    Properties.ListColumns = <
      item
        FieldName = 'Name'
      end>
    Properties.ListOptions.ShowHeader = False
    Properties.ListSource = DM.DMajors
    TabOrder = 1
    Width = 318
  end
  object L3: TcxLabel
    Left = 24
    Top = 93
    Caption = 'Semestr:'
    Transparent = True
  end
  object SSemester: TcxDBSpinEdit
    Left = 136
    Top = 93
    DataBinding.DataField = 'Semester'
    DataBinding.DataSource = DM.DGroups
    Properties.MaxValue = 20.000000000000000000
    Properties.MinValue = 1.000000000000000000
    TabOrder = 2
    Width = 120
  end
  object L5: TcxLabel
    Left = 24
    Top = 128
    Caption = 'Talaba soni:'
    Transparent = True
  end
  object SStudentCount: TcxDBSpinEdit
    Left = 136
    Top = 128
    DataBinding.DataField = 'StudentCount'
    DataBinding.DataSource = DM.DGroups
    Properties.MaxValue = 100.000000000000000000
    Properties.MinValue = 1.000000000000000000
    TabOrder = 4
    Width = 120
  end
  object BWorkingHours: TcxButton
    Left = 369
    Top = 128
    Width = 120
    Height = 29
    Cursor = crHandPoint
    Caption = 'Ish vaqti'
    OptionsImage.ImageIndex = 6
    OptionsImage.Images = DM.SmallImageList
    SpeedButtonOptions.Flat = True
    SpeedButtonOptions.Transparent = True
    TabOrder = 8
    TabStop = False
    OnClick = BWorkingHoursClick
  end
  object BAddMajor: TcxButton
    Left = 460
    Top = 58
    Width = 29
    Height = 29
    OptionsImage.ImageIndex = 7
    OptionsImage.Images = DM.SmallImageList
    PaintStyle = bpsGlyph
    TabOrder = 6
    TabStop = False
    OnClick = BAddMajorClick
  end
  object SShift: TcxDBSpinEdit
    Left = 369
    Top = 93
    DataBinding.DataField = 'Shift'
    DataBinding.DataSource = DM.DGroups
    Properties.MaxValue = 20.000000000000000000
    Properties.MinValue = 1.000000000000000000
    TabOrder = 3
    Width = 120
  end
  object L4: TcxLabel
    Left = 296
    Top = 93
    Caption = 'Navbat:'
    Style.BorderStyle = ebsOffice11
    Transparent = True
  end
end
