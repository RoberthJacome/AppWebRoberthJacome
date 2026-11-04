<%@ Page Title="Canciones" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Song.aspx.cs" Inherits="WebAppPoliMusicV3.Song" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        body {
            background-color: #0b0b12 !important;
            color: #f3f4f6 !important;
            margin: 0;
            padding: 0;
        }
        .body-content {
            max-width: none !important;
            width: 100% !important;
            padding: 0 !important;
            margin: 0 !important;
        }
        .body-content > hr,
        .body-content > footer {
            display: none !important;
        }
        /* Sidebar / Header Styles */
        .pm-sidebar {
            position: fixed;
            top: 56px;
            left: 0;
            width: 260px;
            height: calc(100vh - 56px);
            background-color: #14141f;
            border-right: 1px solid rgba(255, 255, 255, 0.05);
            padding: 24px 20px;
            z-index: 1000;
            display: flex;
            flex-direction: column;
            gap: 15px;
            box-sizing: border-box;
        }
        .pm-logo {
            font-size: 24px;
            font-weight: 800;
            background: linear-gradient(135deg, #8b5cf6, #ec4899);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            text-decoration: none;
            display: inline-block;
        }
        .pm-section-title {
            font-size: 12px;
            text-transform: uppercase;
            letter-spacing: 1.2px;
            color: #9ca3af;
            margin-top: 10px;
        }
        /* Main Container Styles */
        .pm-main-container {
            margin-left: 260px;
            padding: 30px;
            padding-bottom: 120px;
            min-height: calc(100vh - 56px);
            background-color: #0b0b12;
            box-sizing: border-box;
        }
        .pm-card {
            background-color: #14141f;
            border-radius: 12px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.3);
            overflow: hidden;
            border: 1px solid rgba(255, 255, 255, 0.03);
        }
        .pm-table {
            width: 100%;
            border-collapse: collapse;
            text-align: left;
            color: #e5e7eb;
            font-size: 14px;
        }
        .pm-table th {
            padding: 16px 20px;
            font-weight: 600;
            color: #9ca3af;
            border-bottom: 1px solid rgba(255, 255, 255, 0.05);
            background-color: rgba(20, 20, 31, 0.95);
        }
        .pm-table td {
            padding: 14px 20px;
            border-bottom: 1px solid rgba(255, 255, 255, 0.03);
            cursor: pointer;
            transition: background-color 0.2s ease;
        }
        .pm-table tbody tr:hover {
            background-color: rgba(139, 92, 246, 0.08);
        }
        .pm-table tbody tr.pm-active {
            background-color: rgba(139, 92, 246, 0.2);
            color: #fff;
            font-weight: 500;
        }
        .pm-song-title {
            font-weight: 600;
            color: #fff;
        }
        /* Player Bar Styles */
        .pm-player-bar {
            position: fixed;
            bottom: 0;
            left: 0;
            width: 100%;
            height: 90px;
            background-color: #14141f;
            border-top: 1px solid rgba(255, 255, 255, 0.08);
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0 30px;
            z-index: 1001;
            box-shadow: 0 -5px 20px rgba(0, 0, 0, 0.4);
            box-sizing: border-box;
        }
        .pm-player-info {
            display: flex;
            flex-direction: column;
            width: 250px;
            overflow: hidden;
        }
        .pm-player-title {
            font-size: 14px;
            font-weight: 600;
            color: #fff;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }
        .pm-player-artist {
            font-size: 12px;
            color: #9ca3af;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }
        .pm-player-center {
            display: flex;
            flex-direction: column;
            align-items: center;
            flex: 1;
            max-width: 600px;
            margin: 0 20px;
            gap: 8px;
        }
        .pm-player-controls {
            display: flex;
            align-items: center;
            gap: 20px;
        }
        .pm-ctrl-btn {
            background: none;
            border: none;
            color: #9ca3af;
            font-size: 16px;
            cursor: pointer;
            transition: color 0.2s;
            padding: 5px;
        }
        .pm-ctrl-btn:hover {
            color: #fff;
        }
        .pm-play-pause-btn {
            background: linear-gradient(135deg, #8b5cf6, #ec4899);
            color: #fff;
            border: none;
            width: 40px;
            height: 40px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            box-shadow: 0 4px 12px rgba(139, 92, 246, 0.4);
            transition: transform 0.2s, box-shadow 0.2s;
            font-size: 16px;
        }
        .pm-play-pause-btn:hover {
            transform: scale(1.05);
            box-shadow: 0 6px 16px rgba(236, 72, 153, 0.5);
        }
        .pm-progress-wrapper {
            display: flex;
            align-items: center;
            width: 100%;
            gap: 12px;
            font-size: 12px;
            color: #9ca3af;
        }
        .pm-progress-bar-container {
            flex: 1;
            height: 6px;
            background-color: rgba(255, 255, 255, 0.1);
            border-radius: 3px;
            cursor: pointer;
            position: relative;
            overflow: hidden;
        }
        .pm-progress-bar {
            height: 100%;
            background: linear-gradient(90deg, #8b5cf6, #ec4899);
            width: 0%;
            border-radius: 3px;
        }
        .pm-empty-panel {
            text-align: center;
            padding: 60px 20px;
            color: #9ca3af;
            font-size: 16px;
            background-color: #14141f;
            border-radius: 12px;
            border: 1px solid rgba(255, 255, 255, 0.03);
        }
        /* Responsive */
        @media (max-width: 768px) {
            .pm-sidebar {
                position: relative;
                top: 0;
                width: 100%;
                height: auto;
                flex-direction: row;
                align-items: center;
                justify-content: space-between;
                padding: 15px 20px;
            }
            .pm-main-container {
                margin-left: 0;
                padding: 15px;
                padding-bottom: 110px;
            }
            .pm-hide-mobile {
                display: none !important;
            }
            .pm-player-bar {
                padding: 0 15px;
            }
            .pm-player-info {
                width: 130px;
            }
        }
    </style>

    <!-- Sidebar fijo / Header móvil -->
    <aside class="pm-sidebar">
        <a href="~/" runat="server" class="pm-logo">PoliMusic</a>
        <div>
            <div class="pm-section-title">Biblioteca</div>
            <div style="color: #fff; font-weight: 500; margin-top: 5px; font-size: 14px;">Canciones</div>
        </div>
    </aside>

    <!-- Contenido principal -->
    <main class="pm-main-container">
        <div class="pm-card">
            <asp:Repeater ID="rptSongs" runat="server">
                <HeaderTemplate>
                    <table class="pm-table">
                        <thead>
                            <tr>
                                <th style="width: 50px;">#</th>
                                <th>Título</th>
                                <th>Artista</th>
                                <th class="pm-hide-mobile">Álbum</th>
                                <th class="pm-hide-mobile" style="width: 120px;">Reproducciones</th>
                            </tr>
                        </thead>
                        <tbody>
                </HeaderTemplate>
                <ItemTemplate>
                            <tr data-id='<%# Eval("IdSong") %>' 
                                data-src='<%# ResolveSongUrl(Eval("SongPath")) %>' 
                                data-title='<%# Server.HtmlEncode(Eval("SongName")?.ToString()) %>' 
                                data-artist='<%# Server.HtmlEncode(Eval("ArtistNames")?.ToString()) %>'>
                                <td><%# Container.ItemIndex + 1 %></td>
                                <td class="pm-song-title"><%# Server.HtmlEncode(Eval("SongName")?.ToString()) %></td>
                                <td><%# Server.HtmlEncode(Eval("ArtistNames")?.ToString()) %></td>
                                <td class="pm-hide-mobile"><%# Server.HtmlEncode(Eval("AlbumTitle")?.ToString()) %></td>
                                <td class="pm-hide-mobile"><%# Eval("Plays") %></td>
                            </tr>
                </ItemTemplate>
                <FooterTemplate>
                        </tbody>
                    </table>
                </FooterTemplate>
            </asp:Repeater>

            <asp:Panel ID="pnlEmpty" runat="server" CssClass="pm-empty-panel" Visible="false">
                <p>No hay canciones disponibles</p>
            </asp:Panel>
        </div>
    </main>

    <!-- Elemento de audio oculto -->
    <audio id="pmAudio" preload="auto"></audio>

    <!-- Barra de reproductor fija inferior -->
    <div class="pm-player-bar">
        <div class="pm-player-info">
            <div class="pm-player-title" id="pmPlayerTitle">Selecciona una canción</div>
            <div class="pm-player-artist" id="pmPlayerArtist">-</div>
        </div>
        <div class="pm-player-center">
            <div class="pm-player-controls">
                <button type="button" class="pm-ctrl-btn" id="pmBtnPrev" title="Anterior">⏮</button>
                <button type="button" class="pm-play-pause-btn" id="pmBtnPlayPause" title="Reproducir / Pausa">▶</button>
                <button type="button" class="pm-ctrl-btn" id="pmBtnNext" title="Siguiente">⏭</button>
            </div>
            <div class="pm-progress-wrapper">
                <span id="pmCurrentTime">0:00</span>
                <div class="pm-progress-bar-container" id="pmProgressBarContainer">
                    <div class="pm-progress-bar" id="pmProgressBar"></div>
                </div>
                <span id="pmTotalTime">0:00</span>
            </div>
        </div>
        <div style="width: 250px;" class="pm-hide-mobile"></div>
    </div>

    <!-- JavaScript Vanilla -->
    <script type="text/javascript">
        var pmRegisterUrl = '<%= ResolveUrl("~/Song.aspx/RegisterPlay") %>';

        document.addEventListener('DOMContentLoaded', function () {
            const audio = document.getElementById('pmAudio');
            const rows = document.querySelectorAll('.pm-table tbody tr');
            const btnPlayPause = document.getElementById('pmBtnPlayPause');
            const btnPrev = document.getElementById('pmBtnPrev');
            const btnNext = document.getElementById('pmBtnNext');
            const playerTitle = document.getElementById('pmPlayerTitle');
            const playerArtist = document.getElementById('pmPlayerArtist');
            const progressBar = document.getElementById('pmProgressBar');
            const progressContainer = document.getElementById('pmProgressBarContainer');
            const currentTimeEl = document.getElementById('pmCurrentTime');
            const totalTimeEl = document.getElementById('pmTotalTime');

            let currentIndex = -1;
            let isPlaying = false;
            let hasRegisteredPlay = false;

            const songs = Array.from(rows).map((row, index) => ({
                index: index,
                id: row.getAttribute('data-id'),
                src: row.getAttribute('data-src'),
                title: row.getAttribute('data-title'),
                artist: row.getAttribute('data-artist'),
                element: row
            }));

            if (songs.length === 0) return;

            function formatTime(seconds) {
                if (isNaN(seconds)) return '0:00';
                const mins = Math.floor(seconds / 60);
                const secs = Math.floor(seconds % 60);
                return mins + ':' + (secs < 10 ? '0' : '') + secs;
            }

            function loadSong(index, autoPlay) {
                if (index < 0 || index >= songs.length) return;
                currentIndex = index;
                const song = songs[currentIndex];

                audio.src = song.src;
                playerTitle.textContent = song.title;
                playerArtist.textContent = song.artist;

                rows.forEach(r => r.classList.remove('pm-active'));
                song.element.classList.add('pm-active');

                hasRegisteredPlay = false;

                if (autoPlay) {
                    playSong();
                }
            }

            function playSong() {
                if (currentIndex === -1) {
                    loadSong(0, true);
                    return;
                }
                audio.play().then(() => {
                    isPlaying = true;
                    btnPlayPause.textContent = '⏸';
                }).catch(e => {
                    console.error("Error al reproducir audio:", e);
                });
            }

            function pauseSong() {
                audio.pause();
                isPlaying = false;
                btnPlayPause.textContent = '▶';
            }

            function togglePlayPause() {
                if (currentIndex === -1) {
                    loadSong(0, true);
                    return;
                }
                if (isPlaying) {
                    pauseSong();
                } else {
                    playSong();
                }
            }

            function nextSong() {
                let nextIndex = currentIndex + 1;
                if (nextIndex >= songs.length) {
                    nextIndex = 0;
                }
                loadSong(nextIndex, true);
            }

            function prevSong() {
                let prevIndex = currentIndex - 1;
                if (prevIndex < 0) {
                    prevIndex = songs.length - 1;
                }
                loadSong(prevIndex, true);
            }

            // Eventos de clic en filas de la tabla
            songs.forEach((song) => {
                song.element.addEventListener('click', function () {
                    loadSong(song.index, true);
                });
            });

            btnPlayPause.addEventListener('click', togglePlayPause);
            btnNext.addEventListener('click', nextSong);
            btnPrev.addEventListener('click', prevSong);

            // Eventos del elemento audio
            audio.addEventListener('timeupdate', function () {
                if (audio.duration) {
                    const progressPercent = (audio.currentTime / audio.duration) * 100;
                    progressBar.style.width = progressPercent + '%';
                    currentTimeEl.textContent = formatTime(audio.currentTime);
                    totalTimeEl.textContent = formatTime(audio.duration);

                    // Registrar reproducción en servidor tras 1 segundo de reproducción continua
                    if (!hasRegisteredPlay && audio.currentTime >= 1.0 && currentIndex !== -1) {
                        hasRegisteredPlay = true;
                        const songId = songs[currentIndex].id;
                        fetch(pmRegisterUrl, {
                            method: 'POST',
                            headers: {
                                'Content-Type': 'application/json; charset=utf-8'
                            },
                            body: JSON.stringify({ idSong: parseInt(songId) })
                        }).catch(err => {
                            // Ignorar silenciosamente si falla
                        });
                    }
                }
            });

            audio.addEventListener('loadedmetadata', function () {
                totalTimeEl.textContent = formatTime(audio.duration);
            });

            audio.addEventListener('ended', function () {
                nextSong();
            });

            // Clic en la barra de progreso para saltar a un punto específico
            progressContainer.addEventListener('click', function (e) {
                const rect = progressContainer.getBoundingClientRect();
                const clickX = e.clientX - rect.left;
                const width = rect.width;
                if (audio.duration) {
                    audio.currentTime = (clickX / width) * audio.duration;
                }
            });
        });
    </script>
</asp:Content>