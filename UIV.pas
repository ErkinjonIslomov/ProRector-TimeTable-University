unit UIV;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, cxGeometry, Vcl.Menus, cxButtons, dxPanel, Vcl.Grids, dxSkinBasic, cxStyles,
  cxDataStorage, cxEdit, cxNavigator, cxCalc, dxSkinWXI, dxFramedControl, Vcl.StdCtrls, cxContainer, cxTextEdit, cxMaskEdit, cxDropDownEdit;

type
  TFIV = class(TForm)
    dxPanel1: TdxPanel;
    cxButton1: TcxButton;
    cxButton2: TcxButton;
    Grid: TDrawGrid;
    cxButton3: TcxButton;
    cxButton4: TcxButton;
    cxButton5: TcxButton;
    CWeek: TcxComboBox;
    BRight: TcxButton;
    BLeft: TcxButton;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
    procedure GridMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure GridMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure GridMouseWheelDown(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
    procedure GridMouseWheelUp(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
    procedure GridDrawCell(Sender: TObject; ACol, ARow: Integer; Rect: TRect; State: TGridDrawState);
    procedure FormShow(Sender: TObject);
    procedure CWeekClick(Sender: TObject);
    procedure BLeftClick(Sender: TObject);
    procedure BRightClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FIV: TFIV;
  EskiX, EskiY: integer;
  WH1: string;
  Index: Integer;
implementation

uses
  UDM;

{$R *.dfm}

procedure TFIV.BLeftClick(Sender: TObject);
begin
  if CWeek.ItemIndex > 0 then
    CWeek.ItemIndex := CWeek.ItemIndex - 1;
end;

procedure TFIV.BRightClick(Sender: TObject);
begin
  if Weeks.count - 1 > CWeek.ItemIndex then
    CWeek.ItemIndex := CWeek.ItemIndex + 1;
end;

procedure TFIV.CWeekClick(Sender: TObject);
var
  s: string;
begin
  Weeks.index := CWeek.ItemIndex;
  s := Copy(iv1, Weeks.index * 6 + 1, 6);
  WH1 := Calculate.OltiToBin(s);
  grid.Repaint;
end;

procedure TFIV.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := CaFree;
end;

procedure TFIV.FormDestroy(Sender: TObject);
begin
  FIV := nil;
end;

procedure TFIV.FormShow(Sender: TObject);
var
  i: Integer;
begin
  CWeek.Clear;
  for I := 0 to Weeks.count - 1 do
    CWeek.Properties.Items.Append(weeks.Week[i].ToString + '   ['+(i+1).ToString + ']');
  CWeek.ItemIndex := Weeks.index;
end;

procedure TFIV.GridDrawCell(Sender: TObject; ACol, ARow: Integer; Rect: TRect; State: TGridDrawState);
begin
  Draw.WorkingHours(Grid, Rect, WH1, ACol, ARow);
end;

procedure TFIV.GridMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  col, row, kun, soat, index: integer;
  s: string;
begin
  Grid.MouseToCell(X, Y, col, row);
  if (col > 0) and (row > 0) then begin
    index := (col - 1) * 8 + row;
    if WH1[index] = '0' then
      WH1[index] := '1'
    else
      WH1[index] := '0';
  end
  else if (col = 0) and (row = 0) then begin
    for kun := 1 to 6 do
      for soat := 1 to 8 do begin
        index := (kun - 1) * 8 + soat;
        if WH1[index] = '0' then
          WH1[index] := '1'
        else
          WH1[index] := '0';
      end;
    grid.Repaint;
  end
  else if (col > 0) and (row = 0) then begin
    for soat := 1 to 8 do begin
      index := (col - 1) * 8 + soat;
      if WH1[index] = '0' then
        WH1[index] := '1'
      else
        WH1[index] := '0';
    end;
    grid.Repaint;
  end
  else if (col = 0) and (row > 0) then begin
    for kun := 1 to 6 do begin
      index := (kun - 1) * 8 + row;
      if WH1[index] = '0' then
        WH1[index] := '1'
      else
        WH1[index] := '0';
    end;
    grid.Repaint;
  end;
  EskiX := col;
  EskiY := row;
  s := Calculate.BinToOlti(WH1);
  Delete(iv1, Weeks.index * 6 + 1, 6);
  Insert(s, iv1, Weeks.index * 6 + 1);
end;

procedure TFIV.GridMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
var
  col, row, index: integer;
  s: string;
begin
  if (GetKeyState(VK_LBUTTON) <= -127) then begin
    Grid.MouseToCell(X, Y, col, row);
    if ((EskiX <> col) or (EskiY <> row)) and (col > 0) and (row > 0) then begin
      index := (col - 1) * 8 + row;
      if WH1[index] = '0' then
        WH1[index] := '1'
      else
        WH1[index] := '0';
      EskiX := col;
      EskiY := row;
      s := Calculate.BinToOlti(WH1);
      Delete(iv1, Weeks.index * 6 + 1, 6);
      Insert(s, iv1, Weeks.index * 6 + 1);
    end;
  end;
end;

procedure TFIV.GridMouseWheelDown(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
  Handled := true;
end;

procedure TFIV.GridMouseWheelUp(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
  Handled := true;
end;

end.

