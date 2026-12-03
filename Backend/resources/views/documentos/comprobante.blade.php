<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="utf-8">
    <title>Comprobante {{ $orden['numero'] }}</title>
    @include('documentos._estilos')
</head>
<body>
<div class="barra"></div>
<table class="cab">
    <tr>
        <td>
            <div class="logo"><span class="f">Fisio</span><span class="k">kinesis</span></div>
            <div class="sub">CLÍNICA DE FISIOTERAPIA · FISIOAGENDA</div>
            <div class="muted">7a. Av. 9-64 zona 9, Edificio Zona Médica, Torre 1, 3er nivel · Tel. 2508-7000</div>
        </td>
        <td class="der">
            <h1>Comprobante de pago</h1>
            <div>No. <strong>{{ $orden['numero'] }}</strong></div>
            <div>Emitido: {{ $emitido }}</div>
        </td>
    </tr>
</table>

<h2>Paciente</h2>
<div><strong>{{ $paciente['nombres'] }} {{ $paciente['apellidos'] }}</strong> · Expediente {{ $paciente['codigoExpediente'] }}</div>
@if ($cita)
    <div class="muted">Cita {{ $cita['codigo'] }} · {{ $cita['fecha'] }}, {{ $cita['hora'] }} · {{ $cita['fisio'] }}</div>
@endif

<h2>Detalle</h2>
<table class="t">
    <thead><tr><th>Concepto</th><th class="num">Cantidad</th><th class="num">Precio</th><th class="num">Subtotal</th></tr></thead>
    <tbody>
    @foreach ($orden['detalles'] as $d)
        <tr>
            <td>{{ $d['descripcion'] }}</td>
            <td class="num">{{ $d['cantidad'] }}</td>
            <td class="num">Q {{ number_format($d['precioUnitario'], 2) }}</td>
            <td class="num">Q {{ number_format($d['precioUnitario'] * $d['cantidad'], 2) }}</td>
        </tr>
    @endforeach
    <tr><td colspan="3" class="num total">Total</td><td class="num total">Q {{ number_format($orden['total'], 2) }}</td></tr>
    </tbody>
</table>

<h2>Pagos</h2>
<table class="t">
    <thead><tr><th>Fecha</th><th>Método</th><th>Referencia</th><th>Estado</th><th class="num">Monto</th></tr></thead>
    <tbody>
    @forelse ($orden['pagos'] as $p)
        <tr>
            <td>{{ $p['pagadoAt'] ? \App\Support\Tiempo::local(\Carbon\CarbonImmutable::parse($p['pagadoAt']))->format('d/m/Y H:i') : '—' }}</td>
            <td>{{ str_replace('_', ' ', ucfirst(strtolower($p['metodo']))) }}</td>
            <td>{{ $p['referencia'] ?? '—' }}</td>
            <td>{{ ucfirst(strtolower($p['estado'])) }}</td>
            <td class="num">Q {{ number_format($p['monto'], 2) }}</td>
        </tr>
    @empty
        <tr><td colspan="5" class="muted">Sin pagos registrados.</td></tr>
    @endforelse
    <tr><td colspan="4" class="num">Pagado</td><td class="num"><strong>Q {{ number_format($orden['pagado'], 2) }}</strong></td></tr>
    <tr><td colspan="4" class="num">Saldo pendiente</td><td class="num"><strong>Q {{ number_format($orden['saldo'], 2) }}</strong></td></tr>
    </tbody>
</table>

<div class="aviso">
    Documento interno de control: <strong>no es una factura fiscal</strong>.
    @if ($simulado) Los pagos con tarjeta en línea son de <strong>demostración</strong> (no se realizó ningún cobro real). @endif
</div>
<div class="pie">Fisiokinesis · FisioAgenda — generado automáticamente</div>
</body>
</html>
