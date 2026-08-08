object FClassroom: TFClassroom
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Auditoriya'
  ClientHeight = 227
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
    Top = 177
    Width = 484
    Height = 50
    Align = alBottom
    Frame.Borders = [bTop]
    TabOrder = 4
    object BOK: TcxButton
      Left = 139
      Top = 9
      Width = 100
      Height = 30
      Caption = 'OK'
      ModalResult = 1
      TabOrder = 0
    end
    object BNO: TcxButton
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
    Top = 25
    Caption = 'Xona nomi:'
    Transparent = True
  end
  object EName: TcxDBTextEdit
    Left = 139
    Top = 25
    DataBinding.DataField = 'Name'
    DataBinding.DataSource = DM.DClassrooms
    TabOrder = 0
    Width = 326
  end
  object L2: TcxLabel
    Left = 24
    Top = 60
    Caption = 'Kafedra:'
    Transparent = True
  end
  object CDepartamentID: TcxDBLookupComboBox
    Left = 139
    Top = 60
    DataBinding.DataField = 'DepartmentID'
    DataBinding.DataSource = DM.DClassrooms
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
    TabOrder = 1
    Width = 291
  end
  object L3: TcxLabel
    Left = 24
    Top = 95
    Caption = 'O'#39'rinlar miqdori:'
    Transparent = True
  end
  object SRoomCapacity: TcxDBSpinEdit
    Left = 139
    Top = 95
    DataBinding.DataField = 'RoomCapacity'
    DataBinding.DataSource = DM.DClassrooms
    Properties.MaxValue = 20.000000000000000000
    Properties.MinValue = 1.000000000000000000
    TabOrder = 2
    Width = 120
  end
  object L4: TcxLabel
    Left = 24
    Top = 130
    Caption = 'Bino raqami:'
    Transparent = True
  end
  object SBuilding: TcxDBSpinEdit
    Left = 139
    Top = 130
    DataBinding.DataField = 'Building'
    DataBinding.DataSource = DM.DClassrooms
    Properties.MaxValue = 100.000000000000000000
    Properties.MinValue = 1.000000000000000000
    TabOrder = 3
    Width = 121
  end
  object BWorkingHours: TcxButton
    Left = 365
    Top = 130
    Width = 100
    Height = 29
    Caption = 'Ish vaqti'
    OptionsImage.ImageIndex = 6
    OptionsImage.Images = DM.SmallImageList
    TabOrder = 7
    TabStop = False
    OnClick = BWorkingHoursClick
  end
  object cxButton4: TcxButton
    Left = 436
    Top = 60
    Width = 29
    Height = 29
    OptionsImage.ImageIndex = 7
    OptionsImage.Images = DM.SmallImageList
    PaintStyle = bpsGlyph
    TabOrder = 5
    TabStop = False
    OnClick = cxButton4Click
  end
end
