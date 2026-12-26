public class Documento extends Thread {

    private final Fila fila;
    private final int numero;

    public Documento(Fila fila, int numero) {
        this.fila = fila;
        this.numero = numero;
    }

    @Override 
    public void run() {
        try {
            Thread.sleep((long) (Math.random() * 1000)); // chegada em tempos diferentes
            fila.adicionar("Documento " + numero);
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
        }
    }
}