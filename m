Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975663;
	b=BocRoYtnmynSXQ6HQSDFeNRtOMzmC4+VbkENDxq+/wzMHfs3ldWUFHA8Sz17LnpUY7eY
	 t/cyK5aq6lTUz5hR0d6tnxkLLJNtZGCX0txe3/IseLw7w/N/tiTJTA0i98zeJ3YPmC8wM
	 V7y3dAX6xchgubc52oaLOxrp52IYfRMAPbivPIDHIsTTEeRfZ3tzmiZuR3zT19cnsDK5C
	 Qd1OhfHrqGAFCVA+S9ciCO05QLDnd6QtuL0uLQ9lXBd9gYFUfumkyMiRyUVa+XZqhdfEm
	 NxCEY4tB5hAhQlF2woMHOyVc8tVDaTJnHW0cEQPgljpFQYjwq+ulh8GvuDEtNBqSCMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=VB5bBrVvNVapfYAfkkAr7UxhWjkZZLFqqWRzKsru7Go=;
	b=B0SQuSe/Np5jsN+mZwjcJ55GJh8e7kYhy/onFQ4lgpP3sbpNh2yNZOxdsYmm4kX8cNn+
	 2Gjg1E5cHS0RF+BcTFHt183QEukcodNkkXNHAf2GXItz5w7CMfbFJhEx/TP5Mpork5zzt
	 b+TdGy/BxHN7DLOLFVuLiQ+kgWy9e2nD7VoLsgYC+okmmJsfJylriZX5zJFn5kWLXSmv3
	 Q1IPUYDLWbyldzzzL7Rq5XSFRDD4/2d6rEeC4tjdyDX+nyA4xHT8t+LxfMUvh3u8GNSYu
	 5ufQk7pyy0F98V825HVIjjJFA6qnov2PWVyUsaX53YeLzi2W3gjx9rwBvM9iUeBNYMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iH3E6DNi;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BE5B606A325
	for <linux-staging@lists.linux.dev>; Sun, 29 Nov 2026 18:07:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BE5B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iH3E6DNi
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c50aaad19fbso1034457366b.0
        for <linux-staging@lists.linux.dev>; Sun, 29 Nov 2026 10:07:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795975661; x=1796580461; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VB5bBrVvNVapfYAfkkAr7UxhWjkZZLFqqWRzKsru7Go=;
        b=iH3E6DNi8YN2wRFlti8VVkfgyhRAHk+WnuEd8qW3iBmMNYfpM7fRoNpveHNhun6Njr
         MjEq4VIkVh9X/yDcngzrIECWO/ZnCBAdTsxARHVyl0pvwJh9RkTMz6MUeHHFXbPjzuH6
         9ZxwXMkZnI7GX3V0OPL6Zza8OUYP5n17xPaqbrzDPdy/UNQT/d0He6ZIHsoUqRkG9orF
         bCNpTBOvCSDtSkppiwskz0AVgTWm6cE/+EWhz5qN3LbY5a2zphQEBOi0a0CYKUDMMaSm
         /Xfy3UykiM45gT1EQrts7FkBW1SP6WiyZA4jQv2GbQAwkCn4yala3YaxdtmiSLSrQM7i
         pg9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795975661; x=1796580461;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VB5bBrVvNVapfYAfkkAr7UxhWjkZZLFqqWRzKsru7Go=;
        b=sTiTZ9fEwpxEb14PJdqsjx1Tk1Y3nEFR1hZJfpWnaI0IZNpLnJYDAZyc8BMPlhwK5U
         mEC1BXGPds/PhuN05omQfZVFCkPcbcIX03d+YXrqdnK5HPiIp+Ak4k9WkxIbWS+YX5bP
         ombA+K1KFT2BwXJek9W3gNGGXOHieRuO5FyW5rpSSCSWiKY0N9BlKJY+T8ReJU0FMS+G
         sIcX8JNIqj1M0Ji2am2DSeG1qDLDPx7Tk5l9R1nMUTI2etAiXioxevUyNSDNpR9IbR9R
         3ntbY+vxAExr+TEevKKIHwgYqQFJohUYvXgRnDSPClPvkda1CEyslhDae3k0aTCIo4z0
         Sqpg==
X-Forwarded-Encrypted: i=1; AL+hErGsxcgLJRxfZ2ai3P7ZIqzw4N4hZN+tsnwG1L0Rf4Qw9yVpzjvDl8yZIPrwJWhTTVemRxqFUujAzfBxcBOM@lists.linux.dev
X-Gm-Message-State: APuU4Z8Fj0gGy6RMveHST4EOtgl+d1mOipOoHZYA09WsPGve3/mzzcuE
	lLAfDX6MoSb19GReDG5THeK/5H5evcHrTCzrIJEuz0otLZXnkMUEn1wE
X-Gm-Gg: AZFdTZfctMpmBa36he5is6nzrOv9AFBnj+BNQe7Ctj3HFe75XfAFexxLXJf/NAu+1D3
	AnNXvmCZbJOr2/E1yZblFrLOKn6zD2vcupzmSNJ1de7AmPSc6USe3E2HM1x2aCxjfW9xRSvkgIp
	UPcy7GZUEqPD5X+/e/yXN01PDQb98M+UpH7IpTeUqw5fibL9gGbcxN0qeG3Ln4wQdNcRGIJcu/m
	6WfG6EIeXhYcOU1nP12rQywqzDmVp/67CO+45fXfOl+EAr0Xro0ikxzq/b794aEmLl73zjHnWdp
	PKXsxrzqDXRi1vH727aRgABJnPVT4dvWGaxRM+U9yCEMtbKCZQGQ1DeQsZUUU6pTv+PjQWaKsGz
	UW31tKklxDsSAbOWLEdIXXQZWuzu7yWDUVjavaIO/NFkl0xTAaEo2rpeHEBH8o03kC42jVQTjZp
	LUDkd2B6wYtmUT1+iudpOiBdMuCiTQB7NRxSlmd4ShEueViN7kS7JQyAL2zAfYrQyDZcLlob9WN
	Ecm75v1lVYbbi+IZUmi4UyDAb50TixS/4YX41XAFuQKMMggBZNkjNBytLm8VUp5CeSRWgLEMuQW
	VeEdmAlnUD/ntGjw6bQOnbND7pHhdDvXz9FBel+Ne+GNFP0otnAFUTMCeL/RIRV1fYOLpghfyTJ
	8vucVThkZUA==
X-Received: by 2002:a17:907:6e90:b0:c2d:fade:e089 with SMTP id a640c23a62f3a-c513a1e6bcemr2458268166b.0.1795975660783;
        Sun, 29 Nov 2026 10:07:40 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1061518266b.37.2026.11.29.10.07.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:07:40 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Sowjanya Komatineni <skomatineni@nvidia.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Mikko Perttunen <mperttunen@nvidia.com>
Cc: linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-staging@lists.linux.dev
Subject: [PATCH v2 00/15] tegra-video: Convert to media-centric pipe
Date: Sun, 29 Nov 2026 20:07:07 +0200
Message-ID: <20261129180722.142186-1-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A minimal set of changes required to convert video-centric pipe into
media-centric. I know that moving to /media should be last commit,
but it may be beneficial to keep this history in the /media subsystem,
instead of leaving it in staging.

All changes were tested on:

LG Optimus Vu (P895) Tegra30 device:
 - MT9M114 front sensor with complex topology and irregular pad mapping
 - IMX111 rear sensor which has simple pixel array and a single pad

ASUS Transformer TF701T Tegra114 device:
 - same MT9M114 front sensor
 - OV5693 rear sensor which has simple pixel array and a single pad

Nvidia Tegra Note 7 (P1988) Tegra114 device:
 - OV5693 rear sensor

They all work and produce images.

---
Changes in v2:

- added VIDEO_V4L2_SUBDEV_API selection
- fixed video device and tpg channels remaining if
  v4l2_device_register_subdev_nodes() fails
- restore vidioc_enum_input(), vidioc_g_input(), vidioc_s_input()
- dropping bitmap entirely was switched to using it to sync
  VI and CSI/VIP bridge formats
- tegra_channel_update_gangports() moved from
  tegra_channel_set_subdev_active_fmt() into tegra_channel_init()
- switch to defining v4l2_frmsize_stepwise as part of VI SoC
  instead of filling it via vi_fmt_align()
- restored and fixed tegra_get_format_by_fourcc() logic, it
  matched only first instance of pixelformat, though it may not be
  supported
- updated tegra_channel_enum_framesizes() to use v4l2_frmsize_stepwise
  from VI SoC
- upgraded __tegra_channel_try_format() to accept and fill
  tegra_video_format struct
- changed to tegra_channel_enum_format() dropped
- updated tegra_channel_link_validate() logic to use active format from
  tegra_vi_channel struct
- in tegra_v4l2_dev_notify() use parsing of media tree to get video
  device instead of blindly v4l2_get_subdev_hostdata() from subdev
- in tegra_channel_get_remote_csi_subdev() added tegra_csi_tpg_ops check
- updated tegra_csi_enum_bus_code() and tegra_vip_enum_bus_code() logic
---

Jonas Schwöbel (1):
  media: tegra-video: vi: Match fourcc against channel format bitmap

Svyatoslav Ryhel (14):
  staging: media: tegra-video: Move driver to media/platform/nvidia
  media: tegra-video: vi: Drop controls consolidation into VI device
  media: tegra-video: vi: Expose all sub-devices in the pipeline
  media: tegra-video: vi: Drop subdevice passthrough and input ioctls
  media: tegra-video: vi: Build bitmap of formats compatible with
    CSI/VIP instead of source
  media: tegra-video: Expose SoC stepwise frame size limits
  media: tegra-video: vi: Report stepwise frame sizes instead of
    querying subdev
  media: tegra-video: vi: Configure capture format locally without
    subdev calls
  media: tegra-video: vi: Implement link_validate for video entity
  media: tegra-video: video: Resolve video device via media graph on
    notifications
  media: tegra-video: Remove remote source subdev helper
  media: tegra-video: csi: Scope pad and state ops to TPG mode
  media: tegra-video: csi: Add pad and media operations for own CSI
    channels
  media: tegra-video: vip: Add pad and media operations for VIP

 MAINTAINERS                                   |   2 +-
 drivers/media/platform/nvidia/Kconfig         |   2 +
 drivers/media/platform/nvidia/Makefile        |   1 +
 .../platform/nvidia}/tegra-video/Kconfig      |   1 +
 .../platform/nvidia}/tegra-video/Makefile     |   0
 .../platform/nvidia}/tegra-video/csi.c        | 299 +++++++---
 .../platform/nvidia}/tegra-video/csi.h        |   0
 .../platform/nvidia}/tegra-video/tegra20.c    |  10 +
 .../platform/nvidia}/tegra-video/tegra210.c   |  10 +
 .../platform/nvidia}/tegra-video/vi.c         | 548 +++---------------
 .../platform/nvidia}/tegra-video/vi.h         |   4 +-
 .../platform/nvidia}/tegra-video/video.c      |  74 ++-
 .../platform/nvidia}/tegra-video/video.h      |   0
 .../platform/nvidia}/tegra-video/vip.c        |  94 ++-
 .../platform/nvidia}/tegra-video/vip.h        |   0
 drivers/staging/media/Kconfig                 |   2 -
 drivers/staging/media/Makefile                |   1 -
 drivers/staging/media/tegra-video/TODO        |   5 -
 18 files changed, 495 insertions(+), 558 deletions(-)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/Kconfig (94%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/Makefile (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/csi.c (75%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/csi.h (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/tegra20.c (99%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/tegra210.c (99%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/vi.c (74%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/vi.h (99%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/video.c (78%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/video.h (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/vip.c (72%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/vip.h (100%)
 delete mode 100644 drivers/staging/media/tegra-video/TODO

-- 
2.53.0

