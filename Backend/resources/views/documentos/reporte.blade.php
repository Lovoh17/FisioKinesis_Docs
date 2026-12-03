<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="utf-8">
    <title>{{ $r['titulo'] }}</title>
    @include('documentos._estilos')
</head>
<body>
<div class="barra"></div>
<table class="cab">
    <tr>
        <td>
            <div class="logo"><span class="f">Fisio</span><span class="k">kinesis</span></div>
            <div class="sub">CLÍNICA DE FISIOTERAPIA · FISIOAGENDA</div>
        </td>
        <td class="der">
            <h1>{{ $r['titulo'] }}</h1>
            <div>Del {{ \Carbon\Carbon::parse($r['desde'])->format('d/m/Y') }} al {{ \Carbon\Carbon::parse($r['hasta'])->format('d/m/Y') }}</div>
            <div>Generado: {{ $emitido }}</div>
        </td>
    </tr>
</table>

<table class="resumen" style="width:100%; border-collapse: collapse;">
    <tr>
        @foreach ($r['resumen'] as $s)
            <td><div class="muted">{{ $s['etiqueta'] }}</div><div class="v">{{ $s['valor'] }}</div></td>
        @endforeach
    </tr>
</table>

@foreach ($r['tablas'] as $t)
    <h2>{{ $t['titulo'] }}</h2>
    <table class="t">
        <thead><tr>
            @foreach ($t['columnas'] as $i => $c)<th class="{{ $i > 0 ? 'num' : '' }}">{{ $c }}</th>@endforeach
        </tr></thead>
        <tbody>
        @forelse ($t['filas'] as $f)
            <tr>@foreach ($f as $i => $v)<td class="{{ $i > 0 && is_numeric($v) ? 'num' : '' }}">{{ is_float($v) ? number_format($v, 1) : $v }}</td>@endforeach</tr>
        @empty
            <tr><td colspan="{{ count($t['columnas']) }}" class="muted">Sin datos en el rango.</td></tr>
        @endforelse
        </tbody>
    </table>
@endforeach
<div class="pie">Fisiokinesis · FisioAgenda — reporte generado automáticamente</div>
</body>
</html>
