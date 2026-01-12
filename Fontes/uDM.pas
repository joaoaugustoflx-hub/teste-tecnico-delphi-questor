unit uDM;

interface

uses
  System.SysUtils, System.Classes, Data.DB,FireDAC.Comp.Client,FireDAC.Stan.Intf,
  FireDAC.Stan.Def,FireDAC.Stan.Async,FireDAC.Stan.Param,FireDAC.Stan.Error,
  FireDAC.Stan.Option,FireDAC.DatS,FireDAC.DApt,FireDAC.Phys,FireDAC.Phys.MySQL,
  FireDAC.Phys.MySQLDef,FireDAC.UI.Intf,FireDAC.VCLUI.Wait, FireDAC.Phys.Intf,
  FireDAC.Stan.Pool, FireDAC.Phys.PG, FireDAC.Phys.PGDef, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet;

type
  TDM = class(TDataModule)
    FDConnection1: TFDConnection;
    FDQuery: TFDQuery;
    FDPhysPgDriverLink1: TFDPhysPgDriverLink;
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DM: TDM;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

procedure TDM.DataModuleCreate(Sender: TObject);
begin
  FDPhysPgDriverLink1.VendorLib := ExtractFilePath(ParamStr(0)) + 'lib\libpq.dll';;
  FDConnection1.Connected := False;
  FDConnection1.Params.Clear;

  FDConnection1.Params.DriverID := 'PG';
  FDConnection1.Params.Add('Server=localhost');
  FDConnection1.Params.Add('Database=taif');
  FDConnection1.Params.Add('User_Name=postgres');
  FDConnection1.Params.Add('Password=123321');
  FDConnection1.Params.Add('Port=5432');

  FDConnection1.LoginPrompt := False;
  FDConnection1.Connected := True;
end;

end.
