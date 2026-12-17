from __future__ import (absolute_import, division, print_function)

from ranger.gui.colorscheme import ColorScheme
from ranger.gui.color import (
    black, blue, cyan, green, magenta, red, white, yellow, default,
    normal, bold, reverse, dim, BRIGHT,
    default_colors,
)

class Aura(ColorScheme):
    # Aura theme palette mapping for 256 colors
    # Purple (Accent): 135
    # Green (Success): 85 or 120
    # Cyan (Info): 122
    # Orange/Yellow (Warning): 215
    # Red/Pink (Error): 203

    progress_bar_color = 135

    def use(self, context):
        fg, bg, attr = default_colors

        if context.reset:
            return default_colors

        elif context.in_browser:
            if context.selected:
                attr = reverse
            else:
                attr = normal
                
            if context.empty or context.error:
                bg = 203 # Pink/Red background for errors

            if context.border:
                fg = 240 # Dim gray for borders

            if context.media:
                if context.image:
                    fg = 215 # Orange-ish for warnings/images
                else:
                    fg = 135 # Purple for other media
            if context.container:
                fg = 203 # Pink/Red for archives

            if context.directory:
                attr |= bold
                fg = 122 # Cyan for directories

            elif context.executable and not \
                    any((context.media, context.container,
                         context.fifo, context.socket)):
                attr |= bold
                fg = 120 # Green for executables

            if context.socket:
                attr |= bold
                fg = 135
            if context.fifo or context.device:
                fg = 215
                if context.device:
                    attr |= bold

            if context.link:
                fg = 122 if context.good else 203 # Cyan if good, Pink if bad

            if context.tag_marker and not context.selected:
                attr |= bold
                fg = 203

            if not context.selected and (context.cut or context.copied):
                fg = 240 # Dimmed

            if context.main_column:
                if context.selected:
                    attr |= bold
                if context.marked:
                    attr |= bold
                    fg = 135

            if context.badinfo:
                if attr & reverse:
                    bg = 203
                else:
                    fg = 203

        elif context.in_titlebar:
            attr |= bold
            if context.hostname:
                fg = 203 if context.bad else 122
            elif context.directory:
                fg = 135 # Purple title
            elif context.tab:
                if context.good:
                    bg = 120 # Green tab
            elif context.link:
                fg = 122

        elif context.in_statusbar:
            if context.permissions:
                if context.good:
                    fg = 120
                elif context.bad:
                    fg = 203
            if context.marked:
                attr |= bold | reverse
                fg = 135
            if context.frozen:
                attr |= bold | reverse
                fg = 122
            if context.message:
                if context.bad:
                    attr |= bold
                    fg = 203
            if context.loaded:
                bg = self.progress_bar_color
            if context.vcsinfo:
                fg = 122
                attr &= ~bold
            if context.vcscommit:
                fg = 215
                attr &= ~bold
            if context.vcsdate:
                fg = 122
                attr &= ~bold

        if context.text:
            if context.highlight:
                attr |= reverse

        if context.in_taskview:
            if context.title:
                fg = 135

            if context.selected:
                attr |= reverse

            if context.loaded:
                if context.selected:
                    fg = self.progress_bar_color
                else:
                    bg = self.progress_bar_color

        if context.vcsfile and not context.selected:
            attr &= ~bold
            if context.vcsconflict:
                fg = 203
            elif context.vcsuntracked:
                fg = 122
            elif context.vcschanged:
                fg = 215
            elif context.vcsunknown:
                fg = 203
            elif context.vcsstaged:
                fg = 120
            elif context.vcssync:
                fg = 120
            elif context.vcsignored:
                fg = default

        elif context.vcsremote and not context.selected:
            attr &= ~bold
            if context.vcssync or context.vcsnone:
                fg = 120
            elif context.vcsbehind:
                fg = 215
            elif context.vcsahead:
                fg = 135
            elif context.vcsdiverged:
                fg = 203
            elif context.vcsunknown:
                fg = 203

        return fg, bg, attr