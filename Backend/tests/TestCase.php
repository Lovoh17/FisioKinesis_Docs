<?php

namespace Tests;

use App\Models\Usuario;
use App\Support\Parametros;
use Carbon\Carbon;
use Carbon\CarbonImmutable;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Foundation\Testing\TestCase as BaseTestCase;
use Laravel\Sanctum\Sanctum;

/**
 * Base de las pruebas: BD SQLite en memoria con migraciones + seeders de demo.
 * "Ahora" fijo = lunes 14/12/2026 08:00 en Guatemala (14:00 UTC).
 * Demo: Ana (L,M,X,V 07–17, almuerzo 12–13, Sáb 08–12, recargo Q50),
 *       Carlos (L–V 09–18, almuerzo 13–14, recargo Q35),
 *       Sofía (L,M,X,V 07–15, descanso 11:30–12, sin recargo, domicilio).
 */
abstract class TestCase extends BaseTestCase
{
    use RefreshDatabase;

    protected bool $seed = true;

    public const AHORA_UTC = '2026-12-14 14:00:00';

    protected function setUp(): void
    {
        Carbon::setTestNow(self::AHORA_UTC);
        CarbonImmutable::setTestNow(self::AHORA_UTC);
        Parametros::limpiar();
        parent::setUp();
    }

    protected function tearDown(): void
    {
        Carbon::setTestNow();
        CarbonImmutable::setTestNow();
        parent::tearDown();
    }

    /** Autentica como un usuario de demo (token de acceso). */
    protected function como(string $alias): Usuario
    {
        $usuario = Usuario::where('email', "{$alias}@fisioagenda.test")->firstOrFail();
        Sanctum::actingAs($usuario, ['access']);

        return $usuario;
    }

    protected function fisioId(string $nombre): int
    {
        return Usuario::where('email', "{$nombre}@fisioagenda.test")->firstOrFail()->fisioterapeuta->id;
    }

    protected function pacienteDemoId(): int
    {
        return Usuario::where('email', 'paciente@fisioagenda.test')->firstOrFail()->paciente->id;
    }

    /** Fecha/hora local de Guatemala → ISO UTC. Ej.: local('2026-12-15 10:00') → 2026-12-15T16:00:00Z */
    protected function local(string $fechaHora): string
    {
        return CarbonImmutable::parse($fechaHora, 'America/Guatemala')->utc()->format('Y-m-d\TH:i:s\Z');
    }
}
