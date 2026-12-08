Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756832;
	b=HWUr7H4IYmEfoVRheDvMpYanlQSXWhNh9w83vAI81uIPzUks4a6PUvS7Zvm2kyQyAf/0
	 0K/oxn/SvjZNJ4+KQeEG56kJAjv+oPwenokdBwN6XZtq+emEDYIwqGHnvDebSN9a5tHuE
	 +uXR2muS8BGhepqo3ihHweb1kG7upyQjvcQeXIMKWoNX3SuFfq64uCdLJGboAOqEcez0u
	 GSHBTk4lth3Mfjkn4Han1/9xVN/RylifdRdh8NAEDAe2MNPzqeLWj8ABm8WXBn7q5zkIM
	 vMg41cXF9PiX3Ua4J4z3GZkcaBpwS+R0RfRVpaDHVRmZlap5iLsDXw+uss6adkGGiBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T69Xxn/hLgq5EFYhT0KrGQauNJ2yPpdWQZUxYUy8wwQ=;
	b=uZla/k2b9CFP5p9jplx9qIDKU+G4OdAebJqOxIpFkZThrrbUH+ckLisK6Y25y1B4MNhX
	 lahzziXbJsQ0BPQwm8wwhXHXZtMpkq60u0AYPdOQK4nD55sOnR/WkzbNJXDpYjkK1QfCd
	 32QwP5Ospi7LZsMFfy7+Z03MdolW27AfsmdmEOPEfcfY8nv0ybteuo01g1O/1wvYzc4MQ
	 kXXqj6NWnKb6tv2OWERhCFsmjHDxPqr+iZsUFzeWwgg1iq6WEvaD4zwvPQq/x6eaV6gLs
	 gTBIQAivVWdjMxIW1b7IexUmKEpM7b0kB1IyJzj6ICYLm0JyWX4OMIKpOsj8XtjrFMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fbu1X0W2;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B230A606A693
	for <linux-staging@lists.linux.dev>; Tue,  8 Dec 2026 19:07:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B230A606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fbu1X0W2
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c525b413cceso9618566b.1
        for <linux-staging@lists.linux.dev>; Tue, 08 Dec 2026 11:07:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756830; x=1797361630; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T69Xxn/hLgq5EFYhT0KrGQauNJ2yPpdWQZUxYUy8wwQ=;
        b=Fbu1X0W2nUvhsyEFJxkcMFojxFdwGL6HaYf7PphGhXb/hvgzAQkqd9F/6FcPFvGWpW
         msFyLMmeetO3+Gx1CcQbkbcsg57DMBbZoEcEkPIGwiQOuZzpKMJcx5AKz+NouAVMyq0q
         rbzceoYRC2tDi1Ru1vSQyKsNMkLes0Q9ronm7RTlBvyZ0dnyuhpEfXZI1XbbRciQ1ARN
         HXc8LsWmCIZdGgLwbK8JG+155EVduikroVLjHxx1q8vinaw0SpNguyk8WPBMqBqlZguR
         e2NXBZnPQ7FH14xOeH6g/xHDdeZ2UnZkvFrg+Y3GgfVeJLVz7AYbWb+6I7jrQcxiP8VW
         bKEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756830; x=1797361630;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T69Xxn/hLgq5EFYhT0KrGQauNJ2yPpdWQZUxYUy8wwQ=;
        b=abBdxqG3SbHoqXYayKiPfvDwpntA+SQk9P5rU+zmBEW4xjuNa6G81I+KVbpteanVpr
         avRDcLGMZJAEdmqC0a+TuIbIpod5FGy8/lPunz+NBfCjhU1yc4of2ozp2KdCFLfvaQsb
         cVJ/xDmNPa8tzNXXtSf5ImdEzTq0HbMjAI62tAVnieChTZeaJed2T7EGbsJX5eRYUrN1
         ZMYmIfVTXZ6bRKwn1tShNV1crePdJRVqZq7eVcSX5sHfUkHyQEmyWCpZFXzVkkXdE55M
         rTMuExgpYkwg27UKKLOaFkNwUUwQye0bezlgBSpAycve3uO1iZRvG0hYz9JAjt9etf0E
         iuqQ==
X-Forwarded-Encrypted: i=1; AL+hErFqpYLbR8AmGzP7SIKrwxWEP7RJLrTVQf8D7EuY1aR7oUQ6vVzvXZmmOilapYf/ksvOdMlxzQit6RFWX24l@lists.linux.dev
X-Gm-Message-State: APuU4Z+hZ61XWzEgEfgeSdChAcxFR5ajsXmsriXmXielaZbzTrNfac6D
	ToUmjYGoMw8IJW7Vcz21TY5Kt7SS+nB4NNSBQoqwYLj9ak7mBaBKYDGZ
X-Gm-Gg: AZFdTZch5B1ucye5LYIN1Y27XPOfLOWiZieVWiHoRK7Uzf66xAr/cpdhT2vDSDpKlqd
	GGErgt4BnoPYXmXcTLHhWiW3XvFlHytZK9A2FYaUc9GpNlHVw2eSJ4UqbMbN4eIGbEp/4oBGUg/
	0UGNtmODbDi7rlrc3JM1pGJHrINzmmJ5IrbNCGmb8vJ+b98BhQemXd1UsYnMlRwqdmLwK9kEFuS
	YWavR/U8RRXcgJbtPZrb/6LH0mL6XhbmzmP2HVmmvcFNpXxPjO7VS+aikRu4PUUjvqo6F7gL/lf
	G/1+1kyNYgFjKji3LHTuMMNTJRmjbBTScqY3BbC3oVEqDe+r4wQxES1Dootuu3QrsxFpaVh4u9C
	t0e8qeyVi8oOwZHCuVMhIfaTDyW4eBJVQwuiDFZz/rdH42CM/M6WYo5svNh0KUT18R8b3sYBWH+
	pX0Ke8ZNMgepXQSLk9JuEvqizDK2VzUmAqlpsSxP7XzqNguh1OEN9b7NCUWRjcElOL1HyrWHvUa
	26YbTbHHS2itjZAw3mtMeuBSNZoGDpZ9kieuGJnDDVlID7rOL88cDUvMf/BSvLHjGlv/I91CA7r
	fE0RsK1bAR6OawbPthux2GetI9ihQYxYy7A5y8mGB+u6fXX6jby/PS0gKZUJfBoQNax16A5BhU1
	VYiBYnNDs8Q==
X-Received: by 2002:a17:906:48cd:b0:c51:249f:7331 with SMTP id a640c23a62f3a-c55960ea512mr30167466b.1.1796756830072;
        Tue, 08 Dec 2026 11:07:10 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm3514266b.87.2026.12.08.11.07.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:07:08 -0800 (PST)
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
Subject: [PATCH v3 01/16] staging: media: tegra-video: Move driver to media/platform/nvidia
Date: Tue,  8 Dec 2026 21:06:30 +0200
Message-ID: <20261208190645.69219-2-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208190645.69219-1-clamor95@gmail.com>
References: <20261208190645.69219-1-clamor95@gmail.com>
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
index 0b3804f6b3a56..1e0b23ccbcd95 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -28081,7 +28081,7 @@ F:	Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-host1x.yaml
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

