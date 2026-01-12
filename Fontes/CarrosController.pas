unit CarrosController;

interface

uses
  Carros, RepositoryCarros, uDM, System.SysUtils;

type
  TCarroController = class
  private
    FRepository: TCarroRepository;
  public
    procedure InserirCarros;
    constructor Create;
    destructor Destroy; override;
  end;

implementation


constructor TCarroController.Create;
begin
  inherited Create;
  FRepository := TCarroRepository.Create(DM.FDQuery);
end;

destructor TCarroController.Destroy;
begin
  FRepository.Free;
  inherited;
end;

procedure TCarroController.InserirCarros;
var
  Carro: TCarro;
begin
  Carro := TCarro.Create;
  try
    Carro.Modelo := 'Marea';
    Carro.DT_LANCAMENTO     := EncodeDate(2021, 1, 1);;
    FRepository.InserirDadosBD(Carro);

    Carro.Modelo := 'Uno';
    Carro.DT_LANCAMENTO     := EncodeDate(2021, 1, 1);;
    FRepository.InserirDadosBD(Carro);

    Carro.Modelo := 'Onix';
    Carro.DT_LANCAMENTO     := EncodeDate(2021, 1, 1);;
    FRepository.InserirDadosBD(Carro);

    Carro.Modelo := 'HB20';
    Carro.DT_LANCAMENTO     := EncodeDate(2022, 1, 1);;
    FRepository.InserirDadosBD(Carro);


    Carro.Modelo := 'Gol';
    Carro.DT_LANCAMENTO     := EncodeDate(2023, 1, 1);;
    FRepository.InserirDadosBD(Carro);

  finally
    Carro.Free;
  end;
end;

end.

