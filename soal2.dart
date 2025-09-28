int go(int n) {

 int s = 0;
 int f = 1;

  for (int i = 2; i <= n; i++) {
    if (n % i == 0) {
      if  (i - f > s) {
      s = i - f;
      }
    f = i;
    }
  }
 return s;
}

void main(){
  //soal A
  int n = 30;
  print("A. Kembalian dari pemangilan go(30)");
  print("Hasil go(30) adalah ${go(n)}");

  print("");

  //Soal B
  print("b. Uji beberapa nilai N:");
  for (int n = 2; n <= 5; n++) {
    print("go($n) = ${go(n)} (setengah dari $n = ${n / 2})");
  }
  print("Pernyataan BENAR, karena hasil go(N) selalu >= N/2");
}

//Fungsi go(n):
  //Mencari selisih terbesar antara dua faktor berturut-turut dari n.
  //f menyimpan faktor sebelumnya, s menyimpan selisih terbesar sejauh ini.

//main():
  //Bagian A: Menghitung go(30).
  //Faktor 30 = {1,2,3,5,6,10,15,30}. Selisih terbesar antar faktor = 15.
  //Bagian B: Menguji n=2..5 dan membandingkan go(n) dengan n/2. Lalu disimpulkan benar bahwa go(N) >= N/2.