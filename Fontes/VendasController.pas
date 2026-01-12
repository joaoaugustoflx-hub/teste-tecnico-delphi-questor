unit VendasController;

interface

uses Vendas, RepositoryVendas, uDM, System.SysUtils, RepositoryCliente, RepositoryCarros;

type
  TVendaController = class
  private
    FRepository: TVendaRepository;
  public
    procedure InserirVendas;
    constructor Create;
    destructor Destroy; override;
  end;

implementation


{ TVendaController }

constructor TVendaController.Create;
begin
  inherited Create;
  FRepository := TVendaRepository.Create(DM.FDQuery);
end;

destructor TVendaController.Destroy;
begin
  FRepository.Free;
  inherited;
end;

procedure TVendaController.InserirVendas;
var
  RepoVenda: TVendaRepository;
  RepoCliente: TClienteRepository;
  RepoCarro: TCarroRepository;
  Clientes, Carros: TArray<Integer>;
  Venda: TVenda;
  I: Integer;
begin
  RepoVenda   := TVendaRepository.Create(DM.FDQuery);
  RepoCliente := TClienteRepository.Create(DM.FDQuery);
  RepoCarro   := TCarroRepository.Create(DM.FDQuery);
  Venda       := TVenda.Create;

  try
    Clientes := RepoCliente.ExecutarSql;
    Carros   := RepoCarro.ExecutarSql;

    for I := 0 to 4 do
    begin
      Venda.IdCliente := Clientes[I];
      Venda.IdCarro   := Carros[I];
      Venda.DataVenda := Date;

      RepoVenda.InserirDadosBD(Venda);
    end;
  finally
    Venda.Free;
    RepoVenda.Free;
    RepoCliente.Free;
    RepoCarro.Free;
  end;
end;

end.

