from kitty.tab_bar import TabBarData
from kitty.fast_data_types import Screen
from kitty.tab_bar import as_rgb


def draw_tab(draw_data, screen, tab, before, max_title_length, index,
             is_last, extra_data):
    if tab.is_active:
        fg = as_rgb(0x8bd5ca)
        bg = as_rgb(0x363a4f)
    else:
        fg = as_rgb(0xb4befe)
        bg = as_rgb(0x24273a)

    bar_bg = as_rgb(0x24273a)

    screen.cursor.fg = bg
    screen.cursor.bg = bar_bg
    screen.draw('')

    screen.cursor.bg = bg
    screen.cursor.fg = fg
    title = tab.title[:max_title_length]
    screen.draw(title)

    screen.cursor.fg = bg
    screen.cursor.bg = bar_bg
    screen.draw('')

    return screen.cursor.x
