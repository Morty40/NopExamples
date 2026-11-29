; BasicGraphics.asm
; A swirling spiral in C128 BASIC 7.0, drawn with lines in hires graphics mode
; (c) Morten Perriard 2026
;
; The BASIC program is in BasicGraphics.bas, as typed on the C128.
; It draws N ellipses, each as S lines, with their centers on a flattened circle.
; Each ellipse is turned W times as fast as its center moves around the circle,
; so together they twist into a swirl.
;
; Variables:
;   N       the number of ellipses
;   S       the number of line segments in each ellipse
;   R       the radius of the circle with the centers of the ellipses
;   A, B    the two radii of each ellipse
;   CS(),SN() cos and sin of the angles around an ellipse, computed once
;   W       the twist: turns of an ellipse per turn of its center
;   T       the angle of the current ellipse's center on the circle
;   CX, CY  the center of the current ellipse, the circle flattened vertically
;   C1, S1  cos and sin of T*W, the rotation of the current ellipse
;   U, V    a point on the ellipse, before it is turned
;   X, Y    the point, turned by T*W and moved to the center
;   PX, PY  the previous point, where the line starts

@basic.start()
@basic.load("BasicGraphics.bas")
@basic.end()
