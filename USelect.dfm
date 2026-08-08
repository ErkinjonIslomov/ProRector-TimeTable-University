object FSelect: TFSelect
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Tanlash'
  ClientHeight = 571
  ClientWidth = 699
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnShow = FormShow
  TextHeight = 15
  object dxPanel1: TdxPanel
    Left = 0
    Top = 521
    Width = 699
    Height = 50
    Align = alBottom
    Frame.Borders = [bTop]
    TabOrder = 0
    object BOK: TcxButton
      Left = 209
      Top = 9
      Width = 100
      Height = 30
      Caption = 'OK'
      ModalResult = 1
      TabOrder = 0
    end
    object BCancel: TcxButton
      Left = 315
      Top = 9
      Width = 100
      Height = 30
      Caption = 'Bekor qilish'
      ModalResult = 2
      TabOrder = 1
    end
  end
  object GElementList: TcxGrid
    Left = 16
    Top = 32
    Width = 305
    Height = 473
    TabOrder = 1
    object GElementListDBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
    end
    object TElementList: TcxGridTableView
      Navigator.Buttons.CustomButtons = <>
      FindPanel.ApplyInputDelay = 100
      FindPanel.DisplayMode = fpdmAlways
      FindPanel.InfoText = 'Qidirish...'
      FindPanel.Layout = fplCompact
      FindPanel.MRUItemsListDropDownCount = 25
      ScrollbarAnnotations.CustomAnnotations = <>
      OnCellClick = TElementListCellClick
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsData.CancelOnExit = False
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Inserting = False
      OptionsView.CellEndEllipsis = True
      OptionsView.NoDataToDisplayInfoText = 'Ro'#39'yxat bo'#39'sh!'
      OptionsView.ColumnAutoWidth = True
      OptionsView.DataRowHeight = 32
      OptionsView.GridLines = glVertical
      OptionsView.GroupByBox = False
      OptionsView.HeaderAutoHeight = True
      Preview.AutoHeight = False
      object CCheck1: TcxGridColumn
        PropertiesClassName = 'TcxCheckBoxProperties'
        Width = 45
      end
      object CName1: TcxGridColumn
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.ReadOnly = True
        Options.Editing = False
        Width = 120
      end
      object CShort1: TcxGridColumn
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.ReadOnly = True
        Options.Editing = False
        Width = 120
      end
      object CID1: TcxGridColumn
        PropertiesClassName = 'TcxCalcEditProperties'
        Visible = False
      end
    end
    object GElementListLevel1: TcxGridLevel
      GridView = TElementList
    end
  end
  object GSelectList: TcxGrid
    Left = 376
    Top = 32
    Width = 305
    Height = 473
    TabOrder = 2
    object cxGridDBTableView1: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
    end
    object TSelectList: TcxGridTableView
      Navigator.Buttons.CustomButtons = <>
      FindPanel.ApplyInputDelay = 100
      FindPanel.DisplayMode = fpdmAlways
      FindPanel.InfoText = 'Qidirish...'
      FindPanel.Layout = fplCompact
      FindPanel.MRUItemsListDropDownCount = 25
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <>
      DataController.Summary.SummaryGroups = <>
      OptionsData.CancelOnExit = False
      OptionsData.Deleting = False
      OptionsData.DeletingConfirmation = False
      OptionsData.Inserting = False
      OptionsView.CellEndEllipsis = True
      OptionsView.NoDataToDisplayInfoText = 'Ro'#39'yxat bo'#39'sh!'
      OptionsView.ColumnAutoWidth = True
      OptionsView.DataRowHeight = 32
      OptionsView.GridLines = glVertical
      OptionsView.GroupByBox = False
      OptionsView.HeaderAutoHeight = True
      Preview.AutoHeight = False
      object CCheck2: TcxGridColumn
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.ReadOnly = True
        Width = 45
      end
      object CName2: TcxGridColumn
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.ReadOnly = True
        Options.Editing = False
        Width = 120
      end
      object CShort2: TcxGridColumn
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.ReadOnly = True
        Options.Editing = False
        Width = 120
      end
      object CID2: TcxGridColumn
        PropertiesClassName = 'TcxCalcEditProperties'
        Visible = False
      end
    end
    object cxGridLevel1: TcxGridLevel
      GridView = TSelectList
    end
  end
end
