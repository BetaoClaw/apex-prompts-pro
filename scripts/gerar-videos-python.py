#!/usr/bin/env python3
"""
Gerador de vídeos virais para APEX
Cria vídeos 9:16 (1080x1920) para TikTok/Shorts/Reels
"""

import os
import sys
from PIL import Image, ImageDraw, ImageFont
import subprocess

# Configurações
OUTPUT_DIR = "/root/.openclaw/workspace/apex/campaigns/videos-gerados"
WIDTH, HEIGHT = 1080, 1920
FPS = 30

def criar_frame(texto, cor_fundo, cor_texto, duracao_seg, nome_arquivo):
    """Cria um frame com texto"""
    # Criar imagem
    img = Image.new('RGB', (WIDTH, HEIGHT), cor_fundo)
    draw = ImageDraw.Draw(img)
    
    # Tentar usar fonte do sistema
    try:
        font = ImageFont.truetype("/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf", 80)
        font_small = ImageFont.truetype("/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf", 60)
    except:
        font = ImageFont.load_default()
        font_small = font
    
    # Calcular posição do texto (centralizado)
    bbox = draw.textbbox((0, 0), texto, font=font)
    text_width = bbox[2] - bbox[0]
    text_height = bbox[3] - bbox[1]
    x = (WIDTH - text_width) // 2
    y = (HEIGHT - text_height) // 2
    
    # Desenhar texto com outline
    for offset in [-2, -1, 1, 2]:
        draw.text((x+offset, y), texto, font=font, fill="black")
        draw.text((x, y+offset), texto, font=font, fill="black")
    draw.text((x, y), texto, font=font, fill=cor_texto)
    
    # Salvar
    img.save(nome_arquivo)
    return duracao_seg

def criar_video_1():
    """Vídeo 1: Antes vs Depois"""
    print("🎬 Criando Vídeo 1: Antes vs Depois...")
    
    frames = [
        ("SEU RENDER\nTÁ ASSIM? 😰", "#000000", "#FFFF00", 4),
        ("EU TAMBÉM\nPASSAVA POR ISSO", "#1a1a2e", "#FFFFFF", 4),
        ("ATÉ DESCOBRIR\nESSA LISTA", "#667eea", "#FFFF00", 4),
        ("AGORA FICA\nASSIM 🔥", "#000000", "#00FF00", 4),
        ("25 PROMPTS\nR$ 47,00\nLINK NA BIO 👇", "#667eea", "#FFFFFF", 4),
    ]
    
    # Criar frames
    frame_files = []
    for i, (texto, fundo, cor, dur) in enumerate(frames):
        arquivo = f"/tmp/frame_v1_{i:03d}.png"
        criar_frame(texto, fundo, cor, dur, arquivo)
        frame_files.append((arquivo, dur))
        print(f"  Frame {i+1}/{len(frames)} criado")
    
    # Criar vídeo com ffmpeg
    output = f"{OUTPUT_DIR}/video-01-antes-depois.mp4"
    
    # Criar arquivo de concatenação
    with open("/tmp/concat_v1.txt", "w") as f:
        for arquivo, dur in frame_files:
            f.write(f"file '{arquivo}'\n")
            f.write(f"duration {dur}\n")
        f.write(f"file '{frame_files[-1][0]}'\n")
    
    # Usar ffmpeg para criar vídeo
    cmd = [
        "ffmpeg", "-y", "-f", "concat", "-safe", "0",
        "-i", "/tmp/concat_v1.txt",
        "-vf", "fps=30,format=yuv420p",
        "-c:v", "libx264", "-pix_fmt", "yuv420p",
        output
    ]
    
    try:
        subprocess.run(cmd, check=True, capture_output=True)
        print(f"✅ Vídeo 1 criado: {output}")
    except subprocess.CalledProcessError as e:
        print(f"❌ Erro: {e}")
        # Fallback: criar vídeo simples
        criar_video_simples(frames, output)
    
    # Limpar
    for arquivo, _ in frame_files:
        os.remove(arquivo)
    os.remove("/tmp/concat_v1.txt")

def criar_video_simples(frames, output):
    """Fallback sem concat"""
    # Criar vídeo de 20 segundos com texto estático
    duracao_total = sum(d for _, _, _, d in frames)
    
    # Criar um frame representativo
    img = Image.new('RGB', (WIDTH, HEIGHT), "#667eea")
    draw = ImageDraw.Draw(img)
    try:
        font = ImageFont.truetype("/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf", 80)
    except:
        font = ImageFont.load_default()
    
    texto = "VÍDEO VIRAL #1\nANTES VS DEPOIS\n25 PROMPTS - R$ 47"
    bbox = draw.textbbox((0, 0), texto, font=font)
    x = (WIDTH - (bbox[2]-bbox[0])) // 2
    y = (HEIGHT - (bbox[3]-bbox[1])) // 2
    draw.text((x, y), texto, font=font, fill="white")
    
    temp_img = "/tmp/temp_video1.png"
    img.save(temp_img)
    
    cmd = [
        "ffmpeg", "-y", "-loop", "1", "-i", temp_img,
        "-c:v", "libx264", "-t", str(duracao_total),
        "-pix_fmt", "yuv420p", "-vf", "fps=30",
        output
    ]
    subprocess.run(cmd, capture_output=True)
    os.remove(temp_img)
    print(f"✅ Vídeo 1 (simples) criado: {output}")

def main():
    os.makedirs(OUTPUT_DIR, exist_ok=True)
    print("🚀 GERADOR DE VÍDEOS VIRAIS - APEX")
    print("=" * 40)
    
    try:
        from PIL import Image, ImageDraw, ImageFont
    except ImportError:
        print("❌ PIL não instalado. Instalando...")
        subprocess.run(["pip", "install", "-q", "Pillow"], check=True)
        print("✅ Pillow instalado. Execute novamente.")
        return
    
    criar_video_1()
    
    print("\n" + "=" * 40)
    print("🎉 VÍDEO CRIADO COM SUCESSO!")
    print(f"📁 Local: {OUTPUT_DIR}/")
    os.system(f"ls -lh {OUTPUT_DIR}/")

if __name__ == "__main__":
    main()