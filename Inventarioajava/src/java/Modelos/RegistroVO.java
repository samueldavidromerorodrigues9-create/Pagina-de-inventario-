package Modelos;

public class RegistroVO {
    private String nombre_completo;
    private String email;
    private String password;

    public RegistroVO(String nombre_completo, String email, String password) {
        this.nombre_completo = nombre_completo;
        this.email = email;
        this.password = password;
    }

    public RegistroVO() {
        this.nombre_completo = "";
        this.email = "";
        this.password = "";
    }

    public String getNombre_completo() {
        return nombre_completo;
    }

    public void setNombre_completo(String nombre_completo) {
        this.nombre_completo = nombre_completo;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }
}