// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title CulturaEtiopia
 * @dev Registro de la biotecnologia culinaria etiope con validacion de rangos.
 * Serie: Sabores de Africa (2/54)
 */
contract CulturaEtiopia {

    struct Plato {
        string nombre;
        string ingredientes;
        string preparacion;
        uint256 diasFermentacion; // Rango logico: 0 a 7 dias
        uint256 nivelBerbere;     // Escala de intensidad: 0 a 10
        string tipoGrasa;         
        uint256 likes;
        uint256 dislikes;
    }

    mapping(uint256 => Plato) public registroCulinario;
    uint256 public totalRegistros;
    address public owner;

    constructor() {
        owner = msg.sender;
        // Registro inicial balanceado
        registrarPlato(
            "Doro Wat", 
            "Pollo, huevos, cebolla roja, Berbere, Niter Kibbeh.",
            "Caramelizar cebolla 4h, anadir Berbere y mantequilla, cocer pollo lentamente.",
            3, 
            9, 
            "Niter Kibbeh"
        );
    }

    /**
     * @dev Registra un plato validando que los parametros tecnicos sean realistas.
     */
    function registrarPlato(
        string memory _nombre, 
        string memory _ingredientes,
        string memory _preparacion,
        uint256 _fermentacion, 
        uint256 _berbere,
        string memory _grasa
    ) public {
        require(bytes(_nombre).length > 0, "Nombre requerido");
        
        // --- VALIDACIONES DE RANGO ---
        require(_fermentacion <= 7, "Fermentacion maxima: 7 dias");
        require(_berbere <= 10, "Escala Berbere: 0 a 10");
        // -----------------------------

        totalRegistros++;
        registroCulinario[totalRegistros] = Plato({
            nombre: _nombre,
            ingredientes: _ingredientes,
            preparacion: _preparacion,
            diasFermentacion: _fermentacion,
            nivelBerbere: _berbere,
            tipoGrasa: _grasa,
            likes: 0,
            dislikes: 0
        });
    }

    function darLike(uint256 _id) public {
        require(_id > 0 && _id <= totalRegistros, "ID invalido");
        registroCulinario[_id].likes++;
    }

    function darDislike(uint256 _id) public {
        require(_id > 0 && _id <= totalRegistros, "ID invalido");
        registroCulinario[_id].dislikes++;
    }

    function consultarPlato(uint256 _id) public view returns (
        string memory nombre,
        uint256 fermentacion,
        uint256 berbere,
        uint256 likes,
        uint256 dislikes
    ) {
        require(_id > 0 && _id <= totalRegistros, "ID inexistente");
        Plato storage p = registroCulinario[_id];
        return (p.nombre, p.diasFermentacion, p.nivelBerbere, p.likes, p.dislikes);
    }
}
