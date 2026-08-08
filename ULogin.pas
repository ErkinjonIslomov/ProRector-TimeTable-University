unit ULogin;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, dxSkinsCore,
  cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, Vcl.StdCtrls, cxButtons, dxSkinWXI;

type
  TFLogin = class(TForm)
    BNewTimeTable: TcxButton;
    BLoadLastTable: TcxButton;
    BOpenTimeTable: TcxButton;
    BViewExamples: TcxButton;
    BRegistration: TcxButton;
    BUZ: TcxButton;
    BRU: TcxButton;
    BEN: TcxButton;
    BOpenArchive: TcxButton;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
    procedure BNewTimeTableClick(Sender: TObject);
    procedure BOpenTimeTableClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure BUZClick(Sender: TObject);
    procedure BRUClick(Sender: TObject);
    procedure BENClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure Translates;
  end;

var
  FLogin: TFLogin;

implementation

uses
  UDM;

{$R *.dfm}

procedure TFLogin.BENClick(Sender: TObject);
begin
  DictName := 'en';
  Translate.SaveDictName;
  Translates;
end;

procedure TFLogin.BNewTimeTableClick(Sender: TObject);
var
  m: Boolean;
begin
  if Dialog.SaveFile then begin
    m := false;
    if not FileExists(SaveFileName) then
      m := true
    else if Dialog.IsItOkay('"' + SaveFileName + '" nomli fayl mavjud! Qayta yaratilsinmi?') then
      m := True;
    if m then begin
      try
        CopyFile(PChar(ProgramPath + 'Data' + PathDelim + 'Base0.s3db'), PChar(SaveFileName), true);
      finally
        if Operation.ConnectDB(SaveFileName, 0) then
          ModalResult := mrOk;
      end;
    end;
  end;
end;

procedure TFLogin.BOpenTimeTableClick(Sender: TObject);
var
  m: Boolean;
begin
  if Dialog.OpenFile then
    if FileExists(OpenFileName) then
      if Operation.ConnectDB(OpenFileName, 0) then
        ModalResult := mrOk;
end;

procedure TFLogin.BRUClick(Sender: TObject);
begin
  DictName := 'ru';
  Translate.SaveDictName;
  Translates;
end;

procedure TFLogin.BUZClick(Sender: TObject);
begin
  DictName := 'uz';
  Translate.SaveDictName;
  Translates;
end;

procedure TFLogin.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := cafree;
end;

procedure TFLogin.FormDestroy(Sender: TObject);
begin
  FLogin := nil;
end;

procedure TFLogin.FormShow(Sender: TObject);
begin
  Translates;
end;

procedure TFLogin.Translates;
begin
  with FLogin do begin
    Caption := Translate.l(0);
    BNewTimeTable.Caption := Translate.N(1,1);
    BNewTimeTable.Hint := Translate.N(1,2);
    BOpenTimeTable.Caption := Translate.N(2,1);
    BOpenTimeTable.Hint := Translate.N(2,2);
    BLoadLastTable.Caption := Translate.N(3,1);
    BLoadLastTable.Hint := Translate.N(3,2);
    BOpenArchive.Caption := Translate.N(4,1);
    BOpenArchive.Hint := Translate.N(4,2);
    BViewExamples.Caption := Translate.N(5,1);
    BViewExamples.Hint := Translate.N(5,2);
    BRegistration.Caption := Translate.N(6,1);
    BRegistration.Hint := Translate.N(6,2);
    BUZ.Caption := Translate.N(7,1);
    BRU.Caption := Translate.N(7,2);
    BEN.Caption := Translate.N(7,3);


    BUZ.SpeedButtonOptions.Transparent := True;
    BRU.SpeedButtonOptions.Transparent := True;
    BEN.SpeedButtonOptions.Transparent := True;
    BUZ.SpeedButtonOptions.Transparent := not (DictName = 'uz');
    BRU.SpeedButtonOptions.Transparent := not (DictName = 'ru');
    BEN.SpeedButtonOptions.Transparent := not (DictName = 'en');
  end;

end;

end.

