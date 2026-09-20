/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Modelos;

/**
 *
 * @author kenny
 */
public class UsuarioVO {
    private String id;
    private String email;
    private String password_hash;
   
    
    public UsuarioVO(String  id, String email, String password_hash){
    
    this.id=id;
    this.email=email;
    this.password_hash=password_hash;
    
    
    }
    public UsuarioVO(){
    
    this.id="";
    this.email="";
    this.password_hash="";
    
    }

    public String getId() {
        return id;
    }

    public void setId(String id) {
        this.id = id;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPassword_hash() {
        return password_hash;
    }

    public void setPassword_hash(String password_hash) {
        this.password_hash = password_hash;
    }

   
}
