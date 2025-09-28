

int panas(int x) {
  if (x == 0) return 0;
  return (x % 10) + panas(x ~/ 10);
}

int dingin(int x, int y) {
  int air = 0;
  while (panas(air) != x) {
    air += y;
  }
  return air;
}

void main() {
  print("Hasil dingin(10,7): ${dingin(10,7)}");
  print("Hasil dingin(2,35): ${dingin(2,35)}");
}

//Fungsi panas(x) → menghitung jumlah digit dari x.
  //Contoh: panas(123) = 1+2+3 = 6.
//Fungsi dingin(x,y):
  //Mulai dari air=0, tambahkan y terus menerus sampai jumlah digit (panas(air)) = x.
  //Mengembalikan nilai air pertama yang memenuhi syarat.
//Di main():
  //dingin(10,7) → hasilnya 28 (karena digit sum 2+8=10).
  //dingin(2,35) → hasilnya 10010 (digit sum = 1+0+0+1+0 = 2).