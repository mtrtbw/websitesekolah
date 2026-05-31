<?php
function limit_words($string, $word_limit)
{
    $words = explode(" ", $string);
    return implode(" ", array_splice($words, 0, $word_limit));
}
?>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SD N 1 Bondolharjo</title>

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@500;700&display=swap" rel="stylesheet">

    <!-- CSS Langsung -->
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f8f9fa;
        }
        .slider_text {
            align-items: flex-start; /* teks naik ke atas */
            justify-content: center;
            min-height: 100vh;
            padding-top: 250px;
        }
        .slider_text h1 {
            font-size: 48px;
            font-weight: 700;
            color: #ffffff;
            text-shadow: 2px 2px 8px rgba(0, 0, 0, 0.6);
            margin-bottom: 10px;
            text-align: center;
        }

        .slider_text h2 {
            font-size: 24px;
            font-weight: 500;
            color: #ffffff;
            text-shadow: 1px 1px 6px rgba(0, 0, 0, 0.4);
            text-align: center;
        }

        .section_title h3 {
            font-size: 32px;
            font-weight: 700;
        }

        .single__news, .single__program {
            margin-bottom: 30px;
            background: #fff;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 0 10px rgba(0,0,0,0.05);
        }

        .single__news .thumb img,
        .single__program .program_thumb img {
            width: 100%;
            height: auto;
            display: block;
        }

        .news_info, .program__content {
            padding: 15px;
        }

        .news_info h4, .program__content h4 {
            margin-top: 0;
            font-size: 20px;
            font-weight: 600;
        }

        .boxed-btn4, .boxed-btn5 {
            display: inline-block;
            background: #007bff;
            color: #fff;
            padding: 10px 20px;
            border-radius: 5px;
            text-decoration: none;
            transition: 0.3s;
        }

        .boxed-btn4:hover, .boxed-btn5:hover {
            background: #0056b3;
        }

        .single_event {
            background: #ffffff;
            padding: 20px;
            border-radius: 10px;
            margin-bottom: 20px;
            box-shadow: 0 0 10px rgba(0,0,0,0.05);
        }

        .single_event .date {
            min-width: 70px;
            background: #007bff;
            color: white;
            font-weight: bold;
            padding: 10px;
            border-radius: 8px;
            margin-right: 20px;
        }

        .single_event .event_info h4 {
            margin: 0 0 5px;
        }

        .badge {
            position: absolute;
            background: #dc3545;
            color: white;
            padding: 5px 10px;
            top: 10px;
            left: 10px;
            border-radius: 5px;
            font-size: 12px;
        }

        .text-center {
            text-align: center;
        }

        .section__padding {
            padding: 60px 0;
        }

        .mb-70 {
            margin-bottom: 70px;
        }

        .mb-45 {
            margin-bottom: 45px;
        }
    </style>
</head>
<body>

<div class="slider_area">
    <div class="slider_active owl-carousel">
        <div class="single_slider d-flex align-items-center slider_bg_1">
            <div class="container">
                <div class="row">
                    <div class="col-xl-12">
                        <div class="slider_text">
                            <h1>SD NEGERI 1 BONDOLHARJO</h1>
                            <h2>Mewujudkan Peserta Didik yang Bertakwa, Berakhlak Mulia, Cerdas, dan Mandiri.</h2>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<div class="recent_news_area section__padding">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-lg-8 col-md-10">
                <div class="section_title text-center mb-70">
                    <h3 class="mb-45">Berita Sekolah</h3>
                </div>
            </div>
        </div>
        <div class="row">
            <?php foreach ($berita->result() as $row): ?>
                <div class="col-md-6">
                    <div class="single__news">
                        <div class="thumb" style="position: relative;">
                            <a href="<?php echo site_url('artikel/' . $row->tulisan_slug); ?>">
                                <img src="<?php echo base_url() . 'assets/images/' . $row->tulisan_gambar; ?>" alt="<?php echo $row->tulisan_judul; ?>">
                            </a>
                            <span class="badge"><?php echo $row->tulisan_kategori_nama; ?></span>
                        </div>
                        <div class="news_info">
                            <a href="<?php echo site_url('artikel/' . $row->tulisan_slug); ?>">
                                <h4><?php echo $row->tulisan_judul; ?></h4>
                            </a>
                            <p><?php echo limit_words($row->tulisan_isi, 10) . '...'; ?></p>
                            <p class="d-flex align-items-center">
                                <span><i class="flaticon-calendar-1"></i> <?php echo $row->tanggal; ?></span>
                                <span><i class="flaticon-comment"></i> 01 comments</span>
                            </p>
                        </div>
                    </div>
                </div>
            <?php endforeach; ?>
        </div>
    </div>
</div>

<div class="popular_program_area section__padding">
    <div class="container">
        <div class="row">
            <div class="col-lg-12">
                <div class="section_title text-center">
                    <h3>Pengumuman Sekolah</h3>
                </div>
            </div>
        </div>

        <div class="tab-content" id="nav-tabContent">
            <div class="tab-pane fade show active" id="nav-home">
                <div class="row">
                    <?php foreach ($pengumuman->result() as $row): ?>
                        <div class="col-lg-4 col-md-6">
                            <div class="single__program">
                                <div class="program_thumb">
                                    <img src="img/program/1.png" alt="">
                                </div>
                                <div class="program__content">
                                    <span><?php echo $row->tanggal; ?></span>
                                    <h4><a href="<?php echo site_url('pengumuman'); ?>"><?php echo $row->pengumuman_judul; ?></a></h4>
                                    <p><?php echo limit_words($row->pengumuman_deskripsi, 10) . '...'; ?></p>
                                    <a href="<?php echo site_url('pengumuman'); ?>" class="boxed-btn5">Selengkapnya</a>
                                </div>
                            </div>
                        </div>
                    <?php endforeach; ?>
                </div>
            </div>
        </div>

        <div class="row">
            <div class="col-lg-12">
                <div class="course_all_btn text-center">
                    <a href="<?php echo site_url('pengumuman'); ?>" class="boxed-btn4">Lihat Semua Pengumuman</a>
                </div>
            </div>
        </div>
    </div>
</div>

<div class="recent_event_area section__padding">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-lg-8 col-md-10">
                <div class="section_title text-center mb-70">
                    <h3 class="mb-45">Agenda Sekolah</h3>
                </div>
            </div>
        </div>
        <div class="row justify-content-center">
            <div class="col-lg-10">
                <?php foreach ($agenda->result() as $row): ?>
                    <div class="single_event d-flex align-items-center">
                        <div class="date text-center">
                            <span><?php echo date("d", strtotime($row->agenda_tanggal)); ?></span>
                            <p><?php echo date("M. y", strtotime($row->agenda_tanggal)); ?></p>
                        </div>
                        <div class="event_info">
                            <a href="<?php echo site_url('agenda'); ?>">
                                <h4><?php echo $row->agenda_nama; ?></h4>
                            </a>
                            <p><?php echo limit_words($row->agenda_deskripsi, 10) . '...'; ?></p>
                        </div>
                    </div>
                <?php endforeach; ?>
            </div>
        </div>
    </div>
</div>

</body>
</html>
