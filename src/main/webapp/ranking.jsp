<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ranking - Jogo Educativo</title>
    <link rel="stylesheet" href="css/educational_app.css">
</head>
<body>
    <div class="game-container">
        <h1 class="game-title">🏆 Ranking de Pontuações</h1>
        
        <div class="ranking-container">
            <%
                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    Connection conn = DriverManager.getConnection(
                        "jdbc:mysql://localhost:3306/jogo_educativo_db", "root", "");
                    
                    String sql = "SELECT nome_jogador, pontuacao, nivel_alcancado, data_registro " +
                                "FROM pontuacoes ORDER BY pontuacao DESC LIMIT 10";
                    Statement stmt = conn.createStatement();
                    ResultSet rs = stmt.executeQuery(sql);
                    
                    int posicao = 1;
                    while (rs.next()) {
                        String nome = rs.getString("nome_jogador");
                        int pontuacao = rs.getInt("pontuacao");
                        int nivel = rs.getInt("nivel_alcancado");
                        Timestamp data = rs.getTimestamp("data_registro");
            %>
                        <div class="ranking-item">
                            <span class="posicao">#<%= posicao %></span>
                            <span class="nome"><%= nome %></span>
                            <span class="pontuacao"><%= pontuacao %> pts</span>
                            <span class="nivel">Nível <%= nivel %></span>
                            <span class="data"><%= data %></span>
                        </div>
            <%
                        posicao++;
                    }
                    
                    rs.close();
                    stmt.close();
                    conn.close();
                    
                } catch (Exception e) {
                    out.println("<p>Erro ao carregar ranking: " + e.getMessage() + "</p>");
                }
            %>
        </div>
        
        <div class="game-controls">
            <a href="index.jsp" class="game-btn primary">
                <i class="fas fa-arrow-left"></i>
                Voltar ao Jogo
            </a>
        </div>
    </div>
</body>
</html>
