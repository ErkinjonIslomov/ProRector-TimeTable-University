unit USelect;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, dxSkinsCore, dxSkinWXI, cxGeometry,
  dxFramedControl, Vcl.Menus, Vcl.StdCtrls, cxButtons, dxPanel, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, cxCheckBox, cxTextEdit, cxGridCustomTableView, cxGridTableView, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridDBTableView, cxGrid, cxCalc;

type
  TFSelect = class(TForm)
    dxPanel1: TdxPanel;
    BOK: TcxButton;
    BCancel: TcxButton;
    GElementListDBTableView1: TcxGridDBTableView;
    GElementListLevel1: TcxGridLevel;
    GElementList: TcxGrid;
    TElementList: TcxGridTableView;
    CCheck1: TcxGridColumn;
    CName1: TcxGridColumn;
    CShort1: TcxGridColumn;
    CID1: TcxGridColumn;
    GSelectList: TcxGrid;
    cxGridDBTableView1: TcxGridDBTableView;
    TSelectList: TcxGridTableView;
    CCheck2: TcxGridColumn;
    CName2: TcxGridColumn;
    CShort2: TcxGridColumn;
    CID2: TcxGridColumn;
    cxGridLevel1: TcxGridLevel;
    procedure FormShow(Sender: TObject);
    procedure TElementListCellClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure SelectListRefresh;
  end;

var
  FSelect: TFSelect;

implementation

uses
  UDM;

{$R *.dfm}

procedure TFSelect.FormShow(Sender: TObject);
var
  RowIndex: Integer;
  m: boolean;
begin
  TElementList.DataController.BeginUpdate;
  for var i := 0 to ListNamedItem.Count - 1 do begin
    RowIndex := TElementList.DataController.AppendRecord;
    m := False;
    for var j := 0 to SelectNamedItem.Count - 1 do
      if SelectNamedItem.Items[j].ID = ListNamedItem.Items[i].ID then begin
        m := true;
        break;
      end;
    TElementList.DataController.Values[RowIndex, 0] := m;
    TElementList.DataController.Values[RowIndex, 1] := ListNamedItem.Items[i].name;
    TElementList.DataController.Values[RowIndex, 2] := ListNamedItem.Items[i].short;
    TElementList.DataController.Values[RowIndex, 3] := ListNamedItem.Items[i].ID;
  end;
  TElementList.DataController.EndUpdate;
  FSelect.SelectListRefresh;
end;

procedure TFSelect.SelectListRefresh;
var
  RowIndex: Integer;
begin
  TSelectList.DataController.BeginUpdate;
  TSelectList.DataController.RecordCount := 0;
  for var i := 0 to SelectNamedItem.Count - 1 do begin
    RowIndex := TSelectList.DataController.AppendRecord;
    TSelectList.DataController.Values[RowIndex, 0] := true;
    TSelectList.DataController.Values[RowIndex, 1] := SelectNamedItem.Items[i].name;
    TSelectList.DataController.Values[RowIndex, 2] := SelectNamedItem.Items[i].short;
    TSelectList.DataController.Values[RowIndex, 3] := SelectNamedItem.Items[i].ID;
  end;
  TSelectList.DataController.EndUpdate;
end;

procedure TFSelect.TElementListCellClick(Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  m: boolean;
  Index, RowIndex: Integer;
begin
  // 0-ustun CheckBox deb faraz qilamiz
  if ACellViewInfo.GridRecord <> nil then
  begin
    // Faqatgina agar boshqa ustunga bosilgan bo‘lsa, o‘zgartiramiz
    if ACellViewInfo.Item.Index <> 0 then
    begin
      // Ma'lumotlar to'g'ri yuklangan bo'lsa
      if not VarIsNull(ACellViewInfo.GridRecord.Values[0]) then begin
        m := ACellViewInfo.GridRecord.Values[0];
        ACellViewInfo.GridRecord.Values[0] := not m;
        Index := ListNamedItem.Count - 1 -  ACellViewInfo.GridRecord.RecordIndex;
        if not m then begin
          SelectNamedItem.Add(ListNamedItem.Items[Index]);
          TSelectList.DataController.BeginUpdate;
          RowIndex := TSelectList.DataController.AppendRecord;
          TSelectList.DataController.Values[RowIndex, 0] := true;
          TSelectList.DataController.Values[RowIndex, 1] := ListNamedItem.Items[index].name;
          TSelectList.DataController.Values[RowIndex, 2] := ListNamedItem.Items[index].short;
          TSelectList.DataController.Values[RowIndex, 3] := ListNamedItem.Items[index].ID;
          TSelectList.DataController.EndUpdate;
        end else begin
          for var j := 0 to SelectNamedItem.Count - 1 do
            if ListNamedItem.Items[index].ID = SelectNamedItem.Items[j].ID then begin
              SelectNamedItem.Delete(j);
              FSelect.SelectListRefresh;
              Break;
            end;
        end;
      end;
    end;
  end;
end;

end.
