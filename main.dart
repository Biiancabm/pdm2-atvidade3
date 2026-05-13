class Dependente {
  late String _nome;

  Dependente(String nome) {
    _nome = nome;
  }

  Map<String, dynamic> toJson() {
    return {"nome": _nome};
  }
}

class Funcionario {
  late String _nome;
  late List<Dependente> _dependentes;

  Funcionario(String nome, List<Dependente> dependentes) {
    _nome = nome;
    _dependentes = dependentes;
  }

  Map<String, dynamic> toJson() {
    return {
      "nome": _nome,
      "dependentes": _dependentes.map((d) => d.toJson()).toList(),
    };
  }
}

class EquipeProjeto {
  late String _nomeProjeto;
  late List<Funcionario> _funcionarios;

  EquipeProjeto(String nomeProjeto, List<Funcionario> funcionarios) {
    _nomeProjeto = nomeProjeto;
    _funcionarios = funcionarios;
  }

  Map<String, dynamic> toJson() {
    return {
      "nomeProjeto": _nomeProjeto,
      "funcionarios": _funcionarios.map((f) => f.toJson()).toList(),
    };
  }
}

void main() {
  Dependente d1 = Dependente("Carlos");
  Dependente d2 = Dependente("Ana");
  Dependente d3 = Dependente("Pedro");
  Dependente d4 = Dependente("Julia");

  Funcionario f1 = Funcionario("João", [d1, d2]);
  Funcionario f2 = Funcionario("Maria", [d3]);
  Funcionario f3 = Funcionario("Lucas", [d4]);

  List<Funcionario> funcionarios = [f1, f2, f3];

  EquipeProjeto equipe = EquipeProjeto("Sistema de Vendas", funcionarios);

  print(equipe.toJson());
}
