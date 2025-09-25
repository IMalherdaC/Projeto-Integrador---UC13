<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    String nomeJogador = request.getParameter("nome");
    String pontuacaoStr = request.getParameter("pontuacao");
    String nivelStr = request.getParameter("nivel");
    
    if (nomeJogador != null && pontuacaoStr != null && nivelStr != null) {
        try {
            int pontuacao = Integer.parseInt(pontuacaoStr);
            int nivel = Integer.parseInt(nivelStr);
            
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/jogo_educativo_db", "root", "");
            
            String sql = "INSERT INTO pontuacoes (nome_jogador, pontuacao, nivel_alcancado) VALUES (?, ?, ?)";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setString(1, nomeJogador);
            stmt.setInt(2, pontuacao);
            stmt.setInt(3, nivel);
            
            int resultado = stmt.executeUpdate();
            
            if (resultado > 0) {
                out.println("Pontuação salva com sucesso!");
            } else {
                out.println("Erro ao salvar pontuação.");
            }
            
            stmt.close();
            conn.close();
            
        } catch (Exception e) {
            out.println("Erro: " + e.getMessage());
        }
    } else {
        out.println("Parâmetros inválidos.");
    }
%>
