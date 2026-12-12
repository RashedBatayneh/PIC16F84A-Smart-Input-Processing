   LIST    P=16F84A
 #include <P16F84A.INC>
 __CONFIG _CP_OFF & _WDT_OFF & _PWRTE_ON & _XT_OSC
counter equ 0x0C
counter2 equ 0x0D ; check if you need it 
result equ 0x0E
temp equ 0x0F
count1 equ 0x10
count2 equ 0x11
count3 equ 0x12
 
 
	org 0
	clrf counter
	clrf count1
    clrf count2
	clrf count3
	bsf STATUS,5 ; select bank 1
	movlw B'00011111' 
	movwf TRISA 
	movlw B'00000000'
	movwf TRISB 
	bcf STATUS,5
	clrf PORTB 
	bcf STATUS , 0
enter	btfss PORTA,4
	goto enter
	movf PORTA , 0
	andlw B'00001111' ; w = w & 00001111  =  4-bit input
	
sum	
	movwf temp ; temp = W 
	addwf temp , 0 ; W = W+W = 2*input
	movwf temp 
	incf temp , 0 ; W = 2*input + 1
	movwf result ; result = 2*input+1
	movwf PORTB ; the result gonna be displayed on portb
	incf counter , 1 ; counter1++
wait_release 
	btfsc PORTA , 4 
	goto wait_release
	
	movf counter , W 
	xorlw D'10' 
	btfss STATUS , Z
	goto enter
	
	
	movlw B'11011011'
	movwf PORTB 
	bcf INTCON , GIE
	call delay
	bsf INTCON , GIE
	clrf PORTB 
	clrf counter
wait_release2 
	btfsc PORTA , 4 
	goto wait_release2
	goto enter

delay	
	movlw D'55'
	movwf count1
	
loop1	movlw D'51'
	movwf count2
	
loop2	movlw D'150'
	movwf count3
	
loop3   nop 
	decfsz count3 , 1 
	goto loop3 ;4n-1 = 599
	
	decfsz count2 , 1 
	goto loop2 
	
	decfsz count1 , 1
	goto loop1
	
	return 
	end
	
	
