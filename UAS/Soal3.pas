program soal3;
uses crt;

function TotBiaya (konsul, obat : longint): longint;
begin
    TotBiaya := konsul + obat;
end;

var
k, o : integer;

procedure cetakTagihan;
var
    nama : string;
    total : longint;
    ybpjs : char;
begin
    write ('Nama: ');
    readln (nama);
    write (TotBiaya (k, o));
    write ('isBPJS? ');
    readln (ybpjs);
    
    if ybpjs := 'y' or 'Y' then
        writeln ('Total yang harus dibayarkan adalah Rp 0')
    else 
        writeln ('Total yang harus dibayarkan adalah Rp ', TotBiaya (k, o));
end;

begin
    clrscr;
    write ('Masukkan biaya konsultasi: ');
    readln (k);
    write ('Masukkan biaya obat: ');
    readln (o);
    cetakTagihan;

end.