% COMPUTER TROUBLESHOOTING EXPERT SYSTEM

symptom(no_power).
symptom(no_display).
symptom(slow_computer).
symptom(overheating).
symptom(random_shutdown).
symptom(blue_screen).
symptom(no_sound).
symptom(no_internet).
symptom(wifi_disconnected).
symptom(fan_noisy).



problem(power_supply_failure) :-
    has_symptom(no_power).

problem(graphics_card_problem) :-
    has_symptom(no_display),
    has_symptom(no_power) -> fail.

problem(ram_problem) :-
    has_symptom(no_display),
    has_symptom(blue_screen).

problem(ram_or_memory_issue) :-
    has_symptom(slow_computer).

problem(overheating_issue) :-
    has_symptom(overheating),
    has_symptom(fan_noisy).

problem(overheating_causing_shutdown) :-
    has_symptom(overheating),
    has_symptom(random_shutdown).

problem(driver_or_ram_issue) :-
    has_symptom(blue_screen).

problem(sound_driver_problem) :-
    has_symptom(no_sound).

problem(network_problem) :-
    has_symptom(no_internet).

problem(wifi_problem) :-
    has_symptom(no_internet),
    has_symptom(wifi_disconnected).

has_symptom(no_display).
has_symptom(blue_screen).

solution(power_supply_failure,
    'Check the power cable, adapter and power supply unit.').

solution(graphics_card_problem,
    'Check the graphics card, display cable and monitor.').

solution(ram_problem,
    'Remove and reseat the RAM modules and check for faulty RAM.').

solution(ram_or_memory_issue,
    'Close unnecessary programs or upgrade/check the RAM.').

solution(overheating_issue,
    'Clean the fans and heatsink and improve system cooling.').

solution(overheating_causing_shutdown,
    'Check CPU temperature, clean the cooling system and replace thermal paste if necessary.').

solution(driver_or_ram_issue,
    'Check RAM and update or reinstall device drivers.').

solution(sound_driver_problem,
    'Check the audio device and update or reinstall the audio driver.').

solution(network_problem,
    'Check the network cable, router and network configuration.').

solution(wifi_problem,
    'Check Wi-Fi settings, restart the router and reconnect to the network.').

diagnose :-
    problem(Problem),
    solution(Problem, Solution),
    write('Possible Problem: '),
    write(Problem),
    nl,
    write('Suggested Solution: '),
    write(Solution),
    nl,
    nl.
