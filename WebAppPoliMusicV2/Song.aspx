<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Song.aspx.cs" Inherits="WebAppPoliMusicV2.Song" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>PoliMusic - Canciones</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #0a0e27 0%, #16213e 50%, #0f3460 100%);
            color: #e0e0e0;
            min-height: 100vh;
            overflow-x: hidden;
        }

        /* HEADER */
        header {
            background: linear-gradient(to right, rgba(10, 14, 39, 0.95), rgba(15, 52, 96, 0.95));
            padding: 20px 40px;
            border-bottom: 2px solid #00d9ff;
            box-shadow: 0 4px 15px rgba(0, 217, 255, 0.2);
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 20px;
            position: sticky;
            top: 0;
            z-index: 100;
        }

        .logo {
            font-size: 24px;
            font-weight: bold;
            background: linear-gradient(135deg, #00d9ff, #ff006e);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            letter-spacing: 2px;
        }

        .header-center {
            flex: 1;
            text-align: center;
        }

        .welcome-message {
            color: #00d9ff;
            font-size: 16px;
            font-weight: 500;
        }

        .header-right {
            display: flex;
            gap: 15px;
            align-items: center;
        }

        .btn-logout {
            padding: 10px 20px;
            background: linear-gradient(135deg, #ff006e, #ff4365);
            color: white;
            border: none;
            border-radius: 25px;
            cursor: pointer;
            font-weight: 600;
            font-size: 14px;
            transition: all 0.3s ease;
            box-shadow: 0 0 15px rgba(255, 0, 110, 0.3);
            text-decoration: none;
            display: inline-block;
        }

        .btn-logout:hover {
            transform: translateY(-2px);
            box-shadow: 0 0 25px rgba(255, 0, 110, 0.5);
        }

        /* CONTENEDOR PRINCIPAL */
        .container {
            max-width: 1400px;
            margin: 40px auto;
            padding: 0 20px;
            padding-bottom: 350px;
        }

        .section-title {
            font-size: 32px;
            font-weight: bold;
            margin-bottom: 30px;
            color: #00d9ff;
            letter-spacing: 1px;
        }

        /* TABLA DE CANCIONES */
        .songs-table-wrapper {
            background: rgba(15, 52, 96, 0.4);
            border-radius: 15px;
            border: 1px solid rgba(0, 217, 255, 0.2);
            overflow: hidden;
            box-shadow: 0 8px 32px rgba(0, 217, 255, 0.1);
        }

        .songs-table {
            width: 100%;
            border-collapse: collapse;
            font-size: 14px;
        }

        .songs-table thead {
            background: linear-gradient(to right, rgba(0, 217, 255, 0.2), rgba(255, 0, 110, 0.1));
            border-bottom: 2px solid #00d9ff;
        }

        .songs-table th {
            padding: 16px;
            text-align: left;
            font-weight: 600;
            color: #00d9ff;
            text-transform: uppercase;
            letter-spacing: 1px;
            font-size: 12px;
        }

        .songs-table tbody tr {
            border-bottom: 1px solid rgba(0, 217, 255, 0.1);
            transition: all 0.3s ease;
            cursor: pointer;
        }

        .songs-table tbody tr:nth-child(even) {
            background: rgba(0, 217, 255, 0.05);
        }

        .songs-table tbody tr:hover {
            background: rgba(0, 217, 255, 0.15);
            box-shadow: inset 0 0 20px rgba(0, 217, 255, 0.1);
        }

        .songs-table tbody tr.active {
            background: linear-gradient(to right, rgba(0, 217, 255, 0.3), rgba(255, 0, 110, 0.2));
            border-left: 4px solid #00d9ff;
            box-shadow: inset 0 0 20px rgba(0, 217, 255, 0.2);
        }

        .songs-table td {
            padding: 14px 16px;
            vertical-align: middle;
        }

        .song-number {
            font-weight: bold;
            color: #00d9ff;
            width: 40px;
        }

        .song-name {
            font-weight: 600;
            color: #ffffff;
        }

        .song-artists, .song-albums, .song-plays {
            color: #b0b0b0;
            font-size: 13px;
        }

        /* BOTONES DE ACCIÓN */
        .btn-play, .btn-edit, .btn-delete {
            padding: 8px 14px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-weight: 600;
            font-size: 12px;
            transition: all 0.3s ease;
            margin-right: 8px;
        }

        .btn-play {
            background: linear-gradient(135deg, #00d9ff, #00b8d4);
            color: #000;
            box-shadow: 0 0 15px rgba(0, 217, 255, 0.3);
        }

        .btn-play:hover {
            transform: scale(1.05);
            box-shadow: 0 0 25px rgba(0, 217, 255, 0.5);
        }

        .btn-edit {
            background: linear-gradient(135deg, #ffd60a, #ffb700);
            color: #000;
            box-shadow: 0 0 15px rgba(255, 214, 10, 0.3);
        }

        .btn-edit:hover {
            transform: scale(1.05);
            box-shadow: 0 0 25px rgba(255, 214, 10, 0.5);
        }

        .btn-delete {
            background: linear-gradient(135deg, #ff006e, #ff4365);
            color: white;
            box-shadow: 0 0 15px rgba(255, 0, 110, 0.3);
        }

        .btn-delete:hover {
            transform: scale(1.05);
            box-shadow: 0 0 25px rgba(255, 0, 110, 0.5);
        }

        /* REPRODUCTOR FIJO */
        .player-container {
            position: fixed;
            bottom: 0;
            left: 0;
            right: 0;
            height: 320px;
            background: linear-gradient(to top, rgba(10, 14, 39, 0.98), rgba(15, 52, 96, 0.95));
            border-top: 2px solid #00d9ff;
            box-shadow: 0 -4px 30px rgba(0, 217, 255, 0.2);
            padding: 30px;
            display: flex;
            flex-direction: column;
            justify-content: flex-end;
            z-index: 200;
        }

        .player-content {
            max-width: 1400px;
            margin: 0 auto;
            width: 100%;
        }

        .player-info {
            margin-bottom: 20px;
            text-align: center;
        }

        .player-song-name {
            font-size: 20px;
            font-weight: bold;
            color: #00d9ff;
            margin-bottom: 5px;
        }

        .player-artist {
            font-size: 14px;
            color: #b0b0b0;
        }

        .player-audio {
            width: 100%;
            margin-bottom: 20px;
            height: 8px;
            background: rgba(0, 217, 255, 0.1);
            border-radius: 10px;
            outline: none;
            -webkit-appearance: none;
            appearance: none;
        }

        .player-audio::-webkit-slider-thumb {
            -webkit-appearance: none;
            appearance: none;
            width: 16px;
            height: 16px;
            background: linear-gradient(135deg, #00d9ff, #ff006e);
            cursor: pointer;
            border-radius: 50%;
            box-shadow: 0 0 15px rgba(0, 217, 255, 0.5);
        }

        .player-audio::-moz-range-thumb {
            width: 16px;
            height: 16px;
            background: linear-gradient(135deg, #00d9ff, #ff006e);
            cursor: pointer;
            border-radius: 50%;
            border: none;
            box-shadow: 0 0 15px rgba(0, 217, 255, 0.5);
        }

        .player-controls {
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 20px;
        }

        .btn-player {
            width: 50px;
            height: 50px;
            border: 2px solid #00d9ff;
            background: rgba(0, 217, 255, 0.1);
            color: #00d9ff;
            border-radius: 50%;
            cursor: pointer;
            font-size: 18px;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: all 0.3s ease;
            font-weight: bold;
        }

        .btn-player:hover {
            background: rgba(0, 217, 255, 0.3);
            box-shadow: 0 0 20px rgba(0, 217, 255, 0.4);
            transform: scale(1.1);
        }

        .btn-player.play {
            width: 60px;
            height: 60px;
            background: linear-gradient(135deg, #00d9ff, #ff006e);
            border-color: transparent;
            color: #000;
            font-size: 24px;
        }

        .btn-player.play:hover {
            box-shadow: 0 0 30px rgba(0, 217, 255, 0.6);
            transform: scale(1.15);
        }

        .player-time {
            color: #b0b0b0;
            font-size: 12px;
            min-width: 80px;
            text-align: center;
        }

        /* RESPONSIVE */
        @media (max-width: 768px) {
            header {
                flex-direction: column;
                padding: 15px;
            }

            .container {
                margin: 20px auto;
                padding-bottom: 400px;
            }

            .section-title {
                font-size: 24px;
            }

            .songs-table {
                font-size: 12px;
            }

            .songs-table th, .songs-table td {
                padding: 10px 8px;
            }

            .btn-play, .btn-edit, .btn-delete {
                padding: 6px 10px;
                font-size: 10px;
                margin-right: 4px;
            }

            .player-container {
                height: 280px;
                padding: 20px;
            }

            .player-song-name {
                font-size: 16px;
            }

            .btn-player {
                width: 40px;
                height: 40px;
                font-size: 16px;
            }

            .btn-player.play {
                width: 50px;
                height: 50px;
                font-size: 20px;
            }
        }

        /* MENSAJE VACÍO */
        .empty-state {
            text-align: center;
            padding: 60px 20px;
            color: #b0b0b0;
        }

        .empty-state-icon {
            font-size: 48px;
            margin-bottom: 20px;
        }

        .empty-state-text {
            font-size: 18px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <!-- HEADER -->
        <header>
            <div class="logo">&#9835; PoliMusic</div>
            <div class="header-center">
                <div class="welcome-message">Bienvenido, <span id="username"><%= GetUsername() %></span></div>
            </div>
            <div class="header-right">
                <a class="btn-logout" href="Logout.aspx" onclick="return confirm('¿Deseas cerrar sesión?');">&times; Cerrar sesión</a>
            </div>
        </header>

        <!-- CONTENEDOR PRINCIPAL -->
        <div class="container">
            <div class="section-title">&#9834; Song List</div>

            <div class="songs-table-wrapper">
                <% if (HasSongs()) { %>
                <table class="songs-table" id="songsTable">
                    <thead>
                        <tr>
                            <th style="width: 50px;">#</th>
                            <th style="width: 30%;">Canción</th>
                            <th style="width: 25%;">Artista(s)</th>
                            <th style="width: 20%;">Álbum(es)</th>
                            <th style="width: 10%;">Reproducciones</th>
                            <th style="width: 15%;">Acciones</th>
                        </tr>
                    </thead>
                    <tbody id="songsTableBody">
                        <%= RenderSongRows() %>
                    </tbody>
                </table>
                <% } else { %>
                <div class="empty-state">
                    <div class="empty-state-icon">&#127925;</div>
                    <div class="empty-state-text">No hay canciones disponibles</div>
                </div>
                <% } %>
            </div>
        </div>

        <!-- REPRODUCTOR FIJO -->
        <div class="player-container">
            <div class="player-content">
                <div class="player-info">
                    <div class="player-song-name" id="playerSongName">Selecciona una canción</div>
                    <div class="player-artist" id="playerArtist">PoliMusic</div>
                </div>

                <audio id="audioPlayer"></audio>
                <input type="range" id="playerProgress" class="player-audio" value="0" min="0" max="100" />

                <div class="player-controls">
                    <button type="button" class="btn-player" onclick="playerPrevious()">&#9198;</button>
                    <button type="button" class="btn-player play" onclick="playerPlayPause()" id="playPauseBtn">&#9654;</button>
                    <button type="button" class="btn-player" onclick="playerNext()">&#9197;</button>
                    <div class="player-time">
                        <span id="currentTime">0:00</span> / <span id="duration">0:00</span>
                    </div>
                </div>
            </div>
        </div>
    </form>

    <script type="text/javascript">
        // VARIABLES GLOBALES
        var currentSongIndex = -1;
        var isPlaying = false;
        var songRows = [];

        // INICIALIZACIÓN
        window.onload = function () {
            var tbody = document.getElementById('songsTableBody');
            if (tbody) {
                var trs = tbody.getElementsByTagName('tr');
                for (var i = 0; i < trs.length; i++) {
                    var tr = trs[i];
                    var path = tr.getAttribute('data-path');
                    if (path) {
                        songRows.push({
                            index: i,
                            id: tr.getAttribute('data-id'),
                            path: path,
                            name: tr.getAttribute('data-name') || '',
                            artist: tr.getAttribute('data-artist') || 'Desconocido'
                        });
                    }
                }
            }
            configurarEventosAudio();
        };

        function seleccionarCancion(index) {
            var tbody = document.getElementById('songsTableBody');
            if (!tbody) return;
            var trs = tbody.getElementsByTagName('tr');
            for (var i = 0; i < trs.length; i++) {
                trs[i].className = trs[i].className.replace(/\bactive\b/, '').replace(/^\s+|\s+$/g, '');
            }

            if (trs[index]) {
                trs[index].className = (trs[index].className + ' active').replace(/^\s+/, '');
            }

            currentSongIndex = index;
            actualizarInfoPlayer();
        }

        function tocarCancion(index, ev) {
            if (ev && ev.stopPropagation) ev.stopPropagation();
            if (index < 0 || index >= songRows.length) return;

            currentSongIndex = index;
            seleccionarCancion(index);

            var audio = document.getElementById('audioPlayer');
            audio.src = songRows[index].path;

            var playPromise = audio.play();
            if (playPromise !== undefined && playPromise !== null) {
                playPromise.then(function () {
                    isPlaying = true;
                    document.getElementById('playPauseBtn').innerHTML = '&#9208;';
                }).catch(function (err) {
                    console.log('Error reproduciendo: ' + err);
                });
            } else {
                isPlaying = true;
                document.getElementById('playPauseBtn').innerHTML = '&#9208;';
            }

            // Registrar reproducción via AJAX
            try {
                var xhr = window.XMLHttpRequest ? new XMLHttpRequest() : new ActiveXObject("Microsoft.XMLHTTP");
                xhr.open("GET", "Song.aspx?ajax=play&id=" + encodeURIComponent(songRows[index].id), true);
                xhr.onreadystatechange = function () {
                    if (xhr.readyState === 4 && xhr.status === 200) {
                        var playsCell = document.getElementById('plays_' + songRows[index].id);
                        if (playsCell) {
                            var currentPlays = parseInt(playsCell.innerHTML, 10);
                            if (!isNaN(currentPlays)) {
                                playsCell.innerHTML = (currentPlays + 1).toString();
                            }
                        }
                    }
                };
                xhr.send(null);
            } catch (e) {
                console.log('Error enviando contador: ' + e);
            }
        }

        function actualizarInfoPlayer() {
            if (currentSongIndex >= 0 && songRows[currentSongIndex]) {
                var song = songRows[currentSongIndex];
                document.getElementById('playerSongName').innerHTML = song.name;
                document.getElementById('playerArtist').innerHTML = song.artist || 'Desconocido';
            }
        }

        function playerPlayPause() {
            var audio = document.getElementById('audioPlayer');
            if (audio.src && audio.src !== '') {
                if (isPlaying) {
                    audio.pause();
                    isPlaying = false;
                    document.getElementById('playPauseBtn').innerHTML = '&#9654;';
                } else {
                    var p = audio.play();
                    if (p !== undefined && p !== null) {
                        p.then(function () {
                            isPlaying = true;
                            document.getElementById('playPauseBtn').innerHTML = '&#9208;';
                        });
                    } else {
                        isPlaying = true;
                        document.getElementById('playPauseBtn').innerHTML = '&#9208;';
                    }
                }
            } else if (currentSongIndex >= 0) {
                tocarCancion(currentSongIndex);
            } else if (songRows.length > 0) {
                tocarCancion(0);
            }
        }

        function playerNext() {
            if (currentSongIndex < songRows.length - 1) {
                tocarCancion(currentSongIndex + 1);
            } else if (songRows.length > 0) {
                tocarCancion(0);
            }
        }

        function playerPrevious() {
            if (currentSongIndex > 0) {
                tocarCancion(currentSongIndex - 1);
            } else if (songRows.length > 0) {
                tocarCancion(songRows.length - 1);
            }
        }

        function configurarEventosAudio() {
            var audio = document.getElementById('audioPlayer');
            var progress = document.getElementById('playerProgress');

            audio.onended = function () {
                isPlaying = false;
                document.getElementById('playPauseBtn').innerHTML = '&#9654;';
                playerNext();
            };

            audio.ontimeupdate = function () {
                if (audio.duration && !isNaN(audio.duration)) {
                    progress.value = (audio.currentTime / audio.duration) * 100;
                    document.getElementById('currentTime').innerHTML = formatearTiempo(audio.currentTime);
                }
            };

            audio.onloadedmetadata = function () {
                document.getElementById('duration').innerHTML = formatearTiempo(audio.duration);
            };

            var actualizarPosicion = function () {
                if (audio.duration && !isNaN(audio.duration)) {
                    audio.currentTime = (progress.value / 100) * audio.duration;
                }
            };

            progress.oninput = actualizarPosicion;
            progress.onchange = actualizarPosicion;
        }

        function formatearTiempo(segundos) {
            if (isNaN(segundos)) return '0:00';
            var minutos = Math.floor(segundos / 60);
            var segs = Math.floor(segundos % 60);
            return minutos + ':' + (segs < 10 ? '0' : '') + segs;
        }

        function editarCancion(idSong, ev) {
            if (ev && ev.stopPropagation) ev.stopPropagation();
            alert('Funcionalidad de editar en desarrollo para canción ID: ' + idSong);
        }

        function eliminarCancion(idSong, ev) {
            if (ev && ev.stopPropagation) ev.stopPropagation();
            if (confirm('¿Estás seguro de que deseas eliminar esta canción?')) {
                alert('Funcionalidad de eliminar en desarrollo para canción ID: ' + idSong);
            }
        }
    </script>
</body>
</html>
