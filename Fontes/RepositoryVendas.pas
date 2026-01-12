unit RepositoryVendas;

interface

uses
  Vendas,
  FireDAC.Comp.Client;

type
  TVendaRepository = class
  private
    FQuery: TFDQuery;
  public
    constructor Create(AQuery: TFDQuery);
    procedure InserirDadosBD(const AVenda: TVenda);
  end;

implementation

{ TVendaRepository }

constructor TVendaRepository.Create(AQuery: TFDQuery);
begin
  FQuery := AQuery;
end;

procedure TVendaRepository.InserirDadosBD(const AVenda: TVenda);
begin
  FQuery.SQL.Clear;
  FQuery.SQL.Add(
    'INSERT INTO VENDAS (ID_CLIENTE, ID_CARRO, DT_VENDA) ' +
    'VALUES (:ID_CLIENTE, :ID_CARRO, :DT_VENDA)'
  );

  FQuery.ParamByName('ID_CLIENTE').AsInteger := AVenda.IdCliente;
  FQuery.ParamByName('ID_CARRO').AsInteger   := AVenda.IdCarro;
  FQuery.ParamByName('DT_VENDA').AsDate    := AVenda.DataVenda;

  FQuery.ExecSQL;
end;

end.

