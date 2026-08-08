object FIV: TFIV
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Ish vaqti'
  ClientHeight = 499
  ClientWidth = 511
  Color = clBtnFace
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
  object dxPanel1: TdxPanel
    Left = 0
    Top = 449
    Width = 511
    Height = 50
    Align = alBottom
    Frame.Borders = [bTop]
    TabOrder = 0
    object cxButton1: TcxButton
      Left = 152
      Top = 9
      Width = 100
      Height = 30
      Caption = 'OK'
      ModalResult = 1
      TabOrder = 0
    end
    object cxButton2: TcxButton
      Left = 258
      Top = 9
      Width = 100
      Height = 30
      Caption = 'Bekor qilish'
      ModalResult = 2
      TabOrder = 1
    end
  end
  object Grid: TDrawGrid
    Left = 24
    Top = 60
    Width = 291
    Height = 372
    ColCount = 7
    DefaultColWidth = 40
    DefaultRowHeight = 40
    DefaultDrawing = False
    DrawingStyle = gdsClassic
    RowCount = 9
    TabOrder = 1
    OnDrawCell = GridDrawCell
    OnMouseDown = GridMouseDown
    OnMouseMove = GridMouseMove
    OnMouseWheelDown = GridMouseWheelDown
    OnMouseWheelUp = GridMouseWheelUp
  end
  object cxButton3: TcxButton
    Left = 328
    Top = 64
    Width = 161
    Height = 33
    Caption = 'Sinflarga qo'#39'llash'
    TabOrder = 2
  end
  object cxButton4: TcxButton
    Left = 328
    Top = 103
    Width = 161
    Height = 33
    Caption = 'Xonalarga qo'#39'llash'
    TabOrder = 3
  end
  object cxButton5: TcxButton
    Left = 328
    Top = 142
    Width = 161
    Height = 33
    Caption = 'O'#39'qituvchilarga qo'#39'llash'
    TabOrder = 4
  end
  object CWeek: TcxComboBox
    Left = 59
    Top = 25
    Properties.DropDownListStyle = lsFixedList
    TabOrder = 5
    OnClick = CWeekClick
    Width = 220
  end
  object BRight: TcxButton
    Left = 285
    Top = 25
    Width = 29
    Height = 29
    OptionsImage.ImageIndex = 9
    OptionsImage.Images = DM.SmallImageList
    TabOrder = 6
    OnClick = BRightClick
  end
  object BLeft: TcxButton
    Left = 24
    Top = 25
    Width = 29
    Height = 29
    OptionsImage.ImageIndex = 10
    OptionsImage.Images = DM.SmallImageList
    TabOrder = 7
    OnClick = BLeftClick
  end
end
