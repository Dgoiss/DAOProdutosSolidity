// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract DAOProdutos {

    address public dono;

    mapping(address => bool) public ehDiretor;

    uint256 public totalPropostas;

    struct Proposta {
        uint256 id;
        string nome;
        string descricao;
        string fabricante;
        uint256 votosSim;
        uint256 votosNao;
        bool aprovada;
        bool executada;
    }
    event PropostaCriada(
    uint256 id,
    string nome,
    string fabricante
);
event VotoRegistrado(
    uint256 idProposta,
    address diretor,
    bool votoSim
);
event PropostaExecutada(
    uint256 idProposta
);
    mapping(uint256 => Proposta) public propostas;
 mapping(uint256 => mapping(address => bool)) public jaVotou;   
    constructor(
    address diretor1,
    address diretor2,
    address diretor3,
    address diretor4,
    address diretor5
) {
    dono = msg.sender;

    ehDiretor[diretor1] = true;
    ehDiretor[diretor2] = true;
    ehDiretor[diretor3] = true;
    ehDiretor[diretor4] = true;
    ehDiretor[diretor5] = true;
}
function criarProposta(
    string memory _nome,
    string memory _descricao,
    string memory _fabricante
) public {

    totalPropostas++;

    propostas[totalPropostas] = Proposta({
        id: totalPropostas,
        nome: _nome,
        descricao: _descricao,
        fabricante: _fabricante,
        votosSim: 0,
        votosNao: 0,
        aprovada: false,
        executada: false
    });
emit PropostaCriada(
    totalPropostas,
    _nome,
    _fabricante
);
}
function votar(uint256 _idProposta, bool votoSim) public {

    require(ehDiretor[msg.sender], "Apenas diretores podem votar");

    require(!jaVotou[_idProposta][msg.sender], "Voce ja votou");

    require(!propostas[_idProposta].executada, "Proposta encerrada");

    if(votoSim) {
        propostas[_idProposta].votosSim++;
    } else {
        propostas[_idProposta].votosNao++;
    }

    jaVotou[_idProposta][msg.sender] = true;
    emit VotoRegistrado(
    _idProposta,
    msg.sender,
    votoSim
);
}
function executarProposta(uint256 _idProposta) public {

    Proposta storage proposta = propostas[_idProposta];

    require(!proposta.executada, "Proposta ja executada");

    require(proposta.votosSim >= 3, "Ainda nao possui votos suficientes");

    proposta.aprovada = true;
    proposta.executada = true;
    emit PropostaExecutada(_idProposta);
}
}