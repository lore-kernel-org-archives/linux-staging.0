Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975664;
	b=TplBFNaybEZ4vP2q2m/y3RGNz9fS1rn701VKnurCtEj8hnCk/tWrkYwOIJ5/kTEkpqgZ
	 yG168w8SzrLg7bKtpUBPw/UNtv9dLyKFj09RndDDZLQ40SfD3FfH/QO3SuUCL0JD42Qkq
	 b0i9Vsdcj51HOARU081Jy+maUgD6IRyj00dh9OhXhUWukQe2+z8NBWGbDcIz5JbF92l8J
	 saHvprKNR2rEBHL0D9evQFKS/UnEZ6TbHIcrLKmwrf+kjkgXLrVCz25eB+u0fPGgFJr3u
	 uc7afFCsggX4m/6IHzJJgK+52aOLAF7ZAxigcLIYQvEX082QAwQ1ThvrFmCYiswroiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jigba1Hy7laigbgp/1/C28m2QNou8LeBmX6YoWUMjLA=;
	b=MvxHx+e+CQB2iSkRSMiXmvvuNDNycaA2IgOlYdOm/2ANFJk/sBRiWD4iaJRFqJZfJuin
	 le4KZTFKTcLUTZ4wDWTygrPcoO0/xVNTQbxQJZ9475w0JtB0MqM7sh5+h5v1kCJVl5SV0
	 CbUDbi7eiT8ZM9l2N92xktlUK6Q4fPf+HMChPTcSjFp3kQIkofUWLlRFPa06IcKT4Kl/Y
	 DWDtUUzCieNoe8VU4Xl/o4RCjbfIhSARAHkrnvKmcGO5gMhy2E+BSiRNN0z9hGi980eu4
	 r5FmYvMvMKzlWrbbmv7g+pPVtjW2BIPe/H/S5y7ZcO5+o9ixTAUJM3+JmFK9927OiLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uIxl6nmF;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7C52606A335
	for <linux-staging@lists.linux.dev>; Sun, 29 Nov 2026 18:07:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7C52606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uIxl6nmF
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c40e30c26a4so1888865366b.0
        for <linux-staging@lists.linux.dev>; Sun, 29 Nov 2026 10:07:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795975662; x=1796580462; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jigba1Hy7laigbgp/1/C28m2QNou8LeBmX6YoWUMjLA=;
        b=uIxl6nmFf85WrlqOi83oOuvp2bcTB6Cu4WJp+H/3RAL5eWre4+lmXd8Jq7R4yC0+9Z
         irt1eZY5JH8pHozuawkOup2zQrulKp+fN5NQr3GJ4w41LVZzHuofz+HePz8HwiDiI62d
         KtKCcOUKeymTDVHmRi7HFt+C0SxlpNvew4IPgMe6PpsDMqOuJkzUyAJeJ1NY2FjTtoFz
         NIbF2DPmFBL6aRpFWEl3XtF9Wd2oMo9KuiHPdSSgVlSAAuvXf7xuoRwQiSX61aJ1OZPI
         7uWtVY1rFQlsv+1A7QVo/D+w7/0hrQ7THMD/0/Zcagp5+kyBCyDHwMPAhX7lfxJ+SK/B
         BeAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795975662; x=1796580462;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jigba1Hy7laigbgp/1/C28m2QNou8LeBmX6YoWUMjLA=;
        b=ylEHrk9YWuhUiHvRpkDnJ3MKrSi6iR6MEYGF5TTkZJw0NLJSknaglhtYadU5WGVTOB
         cahG5ozpmQHx7OEDUD0Hho5pBnNYOjkgv9fVV+fXWAB0hvCCmk+qPLoXi5KPLSKi+tDJ
         kwAD9smVcuCPMrheH9ONZNRpW6b6u+CS3aUOacysB3O21Ky8hu0tEGUVcJIQ/u3dy1ql
         qWNlp+wQDzpDWNRGZk7ux7iQYnIErtP71Sg2sdPXYXGZtR4HceMoOECk50J+JuDlq3IP
         XcW4NTCB5C5uL3lM7+pfmTa2JTTf9UzX0uy+dZhn+a5L7NbYn3vGiYAj1/6O6OEcQN+X
         O1PQ==
X-Forwarded-Encrypted: i=1; AL+hErFMaKz9MNlMczqpTb8pZoiS2CSxThDXTbTrPSJKNqnhHE4aqBs6N9RFKjXicyEKRtbxDdWPb86akmHpQDiJ@lists.linux.dev
X-Gm-Message-State: APuU4Z/Fs9oRSr+D7mc7GDXIkid0wORVxDHHObqkbbvy3JVHaiCOVgIX
	5xxhv1/AXoDa6cf4KOkSBIN7wJ4zlpkX/Kou7a5CZCR3L21vhse4ZHvQ
X-Gm-Gg: AZFdTZcsth2C+45mGZ/lo14LQJ5kh4286SvPHZrxb82YHGHIdHlcXzVKFFOdvF71p86
	yKfpcABTSwX/SxO4zywAPSkdZT/cPnneRgDhcw7AZc8ciO0J7j4WjnzwEIXgLlwC/InOz+q4J7q
	mTwBVOIfBNpXllAB3vqwnB+DN6dXyAOhX0pf/BtX9unJV12kKTCfHUF1XM8dMz3TE4gh3pOxxd4
	h1BT3zV67NMGZltwifyTT7cnHtq6mas0xGmDgiNuZLUOywdiQKGNaCE3ZPNLZPr3EYr6v0/FgXT
	P4vksugcTJ2dadte6crtHcRZFLM+mSoyw0fl2cZhW9vh9C/mwvPSnCfoAQAamRnWZVDG7/WrpLy
	me4oPMD1KleJ+u9KNqw3aDwPDs8Tc46l7GbniBFWtEAI/HF2SRQJC8CP7umOxAYMvEEnrFYJkBX
	qM7tiGvcjxfd3K5gfFsXH6TfzjXdctkJ8OgIaVQfBjljso1CBiITc/JmYQI1LpQg2Zk3lbNtGfg
	gkYGvFkFINRVhB1oabkdgsgBhbVEeq+3AUkpn2n6tSYmJzVqkyGSBoHwftyx0x0k/0c0FwCLkcp
	wUjC/tJOoOLgeDZ6h36fDfYzGeBNMGOuDylHJZXPji+ZphHf7O0heCZrWW/1y71aNTcGMuyAO6Q
	RkDCRHx3cMhQ=
X-Received: by 2002:a17:906:f358:b0:c50:8612:d441 with SMTP id a640c23a62f3a-c513aaad604mr1633174766b.21.1795975662112;
        Sun, 29 Nov 2026 10:07:42 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1061518266b.37.2026.11.29.10.07.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:07:41 -0800 (PST)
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
Subject: [PATCH v2 01/15] staging: media: tegra-video: Move driver to media/platform/nvidia
Date: Sun, 29 Nov 2026 20:07:08 +0200
Message-ID: <20261129180722.142186-2-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129180722.142186-1-clamor95@gmail.com>
References: <20261129180722.142186-1-clamor95@gmail.com>
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The Tegra Video Input drivers are mature and developed enough to be moved
from staging into the media subsystem. TODO file removed. Path in
MAINTAINERS updated. No other functional changes are introduced.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 MAINTAINERS                                                  | 2 +-
 drivers/media/platform/nvidia/Kconfig                        | 2 ++
 drivers/media/platform/nvidia/Makefile                       | 1 +
 .../media => media/platform/nvidia}/tegra-video/Kconfig      | 0
 .../media => media/platform/nvidia}/tegra-video/Makefile     | 0
 .../media => media/platform/nvidia}/tegra-video/csi.c        | 0
 .../media => media/platform/nvidia}/tegra-video/csi.h        | 0
 .../media => media/platform/nvidia}/tegra-video/tegra20.c    | 0
 .../media => media/platform/nvidia}/tegra-video/tegra210.c   | 0
 .../media => media/platform/nvidia}/tegra-video/vi.c         | 0
 .../media => media/platform/nvidia}/tegra-video/vi.h         | 0
 .../media => media/platform/nvidia}/tegra-video/video.c      | 0
 .../media => media/platform/nvidia}/tegra-video/video.h      | 0
 .../media => media/platform/nvidia}/tegra-video/vip.c        | 0
 .../media => media/platform/nvidia}/tegra-video/vip.h        | 0
 drivers/staging/media/Kconfig                                | 2 --
 drivers/staging/media/Makefile                               | 1 -
 drivers/staging/media/tegra-video/TODO                       | 5 -----
 18 files changed, 4 insertions(+), 9 deletions(-)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/Kconfig (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/Makefile (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/csi.c (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/csi.h (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/tegra20.c (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/tegra210.c (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/vi.c (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/vi.h (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/video.c (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/video.h (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/vip.c (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/vip.h (100%)
 delete mode 100644 drivers/staging/media/tegra-video/TODO

diff --git a/MAINTAINERS b/MAINTAINERS
index 68811a0b7916b..a79059f2d77fb 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -27916,7 +27916,7 @@ F:	Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-host1x.yaml
 F:	Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-vi.yaml
 F:	Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-vip.yaml
 F:	Documentation/devicetree/bindings/display/tegra/nvidia,tegra210-csi.yaml
-F:	drivers/staging/media/tegra-video/
+F:	drivers/media/platform/nvidia/tegra-video/
 
 TEGRA XUSB PADCTL DRIVER
 M:	JC Kuo <jckuo@nvidia.com>
diff --git a/drivers/media/platform/nvidia/Kconfig b/drivers/media/platform/nvidia/Kconfig
index b211b46877f63..53f34308f5aff 100644
--- a/drivers/media/platform/nvidia/Kconfig
+++ b/drivers/media/platform/nvidia/Kconfig
@@ -3,3 +3,5 @@
 comment "NVidia media platform drivers"
 
 source "drivers/media/platform/nvidia/tegra-vde/Kconfig"
+
+source "drivers/media/platform/nvidia/tegra-video/Kconfig"
diff --git a/drivers/media/platform/nvidia/Makefile b/drivers/media/platform/nvidia/Makefile
index 428415ff83de1..97a94b60fee93 100644
--- a/drivers/media/platform/nvidia/Makefile
+++ b/drivers/media/platform/nvidia/Makefile
@@ -1,3 +1,4 @@
 # SPDX-License-Identifier: GPL-2.0
 
 obj-y += tegra-vde/
+obj-y += tegra-video/
diff --git a/drivers/staging/media/tegra-video/Kconfig b/drivers/media/platform/nvidia/tegra-video/Kconfig
similarity index 100%
rename from drivers/staging/media/tegra-video/Kconfig
rename to drivers/media/platform/nvidia/tegra-video/Kconfig
diff --git a/drivers/staging/media/tegra-video/Makefile b/drivers/media/platform/nvidia/tegra-video/Makefile
similarity index 100%
rename from drivers/staging/media/tegra-video/Makefile
rename to drivers/media/platform/nvidia/tegra-video/Makefile
diff --git a/drivers/staging/media/tegra-video/csi.c b/drivers/media/platform/nvidia/tegra-video/csi.c
similarity index 100%
rename from drivers/staging/media/tegra-video/csi.c
rename to drivers/media/platform/nvidia/tegra-video/csi.c
diff --git a/drivers/staging/media/tegra-video/csi.h b/drivers/media/platform/nvidia/tegra-video/csi.h
similarity index 100%
rename from drivers/staging/media/tegra-video/csi.h
rename to drivers/media/platform/nvidia/tegra-video/csi.h
diff --git a/drivers/staging/media/tegra-video/tegra20.c b/drivers/media/platform/nvidia/tegra-video/tegra20.c
similarity index 100%
rename from drivers/staging/media/tegra-video/tegra20.c
rename to drivers/media/platform/nvidia/tegra-video/tegra20.c
diff --git a/drivers/staging/media/tegra-video/tegra210.c b/drivers/media/platform/nvidia/tegra-video/tegra210.c
similarity index 100%
rename from drivers/staging/media/tegra-video/tegra210.c
rename to drivers/media/platform/nvidia/tegra-video/tegra210.c
diff --git a/drivers/staging/media/tegra-video/vi.c b/drivers/media/platform/nvidia/tegra-video/vi.c
similarity index 100%
rename from drivers/staging/media/tegra-video/vi.c
rename to drivers/media/platform/nvidia/tegra-video/vi.c
diff --git a/drivers/staging/media/tegra-video/vi.h b/drivers/media/platform/nvidia/tegra-video/vi.h
similarity index 100%
rename from drivers/staging/media/tegra-video/vi.h
rename to drivers/media/platform/nvidia/tegra-video/vi.h
diff --git a/drivers/staging/media/tegra-video/video.c b/drivers/media/platform/nvidia/tegra-video/video.c
similarity index 100%
rename from drivers/staging/media/tegra-video/video.c
rename to drivers/media/platform/nvidia/tegra-video/video.c
diff --git a/drivers/staging/media/tegra-video/video.h b/drivers/media/platform/nvidia/tegra-video/video.h
similarity index 100%
rename from drivers/staging/media/tegra-video/video.h
rename to drivers/media/platform/nvidia/tegra-video/video.h
diff --git a/drivers/staging/media/tegra-video/vip.c b/drivers/media/platform/nvidia/tegra-video/vip.c
similarity index 100%
rename from drivers/staging/media/tegra-video/vip.c
rename to drivers/media/platform/nvidia/tegra-video/vip.c
diff --git a/drivers/staging/media/tegra-video/vip.h b/drivers/media/platform/nvidia/tegra-video/vip.h
similarity index 100%
rename from drivers/staging/media/tegra-video/vip.h
rename to drivers/media/platform/nvidia/tegra-video/vip.h
diff --git a/drivers/staging/media/Kconfig b/drivers/staging/media/Kconfig
index 644aefdb9d41e..8a5f6dcc49adf 100644
--- a/drivers/staging/media/Kconfig
+++ b/drivers/staging/media/Kconfig
@@ -34,8 +34,6 @@ source "drivers/staging/media/meson/vdec/Kconfig"
 
 source "drivers/staging/media/sunxi/Kconfig"
 
-source "drivers/staging/media/tegra-video/Kconfig"
-
 menuconfig STAGING_MEDIA_DEPRECATED
 	bool "Media staging drivers (DEPRECATED)"
 	default n
diff --git a/drivers/staging/media/Makefile b/drivers/staging/media/Makefile
index 584720e91327c..b8d874766371e 100644
--- a/drivers/staging/media/Makefile
+++ b/drivers/staging/media/Makefile
@@ -3,7 +3,6 @@ obj-$(CONFIG_INTEL_ATOMISP)     += atomisp/
 obj-$(CONFIG_VIDEO_IMX_MEDIA)	+= imx/
 obj-$(CONFIG_VIDEO_MESON_VDEC)	+= meson/vdec/
 obj-$(CONFIG_VIDEO_SUNXI)	+= sunxi/
-obj-$(CONFIG_VIDEO_TEGRA)	+= tegra-video/
 obj-$(CONFIG_VIDEO_IPU3_IMGU)	+= ipu3/
 obj-$(CONFIG_VIDEO_INTEL_IPU7)	+= ipu7/
 obj-$(CONFIG_DVB_AV7110)	+= av7110/
diff --git a/drivers/staging/media/tegra-video/TODO b/drivers/staging/media/tegra-video/TODO
deleted file mode 100644
index c821081668942..0000000000000
--- a/drivers/staging/media/tegra-video/TODO
+++ /dev/null
@@ -1,5 +0,0 @@
-TODO list
-* Add support for Ganged mode.
-* Add RAW10 packed video format support to Tegra210 video formats.
-* Add support for suspend and resume.
-* Make sure v4l2-compliance tests pass with all of the above implementations.
-- 
2.53.0

