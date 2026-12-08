program soal2;
uses crt;

var 
total, rata2, tinggi: real;
i, n, o : integer;
data : array[1..50] of real;

begin
    clrscr;
    write ('Masukkan jumlah pasien: ');
    readln (n);

    for i := 1 to n do
    begin
        write ('Masukkan suhu tubuh pasien ke-', i, ': ');
        readln (data[i]);
        
        o := 0;
        if data[i] >= 37.5 then
        begin
            o:= o + 1;
        end;
    end;

    
    total := 0;
    for i := 1 to n do 
    begin
        total := total + data[i];
    end;
    
    rata2 := (total/n);

    tinggi := data[1];
    for i := 1 to n do 
    begin
        if (data[i] > tinggi ) then
        begin
            tinggi := data[i];
        end;
    end;

    writeln ('Rata-rata suhu pasien: ', rata2:0:2);
    writeln ('Suhu tertinggi: ', tinggi:0:2);
    writeln ('Jumlah pasien yang demam: ', o);
    
end.