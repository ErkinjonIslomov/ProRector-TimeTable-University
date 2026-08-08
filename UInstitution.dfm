object FInstitution: TFInstitution
  Left = 0
  Top = 0
  Caption = 'Muassasa'
  ClientHeight = 664
  ClientWidth = 994
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  FormStyle = fsMDIChild
  Visible = True
  OnClose = FormClose
  OnDestroy = FormDestroy
  TextHeight = 15
  object GridPanel1: TGridPanel
    Left = 0
    Top = 0
    Width = 994
    Height = 664
    Align = alClient
    BevelOuter = bvNone
    ColumnCollection = <
      item
        Value = 50.000000000000000000
      end
      item
        SizeStyle = ssAbsolute
        Value = 600.000000000000000000
      end
      item
        Value = 50.000000000000000000
      end>
    ControlCollection = <
      item
        Column = 1
        Control = pnl1
        Row = 1
      end>
    RowCollection = <
      item
        Value = 66.666666666666670000
      end
      item
        SizeStyle = ssAbsolute
        Value = 500.000000000000000000
      end
      item
        Value = 33.333333333333340000
      end>
    TabOrder = 0
    object pnl1: TPanel
      Left = 197
      Top = 109
      Width = 600
      Height = 500
      Align = alClient
      BevelOuter = bvNone
      TabOrder = 0
      object L1: TcxLabel
        Left = 24
        Top = 32
        Caption = 'Muassasa nomi:'
        Transparent = True
      end
      object E1: TcxDBTextEdit
        Left = 144
        Top = 32
        DataBinding.DataField = 'Name'
        DataBinding.DataSource = DM.DInstitution
        Properties.ValidateOnEnter = True
        TabOrder = 0
        Width = 433
      end
      object L2: TcxLabel
        Left = 24
        Top = 65
        Caption = 'O'#39'quv yili:'
        Transparent = True
      end
      object D1: TcxDBDateEdit
        Left = 144
        Top = 98
        DataBinding.DataField = 'StartDay'
        DataBinding.DataSource = DM.DInstitution
        Properties.AssignedValues.DisplayFormat = True
        Properties.AssignedValues.EditFormat = True
        TabOrder = 2
        Width = 121
      end
      object E2: TcxDBTextEdit
        Left = 144
        Top = 65
        DataBinding.DataField = 'AcademicYear'
        DataBinding.DataSource = DM.DInstitution
        Properties.ValidateOnEnter = True
        TabOrder = 1
        Width = 433
      end
      object l3: TcxLabel
        Left = 24
        Top = 98
        Caption = 'Birinchi kun:'
        Transparent = True
      end
      object L4: TcxLabel
        Left = 336
        Top = 98
        Caption = 'Oxirgi kun:'
        Transparent = True
      end
      object D2: TcxDBDateEdit
        Left = 456
        Top = 98
        DataBinding.DataField = 'EndDay'
        DataBinding.DataSource = DM.DInstitution
        TabOrder = 3
        Width = 121
      end
      object cxButton1: TcxButton
        Left = 456
        Top = 152
        Width = 123
        Height = 33
        Caption = 'Saqlash'
        TabOrder = 8
        OnClick = cxButton1Click
      end
    end
  end
end
