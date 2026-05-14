import processing.sound.*;

// --- ESTADOS E CONTROLE ---
int estado = 5; 
int modo = 0; 
int opcaoMenu = 0, selecionado = 0, perguntaAtual = 0;
int respostaCorreta, respostaJogador, premioAtual = 0;
int tempoInicio, tempoContagem, tempoClique, tempoLoading, tempoResposta;
int tempoLimite = 15;
boolean respondeu = false, botaoEnter = false, relogioAtivo = false;

int[] valores = {1000, 5000, 20000, 100000, 500000, 1000000};

// --- CONTAINERS DE MÍDIA ---
PImage imgFundo, imgIcone, imgBotao; 
SoundFile somCena;
String somCarregado = "";

// --- BANCOS DE PERGUNTAS ---
String[][] jogo = new String[6][];
String[] alternativas = new String[4];

String[][] faceisGeral = {
  {"O pão de queijo é típico de qual estado?", "Rio de Janeiro", "Minas Gerais", "São Paulo", "Bahia", "1"},
  {"Empresa que criou o iPhone?", "Google", "Amazon", "Microsoft", "Apple", "3"},
  {"Sushi é original de qual país?", "Tailândia", "China", "Japão", "Coreia do Sul", "2"},
  {"O vinho é feito com qual fruta?", "Abacaxi", "Morango", "Maçã", "Uva", "3"},
  {"Quantos dias tem um ano bissexto?", "364 dias", "365 dias", "366 dias", "600 dias", "2"}
};
String[][] mediasGeral = {
  {"Qual é o sobrenome mais comum no Brasil?", "Silva", "Santos", "Souza", "Oliveira", "0"},
  {"Inventor conhecido como pai da aviação?", "Tom Jobim", "Paulo Coelho", "Santos Dumont", "Ary Barroso", "2"},
  {"Criador da Turma da Mônica?", "Ziraldo", "Walt Disney", "Maurício de Sousa", "Monteiro Lobato", "2"}
};
String[][] dificeisGeral = {
  {"Data da Independência do Brasil?", "25 de dezembro", "12 de outubro", "15 de novembro", "7 de setembro", "3"},
  {"Brasil é dividido em quantas regiões?", "Três", "Quatro", "Cinco", "Seis", "2"},
  {"Qual grupo lançou a música Ragatanga?", "Spice Girls", "As Meninas", "Banana Split", "Rouge", "3"},
  {"Primeira capital do Brasil?", "Brasília", "Salvador", "Rio de Janeiro", "São Paulo", "1"},
  {"Brasil é banhado por qual oceano?", "Atlântico", "Índico", "Pacífico", "Ártico", "0"}
};

String[][] faceisInfantil = {
  {"Quem são os dois ratos símbolo da Disney?", "Donald e Margarida", "Mickey e Minnie", "Pateta e Max", "Ariel e Eric", "1"},
  {"Quais cores juntas formam o verde?", "Vermelho e amarelo", "Vermelho e azul", "Azul e amarelo", "Amarelo e rosa", "2"},
  {"Qual o formato da cicatriz do Harry Potter?", "Círculo", "Linha", "Raio", "Triângulo", "2"},
  {"Quantas cores tem o arco-íris?", "7", "6", "8", "9", "0"},
  {"Qual nome da boneca do Sítio do Pica Pau?", "Emília", "Cuca", "Marina", "Cecília", "0"},
  {"De qual material é feito o sapatinho da Cinderela?", "Couro", "Cristal", "Tecido", "Borracha", "1"}
};
String[][] mediasInfantil = {
  {"Minutos em 2 horas?", "60 min", "120 min", "160 min", "180 min", "1"},
  {"Amigos do Simba (Rei Leão)?", "Leão e Zumba", "Timão e Pumba", "Zazu e Pumba", "Timão e Scar", "1"},
  {"Animes são de qual país?", "Japão", "Estados Unidos", "França", "Brasil", "0"}
};
String[][] dificeisInfantil = {
  {"Onde fica o Cristo Redentor?", "Rio de Janeiro", "São Paulo", "Minas Gerais", "Amazonas", "0"},
  {"Qual é o coletivo de peixes?", "Grupo", "Maré", "Cardume", "Corrente marítima", "2"},
  {"Pokémon do tipo fogo?", "Pikachu", "Squirtle", "Charmander", "Bulbassauro", "2"}
};

// --- SETUP E DRAW ---
void setup() {
  size(800, 600);
  frameRate(30); 
  imageMode(CORNER);
  imgFundo = loadImage("Thumb_Capa.png");
  gerenciarSom("musicaCapa.mp3", true);
}

void draw() {
  switch(estado) {
    case 5: telaCapa(); break;
    case 6: telaLoading(); break;
    case 7: telaEscolha(); break;
    case 4: telaContagem(); break;
    case 0: desenharJogo(); break;
    default: desenharFinal(); break;
  }
}

// --- GERENCIADOR DE RECURSOS ---
void gerenciarSom(String arquivo, boolean loop) {
  if (somCarregado.equals(arquivo)) return;
  if (somCena != null) { try { somCena.stop(); } catch (Exception e) {} somCena = null; }
  try {
    somCena = new SoundFile(this, arquivo);
    if (loop) somCena.loop(); else somCena.play();
    somCarregado = arquivo;
  } catch (Exception e) { println("Erro áudio: " + arquivo); }
}

// --- TELAS ---
void telaCapa() {
  if (imgFundo != null) image(imgFundo, 0, 0, width, height);
  fill(frameCount % 40 < 20 ? color(34, 139, 34) : color(144, 238, 144));
  rect(291, 477, 350, 92, 20);
  fill(0); textAlign(CENTER, CENTER); textSize(30);
  text("JOGAR", 466, 523);
  if (botaoEnter && millis() - tempoClique > 200) {
    botaoEnter = false; estado = 6; tempoLoading = millis();
    gerenciarSom("musicaLoading.mp3", false);
    imgIcone = loadImage("Logo_Botcem_.png");
  }
}

void telaLoading() {
  background(20);
  int t = millis() - tempoLoading;
  float p = map(t, 0, 1750, 0, 400);
  fill(80); rect(200, 350, 400, 20, 10);
  fill(0, 255, 255); rect(200, 350, p, 20, 10);
  if (imgIcone != null) image(imgIcone, constrain(180 + p, 200, 520), 320, 100, 100);
  if (t >= 1750) {
    imgFundo = loadImage("Thumb_Escolha.png");
    estado = 7; gerenciarSom("musicaMenu.mp3", true);
    System.gc();
  }
}

void telaEscolha() {
  if (imgFundo != null) image(imgFundo, 0, 0, width, height);
  textAlign(CENTER, CENTER); textSize(34);
  
  fill(opcaoMenu == 0 ? color(255, 255, 0) : color(255, 0, 127));
  rect(250, 250, 300, 70, 20);
  fill(0); text("GERAL", 400, 285);
  if(opcaoMenu == 0) { fill(255); noStroke(); triangle(220, 285, 240, 270, 240, 300); }

  fill(opcaoMenu == 1 ? color(255, 255, 0) : color(164, 125, 171));
  rect(250, 350, 300, 70, 20);
  fill(0); text("INFANTIL", 400, 385);
  if(opcaoMenu == 1) { fill(255); noStroke(); triangle(220, 385, 240, 370, 240, 400); }
}

void telaContagem() {
  background(modo == 0 ? color(0, 0, 100) : color(150, 0, 100));
  int t = (millis() - tempoContagem) / 1000;
  fill(255); textAlign(CENTER, CENTER); textSize(40);
  text("Prepare-se!", 400, 200); textSize(100);
  if (t < 3) text(str(3 - t), 400, 350);
  else {
    estado = 0; tempoInicio = millis();
    imgFundo = loadImage(modo == 0 ? "Thumb_Jogo.png" : "Thumb_Infantil_Jogo.png");
    imgIcone = loadImage("iconeRelogio.png");
    imgBotao = loadImage("iconeDinheiro.png"); 
    gerenciarSom(modo == 0 ? "musicaGeral.mp3" : "musicaInfantil.mp3", true);
    System.gc();
  }
}

void desenharJogo() {
  if (imgFundo != null) image(imgFundo, 0, 0, width, height);
  
  int seg = tempoLimite - (millis() - tempoInicio)/1000;
  
  // LOGICA DO RELOGIO E FLASH
  if (seg <= 5 && !respondeu) {
    if (!relogioAtivo) { 
      gerenciarSom("somRelogio.mp3", true); 
      relogioAtivo = true; 
    }
    if (frameCount % 20 < 10) { fill(255, 0, 0, 80); rect(0, 0, width, height); }
  } else if (seg > 5 && relogioAtivo) {
     relogioAtivo = false;
     gerenciarSom(modo == 0 ? "musicaGeral.mp3" : "musicaInfantil.mp3", true);
  }

  if (seg <= 0 && !respondeu) { 
    pararTudo();
    estado = 3; 
    gerenciarSom("musicaDerrota.mp3", false); 
    return; 
  }
  
  fill(40, 0, 180); rect(30, 36, 740, 87);
  fill(255); textSize(18); text(jogo[perguntaAtual][0], 40, 36, 720, 87);
  
  desenhaAlt(0, 30, 290, 247, 138, alternativas[0]);
  desenhaAlt(1, 524, 290, 246, 138, alternativas[1]);
  desenhaAlt(2, 277, 152, 247, 138, alternativas[2]);
  desenhaAlt(3, 277, 428, 247, 138, alternativas[3]);
  
  fill(255); rect(30, 152, 112, 58, 15);
  if (imgIcone != null) image(imgIcone, 48, 161, 40, 40);
  fill(0); textSize(22); text(str(seg), 110, 180);
  
  fill(255); rect(658, 152, 112, 58, 15);
  if (imgBotao != null) image(imgBotao, 663, 161, 40, 40);
  fill(0); textSize(14); text("R$ " + premioAtual, 735, 180);
  
  if (respondeu && millis() - tempoResposta > 1500) verificar();
}

void desenhaAlt(int id, int x, int y, int w, int h, String txt) {
  color c;
  if (respondeu) {
    if (id == respostaCorreta) c = color(0, 200, 0);
    else if (id == respostaJogador) c = color(200, 0, 0);
    else c = color(100);
  } else {
    switch(id) {
      case 0: c = color(255, 204, 0); break; 
      case 1: c = color(0, 120, 200); break; 
      case 2: c = color(180, 0, 0);   break; 
      default: c = color(0, 120, 70); break; 
    }
    if (selecionado == id) { stroke(255); strokeWeight(5); } else noStroke();
  }
  fill(c); rect(x, y, w, h, 10);
  noStroke(); fill(255); textSize(16); text(txt, x + 10, y + 10, w - 20, h - 20);
}

// --- LÓGICA DO JOGO ---
void montarJogo() {
  String[][] f, m, d;
  if (modo == 0) { f = faceisGeral; m = mediasGeral; d = dificeisGeral; }
  else { f = faceisInfantil; m = mediasInfantil; d = dificeisInfantil; }
  
  int[] rf = embaralhar(f.length), rm = embaralhar(m.length), rd = embaralhar(d.length);
  jogo[0] = f[rf[0]]; jogo[1] = f[rf[1]];
  jogo[2] = m[rm[0]]; jogo[3] = m[rm[1]];
  jogo[4] = d[rd[0]]; jogo[5] = d[rd[1]];
  carregarAlternativas();
}

int[] embaralhar(int n) {
  int[] a = new int[n]; for (int i=0; i<n; i++) a[i]=i;
  for (int i=0; i<n; i++) { int r = int(random(n)), t = a[i]; a[i] = a[r]; a[r] = t; }
  return a;
}

void carregarAlternativas() {
  int original = int(jogo[perguntaAtual][5]);
  String[] temp = new String[4]; for (int i=0; i<4; i++) temp[i] = jogo[perguntaAtual][i+1];
  int[] ord = {0, 1, 2, 3};
  for (int i=0; i<4; i++) { int r = int(random(4)), t = ord[i]; ord[i] = ord[r]; ord[r] = t; }
  for (int i=0; i<4; i++) {
    alternativas[i] = temp[ord[i]];
    if (ord[i] == original) respostaCorreta = i;
  }
}

void pararTudo() {
  relogioAtivo = false;
  somCarregado = ""; // Força o gerenciador a trocar o som
  if (somCena != null) somCena.stop();
}

void verificar() {
  if (respostaJogador == respostaCorreta) {
    premioAtual = valores[perguntaAtual]; perguntaAtual++;
    if (perguntaAtual >= 6) { 
      pararTudo();
      estado = 1; gerenciarSom("musicaVitoria.mp3", false); 
    } else {
      pararTudo();
      respondeu = false; selecionado = 0; carregarAlternativas(); tempoInicio = millis(); 
      gerenciarSom(modo == 0 ? "musicaGeral.mp3" : "musicaInfantil.mp3", true);
    }
  } else { 
    pararTudo();
    estado = 2; gerenciarSom("musicaDerrota.mp3", false); 
  }
}

void desenharFinal() {
  if (frameCount % 60 == 0) {
    String n = (estado == 1) ? (modo==0?"Thumb_Milhao.png":"Thumb_Infantil_Milhao.png") : 
               (estado == 2) ? (modo==0?"Thumb_Ganhou.png":"Thumb_Infantil_Ganhou.png") : (modo==0?"Thumb_Tempo.png":"Thumb_Infantil_Tempo.png");
    imgFundo = loadImage(n);
  }
  if (imgFundo != null) image(imgFundo, 0, 0, width, height);
  fill(0, 180); rect(150, 320, 500, 100, 20);
  fill(255); textAlign(CENTER, CENTER); textSize(24);
  text((estado==1?"Parabéns! 1 Milhão!":(estado==3?"Tempo Esgotado!":"Ganhou R$ "+premioAtual)), 400, 370);
  fill(200); rect(250, 450, 300, 80, 20); fill(0); text("REINICIAR", 400, 490);
}

void reiniciar() {
  pararTudo();
  estado = 5; perguntaAtual = 0; premioAtual = 0; respondeu = false; botaoEnter = false;
  imgFundo = loadImage("Thumb_Capa.png"); gerenciarSom("musicaCapa.mp3", true); System.gc();
}

void keyPressed() {
  if (estado == 5 && keyCode == ENTER) { botaoEnter = true; tempoClique = millis(); }
  else if (estado == 7) {
    if (keyCode == UP || keyCode == DOWN) opcaoMenu = 1 - opcaoMenu;
    if (keyCode == ENTER) { modo = opcaoMenu; montarJogo(); estado = 4; tempoContagem = millis(); }
  }
  else if (estado == 0 && !respondeu) {
    if (keyCode == LEFT) selecionado = 0; if (keyCode == RIGHT) selecionado = 1;
    if (keyCode == UP) selecionado = 2; if (keyCode == DOWN) selecionado = 3;
    if (keyCode == ENTER) { respondeu = true; respostaJogador = selecionado; tempoResposta = millis(); }
  }
  else if (estado != 0 && estado != 4 && estado != 6 && keyCode == ENTER) reiniciar();
}
