<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Kuis</title>
    <link rel="stylesheet" href="css/style.css">
</head>

<body>
    <div class="container">
        <div id="area_soal"></div>
    </div>

    <script src="js/jquery.min.js"></script>
    <script>
        function muatHalaman(aksi) {
            var formData = new FormData($("#frmSoal")[0]);
            formData.append("aksi", aksi);
            $.ajax({
                url: "ajax_soal.php",
                type: "POST",
                data: formData,
                cache: false,
                contentType: false,
                processData: false,
                success: function (hasil) {
                    if (hasil == "selesai") {
                        window.location.href = "kesimpulan.php";
                    } else {
                        $("#area_soal").html(hasil);
                    }
                }
            });
        }

        $('body').on('click', '#btn_next', function () {
            muatHalaman("next");
        });

        $('body').on('click', '#btn_previous', function () {
            muatHalaman("previous");
        });

        muatHalaman("tampil");
    </script>
</body>

</html>
