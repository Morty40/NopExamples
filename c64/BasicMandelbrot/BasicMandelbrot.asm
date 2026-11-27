; BasicMandelbrot.asm
; Mandelbrot fractal in C64 BASIC, 40x25 characters with PETSCII shading
; (c) Morten Perriard 2026
;
; Variables:
;   ZR, ZI  z, real and imaginary part
;   R2, I2  zr^2 and zi^2, kept between iterations to save multiplications
;   CR, CI  c, the point for the current character cell
;   BO      bailout: |z|^2 limit, 4 = radius 2
;   N, MI   iteration count, and the max iterations
;   R0, I0  real part at column 0, imaginary part at row 0
;   DC      step in c from one character cell to the next, on both axes
;   PC()    PETSCII screen code for each iteration count
;   X, Y    screen column and row
;   SR      screen memory address of row Y

@basic.start()
@basic.line(100, 'REM *** MANDELBROT - 40X25 PETSCII ***')
@basic.line(110, 'ZR=0 : ZI=0 : R2=0 : I2=0 : CR=0 : CI=0 : BO=4 : N=0 : MI=10')
@basic.line(120, 'R0=-2.36 : I0=.96 : DC=.08')
@basic.line(130, 'DIM PC(MI+1) : FOR J=1 TO MI+1 : READ PC(J) : NEXT')
@basic.line(140, 'DATA 32,58,43,42,87,81,102,86,215,186,160') ; petscii gradient
@basic.line(150, 'PRINT CHR$(147);') ; clear screen
@basic.line(160, 'FOR Y=0 TO 24')
@basic.line(170, 'CI=I0-Y*DC')
@basic.line(180, 'SR=1024+Y*40')
@basic.line(190, 'FOR X=0 TO 39')
@basic.line(200, 'CR=R0+X*DC')
@basic.line(210, 'ZR=0 : ZI=0 : R2=0 : I2=0')
@basic.line(220, 'FOR N=1 TO MI : ZI=(ZR+ZR)*ZI+CI : ZR=R2-I2+CR : R2=ZR*ZR : I2=ZI*ZI : IF R2+I2<=BO THEN NEXT') ; next escapes the loop
@basic.line(230, 'POKE SR+X,PC(N)') ; draw the shade for the iteration count
@basic.line(240, 'NEXT X')
@basic.line(250, 'NEXT Y')
@basic.line(260, 'GET K$ : IF K$="" THEN 260') ; wait for key press
@basic.line(270, 'PRINT CHR$(147); : END')
@basic.end()
