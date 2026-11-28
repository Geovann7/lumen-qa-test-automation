<?php
    session_start();
    include_once('conexao.php');

    header("Content-type:application/json;charset:utf-8");

    $retorno = [
        'status'   => 'nok',
        'mensagem' => '',
        'data'     => []
    ];

    if (!isset($_SESSION['usuario']['id'])) {
        $retorno['mensagem'] = 'Sessão inválida.';
        echo json_encode($retorno);
        exit;
    }

    $id       = $_SESSION['usuario']['id'];
    $nome     = trim($_POST['nome']     ?? '');
    $email    = trim($_POST['email']    ?? '');
    $telefone = trim($_POST['telefone'] ?? '');
    $senha    = trim($_POST['senha']    ?? '');   // vazio = não alterar
    //$observacao = trim($_POST['observacao'] ?? '');
    //$data_escolhida = trim($_POST['data_escolhida'] ?? '');

//if ($data_escolhida === '') {
   // $data_escolhida = null;
//}


    if ($nome === '' || $email === '') {
        $retorno['mensagem'] = 'Nome e e-mail são obrigatórios.';
        echo json_encode($retorno);
        exit;
    }

    try {

        if ($senha !== '') {
            // UPDATE cliente SET nome = ?, email = ?, telefone = ?, observacao = ?,  data_escolhida = ?, senha = ? WHERE id = ?
            // $stmt->bind_param("ssssssi", $nome, $email, $telefone, $observacao, $data_escolhida, $senha $id);
            $stmt = $conexao->prepare(
                "UPDATE cliente SET nome = ?, email = ?, telefone = ?, senha = ? WHERE id = ?"
            );
            $stmt->bind_param("ssssi", $nome, $email, $telefone, $senha, $id);
        } else {
            // UPDATE cliente SET nome = ?, email = ?, telefone = ?, observacao = ?, data_escolhida  WHERE id = ?
            // $stmt->bind_param("sssssi", $nome, $email, $telefone, $observacao, $data_escolhida $id);
            $stmt = $conexao->prepare(
                "UPDATE cliente SET nome = ?, email = ?, telefone = ? WHERE id = ?"
            );
            $stmt->bind_param("sssi", $nome, $email, $telefone, $id);
        }

        $stmt->execute();

        if ($stmt->affected_rows > 0) {
            $_SESSION['usuario']['nome']     = $nome;
            $_SESSION['usuario']['email']    = $email;
            $_SESSION['usuario']['telefone'] = $telefone;
            //$_SESSION['usuario']['observacao'] = $observacao;
            //$_SESSION['usuario']['data_escolhida'] = $data_escolhida;
            if ($senha !== '') $_SESSION['usuario']['senha'] = $senha;

            $retorno = [
                'status'   => 'ok',
                'mensagem' => 'Dados alterados com sucesso.',
            ];
        } else {
            $retorno['mensagem'] = 'Nenhuma alteração detectada.';
        }

        $stmt->close();

    } catch (Exception $e) {
        $retorno['mensagem'] = 'Erro interno ao salvar os dados.';
        error_log('[cliente_alterar] ' . $e->getMessage());
    }

    $conexao->close();
    echo json_encode($retorno);
?>
