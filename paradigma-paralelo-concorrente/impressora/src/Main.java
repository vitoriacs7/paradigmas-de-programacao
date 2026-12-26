import java.util.Scanner;

public class Main {
    public static void main(String[] args) throws InterruptedException {

        Scanner sc = new Scanner(System.in);
        System.out.print("Quantidade de documentos a imprimir: ");
        int total = sc.nextInt();

        Fila fila = new Fila(5); // vetor com capacidade 5

        Impressora impressora = new Impressora(fila, total);
        impressora.start();

        Documento[] docs = new Documento[total];
        for (int i = 0; i < total; i++) {
            docs[i] = new Documento(fila, i + 1);
            docs[i].start();
        }

        for (Documento d : docs){
            d.join();
            impressora.join();
            sc.close();
        }

    }
}