<!DOCTYPE html>
<html lang="tr">
<head>
<meta charset="UTF-8">
<title>3D FPS Oyun</title>
<style>
    body { margin: 0; overflow: hidden; background: #000; }
    #info {
        position: absolute;
        top: 10px;
        left: 10px;
        color: white;
        font-size: 20px;
    }
</style>
</head>
<body>

<div id="info">Tıklayıp fareyi hareket ettir → Yürü: WASD</div>

<script src="https://cdnjs.cloudflare.com/ajax/libs/three.js/r128/three.min.js"></script>

<script>
let scene = new THREE.Scene();
let camera = new THREE.PerspectiveCamera(75, window.innerWidth/window.innerHeight, 0.1, 1000);
let renderer = new THREE.WebGLRenderer();
renderer.setSize(window.innerWidth, window.innerHeight);
document.body.appendChild(renderer.domElement);

// Işık
let light = new THREE.PointLight(0xffffff, 1, 10);
scene.add(light);

// Zemin
let floorGeo = new THREE.PlaneGeometry(500, 500);
let floorMat = new THREE.MeshBasicMaterial({color: 0x333333});
let floor = new THREE.Mesh(floorGeo, floorMat);
floor.rotation.x = -Math.PI / 2;
scene.add(floor);

// Silah (kutudan yapılmış basit model)
let gunGeo = new THREE.BoxGeometry(0.3, 0.2, 1);
let gunMat = new THREE.MeshBasicMaterial({color: 0x5555ff});
let gun = new THREE.Mesh(gunGeo, gunMat);
scene.add(gun);

// Hedefler
let targets = [];
for (let i = 0; i < 10; i++) {
    let tGeo = new THREE.BoxGeometry(1, 1, 1);
    let tMat = new THREE.MeshBasicMaterial({color: 0xff4444});
    let target = new THREE.Mesh(tGeo, tMat);
    target.position.set(Math.random()*50-25, 0.5, Math.random()*-50);
    scene.add(target);
    targets.push(target);
}

// Kamera başlangıç
camera.position.set(0, 1.7, 5);

// Fare kontrolü
let pitch = 0, yaw = 0;
document.body.onclick = () => {
    document.body.requestPointerLock();
};
document.addEventListener("mousemove", e => {
    yaw -= e.movementX * 0.002;
    pitch -= e.movementY * 0.002;
    pitch = Math.max(-1.5, Math.min(1.5, pitch));
});

// Hareket
let keys = {};
document.addEventListener("keydown", e => keys[e.key] = true);
document.addEventListener("keyup", e => keys[e.key] = false);

// Ateş etme efekti
document.addEventListener("click", () => {
    light.position.copy(camera.position);
    light.intensity = 5;
    setTimeout(() => light.intensity = 1, 100);
});

// Oyun döngüsü
function animate() {
    requestAnimationFrame(animate);

    // Kamera yönü
    camera.rotation.x = pitch;
    camera.rotation.y = yaw;

    // Silah pozisyonu
    gun.position.set(
        camera.position.x + Math.sin(yaw)*0.5,
        camera.position.y - 0.3,
        camera.position.z + Math.cos(yaw)*0.5
    );
    gun.rotation.y = yaw;

    // Hareket
    let speed = 0.2;
    if (keys["w"]) {
        camera.position.x -= Math.sin(yaw) * speed;
        camera.position.z -= Math.cos(yaw) * speed;
    }
    if (keys["s"]) {
        camera.position.x += Math.sin(yaw) * speed;
        camera.position.z += Math.cos(yaw) * speed;
    }
    if (keys["a"]) {
        camera.position.x -= Math.cos(yaw) * speed;
        camera.position.z += Math.sin(yaw) * speed;
    }
    if (keys["d"]) {
        camera.position.x += Math.cos(yaw) * speed;
        camera.position.z -= Math.sin(yaw) * speed;
    }

    renderer.render(scene, camera);
}
animate();
</script>

</body>
</html>
