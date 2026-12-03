var _w = display_get_gui_width();
var _h = display_get_gui_height();
var _esc = max(1, _h / 540);
var _inimigos = instance_number(obj_enemy);
// pisca sem nunca sumir: no minimo 40% visivel
var _piscar = 0.4 + 0.6 * (0.5 + 0.5 * sin(current_time / 200));

// golpe que pegou: a tela fica vermelha e volta
if (hud_dano > 0) {
    draw_set_alpha((global.op_flash ? 0.3 : 0.12) * hud_dano / hud_dano_max);
    draw_set_color(c_red);
    draw_rectangle(0, 0, _w, _h, false);
    draw_set_alpha(1);
}

// o golpe que limpou a sala
if (global.flash > 0 && global.op_flash) {
    draw_set_alpha(global.flash);
    draw_set_color(make_colour_rgb(255, 245, 225));
    draw_rectangle(0, 0, _w, _h, false);
    draw_set_alpha(1);
}

// HUD: tentativa, vida e cargas de dash
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
texto(16 * _esc, 12 * _esc, "TENTATIVA " + string(global.tentativas), _esc, _esc, 0);

// barra de vida continua, com um traco por ponto (issue #111: a turma pediu uma barra menos
// "arcaica"). A barra desenhada corre atras da vida de verdade: ao levar golpe, o pedaco perdido
// fica branco e encolhe; ao ganhar, a barra cresce e pisca. Com 1 de vida, pulsa. So desenho
var _vw = hp_max * 28 * _esc;
var _va = 12 * _esc;
var _vy = 34 * _esc;
var _vx0 = 16 * _esc;
if (hud_dano > 0) {
    _vx0 += sin(hud_dano * 2.1) * 3 * _esc * hud_dano / hud_dano_max;
}
hud_vida_vis += (hp - hud_vida_vis) * 0.18;
if (abs(hud_vida_vis - hp) < 0.02) {
    hud_vida_vis = hp;
}
var _cheio = _vx0 + _vw * clamp(hp, 0, hp_max) / hp_max;
var _vis = _vx0 + _vw * clamp(hud_vida_vis, 0, hp_max) / hp_max;
// fundo e contorno
draw_set_color(make_colour_rgb(50, 20, 20));
draw_rectangle(_vx0, _vy, _vx0 + _vw, _vy + _va, false);
// vida de verdade, em vermelho; mais claro em cima, como um brilho
if (hp > 0) {
    draw_set_alpha(hp == 1 ? _piscar : 1);
    draw_rectangle_colour(_vx0, _vy, _cheio, _vy + _va, make_colour_rgb(235, 60, 60), make_colour_rgb(235, 60, 60), make_colour_rgb(160, 20, 30), make_colour_rgb(160, 20, 30), false);
    draw_set_alpha(1);
}
// rastro: o que acabou de sair (branco, encolhendo) ou o que acabou de entrar (branco piscando)
if (_vis > _cheio) {
    draw_set_color(c_white);
    draw_rectangle(_cheio, _vy, _vis, _vy + _va, false);
} else if (hud_cura > 0 && hp > 0) {
    draw_set_alpha(((hud_cura div 6) mod 2 == 0) ? 0.9 : 0.2);
    draw_set_color(c_white);
    draw_rectangle(max(_vx0, _cheio - _vw / hp_max), _vy, _cheio, _vy + _va, false);
    draw_set_alpha(1);
}
// tracos entre os pontos e o contorno
draw_set_color(make_colour_rgb(30, 10, 10));
for (var _i = 1; _i < hp_max; _i++) {
    var _tx = _vx0 + _vw * _i / hp_max;
    draw_rectangle(_tx - _esc, _vy, _tx, _vy + _va, false);
}
draw_set_color(make_colour_rgb(120, 70, 70));
draw_rectangle(_vx0, _vy, _vx0 + _vw, _vy + _va, true);
draw_set_color(hp == 1 ? make_colour_rgb(255, 120, 120) : c_ltgray);
texto(_vx0 + _vw + 6 * _esc, 34 * _esc, "VIDA " + string(max(0, hp)) + "/" + string(hp_max), _esc * 0.7, _esc * 0.7, 0);

// a carga que esta voltando enche aos poucos; sem carga, treme vermelha; ao
// voltar, pisca
for (var _i = 0; _i < dash_charges_max; _i++) {
    var _px = 16 * _esc + _i * 16 * _esc;
    var _py = 54 * _esc;
    if (dash_negado > 0) {
        _px += sin(dash_negado * 2.1) * 2 * _esc;
    }
    draw_set_color(dash_negado > 0 ? make_colour_rgb(150, 30, 30) : c_dkgray);
    draw_rectangle(_px, _py, _px + 12 * _esc, _py + 6 * _esc, false);
    if (_i < dash_charges) {
        draw_set_color(c_white);
        draw_rectangle(_px, _py, _px + 12 * _esc, _py + 6 * _esc, false);
    } else if (_i == dash_charges && dash_cooldown > 0) {
        var _cheio = 1 - dash_cooldown / dash_cooldown_max;
        draw_set_color(c_gray);
        draw_rectangle(_px, _py, _px + 12 * _esc * _cheio, _py + 6 * _esc, false);
    }
    if (hud_recarga[_i] > 0) {
        var _f = hud_recarga[_i] / 12;
        var _m = (1 - _f) * 3 * _esc;
        draw_set_alpha(_f);
        draw_set_color(c_white);
        draw_rectangle(_px - _m, _py - _m, _px + 12 * _esc + _m, _py + 6 * _esc + _m, true);
        draw_set_alpha(1);
    }
}
draw_set_color(c_ltgray);
texto(16 * _esc + dash_charges_max * 16 * _esc + 4 * _esc, 51 * _esc, "DASH", _esc * 0.7, _esc * 0.7, 0);

// recarga do especial, embaixo do dash e com a largura das duas cargas: enche
// aos poucos; apertando sem recarga, treme vermelha; pronta, pisca
var _ex = 16 * _esc;
var _ey = 68 * _esc;
var _ew = 28 * _esc;
if (especial_negado > 0) {
    _ex += sin(especial_negado * 2.1) * 2 * _esc;
}
draw_set_color(especial_negado > 0 ? make_colour_rgb(150, 30, 30) : c_dkgray);
draw_rectangle(_ex, _ey, _ex + _ew, _ey + 6 * _esc, false);
draw_set_color(especial_recarga > 0 ? c_gray : c_white);
draw_rectangle(_ex, _ey, _ex + _ew * (1 - especial_recarga / especial_recarga_max), _ey + 6 * _esc, false);
if (especial_pronto > 0) {
    var _ef = especial_pronto / 12;
    var _em = (1 - _ef) * 3 * _esc;
    draw_set_alpha(_ef);
    draw_set_color(c_white);
    draw_rectangle(_ex - _em, _ey - _em, _ex + _ew + _em, _ey + 6 * _esc + _em, true);
    draw_set_alpha(1);
}
draw_set_color(c_ltgray);
texto(16 * _esc + dash_charges_max * 16 * _esc + 4 * _esc, 65 * _esc, "ESPECIAL", _esc * 0.7, _esc * 0.7, 0);

// Furia, embaixo do especial: cheia, pulsa e o nome acende
var _fy = 82 * _esc;
var _fcheia = (global.furia >= FURIA_MAX);
draw_set_color(c_dkgray);
draw_rectangle(16 * _esc, _fy, 16 * _esc + _ew, _fy + 6 * _esc, false);
draw_set_color(make_colour_rgb(255, 110, 50));
draw_set_alpha(_fcheia ? _piscar : 1);
draw_rectangle(16 * _esc, _fy, 16 * _esc + _ew * global.furia / FURIA_MAX, _fy + 6 * _esc, false);
draw_set_alpha(1);
draw_set_color(_fcheia ? make_colour_rgb(255, 170, 90) : c_ltgray);
// cheia, o nome do golpe da arma na mao (scr_armas): cada arma tem o seu
texto(16 * _esc + dash_charges_max * 16 * _esc + 4 * _esc, 79 * _esc, _fcheia ? "SEGURE O GIRO: " + arma_def().furia : "FÚRIA", _esc * 0.7, _esc * 0.7, 0);

// Icones identicos aos das cartas e da arvore; o ultimo efeito aparece por pouco tempo.
for (var _i = 0; _i < array_length(global.tecnicas); _i++) {
    var _def = tecnica_def(global.tecnicas[_i]);
    tecnica_icone(_def.chave, (22 + _i * 17) * _esc, 103 * _esc, 6 * _esc,
        variable_struct_get(global.caidos, _def.caido).cor);
}
if (global.tecnica_ultimo != "" && current_time - global.tecnica_ultimo_ms < 1300
    && !global.game_paused && !instance_exists(obj_tecnicas) && !instance_exists(obj_arvore)) {
    var _def = tecnica_def(global.tecnica_ultimo);
    draw_set_color(variable_struct_get(global.caidos, _def.caido).cor);
    texto(16 * _esc, 116 * _esc, _def.nome, _esc * 0.7, _esc * 0.7, 0);
}

// HUD: fase atual; fora do caminho da run, sala de teste
var _fase = mapa_indice(room) + 1;
draw_set_halign(fa_center);
draw_set_color(c_white);
texto(_w / 2, 12 * _esc, _fase > 0 ? (global.desafio ? "DESAFIO DO DIA   " : "") + (global.ciclo > 1 ? "CICLO " + string(global.ciclo) + "   " : "") + "FASE " + string(_fase) + " / " + string(array_length(global.mapa_fases)) : "TESTE DE HORDA", _esc, _esc, 0);
draw_set_halign(fa_left);

// HUD: inimigos restantes ou portao aberto
draw_set_halign(fa_right);
var _ondas = ondas_total();
if (_inimigos > 0 || onda_pendente()) {
    draw_set_color(c_white);
    // com ondas, a leva atual vem antes da contagem
    texto(_w - 16 * _esc, 12 * _esc, (_ondas > 1 ? "ONDA " + string(global.onda) + "/" + string(_ondas) + "   " : "") + "INIMIGOS: " + string(_inimigos), _esc, _esc, 0);
} else if (_fase > 0 && room != sala_final()) {
    draw_set_color(c_yellow);
    draw_set_alpha(_piscar);
    texto(_w - 16 * _esc, 12 * _esc, portao_aberto() ? "PORTÃO ABERTO" : "ABRA O BAÚ", _esc, _esc, 0);
    draw_set_alpha(1);
}

// arma de Caido na mao, com o icone (scr_armas). A espada nao aparece: e a de sempre. Fica a
// esquerda, na coluna do dash, do especial e da Furia. No canto direito ela encostava no contador
// de inimigos, e no toque no botao de pausa. Uma linha de folga embaixo das tecnicas (ate 104): o
// PR #90 escreve ali, em 116, o nome da tecnica que acabou de agir. A letra de 0,7 ocupa de 6 a 15
// abaixo do y do texto, e o icone fica no meio dela
if (global.arma != "espada") {
    draw_set_halign(fa_left);
    arma_icone(global.arma, 22 * _esc, 138 * _esc, 6 * _esc, arma_cor());
    draw_set_color(arma_cor());
    texto(32 * _esc, 128 * _esc, arma_def().nome, _esc * 0.7, _esc * 0.7, 0);
    draw_set_halign(fa_right);
}

// seta na borda da tela apontando para o portao aberto quando ele esta fora
// da camera
if (portao_aberto() && _fase > 0 && room != sala_final() && !is_dead && !venceu) {
    var _saida = noone;
    with (obj_exit_to_room1) {
        if (room_next(room) == Room1) {
            _saida = id;
        }
    }
    with (obj_exit_to_room2) {
        if (room_next(room) == Room2) {
            _saida = id;
        }
    }
    with (obj_exit_to_tunel) {
        if (room_next(room) == Room_Tunel) {
            _saida = id;
        }
    }
    with (obj_exit_to_trono) {
        if (room_next(room) == Room_Trono) {
            _saida = id;
        }
    }
    with (obj_exit_to_room3) {
        if (room_next(room) == Room3) {
            _saida = id;
        }
    }
    if (_saida != noone) {
        var _cam = view_camera[0];
        var _cx = camera_get_view_x(_cam);
        var _cy = camera_get_view_y(_cam);
        var _cw = camera_get_view_width(_cam);
        var _ch = camera_get_view_height(_cam);
        var _sx = ((_saida.bbox_left + _saida.bbox_right) / 2 - _cx) / _cw * _w;
        var _sy = ((_saida.bbox_top + _saida.bbox_bottom) / 2 - _cy) / _ch * _h;
        if (_sx < 0 || _sx > _w || _sy < 0 || _sy > _h) {
            var _dir = point_direction(_w / 2, _h / 2, _sx, _sy);
            var _ax = clamp(_sx, 40 * _esc, _w - 40 * _esc);
            var _ay = clamp(_sy, 40 * _esc, _h - 40 * _esc);
            var _t = 16 * _esc;
            draw_set_color(c_yellow);
            draw_set_alpha(_piscar);
            draw_triangle(_ax + lengthdir_x(_t, _dir), _ay + lengthdir_y(_t, _dir),
                _ax + lengthdir_x(_t, _dir + 140), _ay + lengthdir_y(_t, _dir + 140),
                _ax + lengthdir_x(_t, _dir - 140), _ay + lengthdir_y(_t, _dir - 140), false);
            draw_set_alpha(1);
        }
    }
}

draw_set_halign(fa_center);
draw_set_valign(fa_middle);

// dica do objetivo nos primeiros segundos da primeira sala, so na 1a tentativa
if (room == room_next(room_first) && global.tentativas == 1 && tempo_na_sala < 300 && !is_dead && !instance_exists(obj_tecnicas)) {
    draw_set_alpha(min(1, (300 - tempo_na_sala) / 60));
    draw_set_color(c_white);
    texto(_w / 2, _h * 0.2, "DERROTE TODOS OS INIMIGOS PARA ABRIR O PORTÃO", _esc, _esc, 0);
    draw_set_alpha(1);
}
// a leva nova chegou: aviso grande no meio, que apaga (scr_variacao)
if (global.onda_aviso > 0 && !is_dead) {
    draw_set_alpha(min(1, global.onda_aviso / 20));
    draw_set_color(make_colour_rgb(255, 120, 90));
    titulo(_w / 2, _h * 0.3, "ONDA " + string(global.onda) + " DE " + string(ondas_total()), _esc * 1.6);
    draw_set_alpha(1);
}

if (!global.game_paused && !instance_exists(obj_mapa) && !instance_exists(obj_tecnicas) && !instance_exists(obj_cena)) {
    dica_desenhar();
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(c_white);
}

if (is_dead) {
    draw_set_alpha(0.6);
    draw_set_color(c_black);
    draw_rectangle(0, 0, _w, _h, false);
    draw_set_alpha(1);
    draw_set_color(c_red);
    titulo(_w / 2, _h / 2 - 20 * _esc, "Você morreu", _esc * 3);
    draw_set_color(c_white);
    texto(_w / 2, _h / 2 + 24 * _esc, frase_morte, _esc, _esc, 0);
    draw_set_color(c_ltgray);
    texto(_w / 2, _h / 2 + 46 * _esc, global.ciclo > 1 ? "A jornada termina no Ciclo " + string(global.ciclo) + "." : "A run recomeça.", _esc * 0.85, _esc * 0.85, 0);
    draw_set_color(c_white);
} else if (venceu && final_espera == 0 && !instance_exists(obj_final)) {
    draw_set_alpha(0.7);
    draw_set_color(c_black);
    draw_rectangle(0, 0, _w, _h, false);
    draw_set_alpha(1);
    var _y = _h / 2 - 130 * _esc;
    draw_set_color(c_red);
    titulo(_w / 2, _y, global.ciclo > 1 ? "Ciclo " + string(global.ciclo) + " vencido" : "Vitória", _esc * 3);
    draw_set_color(c_white);
    texto(_w / 2, _y + 52 * _esc, "O último guerreiro venceu em " + string(global.tentativas) + " tentativa(s), em " + tempo_texto(frames_para_ms(global.run_frames)) + ".", _esc, _esc, 0);
    // seguir de ciclo ou voltar ao menu (obj_player Create, vitoria_escolher)
    var _escolha = (vitoria_estado != "nome" && vitoria_estado != "enviando");
    if (_escolha && global.ciclo < CICLOS_MAX) {
        draw_set_color(c_ltgray);
        texto(_w / 2, _y + 76 * _esc, "No Ciclo " + string(global.ciclo + 1) + " os inimigos voltam mais fortes. As técnicas e a arma ficam.", _esc * 0.85, _esc * 0.85, 0);
    }
    var _opcoes = vitoria_opcoes();

    if (vitoria_estado == "nome") {
        draw_set_color(vitoria_nome_recusado ? c_red : c_ltgray);
        texto(_w / 2, _y + 100 * _esc, vitoria_nome_recusado ? "Esse nome não pode. Digite outro." : "DIGITE SEU NOME PARA O RANKING", _esc, _esc, 0);
        var _bw = 150 * _esc;
        draw_set_color(c_dkgray);
        draw_rectangle(_w / 2 - _bw, _y + 118 * _esc, _w / 2 + _bw, _y + 146 * _esc, true);
        draw_set_color(c_yellow);
        var _cursor = (current_time div 500) mod 2 == 0 ? "_" : " ";
        texto(_w / 2, _y + 132 * _esc, vitoria_nome + _cursor, _esc * 1.2, _esc * 1.2, 0);
        draw_set_color(c_white);
        if (global.toque_ativo) {
            var _botoes_nome = toque_botoes_nome();
            toque_botao_ret(_botoes_nome.escrever);
            toque_botao_ret(_botoes_nome.pular);
        } else {
            draw_set_alpha(_piscar);
            texto(_w / 2, _y + 172 * _esc, (global.ultimo_aparelho == "controle") ? "Y: ESCREVER    A: ENVIAR    (VAZIO: PULAR)" : "ENTER: ENVIAR    (VAZIO: PULAR)", _esc * 0.9, _esc * 0.9, 0);
            draw_set_alpha(1);
        }
    } else if (vitoria_estado == "enviando") {
        draw_set_color(c_ltgray);
        texto(_w / 2, _y + 110 * _esc, "ENVIANDO...", _esc, _esc, 0);
    } else if (vitoria_estado == "enviado") {
        draw_set_color(c_yellow);
        texto(_w / 2, _y + 100 * _esc, "VOCÊ FICOU EM #" + string(vitoria_posicao) + " DE " + string(vitoria_total) + (global.desafio ? " NO DESAFIO DE HOJE" : " NO RANKING"), _esc, _esc, 0);
        // top 5: posicao e nome a esquerda, tentativas e tempo a direita
        var _n = array_length(vitoria_ranking);
        for (var _i = 0; _i < _n; _i++) {
            var _linha = vitoria_ranking[_i];
            var _ly = _y + (136 + _i * 22) * _esc;
            draw_set_color(string_lower(_linha.nome) == string_lower(string_trim(vitoria_nome)) ? c_yellow : c_white);
            draw_set_halign(fa_left);
            texto(_w / 2 - 170 * _esc, _ly, string(_i + 1) + ".  " + _linha.nome, _esc * 0.9, _esc * 0.9, 0);
            draw_set_halign(fa_right);
            // ciclo so aparece de 2 para cima; a API antiga nao manda o campo
            var _ciclo = variable_struct_exists(_linha, "ciclo") ? _linha.ciclo : 1;
            texto(_w / 2 + 170 * _esc, _ly, (_ciclo > 1 ? "C" + string(_ciclo) + "   " : "") + string(_linha.tentativas) + " tent.   " + tempo_texto(_linha.tempo_ms), _esc * 0.9, _esc * 0.9, 0);
        }
        draw_set_halign(fa_center);
    } else if (vitoria_estado == "falhou") {
        draw_set_color(c_ltgray);
        texto(_w / 2, _y + 100 * _esc, "SEM CONEXÃO COM O RANKING", _esc, _esc, 0);
    }
    if (_escolha) {
        for (var _o = 0; _o < array_length(_opcoes); _o++) {
            var _r = vitoria_opcao_ret(_o);
            if (global.toque_ativo) {
                toque_botao_ret(_r);
            } else {
                var _sel = (_o == vitoria_opcao);
                draw_set_color(_sel ? c_yellow : c_ltgray);
                draw_set_alpha(_sel ? 0.55 + 0.45 * _piscar : 0.8);
                texto(_w / 2, (_r[1] + _r[3]) / 2, _sel ? "> " + _r[4] + " <" : _r[4], _esc, _esc, 0);
            }
        }
        draw_set_alpha(1);
        draw_set_color(c_white);
    }
}

if (global.toque_ativo && !venceu && !is_dead && !global.game_paused && !instance_exists(obj_mapa) && !instance_exists(obj_cena)) {
    toque_desenhar(dash_charges > 0, especial_recarga <= 0 || global.furia >= FURIA_MAX);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
}

if (global.game_paused) {
    draw_set_alpha(0.6);
    draw_set_color(c_black);
    draw_rectangle(0, 0, _w, _h, false);
    draw_set_alpha(_piscar);
    draw_set_color(c_white);
    titulo(_w / 2, _h / 2 - 40 * _esc, "Pausado", _esc * 2);
    draw_set_alpha(1);
    if (array_length(global.tecnicas) > 0) {
        var _nomes = "";
        for (var _i = 0; _i < array_length(global.tecnicas); _i++) {
            _nomes += (_i > 0 ? "   " : "") + tecnica_def(global.tecnicas[_i]).nome;
        }
        draw_set_color(c_ltgray);
        texto(_w / 2, _h / 2 - 72 * _esc, _nomes, _esc * 0.7, _esc * 0.7, 0);
        draw_set_color(c_white);
    }
    if (global.toque_ativo) {
        // os controles de toque no lugar dos de teclado
        var _botoes_pausa = toque_botoes_pausa();
        toque_botao_ret(_botoes_pausa.continuar);
        toque_botao_ret(_botoes_pausa.opcoes);
        toque_botao_ret(_botoes_pausa.menu);
        texto(_w / 2, _h / 2, "ESQUERDA DA TELA: andar    ATACAR: golpe (3 seguidos: combo)    DASH: esquiva", _esc, _esc, 0);
        texto(_w / 2, _h / 2 + 22 * _esc, "SEGURAR ATACAR: golpe carregado    ATACAR NO DASH: estocada    GIRO: especial", _esc, _esc, 0);
        draw_set_color(c_ltgray);
        texto(_w / 2, _h / 2 + 42 * _esc, "O golpe vira sozinho para o inimigo mais perto    FÚRIA CHEIA: segure o giro", _esc * 0.85, _esc * 0.85, 0);
        draw_set_color(c_white);
    } else if (global.ultimo_aparelho == "controle") {
        texto(_w / 2, _h / 2, "ALAVANCA: mover    RB ou X: atacar (3 seguidos: combo)    A ou LB: dash", _esc, _esc, 0);
        texto(_w / 2, _h / 2 + 22 * _esc, "SEGURAR O ATAQUE: golpe carregado    ATACAR NO DASH: estocada    B: giro", _esc, _esc, 0);
        draw_set_color(c_ltgray);
        texto(_w / 2, _h / 2 + 42 * _esc, "O golpe vira sozinho para o inimigo mais perto    FÚRIA CHEIA: segure o giro", _esc * 0.85, _esc * 0.85, 0);
        draw_set_color(c_white);
        texto(_w / 2, _h / 2 + 62 * _esc, "START ou B: CONTINUAR    Y: OPÇÕES    SELECT: VOLTAR AO MENU", _esc, _esc, 0);
    } else {
    texto(_w / 2, _h / 2, "WASD / SETAS: mover    CLIQUE ou J: atacar (3 seguidos: combo)    ESPAÇO: dash", _esc, _esc, 0);
    texto(_w / 2, _h / 2 + 22 * _esc, "SEGURAR O ATAQUE: golpe carregado    ATACAR NO DASH: estocada    CLIQUE DIREITO ou K: giro", _esc, _esc, 0);
    draw_set_color(c_ltgray);
    texto(_w / 2, _h / 2 + 42 * _esc, "O golpe vira sozinho para o inimigo mais perto    FÚRIA CHEIA: segure o giro", _esc * 0.85, _esc * 0.85, 0);
    draw_set_color(c_white);
    texto(_w / 2, _h / 2 + 62 * _esc, "ESC: CONTINUAR    O: OPÇÕES    M: VOLTAR AO MENU", _esc, _esc, 0);
    }
    var _ui = tecnicas_ui();
    tecnica_botao(_ui, 384, 354, 192, global.toque_ativo ? "ÁRVORE DE TÉCNICAS" : (global.ultimo_aparelho == "controle" ? "X: ÁRVORE DE TÉCNICAS" : "TAB: ÁRVORE DE TÉCNICAS"));
    // onde voce esta no caminho ate o fim
    var _fase_mapa = mapa_indice(room);
    if (_fase_mapa >= 0) {
        // Na mesma escala da interface do botao da arvore (y 354 a 386), para o painel comecar logo
        // abaixo dele e nao cobri-lo (ideia do PR #122). Escala 0.7: painel de 393 a 533, cabe nos 540
        var _my = _ui.y + 470 * _ui.e;
        draw_set_alpha(1);
        draw_set_color(c_white);
        mapa_desenhar(_my, _ui.e * 0.7, _fase_mapa, 1, 14);
        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);
    }
}

if (fade > 0) {
    draw_set_alpha(fade);
    draw_set_color(c_black);
    draw_rectangle(0, 0, _w, _h, false);
    draw_set_alpha(1);
    fade = max(0, fade - 0.05);
}

draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
