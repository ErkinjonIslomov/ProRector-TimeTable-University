unit UWorkloads;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, dxSkinsCore, dxSkinWXI, cxDropDownEdit, dxBar, cxBarEditItem, cxClasses, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, cxCalc, cxDBLookupComboBox, cxSpinEdit, cxTextEdit, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridCustomView, cxGrid;

type
  TFWorkloads = class(TForm)
    dxBarManager1: TdxBarManager;
    dxBarManager1Bar1: TdxBar;
    BNew: TdxBarLargeButton;
    BAdd: TdxBarLargeButton;
    BPaste: TdxBarLargeButton;
    BEdit: TdxBarLargeButton;
    BDel: TdxBarLargeButton;
    BExport: TdxBarLargeButton;
    CWeek: TcxBarEditItem;
    BLeft: TdxBarButton;
    BRight: TdxBarButton;
    cxGrid1: TcxGrid;
    Grid: TcxGridDBTableView;
    GridID: TcxGridDBColumn;
    GridName: TcxGridDBColumn;
    GridDepartmentID: TcxGridDBColumn;
    GridBuilding: TcxGridDBColumn;
    GridRoomCapacity: TcxGridDBColumn;
    GridWorkingHours: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
    procedure BNewClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FWorkloads: TFWorkloads;

implementation

uses
  UDM;

{$R *.dfm}

procedure TFWorkloads.BNewClick(Sender: TObject);
begin
  Dialog.NewWorkload;
end;

procedure TFWorkloads.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := CaFree;
end;

procedure TFWorkloads.FormDestroy(Sender: TObject);
begin
  FWorkloads := nil;
end;

end.
