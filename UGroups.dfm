object FGroups: TFGroups
  Left = 0
  Top = 0
  Caption = 'Guruhlar'
  ClientHeight = 721
  ClientWidth = 1038
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Segoe UI'
  Font.Style = []
  FormStyle = fsMDIChild
  Visible = True
  OnClose = FormClose
  OnDestroy = FormDestroy
  OnShow = FormShow
  TextHeight = 17
  object cxGrid1: TcxGrid
    Left = 0
    Top = 47
    Width = 1038
    Height = 674
    Align = alClient
    TabOrder = 1
    object Grid: TcxGridDBTableView
      OnKeyUp = GridKeyUp
      OnMouseMove = GridMouseMove
      Navigator.Buttons.CustomButtons = <>
      FindPanel.ApplyInputDelay = 100
      FindPanel.DisplayMode = fpdmAlways
      FindPanel.InfoText = 'Qidirish...'
      FindPanel.Layout = fplCompact
      ScrollbarAnnotations.CustomAnnotations = <>
      OnCellClick = GridCellClick
      OnCellDblClick = GridCellDblClick
      OnCustomDrawCell = GridCustomDrawCell
      DataController.DataSource = DM.DGroups
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = '0 ta'
          Kind = skCount
        end
        item
          Format = 'Jami: 0 ta'
          Kind = skCount
        end
        item
          Format = 'Jami: 0 ta'
          Kind = skCount
          Column = GridName
        end
        item
          Format = '.0'
          Kind = skSum
          Column = GridStudentCount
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
        PropertiesClassName = 'TcxCalcEditProperties'
        Properties.Alignment.Horz = taCenter
        Options.Editing = False
        Width = 60
      end
      object GridName: TcxGridDBColumn
        Caption = 'Guruh nomi'
        DataBinding.FieldName = 'Name'
        Width = 200
      end
      object GridMajorID: TcxGridDBColumn
        Caption = 'Mutaxassislik'
        DataBinding.FieldName = 'MajorID'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.DropDownListStyle = lsFixedList
        Properties.IncrementalFilteringOptions = [ifoHighlightSearchText, ifoUseContainsOperator]
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = DM.DMajors
        Width = 350
      end
      object GridSemester: TcxGridDBColumn
        Caption = 'Semestr'
        DataBinding.FieldName = 'Semester'
        PropertiesClassName = 'TcxSpinEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.MaxValue = 20.000000000000000000
        Properties.MinValue = 1.000000000000000000
        Width = 100
      end
      object GridShift: TcxGridDBColumn
        Caption = 'Navbat'
        DataBinding.FieldName = 'Shift'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.'
        Width = 100
      end
      object GridStudentCount: TcxGridDBColumn
        Caption = 'Talaba soni'
        DataBinding.FieldName = 'StudentCount'
        PropertiesClassName = 'TcxSpinEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.MaxValue = 100.000000000000000000
        Properties.MinValue = 1.000000000000000000
        Width = 100
      end
      object GridWorkingHours: TcxGridDBColumn
        Caption = 'Ish vaqti'
        DataBinding.FieldName = 'WorkingHours'
        PropertiesClassName = 'TcxTextEditProperties'
        MinWidth = 80
        Options.Editing = False
        Width = 100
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
    Left = 520
    Top = 312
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
          ItemName = 'BWorkingHours'
        end
        item
          BeginGroup = True
          Visible = True
          ItemName = 'BExport'
        end
        item
          BeginGroup = True
          Visible = True
          ItemName = 'BLeft'
        end
        item
          UserDefine = [udWidth]
          UserWidth = 147
          Visible = True
          ItemName = 'CWeek'
        end
        item
          Visible = True
          ItemName = 'BRight'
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
      AutoGrayScale = False
      LargeImageIndex = 1
    end
    object BPaste: TdxBarLargeButton
      Caption = 'Qo'#39'yish'
      Category = 0
      Hint = 'Qo'#39'yish'
      Visible = ivAlways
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
    object BWorkingHours: TdxBarLargeButton
      Caption = 'Ish vaqti'
      Category = 0
      Hint = 'Ish vaqti'
      Visible = ivAlways
      OnClick = BWorkingHoursClick
      AutoGrayScale = False
      LargeImageIndex = 6
    end
    object CWeek: TcxBarEditItem
      Caption = 'New Item'
      Category = 0
      Hint = 'New Item'
      Visible = ivAlways
      OnChange = CWeekChange
      PropertiesClassName = 'TcxComboBoxProperties'
      Properties.DropDownListStyle = lsFixedList
      Properties.DropDownRows = 25
      Properties.OnChange = CWeekPropertiesChange
    end
    object BLeft: TdxBarButton
      Category = 0
      Visible = ivAlways
      Glyph.SourceDPI = 96
      Glyph.Data = {
        89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
        610000001974455874536F6674776172650041646F626520496D616765526561
        647971C9653C00000021744558745469746C6500507265763B4172726F773B4C
        6566743B4261636B3B526577696E640B2B870F0000005249444154785EBD93B1
        0D002008045D90751CC0251CC115DC0EADBE3201AFA0F886E42E24F0CDDD53B1
        B1ED354FC3374E04828940301108FE16F435051381602078C0B51BC4127E85AA
        3F8825055DE06DE439F4E8D3A82E8C6E840000000049454E44AE426082}
      OnClick = BLeftClick
    end
    object BRight: TdxBarButton
      Category = 0
      Visible = ivAlways
      Glyph.SourceDPI = 96
      Glyph.Data = {
        89504E470D0A1A0A0000000D49484452000000100000001008060000001FF3FF
        610000001974455874536F6674776172650041646F626520496D616765526561
        647971C9653C0000001C744558745469746C65004E6578743B506C61793B4172
        726F773B52696768743B52716C480000005149444154785EC5D3C109C0201005
        D13438ED58409A4809B660771B3CFD4308C81CF4F0F0362CAC7B55D507F760BE
        2BFE0295880F4CF840E003810F04AD3F3210F840706C028E6D81FD3FD1DF82BF
        46EF050E8BD3A832CB82150000000049454E44AE426082}
      OnClick = BRightClick
    end
  end
end
