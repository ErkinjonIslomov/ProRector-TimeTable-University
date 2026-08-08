object FLogin: TFLogin
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Kirish'
  ClientHeight = 370
  ClientWidth = 628
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnClose = FormClose
  OnDestroy = FormDestroy
  OnShow = FormShow
  TextHeight = 15
  object BNewTimeTable: TcxButton
    Left = 16
    Top = 48
    Width = 193
    Height = 145
    Caption = 'Yangi jadval yaratish'
    OptionsImage.ImageIndex = 0
    OptionsImage.Images = DM.LargeImageList
    OptionsImage.Layout = blGlyphTop
    OptionsImage.Spacing = 10
    SpeedButtonOptions.CanBeFocused = False
    SpeedButtonOptions.Transparent = True
    TabOrder = 0
    WordWrap = True
    OnClick = BNewTimeTableClick
  end
  object BLoadLastTable: TcxButton
    Left = 416
    Top = 48
    Width = 193
    Height = 145
    Caption = 'Saqlangan jadvalni ochish'
    OptionsImage.ImageIndex = 2
    OptionsImage.Images = DM.LargeImageList
    OptionsImage.Layout = blGlyphTop
    OptionsImage.Spacing = 10
    SpeedButtonOptions.CanBeFocused = False
    SpeedButtonOptions.Flat = True
    SpeedButtonOptions.Transparent = True
    TabOrder = 2
    WordWrap = True
  end
  object BOpenTimeTable: TcxButton
    Left = 215
    Top = 48
    Width = 195
    Height = 145
    Caption = 'Oxirgi saqlangan jadvalni ochish'
    OptionsImage.ImageIndex = 1
    OptionsImage.Images = DM.LargeImageList
    OptionsImage.Layout = blGlyphTop
    OptionsImage.Spacing = 10
    SpeedButtonOptions.CanBeFocused = False
    SpeedButtonOptions.Transparent = True
    TabOrder = 1
    WordWrap = True
    OnClick = BOpenTimeTableClick
  end
  object BViewExamples: TcxButton
    Left = 215
    Top = 199
    Width = 195
    Height = 145
    Caption = 'Misollarni ko'#39'rish'
    OptionsImage.ImageIndex = 3
    OptionsImage.Images = DM.LargeImageList
    OptionsImage.Layout = blGlyphTop
    OptionsImage.Spacing = 10
    SpeedButtonOptions.CanBeFocused = False
    SpeedButtonOptions.Flat = True
    SpeedButtonOptions.Transparent = True
    TabOrder = 3
    WordWrap = True
  end
  object BRegistration: TcxButton
    Left = 416
    Top = 199
    Width = 193
    Height = 145
    Caption = 'Ro'#39'yxatdan o'#39'tish'
    OptionsImage.ImageIndex = 4
    OptionsImage.Images = DM.LargeImageList
    OptionsImage.Layout = blGlyphTop
    OptionsImage.Spacing = 10
    SpeedButtonOptions.CanBeFocused = False
    SpeedButtonOptions.Flat = True
    SpeedButtonOptions.Transparent = True
    TabOrder = 4
    WordWrap = True
  end
  object BUZ: TcxButton
    Left = 282
    Top = 8
    Width = 105
    Height = 25
    Caption = 'O'#39'zbekcha'
    OptionsImage.ImageIndex = 0
    OptionsImage.Images = DM.FlagImages
    SpeedButtonOptions.CanBeFocused = False
    SpeedButtonOptions.Flat = True
    SpeedButtonOptions.Transparent = True
    TabOrder = 5
    OnClick = BUZClick
  end
  object BRU: TcxButton
    Left = 393
    Top = 8
    Width = 105
    Height = 25
    Caption = 'Ruscha'
    OptionsImage.ImageIndex = 1
    OptionsImage.Images = DM.FlagImages
    SpeedButtonOptions.CanBeFocused = False
    SpeedButtonOptions.Flat = True
    SpeedButtonOptions.Transparent = True
    TabOrder = 6
    OnClick = BRUClick
  end
  object BEN: TcxButton
    Left = 504
    Top = 8
    Width = 105
    Height = 25
    Caption = 'Inglizcha'
    OptionsImage.ImageIndex = 2
    OptionsImage.Images = DM.FlagImages
    SpeedButtonOptions.CanBeFocused = False
    SpeedButtonOptions.Flat = True
    SpeedButtonOptions.Transparent = True
    TabOrder = 7
    OnClick = BENClick
  end
  object BOpenArchive: TcxButton
    Left = 16
    Top = 199
    Width = 193
    Height = 145
    Caption = 'Misollarni ko'#39'rish'
    OptionsImage.ImageIndex = 5
    OptionsImage.Images = DM.LargeImageList
    OptionsImage.Layout = blGlyphTop
    OptionsImage.Spacing = 10
    SpeedButtonOptions.CanBeFocused = False
    SpeedButtonOptions.Flat = True
    SpeedButtonOptions.Transparent = True
    TabOrder = 8
    WordWrap = True
  end
end
