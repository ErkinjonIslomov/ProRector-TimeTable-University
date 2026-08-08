unit UMain;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, Dialogs, cxControls, cxGraphics, cxLookAndFeelPainters, cxLookAndFeels,
  dxSkinsCore, cxContainer, cxEdit, dxNavBar, cxClasses, dxLayoutLookAndFeels, dxLayoutContainer, dxLayoutControl, dxCore, dxNavBarCollns,
  Vcl.ExtCtrls, dxSkinsForm, dxForms, dxSkinsFluentDesignForm, cxDropDownEdit, dxBar, cxBarEditItem, dxBarBuiltInMenu, cxPC, dxTabbedMDI, dxSkinWXI,
  dxNavBarBase, dxStatusBar;

type
  TFMain = class(TdxFluentDesignForm)
    dxNavBar1: TdxNavBar;
    NavBarGroupMain: TdxNavBarGroup;
    NavBarGroupLists: TdxNavBarGroup;
    NavBarGroupWorkloads: TdxNavBarGroup;
    NavBarGroupTimetable: TdxNavBarGroup;
    NavBarInstitution: TdxNavBarItem;
    NavBarDepartment: TdxNavBarItem;
    NavBarMajors: TdxNavBarItem;
    dxNavBar1Item4: TdxNavBarItem;
    NavBarGroups: TdxNavBarItem;
    NavBarSubjects: TdxNavBarItem;
    NavBarClassRooms: TdxNavBarItem;
    NavBarTeachers: TdxNavBarItem;
    NavBarClassTypes: TdxNavBarItem;
    NavBarStreams: TdxNavBarItem;
    NavBarTeachingAssignment: TdxNavBarItem;
    dxNavBar1Item12: TdxNavBarItem;
    NavBarGroupMainControl: TdxNavBarGroupControl;
    dxBarManager1: TdxBarManager;
    dxBarManager1Bar1: TdxBar;
    dxTabbedMDIManager1: TdxTabbedMDIManager;
    dxBarSubItem1: TdxBarSubItem;
    dxBarSubItem2: TdxBarSubItem;
    dxBarSubItem3: TdxBarSubItem;
    dxBarSubItem4: TdxBarSubItem;
    dxStatusBar1: TdxStatusBar;
    procedure NavBarInstitutionClick(Sender: TObject);
    procedure NavBarDepartmentClick(Sender: TObject);
    procedure dxFluentDesignFormShow(Sender: TObject);
    procedure NavBarMajorsClick(Sender: TObject);
    procedure NavBarGroupsClick(Sender: TObject);
    procedure NavBarSubjectsClick(Sender: TObject);
    procedure NavBarClassRoomsClick(Sender: TObject);
    procedure NavBarTeachersClick(Sender: TObject);
    procedure NavBarClassTypesClick(Sender: TObject);
    procedure NavBarStreamsClick(Sender: TObject);
    procedure NavBarTeachingAssignmentClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FMain: TFMain;

implementation

uses
  UDM, ULogin;

{$R *.dfm}

procedure TFMain.dxFluentDesignFormShow(Sender: TObject);
begin
  FLogin := TFLogin.Create(Self);
  if FLogin.ShowModal <> mrOk then
    FMain.Close;
end;

procedure TFMain.NavBarStreamsClick(Sender: TObject);
begin
  Window.Streams;
end;

procedure TFMain.NavBarInstitutionClick(Sender: TObject);
begin
  Window.Institution;
end;

procedure TFMain.NavBarDepartmentClick(Sender: TObject);
begin
  Window.Departments;
end;

procedure TFMain.NavBarMajorsClick(Sender: TObject);
begin
  Window.Majors;
end;

procedure TFMain.NavBarGroupsClick(Sender: TObject);
begin
  Window.Groups;
end;

procedure TFMain.NavBarSubjectsClick(Sender: TObject);
begin
  Window.Subjects;
end;

procedure TFMain.NavBarClassRoomsClick(Sender: TObject);
begin
  Window.ClassRooms;
end;

procedure TFMain.NavBarTeachersClick(Sender: TObject);
begin
  Window.Teachers;
end;

procedure TFMain.NavBarTeachingAssignmentClick(Sender: TObject);
begin
  Window.Workloads(ssGroup, 0);
end;

procedure TFMain.NavBarClassTypesClick(Sender: TObject);
begin
  Window.ClassTypes;
end;

end.

