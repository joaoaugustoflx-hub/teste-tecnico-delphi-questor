program Questor;

uses
  Vcl.Forms,
  uPrincipal in 'uPrincipal.pas' {Form1},
  Clientes in 'Clientes.pas',
  Carros in 'Carros.pas',
  vendas in 'vendas.pas',
  ClienteController in 'ClienteController.pas',
  RepositoryCliente in 'RepositoryCliente.pas',
  uDM in 'uDM.pas' {DataModule1: TDataModule},
  RepositoryCarros in 'RepositoryCarros.pas',
  CarrosController in 'CarrosController.pas',
  RepositoryVendas in 'RepositoryVendas.pas',
  VendasController in 'VendasController.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TDM, DM);
  Application.CreateForm(TfrmPrincipal, frmPrincipal);
  Application.Run;
end.
