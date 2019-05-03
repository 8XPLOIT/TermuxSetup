# info
Kamus Instalasi UNIX

INSTALASI :
1. pkg update
2. pkg upgrade
3. pkg install git
4. pkg install python
5. pkg install python2
6. pkg install clang
7. pkg install bash
8. pkg install php
9. pkg install wget
10. pkg install tsu
11. pkg install mc
12. pkg install nano
13. pkg install aria2 (aria2c -i links.txt --file-allocation=none -c --auto-file-renaming=false)
14. pkg install unzip
15. pkg install unrar (unrar x filemu.rar)
16. pkg install tree
17. pkg install python pip install neovim pkg install neovim (nvim filemu.html)
18. 





TIPS TERMUX :
1. Akses sdcard : 
     cd /sdcard
     Jika eror : 
     termux-setup-storage

2. Izin akses program : 
     chmod +x <target>

3. - Perintah -y berguna untuk langsung menginstall package yang di download tanpa harus konfirmasi yes/no
- ruby, nano, cowsay, dll itu nama aplikasi nya
- Perintah && itu buat gabungin perintah lainnya
- Dan selebihnya itu adalah perintah/commands termux nya
     
4. cara Backup dan Restore Teermux :
   http://tutorial-termux.blogspot.com/2018/05/cara-backup-dan-restore-termux.html
     







TOOLS :

1. 8DDOS : git clone https://github.com/8XPLOIT/8ddos.git
- gcc 8ddos.c -o 8ddos
- ./8ddos www.victims.com 80

2. REDHAWK : git clone https://github.com/Tuhinshubhra/RED_HAWK
- php rhawk.php

3. Lazymux : git clone https://github.com/Gameye98/Lazymux
- python2 lazymux.py

4. Hacktronian : git clone https://github.com/thehackingsage/hacktronian.git
- python2 hacktronian.py

5. FSociety : wget https://raw.githubusercontent.com/Manisso/fsociety/master/fsociety.py OR 
git clone https://github.com/Manisso/fsociety
- python2 fsociety.py

6. Prank : git clone https://github.com/siputra12/prank
- php wa.php

7. Instabot : git clone https://github.com/instagrambot/instabot
tutor: https://www.fhxploit.com/2019/03/bot-auto-follower-termux.html

8. BAJINGANv6 : 
$apt install update
$apt install upgrade
$pip2 install termcolor
$pip2 install lolcat
$apt install toilet
$apt install git
$git clone https://github.com/DarknessCyberTeam/BAJINGANv6
$cd BAJINGANv6
$sh BAJINGAN.sh
Username: BAJINGAN
Password: Gans

9. Weeman : git clone https://github.com/evait-security/weeman.git
- python2 weeman.py
set url http://m.facebook.com
set url_action http://m.facebook.com
run

10. Blazy : apt install git python2 python2-dev clang libxml2
 git clone https://github.com/UltimateHackers/Blazy.git
pip2 install -r requirements.txt
python2 blazy.py
masukan url login admin
contoh example.com/login.php


11. LiteSPAM : git clone https://github.com/4L13199/LITESPAM
- ./LITESPAM.sh

12. Mr.CAKIL : $ git clone https://github.com/Mrcakil/mrcakil
$ cd mrcakil
$ chmod +x tools
$ ./tools

13. ToolX : $ git clone https://github.com/Rajkumrdusad/Tool-X
$ cd Tool-X
$ chmod +x install.aex
$ sh install.aex

14. MetaSploit : $ pkg install unstable-repo 
$ pkg install metasploit

15. FBReport : 
]> apt update && upgrade
]> apt install python2
]> apt install figlet
]> apt install git
]> git clone https://github.com/IlayTamvan/Report
]> unzip Report.zip
]> python2 Report.py
Then enter the target id (Lalu Masukkan id target)

16. GPS Tracking : git clone https://github.com/8XPLOIT/8gps


17. GITtool : gitclone https://github.com/Ha3MrX/GitTool
cd GitTool
chmod +x gittool.sh
./gittool.sh


18. Dorksploit : git clone https://github.com/cipherhexx/dorksploit
cd dorksploit
chmod +x dorksploit
./dorksploit

19. TU4NBADUT : 

$ apt update && apt upgrade -y
$ apt install git
$ apt install php
$ apt install curl
$ apt install ruby
$ apt install figlet
$ apt install python2
$ gem install lolcat
$ git clone https://github.com/TUANB4DUT/TOOLSINSTALLERv3
$ cd TOOLSINSTALLERv3
$ chmod +x TUANB4DUT.sh
$ sh TUANB4DUT.sh








PERINTAH DASAR TERMUX :

Adapun perintah dasar untuk bisa memakai termux adalah sbb:

1. su = super user ; mengaktifkan mode super user (root). Biasanya ditandai dengan simbol
$
untuk user biasa, dan
#
untuk superuser


2. cd = Change Directory ; Membuka direktory (folder)
cd /system

3. ls = List ; Menampilkan isi direktory (folder) tertentu, misalnya
. ls /sys

4. cat = menampilkan file
cat /proc/cpuinfo

5. pm = mengecek hak akses/permission suatu file

6. pm install = perintah untuk memasang, misalnya
pm install etcsession*apk

7. cp = Copy ;copy file
busybox cp /sys/A /system/

8. mv = move ; Memindahkan file
busybox mv /sys/B /system/

9. rm = Remove ; menghapus file
busybox rm /sys/C /system/

10. tar = membuat file yang terkompres seperti winzip, 7zip, winrar dan lainnya.
tar /?

11. df = Disk Free ; Menampilkan ruang kosong pada disk anda

12. top = Menampilkan semua proses yang berjalan.

13. uptime = Menampilkan jumlah rentang .

14. exit = Perintah untuk keluar. Jika berada pada mode superuser (root) maka perintah ini akan mengubah anda menjadi user biasa. Jika dalam mode user biasa, maka perintah ini akan menutup aplikasi.

15. ketik "mv (nama folder/file) /$HOME" untuk memindahkan target/paket.

16. Instal Requirement : 
pip2 install -r requirements.txt

Plus : Untuk menguasai termux hanya dalam waktu 5 menit. Kamu harus pelajari dulu perintah dasar termux yang sering digunakan. Dihalaman termux sendiri tidak menyediakan daftar ini. Berikut command termux yang harus kamu tau. 

apt install
Adalah perintah termux untuk instal atau memasang paket perangkat lunak.

Contoh :
apt install python
apt list
Adalah perintah termux untuk melihat daftar Script yang telah terinstal.

apt update
Adalah perintah termux untuk memperbaharui paket atau Script yang sudah dipasang.

apt upgrade
Adalah perintah termux meningkatkan versi paket yang ada ke versi yang terbaru.

cd
Adalah perintah termux untuk mengakses penyimpanan.(membuka folder) Biasa kalo udah cd pasti terus ls (biar filenya kelihatan)
Contoh :
cd /sdcard

chmod
Adalah perintah termux untuk merubah izin akses file atau direktori. Misal ada file ga bisa di masuki (CD) . Kamu ketikan perintah ini aja.
Contoh :
chmod 777 python.py

clear
Adalah perintah termux untuk membersihkan layar pada terminal

cp -f
Adalah perintah untuk menyalin file.
Contoh :
cp -f namafile.php namafolder (ke folder mana akan dipastekan)

cp -rf
Adalah perintah untuk menyalin folder.
Contoh:
cp -rf folder1 folder2 (kefolder mana akan dipastekan)

exit
Tentu saja buat keluar dari aplikasi termux. Namanya juga exit

ls (L S ya buka i s )
Adalah perintah untuk menampilkan isi apa aja yang ada di Script atau file.
Contoh :
Misal kamu pas buka Script ngrox. Untuk mengetahui apa aja yang ada di Script itu kamu tinggal ketik ls

mkdir
Adalah perintah untuk membuat folder baru.
Contoh :
mkdir newfolder

mv
Adalah perintah untuk memindahkan file / folder. Sama ganti nama file / folder
Contoh : 
mv namafile.php namafolder (buat mindah)
mv filelama.php filebaru.php (buat ganti nama)

rm -f
Adalah perintah untuk menghapus file.
Contoh : 
rm -f namafile.php

rm -rf
Adalah perintah untuk mengahapus folder
Contoh :
rm -rf namafolder

HAPUS PAKET : 
$pkg install mc
$mc
Nah tinggal pilih deh file yang mau kalian hapus caranya
Pencet file yang ingin kalian hapus lalu pilih delete dan file nya ke hapus

Oke diinget ya semua perintah dasar termux nya.








WELCOME SCREEN:

$apt update && apt upgrade

$pkg install ruby cowsay toilet figlet

$pkg install neofetch

$pkg install nano

$gem install lolcat

$cd ../usr/etc

$nano bash.bashrc

VIEW ALL COWSAY : 
for x in $(cowsay -l  |grep -v 'Cow files'); do cowsay -f $x $x; done

MASUKKAN : 

Model1 :
clear
cowsay -f eyes "Welcome, Superuser!" | lolcat
figlet -f standard "8XPLOIT" | lolcat
neofetch
date | lolcat
echo
PS1='\033[1;91mroot@8xploit: \033[1;92m'

Model2 :
clear
cowsay -f stegosaurus "Welcome back, Superuser!" | lolcat
echo
figlet -f standard "x. 8 X P L O I T .x" | lolcat
echo
neofetch | lolcat
date | lolcat
echo
echo
PS1='%# '







TERMUX THEME :

sh -c "$(curl -fsSL https://github.com/Cabbagec/termux-ohmyzsh/raw/master/install.sh)"

Untuk mengganti warna background secara manual

ketikan command berikut

~/.termux/colors.sh 

Untuk mengganti fonts secara manual
ketikan command berikut ini

~/.termux/fonts.sh 

Untuk mengganti tema oh-my-zsh

nano ~/.zshrc 

Lalu cari tulisan ZSH_THEME="agnoster"

Kalian juga bisa menambahkan toilet, figlet, lolcat, cowsay, atau screenfetch jika ingin, Namun agar terinput otomatis saat membuka termux jangan lupa menulis baris perintahnya









8     X     P     L     O     I     T
