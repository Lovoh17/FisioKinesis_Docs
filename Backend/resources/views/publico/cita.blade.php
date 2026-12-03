<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Su cita · Fisiokinesis</title>
    <style>
        :root { --azul:#1478B4; --cielo:#6EC2EE; --magenta:#D8066B; --lima:#C7D319; --tinta:#1E2A35; --gris:#5E6B77; --borde:#E2E8EE; --fondo:#F6F8FA; }
        * { box-sizing: border-box; }
        body { margin:0; font-family: system-ui, -apple-system, "Segoe UI", Roboto, sans-serif; background: var(--fondo); color: var(--tinta); }
        .barra { height: 6px; background: linear-gradient(90deg, var(--cielo), var(--azul)); }
        .contenedor { max-width: 480px; margin: 32px auto; padding: 0 16px; }
        .logo { font-weight: 800; font-size: 24px; letter-spacing: -.3px; margin-bottom: 20px; }
        .logo .f { color: var(--magenta); } .logo .k { color: var(--azul); }
        .logo small { display:block; font-size: 11px; letter-spacing: 1.4px; color: var(--gris); font-weight: 600; }
        .tarjeta { background:#fff; border:1px solid var(--borde); border-radius: 14px; padding: 24px; }
        h1 { font-size: 20px; margin: 0 0 6px; }
        p { color: var(--gris); line-height: 1.5; margin: 0 0 16px; }
        dl { display:grid; grid-template-columns: 110px 1fr; gap: 8px 12px; margin: 18px 0; font-size: 14px; }
        dt { color: var(--gris); } dd { margin:0; font-weight: 600; }
        .boton { display:block; width:100%; border:0; border-radius: 10px; padding: 14px; font-size: 15px; font-weight: 700; cursor:pointer; color:#fff; background: var(--azul); }
        .boton.peligro { background: #C62E3A; }
        .aviso { padding: 12px 14px; border-radius: 10px; font-size: 14px; margin-bottom: 16px; }
        .ok { background:#E9F6EC; color:#1F6B30; border:1px solid #BFE3C7; }
        .error { background:#FDECEE; color:#8A1C25; border:1px solid #F5C2C7; }
        .pie { text-align:center; font-size: 12px; color: var(--gris); margin-top: 18px; }
    </style>
</head>
<body>
<div class="barra"></div>
<div class="contenedor">
    <div class="logo"><span class="f">Fisio</span><span class="k">kinesis</span><small>FISIOAGENDA</small></div>
    <div class="tarjeta">
        @if ($hecho === 'confirmada')
            <div class="aviso ok">¡Gracias! Su asistencia quedó <strong>confirmada</strong>.</div>
        @elseif ($hecho === 'cancelada')
            <div class="aviso ok">Su cita quedó <strong>cancelada</strong>. Esperamos atenderle pronto.</div>
        @elseif ($error)
            <div class="aviso error">{{ $error }}</div>
        @endif

        @if (! $hecho && ! $error)
            <h1>{{ $accion === 'CONFIRMAR' ? '¿Confirma su asistencia?' : '¿Desea cancelar su cita?' }}</h1>
            <p>{{ $accion === 'CONFIRMAR' ? 'Nos ayuda a organizar mejor la agenda.' : 'El horario quedará libre para otro paciente.' }}</p>
        @endif

        @if ($cita)
            <dl>
                <dt>Paciente</dt><dd>{{ $cita['paciente'] }}</dd>
                <dt>Servicio</dt><dd>{{ $cita['servicio'] }}</dd>
                <dt>Fecha</dt><dd>{{ $cita['fecha'] }}</dd>
                <dt>Hora</dt><dd>{{ $cita['hora'] }}</dd>
                <dt>Con</dt><dd>{{ $cita['fisio'] }}</dd>
                <dt>Código</dt><dd>{{ $cita['codigo'] }}</dd>
            </dl>
        @endif

        @if (! $hecho && ! $error)
            <form method="POST" action="{{ url('/c/'.$token) }}">
                @csrf
                <button class="boton {{ $accion === 'CANCELAR' ? 'peligro' : '' }}" type="submit">
                    {{ $accion === 'CONFIRMAR' ? 'Sí, asistiré' : 'Sí, cancelar la cita' }}
                </button>
            </form>
        @endif
    </div>
    <div class="pie">Clínica de Fisioterapia Fisiokinesis · Tel. 2508-7000</div>
</div>
</body>
</html>
