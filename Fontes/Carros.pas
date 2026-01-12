unit Carros;

interface

type
  TCarro = class
  private
    FIDCarro:integer;
    FModelo: string;
    FDT_LANCAMENTO : TDateTime;
  public
    property IDCarro: integer read FIDCarro write FIDCarro;
    property Modelo: string read FModelo write FModelo;
    property DT_LANCAMENTO : TDateTime read FDT_LANCAMENTO  write FDT_LANCAMENTO ;
  end;

implementation

end.

