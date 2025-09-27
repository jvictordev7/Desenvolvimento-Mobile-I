# Script para testar todos os exercícios
Write-Host "TESTANDO TODOS OS EXERCICIOS..." -ForegroundColor Green
Write-Host ""

$exercicios = @(
    @{num=1; nome="fabrica_de_chocolate"},
    @{num=2; nome="emplacando_tuktuks"},
    @{num=3; nome="rede_dinf"},
    @{num=4; nome="tubos_ensaio"},
    @{num=5; nome="a_saida"},
    @{num=6; nome="sobrenome_dificil"},
    @{num=7; nome="ddd"},
    @{num=8; nome="bhaskara"},
    @{num=9; nome="area_circulo"},
    @{num=10; nome="estacionamento_linear"}
)

foreach ($ex in $exercicios) {
    $arquivo = "ex{0:D2}_{1}.dart" -f $ex.num, $ex.nome
    $teste = "teste_ex{0:D2}.txt" -f $ex.num
    
    Write-Host "Exercicio $($ex.num) - $($ex.nome)" -ForegroundColor Cyan
    
    if (Test-Path $arquivo) {
        Write-Host "   Arquivo encontrado: $arquivo" -ForegroundColor Green
        
        if (Test-Path $teste) {
            Write-Host "   Teste encontrado: $teste" -ForegroundColor Green
            Write-Host "   Executando..." -ForegroundColor Yellow
            
            try {
                $resultado = Get-Content $teste | dart run $arquivo 2>&1
                Write-Host "   Saida:" -ForegroundColor Magenta
                $resultado | ForEach-Object { Write-Host "      $_" -ForegroundColor White }
            } catch {
                Write-Host "   Erro na execucao: $_" -ForegroundColor Red
            }
        } else {
            Write-Host "   Arquivo de teste nao encontrado: $teste" -ForegroundColor Yellow
        }
    } else {
        Write-Host "   Exercicio nao encontrado: $arquivo" -ForegroundColor Red
    }
    
    Write-Host ""
    Write-Host "----------------------------------------" -ForegroundColor Gray
    Write-Host ""
}

Write-Host "TESTE CONCLUIDO!" -ForegroundColor Green