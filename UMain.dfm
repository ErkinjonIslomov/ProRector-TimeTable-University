object FMain: TFMain
  Left = 0
  Top = 0
  Caption = 'ProRector'
  ClientHeight = 751
  ClientWidth = 1048
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -15
  Font.Name = 'Segoe UI'
  Font.Style = []
  FormStyle = fsMDIForm
  Position = poScreenCenter
  WindowState = wsMaximized
  OnShow = dxFluentDesignFormShow
  NavigationControl = dxNavBar1
  TextHeight = 20
  object dxNavBar1: TdxNavBar
    Left = 0
    Top = 37
    Width = 209
    Height = 694
    Align = alLeft
    ActiveGroupIndex = 1
    TabOrder = 1
    LookAndFeel.Kind = lfStandard
    LookAndFeel.SkinName = ''
    View = 21
    OptionsBehavior.Common.AllowExpandAnimation = True
    OptionsView.HamburgerMenu.NavigationPaneMode = npmNone
    object NavBarGroupMain: TdxNavBarGroup
      Caption = 'ASOSIY'
      Hint = 'hhgfhgf'
      LargeImageIndex = 0
      SelectedLinkIndex = -1
      TopVisibleLinkIndex = 0
      OptionsGroupControl.UseControl = True
      Links = <
        item
          Item = NavBarInstitution
        end
        item
          Item = NavBarDepartment
        end
        item
          Item = NavBarMajors
        end
        item
          Item = dxNavBar1Item4
        end>
    end
    object NavBarGroupLists: TdxNavBarGroup
      Caption = 'RO'#39'YXATLAR'
      SelectedLinkIndex = -1
      TopVisibleLinkIndex = 0
      Links = <
        item
          Item = NavBarGroups
        end
        item
          Item = NavBarSubjects
        end
        item
          Item = NavBarClassRooms
        end
        item
          Item = NavBarTeachers
        end>
    end
    object NavBarGroupWorkloads: TdxNavBarGroup
      Caption = 'YUKLAMALAR'
      SelectedLinkIndex = -1
      TopVisibleLinkIndex = 0
      Links = <
        item
          Item = NavBarClassTypes
        end
        item
          Item = NavBarStreams
        end
        item
          Item = NavBarTeachingAssignment
        end>
    end
    object NavBarGroupTimetable: TdxNavBarGroup
      Caption = 'DARS JADVALI'
      SelectedLinkIndex = -1
      TopVisibleLinkIndex = 0
      Links = <>
    end
    object NavBarInstitution: TdxNavBarItem
      Caption = 'MUASSASA'
      Hint = 'Muassasala sadhahd h'
      OnClick = NavBarInstitutionClick
    end
    object NavBarDepartment: TdxNavBarItem
      Caption = 'KAFEDRALAR'
      OnClick = NavBarDepartmentClick
    end
    object NavBarMajors: TdxNavBarItem
      Caption = 'MUTAXASSISLIKLAR'
      OnClick = NavBarMajorsClick
    end
    object dxNavBar1Item4: TdxNavBarItem
      Caption = 'MUTAXASSISLIKLAR'
      Visible = False
    end
    object NavBarGroups: TdxNavBarItem
      Caption = 'GURUHLAR'
      SmallImageIndex = 0
      OnClick = NavBarGroupsClick
    end
    object NavBarSubjects: TdxNavBarItem
      Caption = 'FANLAR'
      OnClick = NavBarSubjectsClick
    end
    object NavBarClassRooms: TdxNavBarItem
      Caption = 'AUDITORIYALAR'
      OnClick = NavBarClassRoomsClick
    end
    object NavBarTeachers: TdxNavBarItem
      Caption = 'PROFESSOR-O'#39'QITUVCHILAR'
      OnClick = NavBarTeachersClick
    end
    object NavBarClassTypes: TdxNavBarItem
      Caption = 'DARS TURLARI'
      OnClick = NavBarClassTypesClick
    end
    object NavBarStreams: TdxNavBarItem
      Caption = 'OQIMLAR'
      OnClick = NavBarStreamsClick
    end
    object NavBarTeachingAssignment: TdxNavBarItem
      Caption = 'DARS TAQSIMOTI'
      OnClick = NavBarTeachingAssignmentClick
    end
    object dxNavBar1Item12: TdxNavBarItem
      Caption = 'dxNavBar1Item12'
    end
    object NavBarGroupMainControl: TdxNavBarGroupControl
      Left = 1
      Top = 80
      Width = 208
      Height = 41
      Caption = 'NavBarGroupMainControl'
      TabOrder = 0
      GroupIndex = 0
      OriginalHeight = 41
    end
  end
  object dxStatusBar1: TdxStatusBar
    Left = 0
    Top = 731
    Width = 1048
    Height = 20
    Panels = <
      item
        PanelStyleClassName = 'TdxStatusBarTextPanelStyle'
        PanelStyle.AutoHint = True
        Width = 400
      end>
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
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
    PopupMenuLinks = <>
    UseSystemFont = False
    Left = 448
    Top = 248
    PixelsPerInch = 96
    DockControlHeights = (
      0
      0
      37
      0)
    object dxBarManager1Bar1: TdxBar
      Caption = 'Menu1'
      CaptionButtons = <>
      DockedDockingStyle = dsTop
      DockedLeft = 10
      DockedTop = 4
      DockingStyle = dsTop
      FloatLeft = 816
      FloatTop = 2
      FloatClientWidth = 0
      FloatClientHeight = 0
      IsMainMenu = True
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarSubItem1'
        end
        item
          Visible = True
          ItemName = 'dxBarSubItem3'
        end
        item
          Visible = True
          ItemName = 'dxBarSubItem4'
        end>
      MultiLine = True
      OneOnRow = True
      Row = 0
      ShowMark = False
      UseOwnFont = False
      Visible = True
      WholeRow = True
    end
    object dxBarSubItem1: TdxBarSubItem
      Caption = 'Fayl'
      Category = 0
      Visible = ivAlways
      ItemLinks = <
        item
          Visible = True
          ItemName = 'dxBarSubItem2'
        end>
    end
    object dxBarSubItem2: TdxBarSubItem
      Caption = 'New SubItem'
      Category = 0
      Visible = ivAlways
      ItemLinks = <>
    end
    object dxBarSubItem3: TdxBarSubItem
      Caption = 'Taxrirlash'
      Category = 0
      Visible = ivAlways
      ItemLinks = <>
    end
    object dxBarSubItem4: TdxBarSubItem
      Caption = 'Ma'#39'lumot'
      Category = 0
      Visible = ivAlways
      ItemLinks = <>
    end
  end
  object dxTabbedMDIManager1: TdxTabbedMDIManager
    Active = True
    LookAndFeel.NativeStyle = False
    TabProperties.CloseButtonMode = cbmEveryTab
    TabProperties.CustomButtons.Buttons = <>
    TabProperties.NavigatorPosition = npLeftBottom
    TabProperties.Style = 11
    TabProperties.TabPosition = tpBottom
    Left = 448
    Top = 312
    PixelsPerInch = 96
  end
end
