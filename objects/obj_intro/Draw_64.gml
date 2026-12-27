var _w = display_get_gui_width();
var _h = display_get_gui_height();

draw_set_font(fnt_historia);
draw_set_alpha(1);

// ---------- imagem inteira, sem zoom ----------
draw_set_color(c_black);
draw_rectangle(0, 0, _w, _h, false);

var _spr = Spr_backgrou_intro; // mantenha o nome do seu sprite
var _esc = min(_w / sprite_get_width(_spr), _h / sprite_get_height(_spr));
var _bw  = sprite_get_width(_spr) * _esc;
var _bh  = sprite_get_height(_spr) * _esc;
draw_sprite_stretched(_spr, 0, (_w - _bw) / 2, (_h - _bh) / 2, _bw, _bh);

// ---------- tamanho da caixa (baseado no maior parágrafo) ----------
var _margem = 42;
var _pad    = 28;
var _lh     = string_height("A") * 1.5;

var _max = 1;
for (var i = 0; i < array_length(segs); i++) {
    _max = max(_max, array_length(segs[i].linhas));
}

var _x1 = (_w - 900) / 2;
var _x2 = _x1 + 900;
var _y2 = _h - 40;
var _y1 = _y2 - (_max * _lh + 32);

// ---------- caixa de diálogo ----------
if (estado >= 1) {
    draw_set_alpha(0.82);
    draw_set_color(make_color_rgb(12, 14, 28));
    draw_roundrect_ext(_x1, _y1, _x2, _y2, 18, 18, false);

    // borda branca (3 px)
    draw_set_alpha(1);
    draw_set_color(c_white);
    for (var b = 0; b < 3; b++) {
        draw_roundrect_ext(_x1 + b, _y1 + b, _x2 - b, _y2 - b, 18, 18, true);
    }
}

// ---------- texto, letra por letra ----------
draw_set_halign(fa_left);
draw_set_valign(fa_top);

if (estado >= 1 && seg < array_length(segs)) {
    var _s = segs[seg];
    var _restante = floor(chars);
    var _y = _y1 + 16;

    draw_set_color(_s.cor);
    draw_set_alpha(txt_alpha);
    for (var i = 0; i < array_length(_s.linhas); i++) {
        var _l = _s.linhas[i];
        if (_restante > 0) draw_text(_x1 + _pad, _y, string_copy(_l, 1, _restante));
        _restante -= string_length(_l) + 1;
        _y += _lh;
    }
    draw_set_alpha(1);
}

// ---------- setinha piscando quando o parágrafo termina ----------
if (estado == 2 && (current_time div 400) mod 2 == 0) {
    draw_set_color(c_white);
    draw_triangle(_x2 - 42, _y2 - 26, _x2 - 24, _y2 - 26, _x2 - 33, _y2 - 14, false);
}

// ---------- dica ----------
if (estado >= 1 && estado <= 3) {
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(c_white);
    draw_set_alpha(0.6);
    draw_text(_w / 2, _h - 20, "Qualquer tecla para avançar  |  Esc para pular");
}

// ---------- fade por cima ----------
draw_set_alpha(fade);
draw_set_color(c_black);
draw_rectangle(0, 0, _w, _h, false);

draw_set_alpha(1);
draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
