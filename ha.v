module ha(a,b,sum,cout);
input a,b;
output sum,cout;
xor a1(sum,a,b);
and a2(cout,a,b);
endmodule
