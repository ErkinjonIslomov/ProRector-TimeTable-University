object FYunalishlar: TFYunalishlar
  Left = 0
  Top = 0
  Caption = 'Mutaxassisliklar'
  ClientHeight = 662
  ClientWidth = 968
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Segoe UI'
  Font.Style = []
  FormStyle = fsMDIChild
  Position = poDesigned
  Visible = True
  OnClose = FormClose
  OnDestroy = FormDestroy
  TextHeight = 17
  object cxGrid1: TcxGrid
    Left = 0
    Top = 47
    Width = 968
    Height = 615
    Align = alClient
    TabOrder = 1
    object Grid: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      FindPanel.ApplyInputDelay = 100
      FindPanel.DisplayMode = fpdmAlways
      FindPanel.InfoText = 'Qidirish...'
      FindPanel.Layout = fplCompact
      ScrollbarAnnotations.CustomAnnotations = <>
      OnCellDblClick = GridCellDblClick
      DataController.DataSource = DM.DYunalish
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = '0 ta'
          Kind = skCount
        end
        item
          Format = 'Jami: 0 ta'
          Kind = skCount
          Column = GridName
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.ImmediateEditor = False
      OptionsCustomize.ColumnMoving = False
      OptionsData.CancelOnExit = False
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Inserting = False
      OptionsView.NoDataToDisplayInfoText = 'Ro'#39'yxat bo'#39'sh.'
      OptionsView.DataRowHeight = 30
      OptionsView.Footer = True
      OptionsView.GroupByBox = False
      object GridID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Properties.DisplayFormat = ',0.'
        Options.Editing = False
        Width = 60
      end
      object GridName: TcxGridDBColumn
        Caption = 'Nomi'
        DataBinding.FieldName = 'Name'
        Width = 400
      end
      object GridShort: TcxGridDBColumn
        Caption = 'Qisqacha'
        DataBinding.FieldName = 'Short'
        Width = 300
      end
      object GridShifr: TcxGridDBColumn
        DataBinding.FieldName = 'Shifr'
        PropertiesClassName = 'TcxLabelProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Alignment.Vert = taVCenter
        Width = 125
      end
    end
    object cxGrid1Level1: TcxGridLevel
      GridView = Grid
    end
  end
  object dxBarManager1: TdxBarManager
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    Categories.Strings = (
      'Default')
    Categories.ItemsVisibles = (
      2)
    Categories.Visibles = (
      True)
    ImageOptions.LargeImages = DM.SmallImageList
    PopupMenuLinks = <>
    UseSystemFont = False
    Left = 368
    Top = 400
    PixelsPerInch = 96
    DockControlHeights = (
      0
      0
      47
      0)
    object dxBarManager1Bar1: TdxBar
      Caption = 'Menu'
      CaptionButtons = <>
      DockedDockingStyle = dsTop
      DockedLeft = 10
      DockedTop = 4
      DockingStyle = dsTop
      FloatLeft = 796
      FloatTop = 2
      FloatClientWidth = 0
      FloatClientHeight = 0
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      IsMainMenu = True
      ItemLinks = <
        item
          Visible = True
          ItemName = 'BNew'
        end
        item
          Visible = True
          ItemName = 'BAdd'
        end
        item
          Visible = True
          ItemName = 'BPaste'
        end
        item
          BeginGroup = True
          Visible = True
          ItemName = 'BEdit'
        end
        item
          Visible = True
          ItemName = 'BDel'
        end
        item
          BeginGroup = True
          Visible = True
          ItemName = 'BExport'
        end>
      MultiLine = True
      OneOnRow = True
      Row = 0
      ShowMark = False
      UseOwnFont = True
      Visible = True
      WholeRow = True
    end
    object BNew: TdxBarLargeButton
      Caption = 'Yaratish'
      Category = 0
      Hint = 'Yaratish'
      Visible = ivAlways
      OnClick = BNewClick
      AutoGrayScale = False
      LargeImageIndex = 0
    end
    object BAdd: TdxBarLargeButton
      Caption = 'Qo'#39'shish'
      Category = 0
      Hint = 'Qo'#39'shish'
      Visible = ivAlways
      OnClick = BAddClick
      AutoGrayScale = False
      LargeImageIndex = 1
    end
    object BPaste: TdxBarLargeButton
      Caption = 'Qo'#39'yish'
      Category = 0
      Hint = 'Qo'#39'yish'
      Visible = ivAlways
      OnClick = BPasteClick
      AutoGrayScale = False
      LargeImageIndex = 2
    end
    object BEdit: TdxBarLargeButton
      Caption = 'Taxrirlash'
      Category = 0
      Hint = 'Taxrirlash'
      Visible = ivAlways
      OnClick = BEditClick
      AutoGrayScale = False
      LargeImageIndex = 3
    end
    object BDel: TdxBarLargeButton
      Caption = 'O'#39'chirish'
      Category = 0
      Hint = 'O'#39'chirish'
      Visible = ivAlways
      OnClick = BDelClick
      AutoGrayScale = False
      LargeImageIndex = 4
    end
    object BExport: TdxBarLargeButton
      Caption = 'Export'
      Category = 0
      Hint = 'Export'
      Visible = ivAlways
      OnClick = BExportClick
      AutoGrayScale = False
      LargeImageIndex = 5
    end
  end
end
