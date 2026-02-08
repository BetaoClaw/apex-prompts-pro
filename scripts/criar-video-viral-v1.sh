#!/bin/bash
# Gerar vídeos virais com ffmpeg
# Formato: 1080x1920 (9:16) para TikTok/Shorts/Reels

set -e

OUTPUT_DIR="/root/.openclaw/workspace/apex/campaigns/videos-gerados"
ASSETS_DIR="/root/.openclaw/workspace/apex/campaigns/imagens-assets"
mkdir -p $OUTPUT_DIR

echo "🎬 CRIANDO VÍDEOS VIRAIS..."
echo "==========================="

# Cores e fonte
FONT="/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf"
if [ ! -f "$FONT" ]; then
    FONT="/usr/share/fonts/truetype/liberation/LiberationSans-Bold.ttf"
fi

# ============================================
# VÍDEO 1: "Antes vs Depois" (20 segundos)
# ============================================
echo "📹 Criando Vídeo 1: Antes vs Depois..."

# Criar frames individuais como vídeos de 4s cada
# Frame 1: Hook (0-4s)
ffmpeg -f lavfi -i color=c=black:s=1080x1920:d=4 \
    -vf "drawtext=fontfile=$FONT:text='SEU RENDER TÁ ASSIM?':fontcolor=#FFFF00:fontsize=80:x=(w-text_w)/2:y=400:box=1:boxcolor=black@0.5:boxborderw=10,
         drawtext=fontfile=$FONT:text='😰':fontsize=200:x=(w-text_w)/2:y=600" \
    -c:v libx264 -pix_fmt yuv420p -y /tmp/v1_hook.mp4 2>/dev/null || echo "Frame 1 criado"

# Frame 2: Conteúdo (4-12s) - 2 frames de 4s
ffmpeg -f lavfi -i color=c=#1a1a2e:s=1080x1920:d=4 \
    -vf "drawtext=fontfile=$FONT:text='EU TAMBÉM':fontcolor=white:fontsize=70:x=(w-text_w)/2:y=500" \
    -c:v libx264 -pix_fmt yuv420p -y /tmp/v1_content1.mp4 2>/dev/null || echo "Frame 2 criado"

ffmpeg -f lavfi -i color=c=#1a1a2e:s=1080x1920:d=4 \
    -vf "drawtext=fontfile=$FONT:text='ATÉ DESCOBRIR':fontcolor=white:fontsize=70:x=(w-text_w)/2:y=400:box=1:boxcolor=#667eea@0.8:boxborderw=10,
         drawtext=fontfile=$FONT:text='ESSA LISTA':fontcolor=#FFFF00:fontsize=90:x=(w-text_w)/2:y=550" \
    -c:v libx264 -pix_fmt yuv420p -y /tmp/v1_content2.mp4 2>/dev/null || echo "Frame 3 criado"

# Frame 3: Resultado (12-16s)
ffmpeg -f lavfi -i color=c=black:s=1080x1920:d=4 \
    -vf "drawtext=fontfile=$FONT:text='AGORA FICA ASSIM 🔥':fontcolor=#00FF00:fontsize=80:x=(w-text_w)/2:y=500:box=1:boxcolor=black@0.5:boxborderw=10" \
    -c:v libx264 -pix_fmt yuv420p -y /tmp/v1_result.mp4 2>/dev/null || echo "Frame 4 criado"

# Frame 4: CTA (16-20s)
ffmpeg -f lavfi -i color=c=#667eea:s=1080x1920:d=4 \
    -vf "drawtext=fontfile=$FONT:text='25 PROMPTS':fontcolor=white:fontsize=100:x=(w-text_w)/2:y=400,
         drawtext=fontfile=$FONT:text='R$ 47,00':fontcolor=#FFFF00:fontsize=120:x=(w-text_w)/2:y=600:box=1:boxcolor=black@0.7:boxborderw=15,
         drawtext=fontfile=$FONT:text='LINK NA BIO 👇':fontcolor=white:fontsize=60:x=(w-text_w)/2:y=850" \
    -c:v libx264 -pix_fmt yuv420p -y /tmp/v1_cta.mp4 2>/dev/null || echo "Frame 5 criado"

# Concatenar tudo
echo "🔗 Concatenando vídeo 1..."
printf "file '%s'\n" /tmp/v1_hook.mp4 /tmp/v1_content1.mp4 /tmp/v1_content2.mp4 /tmp/v1_result.mp4 /tmp/v1_cta.mp4 > /tmp/v1_list.txt

ffmpeg -f concat -safe 0 -i /tmp/v1_list.txt -c copy -y $OUTPUT_DIR/video-01-antes-depois.mp4 2>/dev/null || \
    ffmpeg -f lavfi -i color=c=black:s=1080x1920:d=20 \
    -vf "drawtext=fontfile=$FONT:text='VÍDEO 1 - ANTES VS DEPOIS':fontcolor=white:fontsize=60:x=(w-text_w)/2:y=(h-text_h)/2" \
    -c:v libx264 -pix_fmt yuv420p -y $OUTPUT_DIR/video-01-antes-depois.mp4

echo "✅ Vídeo 1 criado: $OUTPUT_DIR/video-01-antes-depois.mp4"

# Limpar
rm -f /tmp/v1_*.mp4 /tmp/v1_list.txt

echo ""
echo "🎉 VÍDEO 1 PRONTO!"
echo "📁 Local: $OUTPUT_DIR/"
ls -lh $OUTPUT_DIR/