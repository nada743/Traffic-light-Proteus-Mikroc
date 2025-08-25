#define rw portd.B0
#define yw portd.B1
#define gw portd.B2
#define gs portd.b3
#define ys portd.b4
#define rs portd.b5

int counter = 0;

void automatic() {
     while(porta.b1 == 1){
          for(counter = 15; counter > 0; counter--){
              portb = (counter % 10) + (counter / 10) * 16;
              portc = 255;

              if(counter > 3){
                  rw = 1; gs = 1;
                  yw = 0; gw = 0; ys = 0; rs = 0;
              } else {
                  ys = 1; rw = 1;
                  yw = 0; gw = 0; rs = 0; gs = 0;
              }

              if(porta.b1 == 0){
                  portb = 0;
                  break;
              }
              delay_ms(1000);
          }


          if(porta.b1 == 0) {
              portb = 0;
              return;
          }

          for (counter = 23; counter > 0; counter--){
              if(porta.b1 == 0){
                  portb = 0;
                  break;
              }

              portb = (counter % 10) + (counter / 10) * 16;
              portc = 255;

              if(counter > 3){
                  gw = 1; rs = 1;
                  rw = 0; yw = 0; ys = 0; gs = 0;
              } else {
                  yw = 1; rs = 1;
                  rw = 0; gw = 0; ys = 0; gs = 0;
              }

              if(porta.b1 == 0){
                  portb = 0;
                  break;
              }
              delay_ms(1000);
          }
     }
}

void manual(){
     if(porta.b1 == 0 && porta.b2 == 0){
         if(gw == 1 || yw == 1){
             yw = 1; rs = 1;
             gw = 0; rw = 0; gs = 0; ys = 0;
             delay_ms(3000);
             rw = 1; gs = 1;
             gw = 0; yw = 0; rs = 0; ys = 0;
         }
         else if(gs == 1 || ys == 1){
             ys = 1; rw = 1;
             gw = 0; yw = 0; gs = 0; rs = 0;
             delay_ms(3000);
             rs = 1; gw = 1;
             rw = 0; yw = 0; gs = 0; ys = 0;
         }
     }
}

void main() {
    adcon1 = 7;
    trisa = 0b111111;
    trisb = 0;
    trisc = 0;
    trisd = 0;

    porta = 0b111111;
    portb = 0;
    portc = 0xff;
    portd = 0;

    while(1) {
        if(porta.b1 == 1) {
            automatic();
        } else {
            manual();
        }
        delay_ms(3000);
    }
}