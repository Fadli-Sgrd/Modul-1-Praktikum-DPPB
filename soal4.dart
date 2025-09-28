import 'dart:io';
import 'dart:math';

const int MOD = 1000000007;

void main() {
  // Membaca input dari stdin
  List<String> input = stdin.readLineSync()!.trim().split(' ');
  int B = int.parse(input[0]);
  String Y = input[1];

  print(hitungKemungkinan(B, Y));
}

int hitungKemungkinan(int B, String Y) {
  if (Y == "0") return 1; // hanya X=0 yang valid

  int n = Y.length;
  int maxLen = (B - 1).toString().length;
  List<int> dp = List.filled(n + 1, 0);
  dp[0] = 1;

  for (int i = 0; i < n; i++) {
    if (dp[i] == 0) continue;
    int limit = min(i + maxLen, n);
    for (int j = i + 1; j <= limit; j++) {
      String s = Y.substring(i, j);

      // larangan leading zero
      if (s.length > 1 && s[0] == '0') break;

      // tidak boleh "0" di depan kalau belum habis
      if (i == 0 && s == "0" && j < n) continue;

      int v = int.parse(s);
      if (v < B) {
        dp[j] = (dp[j] + dp[i]) % MOD;
      }
      if (v >= B) break; // lebih panjang pasti makin besar
    }
  }

  return dp[n];
}

//Soal ini adalah studi kasus kalkulator basis.
//Input:
//B = basis
//Y = string hasil tampilan kalkulator
//Fungsi hitungKemungkinan(B,Y):
//Menggunakan Dynamic Programming (dp) untuk menghitung berapa banyak cara memecah string Y menjadi digit-digit basis-B yang valid.

//Aturan:
  //Tidak boleh ada leading zero kecuali angka 0 itu sendiri.
  //Nilai digit harus < B.
  //Hasil akhir dikembalikan mod 1,000,000,007.

//Contoh:
//Input: 16 114240 → Output: 3
//(Ada 3 bilangan berbeda yang jika dikonversi ke basis 16, tampak sebagai “114240”).