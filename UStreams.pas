unit UStreams;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, cxStyles, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, cxCurrencyEdit,
  cxLabel, dxBar, cxClasses, cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid, cxCalc,
  cxDBLookupComboBox, cxSpinEdit, dxSkinWXI, cxCustomData, cxFilter, cxData, dxDateRanges, dxScrollbarAnnotations, cxDropDownEdit, cxBarEditItem,
  cxTextEdit, cxMemo;

type
  TFStreams = class(TForm)
    cxGrid1: TcxGrid;
    Grid: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    dxBarManager1: TdxBarManager;
    dxBarManager1Bar1: TdxBar;
    BNew: TdxBarLargeButton;
    BEdit: TdxBarLargeButton;
    BDel: TdxBarLargeButton;
    BExport: TdxBarLargeButton;
    GridID: TcxGridDBColumn;
    GridName: TcxGridDBColumn;
    GridColumn1: TcxGridDBColumn;
    GridColumn2: TcxGridDBColumn;
    BRefresh: TdxBarLargeButton;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
    procedure BNewClick(Sender: TObject);
    procedure BEditClick(Sender: TObject);
    procedure GridCellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift: TShiftState;
      var AHandled: Boolean);
    procedure BDelClick(Sender: TObject);
    procedure GridKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure BExportClick(Sender: TObject);
    procedure BRefreshClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FStreams: TFStreams;

implementation

uses
  UDM, UStream;

{$R *.dfm}

procedure TFStreams.BDelClick(Sender: TObject);
begin
  Operation.DeleteSelectedRow(DM.QGroups);
end;

procedure TFStreams.BEditClick(Sender: TObject);
begin
  Dialog.EditStream;
end;

procedure TFStreams.BExportClick(Sender: TObject);
begin
  Operation.ExportToExcel(cxGrid1);
end;

procedure TFStreams.BNewClick(Sender: TObject);
begin
  Dialog.NewStream;
end;

procedure TFStreams.BRefreshClick(Sender: TObject);
begin
  DM.QStreams.Open;
end;

procedure TFStreams.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  DM.QStreamGroups.Active := false;          //Oqimdagi guruh
  Action := CaFree;
end;

procedure TFStreams.FormDestroy(Sender: TObject);
begin
  FStreams := nil;
end;

procedure TFStreams.FormShow(Sender: TObject);
begin
  DM.QStreamGroups.Active := True;          //Oqimdagi guruh
end;

procedure TFStreams.GridCellDblClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton; AShift:
  TShiftState; var AHandled: Boolean);
begin
  BEdit.Click;
end;

procedure TFStreams.GridKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if Key = 13 then
    BEditClick(BEdit);
end;

end.

