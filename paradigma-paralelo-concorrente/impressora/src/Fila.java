public class Fila {

    private final String[] docs;
    private int inicio = 0;
    private int fim = 0;
    private int qtd = 0;


    public Fila(int capacidade) {
       this.docs = new String[capacidade];
    }

    public synchronized void adicionar(String doc) throws InterruptedException {

        while (qtd == docs.length) { // fila cheia: espera abrir espaço
            wait();
        }

        docs[fim] = doc;
        fim = (fim  + 1) % docs.length;
        qtd++;
        System.out.println(">> " + doc + " entrou na fila (na fila: " + qtd + ")");
        notifyAll(); // avisa a impressora
    }


     public synchronized String remover() throws InterruptedException {
            
        while (qtd == 0) {
            wait(); // fila vazia: impressora espera chegar documento
        }

        String doc = docs[inicio];
        docs[inicio] = null;
        inicio = (inicio + 1) % docs.length;
        qtd--;
        notifyAll(); // avisa documentos esperando vaga
        return doc;
       }
}