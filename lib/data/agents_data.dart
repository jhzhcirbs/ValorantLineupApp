import '../models/ability.dart';
import '../models/agent.dart';

final List<Agent> allAgents = [
  Agent(
    id: 'sova',
    name: 'Sova',
    role: 'Initiator',
    description: 'Российский охотник, который отслеживает врагов с помощью разведывательных болтов.',
    iconAsset: 'assets/agents/Sova_icon.png',
  ),
  Agent(
    id: 'brimstone',
    name: 'Brimstone',
    role: 'Controller',
    description: 'Американский командир, использующий дымовые завесы и напалм.',
    iconAsset: 'assets/agents/Brimstone_icon.png',
  ),
  Agent(
    id: 'viper',
    name: 'Viper',
    role: 'Controller',
    description: 'Химическая специалистка, контролирующая поле боя токсичными газами.',
    iconAsset: 'assets/agents/Viper_icon.png',
  ),
  Agent(
    id: 'cypher',
    name: 'Cypher',
    role: 'Sentinel',
    description: 'Марокканский шпион, собирающий информацию о врагах.',
    iconAsset: 'assets/agents/Cypher_icon.png',
  ),
  Agent(
    id: 'killjoy',
    name: 'Killjoy',
    role: 'Sentinel',
    description: 'Немецкий инженер, устанавливающий ловушки и турели.',
    iconAsset: 'assets/agents/Killjoy_icon.png',
  ),
  Agent(
    id: 'deadlock',
    name: 'Deadlock',
    role: 'Sentinel',
    description: 'Норвежский страж, использующий нано-технологии для контроля пространства.',
    iconAsset: 'assets/agents/Deadlock_icon.png',
  ),
  Agent(
    id: 'fade',
    name: 'Fade',
    role: 'Initiator',
    description: 'Турецкая охотница, выслеживающая врагов через страх.',
    iconAsset: 'assets/agents/Fade_icon.png',
  ),
  Agent(
    id: 'gekko',
    name: 'Gekko',
    role: 'Initiator',
    description: 'Лос-анджелесский вундеркинд, управляющий существами для атаки.',
    iconAsset: 'assets/agents/Gekko_icon.png',
  ),
  Agent(
    id: 'kayo',
    name: 'Kay/o',
    role: 'Initiator',
    description: 'Боевой робот, подавляющий способности врагов.',
    iconAsset: 'assets/agents/KAYO_icon.png',
  ),
  Agent(
    id: 'phoenix',
    name: 'Phoenix',
    role: 'Duelist',
    description: 'Британский дуэлянт, использующий огненные способности.',
    iconAsset: 'assets/agents/Phoenix_icon.png',
  ),
  Agent(
    id: 'raze',
    name: 'Raze',
    role: 'Duelist',
    description: 'Бразильская сапёрша, разрушающая всё взрывчаткой.',
    iconAsset: 'assets/agents/Raze_icon.png',
  ),
  Agent(
    id: 'vyse',
    name: 'Vyse',
    role: 'Sentinel',
    description: 'Манипулятор жидким металлом, меняющий облик поля боя.',
    iconAsset: 'assets/agents/Vyse_icon.png',
  ),
  Agent(
    id: 'waylay',
    name: 'Waylay',
    role: 'Duelist',
    description: 'Загадочная дуэлянтка со скоростными способностями.',
    iconAsset: 'assets/agents/Waylay_icon.png',
  ),
];

Map<String, List<Ability>> abilitiesByAgent = {
  'sova': [
    Ability(id: 'sova_recon', name: 'Recon Bolt', description: 'Разведывательный болт, раскрывающий врагов', iconAsset: 'assets/abilities/Sova/Recon_Bolt.png'),
    Ability(id: 'sova_shock', name: 'Shock Bolt', description: 'Электрический болт, наносящий урон', iconAsset: 'assets/abilities/Sova/Shock_Bolt.png'),
  ],
  'brimstone': [
    Ability(id: 'brimstone_molly', name: 'Incendiary', description: 'Зажигательная граната, наносящая урон', iconAsset: 'assets/abilities/Brimstone/Incendiary.png'),
  ],
  'viper': [
    Ability(id: 'viper_snakebite', name: 'Snake Bite', description: 'Химический заряд, наносящий урон', iconAsset: 'assets/abilities/Viper/Snake_Bite.png'),
    Ability(id: 'viper_poison', name: 'Poison Cloud', description: 'Токсичное облако, скрывающее обзор', iconAsset: 'assets/abilities/Viper/Poison_Cloud.png'),
  ],
  'cypher': [
    Ability(id: 'cypher_cage', name: 'Cyber Cage', description: 'Ограждение из цифрового тумана', iconAsset: 'assets/abilities/Cypher/Cyber_Cage.png'),
  ],
  'killjoy': [
    Ability(id: 'killjoy_nanoswarm', name: 'Nanoswarm', description: 'Рой наноботов, наносящий урон', iconAsset: 'assets/abilities/Killjoy/Nanoswarm.png'),
  ],
  'deadlock': [
    Ability(id: 'deadlock_gravnet', name: 'GravNet', description: 'Замедляющая граната, наносящая урон', iconAsset: 'assets/abilities/Deadlock/GravNet.png'),
    Ability(id: 'deadlock_barrier', name: 'Barrier Mesh', description: 'Развёртываемая звукоизолирующая стена', iconAsset: 'assets/abilities/Deadlock/Barrier_Mesh.png'),
  ],
  'fade': [
    Ability(id: 'fade_seize', name: 'Seize', description: 'Сфера, глушащая и раскрывающая врагов', iconAsset: 'assets/abilities/Fade/Seize.png'),
    Ability(id: 'fade_haunt', name: 'Haunt', description: 'Метка, раскрывающая врагов в зоне', iconAsset: 'assets/abilities/Fade/Haunt.png'),
  ],
  'gekko': [
    Ability(id: 'gekko_moshpit', name: 'Mosh Pit', description: 'Липкая граната, взрывающаяся на площади', iconAsset: 'assets/abilities/Gekko/Mosh_Pit.png'),
  ],
  'kayo': [
    Ability(id: 'kayo_frag', name: 'FRAG/ment', description: 'Осколочная граната, наносящая урон', iconAsset: 'assets/abilities/Kayo/FRAG-ment.png'),
    Ability(id: 'kayo_zero', name: 'ZERO/point', description: 'Подавляющий кинжал, выключающий способности', iconAsset: 'assets/abilities/Kayo/ZERO-point.png'),
    Ability(id: 'kayo_flash', name: 'FLASH/drive', description: 'Вспышка, ослепляющая врагов', iconAsset: 'assets/abilities/Kayo/FLASH-drive.png'),
  ],
  'phoenix': [
    Ability(id: 'phoenix_hothands', name: 'Hot Hands', description: 'Зажигательная сфера, лечащая Phoenix', iconAsset: 'assets/abilities/Phoenix/Hot_Hands.png'),
  ],
  'raze': [
    Ability(id: 'raze_paintshells', name: 'Paint Shells', description: 'Кассетная граната с мини-бомбами', iconAsset: 'assets/abilities/Raze/Paint_Shells.png'),
    Ability(id: 'raze_boombot', name: 'Boom Bot', description: 'Робот-взрыватель, движущийся по поверхности', iconAsset: 'assets/abilities/Raze/Boom_Bot.png'),
  ],
  'vyse': [
    Ability(id: 'vyse_razorvine', name: 'Razorvine', description: 'Острозубая лоза, наносящая урон', iconAsset: 'assets/abilities/Vyse/Razorvine.png'),
  ],
  'waylay': [
    Ability(id: 'waylay_saturate', name: 'Saturate', description: 'Насыщающая области замедление', iconAsset: 'assets/abilities/Waylay/Saturate.png'),
  ],
};
