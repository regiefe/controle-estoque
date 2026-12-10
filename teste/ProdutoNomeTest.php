<?php

use PHPUnit\Framework\TestCase;
require_once __DIR__ . '/../modelo/classes/Produto.php';

class ProdutoNomeTest extends TestCase {
    public function testObterNomeDoProduto() {
        $produto = new Produto("Teclado", 10);
        $this->assertEquals("Teclado", $produto->produto);
    }

    public function testObterDadosDoProduto() {
        $produto = new Produto("Mouse", 20);
        $dados = $produto->getData();
        $this->assertEquals("Mouse", $dados['produto']);
        $this->assertEquals(20, $produto->quantidade);
    }

    public function testAlterarNomeDoProduto() {
        $produto = new Produto("Monitor", 5);
        $produto->produto = "Monitor LED";
        $this->assertEquals("Monitor LED", $produto->produto);
    }
}
