<?php
session_start();

require_once 'soal.php';
require_once 'jawaban.php';

$objSoal = new Soal();
$objJawaban = new Jawaban();

$halamanTerakhir = $objSoal->getMaxHalaman();

$halaman = 1;
if (isset($_SESSION['halaman'])) {
    $halaman = $_SESSION['halaman'];
}
if (!is_numeric($halaman) || $halaman < 1) {
    $halaman = 1;
}
if ($halaman > $halamanTerakhir) {
    $halaman = $halamanTerakhir;
}

if (!isset($_SESSION['jawaban'])) {
    $_SESSION['jawaban'] = array();
}
if (!isset($_SESSION['benar'])) {
    $_SESSION['benar'] = array();
}

$aksi = "tampil";
if (isset($_POST['aksi'])) {
    $aksi = $_POST['aksi'];
}

if ($aksi == "next" || $aksi == "previous") {
    $daftarSoalSekarang = $objSoal->getSoalByHalaman($halaman);
    foreach ($daftarSoalSekarang as $s) {
        $kunci = "jawaban_" . $s['idsoal'];
        if (isset($_POST[$kunci])) {
            $data = $objJawaban->getJawabanById($_POST[$kunci]);
            if ($data && $data['idsoal'] == $s['idsoal']) {
                $_SESSION['jawaban'][$s['idsoal']] = $data['idjawaban'];
                $_SESSION['benar'][$s['idsoal']] = ($data['benarkah'] == 1);
            }
        }
    }

    if ($aksi == "next") {
        if ($halaman >= $halamanTerakhir) {
            echo "selesai";
            exit();
        }
        $halaman = $halaman + 1;
    } else if ($halaman > 1) {
        $halaman = $halaman - 1;
    }
}
$_SESSION['halaman'] = $halaman;

$daftarSoal = $objSoal->getSoalByHalaman($halaman);

$hasil = "<h2>Halaman " . $halaman . " dari " . $halamanTerakhir . "</h2>";
$hasil .= "<form id='frmSoal'>";
foreach ($daftarSoal as $s) {
    $hasil .= "<div class='soal'>";
    $hasil .= "<h3>Soal " . $s['nomor'] . "</h3>";
    $hasil .= "<p>" . htmlentities($s['pertanyaan']) . "</p>";

    $daftarJawaban = $objJawaban->getJawabanBySoal($s['idsoal']);
    foreach ($daftarJawaban as $j) {
        $checked = "";
        if (isset($_SESSION['jawaban'][$s['idsoal']])) {
            if ($_SESSION['jawaban'][$s['idsoal']] == $j['idjawaban']) {
                $checked = "checked";
            }
        }
        $hasil .= "<label class='opsi'>";
        $hasil .= "<input type='radio' name='jawaban_" . $s['idsoal'] . "' value='" . $j['idjawaban'] . "' " . $checked . "> ";
        $hasil .= htmlentities($j['isi_jawaban']);
        $hasil .= "</label>";
    }
    $hasil .= "</div>";
}

$hasil .= "<div class='navigasi'>";
if ($halaman > 1) {
    $hasil .= "<button type='button' id='btn_previous'>Previous</button>";
}
$hasil .= "<button type='button' id='btn_next' class='kanan'>Next</button>";
$hasil .= "</div>";
$hasil .= "</form>";

echo $hasil;
