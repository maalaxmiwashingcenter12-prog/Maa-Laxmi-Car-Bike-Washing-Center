<!DOCTYPE html>
<html>
<head>
    <title>BMW Real Racer</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no">
    <style>
        body { margin: 0; background: #000; overflow: hidden; font-family: 'Arial Black', sans-serif; }
        
        /* Realistic Highway Background */
        #game-area {
            position: relative;
            width: 100vw;
            height: 100vh;
            background: linear-gradient(rgba(0,0,0,0.3), rgba(0,0,0,0.3)), 
                        url('https://images.unsplash.com/photo-1519003300449-424ad040507b?auto=format&fit=crop&q=80&w=1000');
            background-size: cover;
            background-position: center;
            overflow: hidden;
        }

        /* The Road Animation */
        .road {
            position: absolute;
            width: 100%;
            height: 200%;
            background: repeating-linear-gradient(
                transparent, transparent 50px, 
                rgba(255,255,255,0.5) 50px, rgba(255,255,255,0.5) 100px
            );
            background-size: 10px 100px;
            animation: moveRoad 0.5s linear infinite;
            left: 50%; transform: translateX(-50%);
            width: 4px;
        }

        @keyframes moveRoad {
            from { top: -100px; }
            to { top: 0; }
        }

        /* Real BMW Model */
        #player {
            position: absolute;
            width: 80px;
            height: 150px;
            bottom: 120px;
            left: 50%;
            transform: translateX(-50%);
            background: url('https://i.imgur.com/vH9v5Zz.png') no-repeat center/contain;
            transition: transform 0.1s;
            filter: drop-shadow(0 10px 10px rgba(0,0,0,0.5));
        }

        /* HUD */
        #score-board {
            position: absolute;
            top: 20px; width: 100%; text-align: center;
            color: #00d4ff; font-size: 30px; text-shadow: 2px 2px #000;
        }

        /* Glass Buttons */
        .controls {
            position: absolute; bottom: 40px; width: 100%;
            display: flex; justify-content: space-between; padding: 0 40px; box-sizing: border-box;
        }
        .btn {
            width: 80px; height: 80px;
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px);
            border: 2px solid rgba(255,255,255,0.5);
            border-radius: 20px; color: white;
            display: flex; align-items: center; justify-content: center;
            font-size: 40px; font-weight: bold;
        }
    </style>
</head>
<body>

<div id="game-area">
    <div class="road"></div>
    <div id="score-board">SPEED: <span id="val">0</span> KM/H</div>
    <div id="player"></div>

    <div class="controls">
        <div class="btn" id="leftBtn">◀</div>
        <div class="btn" id="rightBtn">▶</div>
    </div>
</div>

<script>
    const player = document.getElementById('player');
    const scoreVal = document.getElementById('val');
    let posX = window.innerWidth / 2 - 40;
    let speed = 0;
    let move = 0;

    // Controls Logic
    document.getElementById('leftBtn').ontouchstart = () => move = -8;
    document.getElementById('rightBtn').ontouchstart = () => move = 8;
    document.onkeyup = document.ontouchend = () => move = 0;

    function update() {
        // Horizontal Movement
        posX += move;
        
        // Boundaries
        if(posX < 10) posX = 10;
        if(posX > window.innerWidth - 90) posX = window.innerWidth - 90;

        player.style.left = posX + 'px';

        // Fake Speedometer
        if(speed < 240) speed += 1;
        scoreVal.innerText = speed;

        // Lean effect
        if(move < 0) player.style.transform = 'rotate(-5deg)';
        else if(move > 0) player.style.transform = 'rotate(5deg)';
        else player.style.transform = 'rotate(0deg)';

        requestAnimationFrame(update);
    }

    update();
</script>
</body>
</html>
