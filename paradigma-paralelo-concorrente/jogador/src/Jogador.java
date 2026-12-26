public class Jogador extends Thread {
    
    private final JogoDados jogo;
    private final int id;

    public Jogador(JogoDados jogo, int id) {
        this.jogo = jogo;
        this.id = id;
    }

    @Override 
    public void run() {
        while (!jogo.acabou()) {
            jogo.jogar(id);
            try {
                Thread.sleep(1000); // 1 rolagem por segundo
            } catch (InterruptedException e) {
                return;
            }
        }
    }
}