In this final lab we implemented a synchronous mod upcounter for our stopwatch and a synchronous downcounter
using combinatorial logic for the timer. We used 7 dffs and 6 full adders for the stopwatch which allowed us to store previous value and use a carry in on the lsb to add 1 to it. Then we checked if it was at max 
and reset it if so. The downcounter required 5 dffs that used the previous state to determine the next using combinatorial logic. We check if the timers current state is 0 and if so load in the next state as 0. 
We had 3 multiplexers, one to check en, so if en was 1 we loaded next state if it was 0 or we had all 0s we loaded current, then another mux to check if load was 1 - if so we loaded load_value, if not we loaded the state.
