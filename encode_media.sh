#!/bin/bash
# Web-compressed copies of portfolio videos + poster frames.
S="/Volumes/MAR/Video Showcase"
O="$S/Web_Portfolio/media"
enc() { # src out orient
  local src="$1" out="$2" o="$3" crf="${4:-27}" vf
  if [ "$o" = V ]; then vf="scale=720:-2"; else vf="scale=1280:-2"; fi
  [ -f "$O/$out.mp4" ] || ffmpeg -v error -y -i "$src" -vf "$vf,fps=30" -c:v libx264 -preset slow -crf $crf -profile:v high -pix_fmt yuv420p -c:a aac -b:a 128k -ac 2 -movflags +faststart "$O/$out.mp4"
  ffmpeg -v error -y -ss 1.5 -i "$O/$out.mp4" -frames:v 1 -q:v 4 "$O/$out.jpg"
  echo "done $out"
}
enc "$S/Showcase_EstiloA/EstiloA_KineticUI_v2_SFX_Music.mp4" reel_a_v V 20
enc "$S/Showcase_EstiloA_H/EstiloA_KineticUI_Horizontal_SFX_Music.mp4" reel_a_h H 20
enc "$S/Showcase_EstiloB/EstiloB_DeviceMockup_v1_SFX_Music.mp4" reel_b_v V 20
enc "$S/Showcase_EstiloB_H/EstiloB_DeviceMockup_Horizontal_SFX_Music.mp4" reel_b_h H 20
enc "$S/Showcase_Instagram/04_Cinematic_Vertical/Showcase_Cinematic_Vertical_Preview_con_SFX_Music.mp4" reel_c_v V 20
enc "$S/Showcase_Instagram/04_Cinematic_Horizontal/Showcase_Cinematic_Horizontal_Preview_con_SFX_Music.mp4" reel_c_h H 20
enc "$S/Showcase_EstiloD/EstiloD_CursorZoom_v1_SFX_Music.mp4" reel_d_v V 20
enc "$S/Showcase_EstiloD_H/EstiloD_CursorZoom_Horizontal_SFX_Music.mp4" reel_d_h H 20
enc "$S/56 Exotica Paellas - AI Borinquen/1 Promo_ExoticPaellas_v1.mp4" exotic_promo V
enc "$S/56 Exotica Paellas - AI Borinquen/2 Testimonio_ExoticPaellas_v2.mp4" exotic_testimonio V
enc "$S/168 Good Neighbor Construction/OK_Build an ADU.mp4" goodneighbor_adu V
enc "$S/158 ScrubYorkie/ScrubYorkie_v1.mp4" scrubyorkie V
enc "$S/Re-edit/Ad1 sabias que_Reedit_V1.mp4" ad_sabias_que V
enc "$S/2 Why AI/2 Why AI_v2.mp4" why_ai V
enc "$S/Ghawk_v2.mp4" hawkins H
enc "$S/143 Ez Era/OK_EZEra_.mp4" ezera H
enc "$S/125 Link Builder/LinkBuilder_edit.mp4" linkbuilder H
enc "$S/Showcase_Instagram/01_Original_Vertical/Showcase_Original_Vertical_Preview_con_SFX_Music.mp4" reel_s_v V 20
enc "$S/Showcase_Instagram/01_Original_Horizontal/Showcase_Original_Horizontal_Preview_con_SFX_Music.mp4" reel_s_h H 20
enc "$S/Presentacion_Alex/Presentacion_Alex_ES_horizontal.mp4" about_es H 22
enc "$S/Presentacion_Alex/Presentacion_Alex_EN_horizontal.mp4" about_en H 22
ffmpeg -v error -y -ss 2.1 -i "$O/about_en.mp4" -frames:v 1 -q:v 4 "$O/about_en.jpg"  # poster once the headline is complete
rm -f "$O"/._*
du -sh "$O"
