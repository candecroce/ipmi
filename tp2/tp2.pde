// candela croce//
// legajo 123094/5 //
// com 2 //
int contador;
int pantalla;

int imagenAncho;
int imagenAlto;

int textoX;
int textoY;
int textoAmpliar;

int botonX;
int botonY;
int botonAncho;
int botonAlto;

float angulo;
int girando;
int personajesY;
int textoIzq;

PImage fondo;
PImage imagen1;
PImage imagen2;
PImage imagen3;
PImage imagen4;
PImage imagen5;

PFont fuente;

String text1;
String text2;
String text3;
String text4;
String text5;

void setup() {
  size(640, 480);

  contador = 0;
  pantalla = 0;

  imagenAncho = 10;
  imagenAlto = 10;

  textoX = -300;
  textoY = 520;
  textoAmpliar = 10;

  botonX = 220;
  botonY = 390;
  botonAncho = 200;
  botonAlto = 55;

  angulo = 0;
  girando = 0;
  personajesY = 520;
  textoIzq = -300;

  fondo = loadImage("fondo.png");
  imagen1 = loadImage("inicio.png");
  imagen2 = loadImage("ruleta.png");
  imagen3 = loadImage("pregunta.png");
  imagen4 = loadImage("personajes.png");
  imagen5 = loadImage("final.png");

  fuente = loadFont("Ravie-30.vlw");
  textFont(fuente);

  text1 = "Bienvenidos a Preguntados";
  text2 = "Hace click para girar";
  text3 = "Despues de girar la ruleta te puede tocar cualquier categoria";
  text4 = "Los personajes de esta historia son ellos";
  text5 = "Fin de la presentacion";
}

void draw() {
  background(255);

  if (pantalla == 0) {
    pantallaInicio();
  }

  if (pantalla == 1) {
    pantallaUno();
  }

  if (pantalla == 2) {
    pantallaDos();
  }

  if (pantalla == 3) {
    pantallaTres();
  }

  if (pantalla == 4) {
    pantallaCuatro();
  }

  if (pantalla == 5) {
    pantallaCinco();
  }
}

void pantallaInicio() {
  image(fondo, 0, 0, width, height);
  image(imagen1, 0, 0, width, height);

  fill(255, 150, 0);
  rect(botonX, botonY, botonAncho, botonAlto);

  fill(255);
  textAlign(CENTER, CENTER);
  textSize(30);
  text("INICIAR", botonX + botonAncho/2, botonY + botonAlto/2);
  textAlign(LEFT, BASELINE);
}

void pantallaUno() {
  contador++;

  image(fondo, 0, 0, width, height);
  image(imagen1, 0, 0, width, height);

  if (textoY > 390) {
    textoY = textoY - 5;
  }

  fill(255);
  textAlign(CENTER, CENTER);
  textSize(28);
  text(text1, width/2, textoY);
  textAlign(LEFT, BASELINE);

  if (contador > 130) {
    pantalla = 2;
    reiniciarValores();
  }
}

void pantallaDos() {
  image(fondo, 0, 0, width, height);

  fill(255);
  textSize(24);
  text("Hace click", 25, 190);
  text("para girar", 25, 225);
  text("la ruleta", 25, 260);

  imageMode(CENTER);

  pushMatrix();
  translate(width/2 + 75, height/2 + 20);
  rotate(radians(angulo));
  image(imagen2, 0, 0, 360, 280);
  popMatrix();

  imageMode(CORNER);

  if (girando == 1) {
    contador++;
    angulo = angulo + 18;

    if (contador > 140) {
      pantalla = 3;
      girando = 0;
      reiniciarValores();
    }
  }
}

void pantallaTres() {
  contador++;

  image(fondo, 0, 0, width, height);
  image(imagen3, 175, 35, 290, 370);

  fill(255);
  textAlign(CENTER);
  textSize(20);
  text("Despues de girar la ruleta", width/2, 420);
  text("te puede tocar cualquier categoria", width/2, 450);
  textAlign(LEFT, BASELINE);

  if (contador > 180) {
    pantalla = 4;
    reiniciarValores();
  }
}

void pantallaCuatro() {
  contador++;

  image(fondo, 0, 0, width, height);

  if (personajesY > 170) {
    personajesY = personajesY - 5;
  }

  image(imagen4, 70, personajesY, 500, 170);

  fill(255);
  textAlign(CENTER);
  textSize(23);
  text("Los personajes de esta historia", width/2, 80);
  text("son ellos", width/2, 110);
  textAlign(LEFT, BASELINE);

  if (contador > 180) {
    pantalla = 5;
    reiniciarValores();
  }
}

void pantallaCinco() {
  image(fondo, 0, 0, width, height);
  image(imagen5, 70, 70, 500, 280);

  if (textoX < width/2) {
    textoX = textoX + 6;
  }

  fill(255);
  textAlign(CENTER, CENTER);
  textSize(28);
  text(text5, textoX, 45);

  fill(255, 150, 0);
  rect(botonX, botonY, botonAncho, botonAlto);

  fill(255);
  textSize(25);
  text("REINICIAR", botonX + botonAncho/2, botonY + botonAlto/2);

  textAlign(LEFT, BASELINE);
}

void reiniciarValores() {
  contador = 0;
  textoX = -300;
  textoY = 520;
  textoAmpliar = 10;
  imagenAncho = 10;
  imagenAlto = 10;
  angulo = 0;
  personajesY = 520;
  textoIzq = -300;
}

void mousePressed() {
  if (pantalla == 0) {
    if (mouseX > botonX && mouseX < botonX + botonAncho &&
      mouseY > botonY && mouseY < botonY + botonAlto) {
      pantalla = 1;
      reiniciarValores();
    }
  }

  if (pantalla == 2 && girando == 0) {
    girando = 1;
    contador = 0;
  }

  if (pantalla == 5) {
    if (mouseX > botonX && mouseX < botonX + botonAncho &&
      mouseY > botonY && mouseY < botonY + botonAlto) {
      pantalla = 0;
      girando = 0;
      reiniciarValores();
    }
  }
}

void mouseClicked() {
  if (pantalla == 5 || pantalla == 0) {
    println("Click en una pantalla con boton");
  }
}
