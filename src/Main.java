import java.io.FileReader;

public class Main {

    public static void main(String[] args) {

        try {

            if (args.length == 0) {
                System.out.println("Usage: java Main <input-file>");
                return;
            }

            Lexer lexer = new Lexer(new FileReader(args[0]));

            parser p = new parser(lexer);

            p.parse();

            System.out.println("\nProgram parsed successfully.");

        } catch (Exception e) {
            e.printStackTrace();
        }

    }

}
