# Unreal Overdrive

**13 видов оружия в одном мутаторе для Unreal Tournament 2004.** Отражайте ракеты золотым щитом, разбивайте кварцевые кристаллы и стреляйте сквозь стены. Оружие появляется на привычных местах, в стартовом инвентаре и в оружейных шкафах. Состав арсенала зависит от карты и правил матча.

**[Скачать Unreal Overdrive v1.0.0](https://github.com/zerth444/ut2004-unreal-overdrive/releases/download/v1.0.0/UnrealOverdrive-v1.0.0.zip)** · [Установка](#установка) · [Механики](#механики) · [Все релизы](https://github.com/zerth444/ut2004-unreal-overdrive/releases)

## Галерея

Нажмите на миниатюру, чтобы открыть отдельный скриншот в разрешении **1920 × 1061**. Названия под кадрами ведут к описаниям оружия.

<p align="center">
<a href="images/gold-shield-gun.png"><img src="images/thumbs/gold-shield-gun.jpg" width="23%" alt="Gold Shield Gun" title="Gold Shield Gun"></a> <a href="images/venom-assault-rifle.png"><img src="images/thumbs/venom-assault-rifle.jpg" width="23%" alt="Venom Assault Rifle" title="Venom Assault Rifle"></a> <a href="images/corrosive-bio-rifle.png"><img src="images/thumbs/corrosive-bio-rifle.jpg" width="23%" alt="Corrosive Bio-Rifle" title="Corrosive Bio-Rifle"></a> <a href="images/lava-shock-rifle.png"><img src="images/thumbs/lava-shock-rifle.jpg" width="23%" alt="Lava Shock Rifle" title="Lava Shock Rifle"></a>
<br>
<a href="#gold-shield-gun">Gold Shield Gun</a> В· <a href="#venom-assault-rifle">Venom Assault Rifle</a> В· <a href="#corrosive-bio-rifle">Corrosive Bio-Rifle</a> В· <a href="#lava-shock-rifle">Lava Shock Rifle</a>
</p>
<p align="center">
<a href="images/azure-link-gun.png"><img src="images/thumbs/azure-link-gun.jpg" width="23%" alt="Azure Link Gun" title="Azure Link Gun"></a> <a href="images/electro-minigun.png"><img src="images/thumbs/electro-minigun.jpg" width="23%" alt="Electro Minigun" title="Electro Minigun"></a> <a href="images/prism-flak-cannon.png"><img src="images/thumbs/prism-flak-cannon.jpg" width="23%" alt="Prism Flak Cannon" title="Prism Flak Cannon"></a> <a href="images/cluster-grenade-launcher.png"><img src="images/thumbs/cluster-grenade-launcher.jpg" width="23%" alt="Cluster Grenade Launcher" title="Cluster Grenade Launcher"></a>
<br>
<a href="#azure-link-gun">Azure Link Gun</a> В· <a href="#electro-minigun">Electro Minigun</a> В· <a href="#prism-flak-cannon">Prism Flak Cannon</a> В· <a href="#cluster-grenade-launcher">Cluster Grenade Launcher</a>
</p>
<p align="center">
<a href="images/void-rocket-launcher.png"><img src="images/thumbs/void-rocket-launcher.jpg" width="18%" alt="Void Rocket Launcher" title="Void Rocket Launcher"></a> <a href="images/ghost-sniper-rifle.png"><img src="images/thumbs/ghost-sniper-rifle.jpg" width="18%" alt="Ghost Sniper Rifle" title="Ghost Sniper Rifle"></a> <a href="images/blood-lightning-gun.png"><img src="images/thumbs/blood-lightning-gun.jpg" width="18%" alt="Blood Lightning Gun" title="Blood Lightning Gun"></a> <a href="images/solar-redeemer.png"><img src="images/thumbs/solar-redeemer.jpg" width="18%" alt="Solar Redeemer" title="Solar Redeemer"></a> <a href="images/shadow-translocator.png"><img src="images/thumbs/shadow-translocator.jpg" width="18%" alt="Shadow Translocator" title="Shadow Translocator"></a>
<br>
<a href="#void-rocket-launcher">Void Rocket Launcher</a> В· <a href="#ghost-sniper-rifle">Ghost Sniper Rifle</a> В· <a href="#blood-lightning-gun">Blood Lightning Gun</a> В· <a href="#solar-redeemer">Solar Redeemer</a> В· <a href="#shadow-translocator">Shadow Translocator</a>
</p>

## Установка

1. Скачайте `UnrealOverdrive-v1.0.0.zip` из раздела [Releases](https://github.com/zerth444/ut2004-unreal-overdrive/releases/latest). Для игры нужны два файла из папки `System` этого архива.
2. Закройте UT2004. Скопируйте `UnrealOverdrive.u` и `UnrealOverdrive.ucl` в папку `System` установленной игры, где находится `UT2004.exe`.
3. Запустите игру обычным способом. Откройте **Instant Action → Mutators**, перенесите **Unreal Overdrive** в список активных мутаторов и начните матч.

Если у вас уже есть отдельные версии этих пушек, уберите их из списка активных мутаторов. Файлы можно оставить. Unreal Overdrive содержит все нужные классы, текстуры и модели.

**Где искать оружие.** В обычном DeathMatch на старте вы получите Gold Shield Gun и Venom Assault Rifle. Остальное оружие подбирается на карте. Для Cluster Grenade Launcher подойдёт **ONS-Torlan**. Для Shadow Translocator разрешите транслокатор в настройках матча. AVRiL и Mine Layer остаются стандартными.

## Механики

Ниже используются стандартные назначения кнопок. ЛКМ — основной огонь, ПКМ — альтернативный. Значения урона указаны до поправок режима игры и защиты цели, если не оговорено иное. Расстояния приведены в игровых единицах.

### Gold Shield Gun

Золотые вставки на корпусе, янтарный щит и ускоренная зарядка. Удерживайте **ЛКМ** для удара с разбега или вблизи. Полный заряд набирается за **1,35 секунды** вместо 2,5.

Удерживайте **ПКМ** и повернитесь к летящему снаряду. Щит сохраняет обычную блокировку и может отбить встречную ракету, плазменную сферу или осколок. Направление отскока зависит от угла попадания. Скорость и урон сохраняются, а попадание засчитывается тому, кто отразил снаряд. Отражение расходует примерно четверть базового урона снаряда в единицах заряда щита, от 2 до 25. Если заряда мало, снаряд не отразится.

### Venom Assault Rifle

Пули и подствольные гранаты отравляют противника. Зелёные частицы на цели показывают, что яд действует. Каждые **0,6 секунды** цель получает 3 единицы урона, всего до пяти раз. Повторное попадание обновляет эффект. Несколько попаданий подряд не создают несколько одновременных отравлений.

### Corrosive Bio-Rifle

Основной огонь выпускает небольшие сгустки. Удерживайте **ПКМ**, чтобы накопить заряд и выпустить крупный сгусток. В обоих режимах кислота снимает **втрое больше брони**. Если обычное попадание сняло бы 15 единиц брони, кислота снимет до 45. Нехватка брони не превращается в дополнительный урон по здоровью.

На полу слизь сохраняется до **4,5 секунды** вместо 2,25. Ею удобно перекрывать узкие проходы.

### Lava Shock Rifle

Луч, плазменная сфера и комбо поджигают врагов. Огонь наносит 4 единицы урона каждые 0,6 секунды, до пяти раз. Следующее попадание обновляет горение. Вода гасит пламя.

**Расход боеприпасов стандартный.** Луч и сфера стоят по одному патрону. Для комбо выпустите сферу правой кнопкой и попадите в неё лучом. Взрыв расходует ещё три патрона, поэтому при полном запасе вся последовательность стоит **5 патронов**. Если после выстрелов осталось меньше трёх, комбо сработает и израсходует остаток.

### Azure Link Gun

Зелёное свечение Link Gun заменено лазурным. **ЛКМ** выпускает голубые плазменные снаряды, **ПКМ** поддерживает непрерывный луч. Изменены корпус, выстрелы, следы, искры, подсветка поражённой цели, эффект добивания и значки. Урон и командные функции Link Gun сохранены.

### Electro Minigun

В обоих режимах стрельбы попадание запускает цепную молнию. Она перескакивает ещё на **три цели максимум**. На каждом шаге выбирается ближайший видимый противник в радиусе 350 от предыдущей цели. Каждый разряд передаёт 65% силы предыдущего с округлением урона.

Один противник не может получить два разряда от одной пули. Цепь пропускает стрелка, союзников и транспорт.

### Prism Flak Cannon

**ЛКМ** выпускает рикошетящие осколки розового кварца. **ПКМ** запускает снаряд, который выращивает кристалл на полу или стене. Кристалл существует до **10 секунд**.

Дождитесь, пока рядом окажется противник, и выстрелите в кристалл. Он взорвётся и выпустит **16 осколков**. Кристалл может разбить и другой игрок. В этом случае урон засчитается ему.

### Cluster Grenade Launcher

**ЛКМ** запускает гранаты, **ПКМ** подрывает их одновременно. Каждая граната при взрыве разбрасывает **пять малых зарядов**. Они отскакивают от поверхностей и взрываются через 0,7 секунды. В тесном коридоре рикошеты могут достать и самого стрелка.

Корпус гранатомёта, основная граната и малые заряды получили отделку из тёмной стали со светлыми металлическими вставками.

### Void Rocket Launcher

После взрыва ракеты остаётся фиолетовая гравитационная воронка. Она действует около **1,2 секунды** и притягивает противников в прямой видимости. В пределах 125 единиц от центра цель каждые 0,3 секунды получает ещё 4 единицы урона.

Удерживайте **ПКМ** до загрузки трёх ракет и отпустите. Полный залп усиливает притяжение и увеличивает радиус воронки с 365 до 500. Стрелка, союзников и транспорт не притягивает. На сам взрыв по-прежнему распространяются правила матча.

### Ghost Sniper Rifle

Полупрозрачная классическая снайперская винтовка сохранила красную линзу и штатный трассер. **ЛКМ** стреляет, **ПКМ** управляет приближением.

За один выстрел можно пробить до **двух преград** толщиной до 192 единиц каждая и поразить до **четырёх бойцов** на одной линии. После бойца пуля сохраняет 72% текущей силы, после стены — до 65%. Чем толще стена, тем сильнее падает урон. Специальные блокирующие объёмы карты останавливают выстрел.

### Blood Lightning Gun

Электрическая снайперская винтовка стреляет алой молнией. На дисплее оружия видна кардиограмма. Попадание в тело возвращает стрелку **25%** здоровья, потерянного противником, а попадание в голову — **50%** с округлением до целого.

Лечение рассчитывается после защиты. Если противник потерял 40 здоровья, вы восстановите 10 при обычном попадании или 20 при попадании в голову. Урон по броне, союзникам и технике не лечит. Превысить обычный максимум здоровья таким способом нельзя.

### Solar Redeemer

Бело-оранжевый Redeemer взрывается **дважды**. Сначала происходит штатный взрыв. Через **1,5 секунды** из той же точки расходится огненная волна. Её радиус на 50% больше обычного — 3000 вместо 2000. Она наносит до 115 единиц урона и может задеть тех, кто избежал первого взрыва.

Оба режима сохраняются. **ЛКМ** запускает обычную ракету, **ПКМ** позволяет управлять её полётом. Вторая волна срабатывает в обоих случаях.

### Shadow Translocator

**ЛКМ** запускает чёрный диск, **ПКМ** переносит игрока к нему. После успешного перемещения вы становитесь невидимым на **одну секунду**, а в точке отправления остаётся тёмный дым. Следующий успешный прыжок в течение этой секунды обновляет таймер.

Используется штатная невидимость UT2004. При простом запуске или отзыве диска маскировка не включается. Значок диска виден рядом со счётчиком зарядов.

## Совместимость и исходники

Сборка проверена в локальных матчах UT2004 на DM-Deck17 и ONS-Torlan. На выделенном сервере её не проверяли. Другие мутаторы, которые заменяют то же оружие или меняют стартовый инвентарь, могут повлиять на результат.

- Класс мутатора — `UnrealOverdrive.OverdriveMutator`.
- [OverdriveMutator.uc](Source/UnrealOverdrive/Classes/OverdriveMutator.uc) отвечает за замену оружия и боеприпасов.
- В [Classes](Source/UnrealOverdrive/Classes) находятся исходники UnrealScript, в [Textures](Source/UnrealOverdrive/Textures) и [Models](Source/UnrealOverdrive/Models) — ресурсы для сборки.
- [Архив с исходниками версии 1.0.0](https://github.com/zerth444/ut2004-unreal-overdrive/archive/refs/tags/v1.0.0.zip) предназначен для разработки. Готовые файлы игры находятся в [релизе](https://github.com/zerth444/ut2004-unreal-overdrive/releases/latest).

## Лицензия

Код Unreal Overdrive распространяется по [лицензии MIT](LICENSE). Права на оригинальные игровые ресурсы Unreal Tournament 2004 принадлежат их правообладателям.
