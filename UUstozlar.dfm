object FUstozlar: TFUstozlar
  Left = 0
  Top = 0
  Caption = 'O'#39'qituvchilar'
  ClientHeight = 718
  ClientWidth = 1070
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
  TextHeight = 17
  object cxGrid1: TcxGrid
    Left = 0
    Top = 47
    Width = 1070
    Height = 671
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
      DataController.DataSource = DM.DUstoz
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = 'Jami: 0 ta'
          Kind = skCount
        end
        item
          Format = 'Jami: 0 ta'
          Kind = skCount
        end
        item
          Format = '.0'
          Kind = skSum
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
        PropertiesClassName = 'TcxCalcEditProperties'
        Properties.Alignment.Horz = taCenter
        Options.Editing = False
        Width = 60
      end
      object GridName: TcxGridDBColumn
        Caption = 'O'#39'qituvchi nomi'
        DataBinding.FieldName = 'Name'
        Width = 225
      end
      object GridShort: TcxGridDBColumn
        Caption = 'Qisqacha'
        DataBinding.FieldName = 'Short'
        Width = 150
      end
      object GridIzoh: TcxGridDBColumn
        DataBinding.FieldName = 'Izoh'
        Width = 225
      end
      object GridKafedraID: TcxGridDBColumn
        Caption = 'Kafedra nomi'
        DataBinding.FieldName = 'KafedraID'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = DM.DKafedra
        Width = 225
      end
      object GridDarcha: TcxGridDBColumn
        DataBinding.FieldName = 'Darcha'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Width = 75
      end
      object GridIV: TcxGridDBColumn
        Caption = 'Ish vaqti'
        DataBinding.FieldName = 'IV'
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
    Left = 296
    Top = 336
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
          ItemName = 'dxBarLargeButton1'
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
          ItemName = 'BWorkTime'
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
      AutoGrayScale = False
      LargeImageIndex = 1
    end
    object BPaste: TdxBarLargeButton
      Caption = 'Qo'#39'yish'
      Category = 0
      Hint = '[b]Qo'#39'yish[/b]'#13#10#13#10'Buferdagi ma'#39'lumotlarni qo'#39'yish|<t'
      Visible = ivAlways
      AutoGrayScale = False
      LargeImageIndex = 2
    end
    object BEdit: TdxBarLargeButton
      Caption = 'Taxrirlash'
      Category = 0
      Hint = '[b]Taxrirlash[/b]'#13#10'Tanlangan qatorni taxrirlash'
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
    object BWorkTime: TdxBarLargeButton
      Caption = 'Ish vaqti'
      Category = 0
      Hint = 'Ish vaqti'
      Visible = ivAlways
      OnClick = BWorkTimeClick
      AutoGrayScale = False
      LargeImageIndex = 6
    end
    object dxBarLargeButton1: TdxBarLargeButton
      Caption = 'CSV import'
      Category = 0
      Hint = 
        '[b]IMPORT[/b]'#13#10#13#10'CSV fayldan ma'#39'lumotlarni yuklab olish. '#13#10'Ustun' +
        ' nomlari:'#13#10#13#10'[i]'#8470'; O'#39'qituvchi nomi; Izoh; Kafedra nomi [/i]'#13#10#13#10'K' +
        'eyingi qatorlarda mos ma'#39'lumotlar yoziladi. Masalan:'#13#10#13#10'[i]1; Is' +
        'lomov Erkinjon; O'#39'qituvchi; Amaliy matematika va informatika [/i' +
        '] | '#8470' '
      Visible = ivAlways
      AutoGrayScale = False
      LargeImageIndex = 8
    end
  end
end
