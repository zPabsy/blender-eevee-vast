# Headless Blender for EEVEE renders on rented GPUs (vast.ai). NVIDIA_DRIVER_CAPABILITIES=all makes the NVIDIA runtime
# mount the EGL/OpenGL driver: EEVEE needs OpenGL, not only CUDA. No project files in here: those are sent per render.
FROM nvidia/cuda:12.4.1-base-ubuntu22.04
ENV DEBIAN_FRONTEND=noninteractive NVIDIA_DRIVER_CAPABILITIES=all
RUN apt-get update && apt-get install -y --no-install-recommends libegl1 libgl1 libglu1-mesa libxi6 libxxf86vm1 libxfixes3 \
    libxrender1 libxkbcommon0 libxkbcommon-x11-0 libsm6 libice6 libx11-6 libxext6 ffmpeg xz-utils wget curl ca-certificates \
    && rm -rf /var/lib/apt/lists/*
ARG BLENDER=4.2.23
RUN wget -q https://download.blender.org/release/Blender${BLENDER%.*}/blender-${BLENDER}-linux-x64.tar.xz -O /tmp/b.txz \
    && tar -C /root -xf /tmp/b.txz && mv /root/blender-${BLENDER}-linux-x64 /root/blender && rm /tmp/b.txz
# meadow_2 by Sergej Majboroda, Poly Haven, CC0
RUN mkdir -p /root/kit/assets/hdri \
    && wget -q https://dl.polyhaven.org/file/ph-assets/HDRIs/exr/8k/meadow_2_8k.exr -O /root/kit/assets/hdri/meadow_2_8k.exr
