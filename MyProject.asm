
_automatic:

;MyProject.c,10 :: 		void automatic() {
;MyProject.c,11 :: 		while(porta.b1 == 1){
L_automatic0:
	BTFSS      PORTA+0, 1
	GOTO       L_automatic1
;MyProject.c,12 :: 		for(counter = 15; counter > 0; counter--){
	MOVLW      15
	MOVWF      _counter+0
	MOVLW      0
	MOVWF      _counter+1
L_automatic2:
	MOVLW      128
	MOVWF      R0+0
	MOVLW      128
	XORWF      _counter+1, 0
	SUBWF      R0+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L__automatic39
	MOVF       _counter+0, 0
	SUBLW      0
L__automatic39:
	BTFSC      STATUS+0, 0
	GOTO       L_automatic3
;MyProject.c,13 :: 		portb = (counter % 10) + (counter / 10) * 16;
	MOVLW      10
	MOVWF      R4+0
	MOVLW      0
	MOVWF      R4+1
	MOVF       _counter+0, 0
	MOVWF      R0+0
	MOVF       _counter+1, 0
	MOVWF      R0+1
	CALL       _Div_16x16_S+0
	MOVF       R8+0, 0
	MOVWF      R0+0
	MOVF       R8+1, 0
	MOVWF      R0+1
	MOVF       R0+0, 0
	MOVWF      FLOC__automatic+0
	MOVF       R0+1, 0
	MOVWF      FLOC__automatic+1
	MOVLW      10
	MOVWF      R4+0
	MOVLW      0
	MOVWF      R4+1
	MOVF       _counter+0, 0
	MOVWF      R0+0
	MOVF       _counter+1, 0
	MOVWF      R0+1
	CALL       _Div_16x16_S+0
	MOVLW      4
	MOVWF      R3+0
	MOVF       R0+0, 0
	MOVWF      R2+0
	MOVF       R3+0, 0
L__automatic40:
	BTFSC      STATUS+0, 2
	GOTO       L__automatic41
	RLF        R2+0, 1
	BCF        R2+0, 0
	ADDLW      255
	GOTO       L__automatic40
L__automatic41:
	MOVF       R2+0, 0
	ADDWF      FLOC__automatic+0, 0
	MOVWF      PORTB+0
;MyProject.c,14 :: 		portc = 255;
	MOVLW      255
	MOVWF      PORTC+0
;MyProject.c,16 :: 		if(counter > 3){
	MOVLW      128
	MOVWF      R0+0
	MOVLW      128
	XORWF      _counter+1, 0
	SUBWF      R0+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L__automatic42
	MOVF       _counter+0, 0
	SUBLW      3
L__automatic42:
	BTFSC      STATUS+0, 0
	GOTO       L_automatic5
;MyProject.c,17 :: 		rw = 1; gs = 1;
	BSF        PORTD+0, 0
	BSF        PORTD+0, 3
;MyProject.c,18 :: 		yw = 0; gw = 0; ys = 0; rs = 0;
	BCF        PORTD+0, 1
	BCF        PORTD+0, 2
	BCF        PORTD+0, 4
	BCF        PORTD+0, 5
;MyProject.c,19 :: 		} else {
	GOTO       L_automatic6
L_automatic5:
;MyProject.c,20 :: 		ys = 1; rw = 1;
	BSF        PORTD+0, 4
	BSF        PORTD+0, 0
;MyProject.c,21 :: 		yw = 0; gw = 0; rs = 0; gs = 0;
	BCF        PORTD+0, 1
	BCF        PORTD+0, 2
	BCF        PORTD+0, 5
	BCF        PORTD+0, 3
;MyProject.c,22 :: 		}
L_automatic6:
;MyProject.c,24 :: 		if(porta.b1 == 0){
	BTFSC      PORTA+0, 1
	GOTO       L_automatic7
;MyProject.c,25 :: 		portb = 0;
	CLRF       PORTB+0
;MyProject.c,26 :: 		break;
	GOTO       L_automatic3
;MyProject.c,27 :: 		}
L_automatic7:
;MyProject.c,28 :: 		delay_ms(1000);
	MOVLW      11
	MOVWF      R11+0
	MOVLW      38
	MOVWF      R12+0
	MOVLW      93
	MOVWF      R13+0
L_automatic8:
	DECFSZ     R13+0, 1
	GOTO       L_automatic8
	DECFSZ     R12+0, 1
	GOTO       L_automatic8
	DECFSZ     R11+0, 1
	GOTO       L_automatic8
	NOP
	NOP
;MyProject.c,12 :: 		for(counter = 15; counter > 0; counter--){
	MOVLW      1
	SUBWF      _counter+0, 1
	BTFSS      STATUS+0, 0
	DECF       _counter+1, 1
;MyProject.c,29 :: 		}
	GOTO       L_automatic2
L_automatic3:
;MyProject.c,32 :: 		if(porta.b1 == 0) {
	BTFSC      PORTA+0, 1
	GOTO       L_automatic9
;MyProject.c,33 :: 		portb = 0;
	CLRF       PORTB+0
;MyProject.c,34 :: 		return;
	GOTO       L_end_automatic
;MyProject.c,35 :: 		}
L_automatic9:
;MyProject.c,37 :: 		for (counter = 23; counter > 0; counter--){
	MOVLW      23
	MOVWF      _counter+0
	MOVLW      0
	MOVWF      _counter+1
L_automatic10:
	MOVLW      128
	MOVWF      R0+0
	MOVLW      128
	XORWF      _counter+1, 0
	SUBWF      R0+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L__automatic43
	MOVF       _counter+0, 0
	SUBLW      0
L__automatic43:
	BTFSC      STATUS+0, 0
	GOTO       L_automatic11
;MyProject.c,38 :: 		if(porta.b1 == 0){
	BTFSC      PORTA+0, 1
	GOTO       L_automatic13
;MyProject.c,39 :: 		portb = 0;
	CLRF       PORTB+0
;MyProject.c,40 :: 		break;
	GOTO       L_automatic11
;MyProject.c,41 :: 		}
L_automatic13:
;MyProject.c,43 :: 		portb = (counter % 10) + (counter / 10) * 16;
	MOVLW      10
	MOVWF      R4+0
	MOVLW      0
	MOVWF      R4+1
	MOVF       _counter+0, 0
	MOVWF      R0+0
	MOVF       _counter+1, 0
	MOVWF      R0+1
	CALL       _Div_16x16_S+0
	MOVF       R8+0, 0
	MOVWF      R0+0
	MOVF       R8+1, 0
	MOVWF      R0+1
	MOVF       R0+0, 0
	MOVWF      FLOC__automatic+0
	MOVF       R0+1, 0
	MOVWF      FLOC__automatic+1
	MOVLW      10
	MOVWF      R4+0
	MOVLW      0
	MOVWF      R4+1
	MOVF       _counter+0, 0
	MOVWF      R0+0
	MOVF       _counter+1, 0
	MOVWF      R0+1
	CALL       _Div_16x16_S+0
	MOVLW      4
	MOVWF      R3+0
	MOVF       R0+0, 0
	MOVWF      R2+0
	MOVF       R3+0, 0
L__automatic44:
	BTFSC      STATUS+0, 2
	GOTO       L__automatic45
	RLF        R2+0, 1
	BCF        R2+0, 0
	ADDLW      255
	GOTO       L__automatic44
L__automatic45:
	MOVF       R2+0, 0
	ADDWF      FLOC__automatic+0, 0
	MOVWF      PORTB+0
;MyProject.c,44 :: 		portc = 255;
	MOVLW      255
	MOVWF      PORTC+0
;MyProject.c,46 :: 		if(counter > 3){
	MOVLW      128
	MOVWF      R0+0
	MOVLW      128
	XORWF      _counter+1, 0
	SUBWF      R0+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L__automatic46
	MOVF       _counter+0, 0
	SUBLW      3
L__automatic46:
	BTFSC      STATUS+0, 0
	GOTO       L_automatic14
;MyProject.c,47 :: 		gw = 1; rs = 1;
	BSF        PORTD+0, 2
	BSF        PORTD+0, 5
;MyProject.c,48 :: 		rw = 0; yw = 0; ys = 0; gs = 0;
	BCF        PORTD+0, 0
	BCF        PORTD+0, 1
	BCF        PORTD+0, 4
	BCF        PORTD+0, 3
;MyProject.c,49 :: 		} else {
	GOTO       L_automatic15
L_automatic14:
;MyProject.c,50 :: 		yw = 1; rs = 1;
	BSF        PORTD+0, 1
	BSF        PORTD+0, 5
;MyProject.c,51 :: 		rw = 0; gw = 0; ys = 0; gs = 0;
	BCF        PORTD+0, 0
	BCF        PORTD+0, 2
	BCF        PORTD+0, 4
	BCF        PORTD+0, 3
;MyProject.c,52 :: 		}
L_automatic15:
;MyProject.c,54 :: 		if(porta.b1 == 0){
	BTFSC      PORTA+0, 1
	GOTO       L_automatic16
;MyProject.c,55 :: 		portb = 0;
	CLRF       PORTB+0
;MyProject.c,56 :: 		break;
	GOTO       L_automatic11
;MyProject.c,57 :: 		}
L_automatic16:
;MyProject.c,58 :: 		delay_ms(1000);
	MOVLW      11
	MOVWF      R11+0
	MOVLW      38
	MOVWF      R12+0
	MOVLW      93
	MOVWF      R13+0
L_automatic17:
	DECFSZ     R13+0, 1
	GOTO       L_automatic17
	DECFSZ     R12+0, 1
	GOTO       L_automatic17
	DECFSZ     R11+0, 1
	GOTO       L_automatic17
	NOP
	NOP
;MyProject.c,37 :: 		for (counter = 23; counter > 0; counter--){
	MOVLW      1
	SUBWF      _counter+0, 1
	BTFSS      STATUS+0, 0
	DECF       _counter+1, 1
;MyProject.c,59 :: 		}
	GOTO       L_automatic10
L_automatic11:
;MyProject.c,60 :: 		}
	GOTO       L_automatic0
L_automatic1:
;MyProject.c,61 :: 		}
L_end_automatic:
	RETURN
; end of _automatic

_manual:

;MyProject.c,63 :: 		void manual(){
;MyProject.c,64 :: 		if(porta.b1 == 0 && porta.b2 == 0){
	BTFSC      PORTA+0, 1
	GOTO       L_manual20
	BTFSC      PORTA+0, 2
	GOTO       L_manual20
L__manual37:
;MyProject.c,65 :: 		if(gw == 1 || yw == 1){
	BTFSC      PORTD+0, 2
	GOTO       L__manual36
	BTFSC      PORTD+0, 1
	GOTO       L__manual36
	GOTO       L_manual23
L__manual36:
;MyProject.c,66 :: 		yw = 1; rs = 1;
	BSF        PORTD+0, 1
	BSF        PORTD+0, 5
;MyProject.c,67 :: 		gw = 0; rw = 0; gs = 0; ys = 0;
	BCF        PORTD+0, 2
	BCF        PORTD+0, 0
	BCF        PORTD+0, 3
	BCF        PORTD+0, 4
;MyProject.c,68 :: 		delay_ms(3000);
	MOVLW      31
	MOVWF      R11+0
	MOVLW      113
	MOVWF      R12+0
	MOVLW      30
	MOVWF      R13+0
L_manual24:
	DECFSZ     R13+0, 1
	GOTO       L_manual24
	DECFSZ     R12+0, 1
	GOTO       L_manual24
	DECFSZ     R11+0, 1
	GOTO       L_manual24
	NOP
;MyProject.c,69 :: 		rw = 1; gs = 1;
	BSF        PORTD+0, 0
	BSF        PORTD+0, 3
;MyProject.c,70 :: 		gw = 0; yw = 0; rs = 0; ys = 0;
	BCF        PORTD+0, 2
	BCF        PORTD+0, 1
	BCF        PORTD+0, 5
	BCF        PORTD+0, 4
;MyProject.c,71 :: 		}
	GOTO       L_manual25
L_manual23:
;MyProject.c,72 :: 		else if(gs == 1 || ys == 1){
	BTFSC      PORTD+0, 3
	GOTO       L__manual35
	BTFSC      PORTD+0, 4
	GOTO       L__manual35
	GOTO       L_manual28
L__manual35:
;MyProject.c,73 :: 		ys = 1; rw = 1;
	BSF        PORTD+0, 4
	BSF        PORTD+0, 0
;MyProject.c,74 :: 		gw = 0; yw = 0; gs = 0; rs = 0;
	BCF        PORTD+0, 2
	BCF        PORTD+0, 1
	BCF        PORTD+0, 3
	BCF        PORTD+0, 5
;MyProject.c,75 :: 		delay_ms(3000);
	MOVLW      31
	MOVWF      R11+0
	MOVLW      113
	MOVWF      R12+0
	MOVLW      30
	MOVWF      R13+0
L_manual29:
	DECFSZ     R13+0, 1
	GOTO       L_manual29
	DECFSZ     R12+0, 1
	GOTO       L_manual29
	DECFSZ     R11+0, 1
	GOTO       L_manual29
	NOP
;MyProject.c,76 :: 		rs = 1; gw = 1;
	BSF        PORTD+0, 5
	BSF        PORTD+0, 2
;MyProject.c,77 :: 		rw = 0; yw = 0; gs = 0; ys = 0;
	BCF        PORTD+0, 0
	BCF        PORTD+0, 1
	BCF        PORTD+0, 3
	BCF        PORTD+0, 4
;MyProject.c,78 :: 		}
L_manual28:
L_manual25:
;MyProject.c,79 :: 		}
L_manual20:
;MyProject.c,80 :: 		}
L_end_manual:
	RETURN
; end of _manual

_main:

;MyProject.c,82 :: 		void main() {
;MyProject.c,83 :: 		adcon1 = 7;
	MOVLW      7
	MOVWF      ADCON1+0
;MyProject.c,84 :: 		trisa = 0b111111;
	MOVLW      63
	MOVWF      TRISA+0
;MyProject.c,85 :: 		trisb = 0;
	CLRF       TRISB+0
;MyProject.c,86 :: 		trisc = 0;
	CLRF       TRISC+0
;MyProject.c,87 :: 		trisd = 0;
	CLRF       TRISD+0
;MyProject.c,89 :: 		porta = 0b111111;
	MOVLW      63
	MOVWF      PORTA+0
;MyProject.c,90 :: 		portb = 0;
	CLRF       PORTB+0
;MyProject.c,91 :: 		portc = 0xff;
	MOVLW      255
	MOVWF      PORTC+0
;MyProject.c,92 :: 		portd = 0;
	CLRF       PORTD+0
;MyProject.c,94 :: 		while(1) {
L_main30:
;MyProject.c,95 :: 		if(porta.b1 == 1) {
	BTFSS      PORTA+0, 1
	GOTO       L_main32
;MyProject.c,96 :: 		automatic();
	CALL       _automatic+0
;MyProject.c,97 :: 		} else {
	GOTO       L_main33
L_main32:
;MyProject.c,98 :: 		manual();
	CALL       _manual+0
;MyProject.c,99 :: 		}
L_main33:
;MyProject.c,100 :: 		delay_ms(3000); //  ﬁ·Ì· «” Â·«ﬂ «·„⁄«·Ã
	MOVLW      31
	MOVWF      R11+0
	MOVLW      113
	MOVWF      R12+0
	MOVLW      30
	MOVWF      R13+0
L_main34:
	DECFSZ     R13+0, 1
	GOTO       L_main34
	DECFSZ     R12+0, 1
	GOTO       L_main34
	DECFSZ     R11+0, 1
	GOTO       L_main34
	NOP
;MyProject.c,101 :: 		}
	GOTO       L_main30
;MyProject.c,102 :: 		}
L_end_main:
	GOTO       $+0
; end of _main
