program soal5;
uses crt;

var 
pilihan : integer;
bb, tb, suhu : real;
bmi, butuh: real;

procedure menu;
begin
    writeln ('--MENU--');
    writeln ('1. BMI');
    writeln ('2. Kategori suhu tubuh');
    writeln ('3. Kebutuhan air minum harian');
    writeln ('4. Keluar');
end;

begin
    clrscr;

    repeat
        writeln;
        menu;
        write ('Pilih menu: ');
        readln (pilihan);

        case pilihan of
            1: begin
                writeln ('BMI');
                write ('berat badan: ');
                readln (bb);
                write ('tinggi badan (M): ');
                readln (tb);
                bmi := bb / (tb*tb);
                writeln ('BMI Anda : ', bmi:0:2);
            end;

            2: begin
                writeln ('Kategori suhu tubuh');
                write ('Masukkan suhu tubuh: ');
                readln (suhu);

                if suhu >= 37.5 then
                    writeln ('DEMAM!!')
                else
                    writeln ('Normal');
            end;

            3: begin 
                writeln ('Kebutuhan air minum harian');
                write ('berat badan: ');
                readln (bb);
                butuh := bb * 30;
                writeln ('Kebutuhan air minum harian Anda adalah ', butuh:0:2, 'ml');
            end;

            else
            writeln ('Menu tidak ada');
        end;

    until pilihan = 4;
    writeln ('Terima kasih');
end.