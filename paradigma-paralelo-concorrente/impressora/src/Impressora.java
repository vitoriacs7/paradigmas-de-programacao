public class Impressora extends Thread {

    private final Fila fila;
    private final int total;

    public Impressora(Fila fila, int total) {
        this.fila = fila;
        this.total = total;
    }

    @Override
    public void run() {
        try {
            for (int i = 0; i < total; i++) { // imprime até o total informado
                String doc = fila.remover();
                System.out.println("Imprimindo " + doc + "...");
                Thread.sleep(800); // simula a impressão: uma por vez
                System.out.println(" " + doc + " impresso!");
            }
            System.out.println("Todos os " + total + " documentos foram impressos.");
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
        }
    }
}