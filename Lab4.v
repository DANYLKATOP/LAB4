module lab4_4517 (
    input wire x1, 
    input wire x2, 
    input wire x3,
    output wire y1, // Вихід для ДДНФ
    output wire y2  // Вихід для ДКНФ
);

// ПРОМІЖНІ СИГНАЛИ ДЛЯ ДДНФ 
wire m1 = ~x3 & ~x2 & ~x1; // 000
wire m2 = ~x3 & x2 & x1;   // 011
wire m3 = x3 & ~x2 & ~x1;  // 100
wire m4 = x3 & ~x2 & x1;   // 101
wire m5 = x3 & x2 & ~x1;   // 110

// Реалізація ДДНФ
assign y1 = m1 | m2 | m3 | m4 | m5;

// ПРОМІЖНІ СИГНАЛИ ДЛЯ ДКНФ 
wire d1 = x3 | x2 | ~x1;   // 001
wire d2 = x3 | ~x2 | x1;   // 010
wire d3 = ~x3 | ~x2 | ~x1; // 111

// Реалізація ДКНФ
assign y2 = d1 & d2 & d3;

endmodule