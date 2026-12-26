import java.util.Random;

public class JogoDados {

    private static final int META = 20;
    private static final int NUM_JOGADORES = 3;

    private final int[] pontos = new int[NUM_JOGADORES];
    private final Random random = new Random();
    private boolean terminou = false;
    private int vencedor = -1;

    public synchronized void jogar(int id) { // sincronizado: so uma thread joga por vez, evitando condicao de corrida
        if (terminou) {
            return;
        }

        int dado = random.nextInt(6) + 1; // 1 a 6
        pontos[id] += dado;
        System.out.println("Jogador " + (id + 1) + " tirou " + dado + " (total: " + pontos[id] + ")");
        exibirPlacar();

        if (pontos[id] >= META) {
            terminou = true;
            vencedor = id;
        }
    }

    private void exibirPlacar() {
        StringBuilder sb = new StringBuilder("Placar -> ");
        for (int i = 0; i < NUM_JOGADORES; i++) {
            sb.append("J").append(i + 1).append(": ").append(pontos[i]);
            if (i < NUM_JOGADORES - 1) {
                sb.append(" | ");
            }
        }

        System.out.println(sb);
        System.out.println();
    }

    public synchronized boolean acabou() {
        return terminou;
    }

     public void iniciar() throws InterruptedException {
        Jogador[] jogadores = new Jogador[NUM_JOGADORES];
        for (int i = 0; i < NUM_JOGADORES; i++) {
            jogadores[i] = new Jogador(this, i);
            jogadores[i].start();
        }
        for (Jogador j : jogadores) {
            j.join();
        }
        System.out.println("=== FIM DE JOGO ===");
        System.out.println("Vencedor: Jogador " + (vencedor + 1) + " com " + pontos[vencedor] + " pontos!");
    }

    public static void main(String[] args) throws InterruptedException {
        new JogoDados().iniciar();
    }
}