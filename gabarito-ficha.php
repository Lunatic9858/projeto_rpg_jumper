<?php
// ==========================================
// GABARITO DA AULA - LÓGICA PHP
// ==========================================

// 1. LÓGICA DE UPLOAD (AVATAR)
// Verifica se o arquivo foi enviado e se não houve erros de upload
if (isset($_FILES['avatar']) && $_FILES['avatar']['error'] === UPLOAD_ERR_OK) {
    $origem = $_FILES['avatar']['tmp_name'];
    $destino = 'avatar-atual.jpg'; // Sobrescreve sempre a mesma imagem
    
    // Move da pasta temporária para a pasta do projeto
    move_uploaded_file($origem, $destino);
}

// 2. LÓGICA DO DIÁRIO (GRAVAÇÃO DE TEXTO)
// Verifica se o formulário de texto foi enviado e não está vazio
if (isset($_POST['nova_missao']) && !empty(trim($_POST['nova_missao']))) {
    $nova_missao = htmlspecialchars($_POST['nova_missao']); // Proteção contra injeção HTML
    
    // Abre no modo Append (Adição)
    $ficheiro = fopen('diario.txt', 'a+');
    
    // Escreve o texto com quebra de linha no final (PHP_EOL garante a quebra correta no OS atual)
    fwrite($ficheiro, $nova_missao . PHP_EOL);
    
    // Fecha o arquivo para liberar memória
    fclose($ficheiro);
}
?>
<!DOCTYPE html>
<html lang="pt-PT">
<head>
    <meta charset="UTF-8">
    <title>Ficha do Herói - CodeForce</title>
    <style>
        body { font-family: 'Segoe UI', sans-serif; background-color: #1a1a1a; color: #fff; padding: 20px; }
        .ficha { display: flex; gap: 30px; background: #2d2d2d; padding: 20px; border: 2px solid #0948bd; border-radius: 10px; max-width: 800px; margin: 0 auto; }
        .avatar-box { flex: 1; text-align: center; }
        .avatar-img { width: 150px; height: 150px; border-radius: 50%; border: 3px solid #030303; object-fit: cover; }
        .dados-box { flex: 2; }
        .form-group { background: #333; padding: 15px; border-radius: 8px; margin-top: 20px; }
        input, textarea, button { width: 100%; margin-top: 10px; padding: 8px; border-radius: 5px; border: none; }
        button { background-color: #360a9c; color: white; cursor: pointer; font-weight: bold; }
        .diario-lista { background: #111; padding: 10px; border-radius: 5px; min-height: 100px; }
        .diario-lista li { color: #aaa; margin-bottom: 5px; list-style-type: square; }
    </style>
</head>
<body>

<div class="ficha">
    
    <div class="avatar-box">
        <img src="avatar-atual.jpg" alt="Avatar do Herói" class="avatar-img" onerror="this.src='https://via.placeholder.com/150/333/FFF?text=Sem+Foto'">
        
        <div class="form-group">
            <h3>Trocar Avatar</h3>
            <form action="" method="POST" enctype="multipart/form-data">
                <input type="file" name="avatar" accept="image/*" required>
                <button type="submit">Fazer Upload</button>
            </form>
        </div>
    </div>

    <div class="dados-box">
        <h1>Kael, o Destruidor</h1>
        <p>Classe: Guerreiro | Nível 15</p>

        <div class="form-group">
            <h3>Registar Nova Missão</h3>
            <form action="" method="POST">
                <textarea name="nova_missao" rows="3" placeholder="Escreva o que aconteceu hoje..." required></textarea>
                <button type="submit">Gravar no Diário</button>
            </form>
        </div>

        <h3>📖 Diário do Aventureiro</h3>
        <ul class="diario-lista">
            <?php
            // 3. EXIBIÇÃO DO DIÁRIO
            // Verifica se o arquivo existe antes de tentar ler para evitar alertas de erro do PHP
            if (file_exists('diario.txt')) {
                // file() lê o arquivo e joga cada linha como um item do array
                // As flags ignoram linhas vazias e quebras invisíveis
                $missoes = file('diario.txt', FILE_IGNORE_NEW_LINES | FILE_SKIP_EMPTY_LINES);
                
                foreach ($missoes as $linha) {
                    echo "<li>" . htmlspecialchars($linha) . "</li>";
                }
            } else {
                echo "<li>Nenhum registo encontrado. O diário está vazio.</li>";
            }
            ?>
        </ul>
    </div>

</div>

</body>
</html>