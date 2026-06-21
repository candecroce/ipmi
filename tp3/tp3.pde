// Croce candela // 
//legajo 123094/5//
// COM 2//
//https://youtu.be/pASN7d2MBiI// 

                       ////“Cuadrados en Movimiento”///

PImage referencia;
int cantidadCuadrados;
float anguloBase;
float separacion;
float grosorLinea;
float movimiento;
boolean animacion;
color colorA;
color colorB;

void setup() {
  size(800, 400);
  referencia = loadImage("36.jpg");
  rectMode(CENTER);
  reiniciarPrograma();
}

void draw() {
  background(230);
  dibujarImagenReferencia();
  dibujarFondoDerecho();
  dibujarEspiral(600, 200, cantidadCuadrados);
}

void dibujarImagenReferencia() {
  image(referencia, 0, 0, 400, 400);
  stroke(255);
  strokeWeight(3);
  line(400, 0, 400, height);
}

void dibujarFondoDerecho() {
  noFill();
  stroke(210);
  strokeWeight(1);

  for (int x = 420; x <= 780; x += 40) {
    for (int y = 20; y <= 380; y += 40) {
      point(x, y);
    }
  }
}

void dibujarEspiral(float centroX, float centroY, int cantidad) {
  pushMatrix();
  translate(centroX, centroY);

  float distancia = dist(mouseX, mouseY, centroX, centroY);
  float escalaMouse = map(distancia, 0, 400, 1.20, 0.70);

  if (animacion == true) {
    movimiento = movimiento + 0.4;
  }

  for (int i = 0; i < cantidad; i++) {
    float tamano = calcularTamano(i, separacion);
    float angulo = radians(anguloBase + movimiento + i * 6);

    pushMatrix();
    rotate(angulo);

    for (int capa = 0; capa < 2; capa++) {
      if ((i + capa) % 2 == 0) {
        fill(colorA);
      } else {
        fill(colorB);
      }

      stroke(0);
      strokeWeight(grosorLinea);

      float achicar = capa * separacion * 0.55;

      rect(
        0,
        0,
        (tamano - achicar) * escalaMouse,
        (tamano - achicar) * escalaMouse
      );
    }

    popMatrix();
  }

  popMatrix();
}

float calcularTamano(int numero, float paso) {
  float resultado = 350 - numero * paso;
  return resultado;
}

void reiniciarPrograma() {
  cantidadCuadrados = 16;
  anguloBase = 0;
  separacion = 22;
  grosorLinea = 2;
  movimiento = 0;
  animacion = false;

  colorA = color(0);
  colorB = color(245);
}

void keyPressed() {
  if (key == 'r' || key == 'R') {
    reiniciarPrograma();
  } else if (key == 'a' || key == 'A') {
    animacion = !animacion;
  } else if (key == ' ') {
    colorA = color(random(255), random(255), random(255));
    colorB = color(random(255), random(255), random(255));
  }
}

void mousePressed() {
  anguloBase = random(-20, 20);
  separacion = random(18, 26);
  grosorLinea = random(2, 5);
}
