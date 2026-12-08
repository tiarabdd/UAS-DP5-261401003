program soal4;
uses crt;

type
rekap = record
        id, nama : string;
        biayaKonsul, biayaObat, TotBayar : longint;
    end; 

var 
pasien : array[1..30] of rekap;
n, i : integer;

begin
    clrscr;
    i := 1;
    write ('Masukkan Jumlah Pasien: ');
    readln (n);
    writeln;

    writeln ('--REKAPITULASI TAGIHAN SELURUH PASIEN--');
    for i := 1 to n do 
    begin
        write ('Nama Pasien ', i, ': ');
        readln (pasien[i].nama);
        write ('ID Pasien ', i, ': ');
        readln (pasien[i].id);
        write ('Biaya Konsultasi Pasien ', i, ': ');
        readln (pasien[i].biayaKonsul);  
        write ('Biaya Obat Pasien ', i, ': ');
        readln (pasien[i].biayaObat);
        pasien [i].TotBayar := pasien[i].biayaKonsul + pasien[i].biayaObat;
        writeln ('Total Bayar : ', pasien[i].TotBayar);
        writeln;
    end; 
end.