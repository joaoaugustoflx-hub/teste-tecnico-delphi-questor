unit uPrincipal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, ClienteController, CarrosController, VendasController;

type
  TfrmPrincipal = class(TForm)
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmPrincipal: TfrmPrincipal;

implementation

{$R *.dfm}

procedure TfrmPrincipal.Button1Click(Sender: TObject);
var
  Controller:TClienteController;
begin
  try
    Controller := TClienteController.Create;
    Controller.InserirClientes;
  finally
    Controller.Free;
  end;

end;

procedure TfrmPrincipal.Button2Click(Sender: TObject);
var
  Controller:TCarroController;
begin
  try
    Controller := TCarroController.Create;
    Controller.InserirCarros;
  finally
    Controller.Free;
  end;
end;

procedure TfrmPrincipal.Button3Click(Sender: TObject);
var
  Controller:TVendaController;
begin
  try
    Controller := TVendaController.Create;
    Controller.InserirVendas;
  finally
    Controller.Free;
  end;
end;

end.
