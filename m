Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798825653;
	b=389v3puF2xThFA/onAxUIuMNPO9ZD49NCZeyPFwWl4mo5u0fApcW4RPeNyVSvn5r7HpN
	 rAXtvqIjH1g31JLBCZCGVBvR4+UeyPU0+adI6UaZv+HDLGYdR/ExgGoJpb7sI5tDmDAW8
	 Q2T4OgoZIZe9+HEDCxSTxrMIGMbna8oZmZCG4O9Sz6JE4Fc6f8M19uh0i35UqS7MtoaUB
	 MgYaeQ/73UmpTpwLULGmh3E9UkVAP5uvLpTSHwUle28w4Pzra6g3dLFSJ74kl8d7wp7S1
	 Cx4SxLb5GFMNd+JraPwa86jXZc2QUEKzyAPY1E3un9+jT0tOXpU9h+axKM8fN0i60hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798825653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=BNbysCFqb5qOWt91wLzlXbotc7TCn3Qwr9AfaCKWymE=;
	b=BujLwPBWWHlGhW1+l/5HUmEMZkVniuyGcI0c1GkUmacB9bAVHxXrrLVWXS6QZaw1d2rz
	 WkbLJERBIH8oDcJO6ljU4BJLQE5iM4QvgAjSg1aPwAsPdfaLajWYV2rcXT/CBl6h7iwEn
	 2z48bH/Xa5xo+BVR+iJNujtKJC8BxSpY6Jn/xJlnW87S07c7LBwl85x/1atyMSbzBp6vN
	 CSdsENhs2iHls/xEmJ/OMRS4v+odgyrRyByKIa78EwzHbGpO1tAkC7DKt9Gl28ri38BD6
	 iU9hKqyVubE3swnQielwrBzs060oyLtNS7q1Bbe0y6AxjoZXVaVD7NiGd8zy6CA2hZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LSAZIlAK;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50836606A31F
	for <linux-staging@lists.linux.dev>; Fri,  1 Jan 2027 17:47:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50836606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LSAZIlAK
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bf4602d727so16047445e9.0
        for <linux-staging@lists.linux.dev>; Fri, 01 Jan 2027 09:47:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798825651; x=1799430451; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BNbysCFqb5qOWt91wLzlXbotc7TCn3Qwr9AfaCKWymE=;
        b=LSAZIlAKs6aB2pjN8JAmRK2oRQYp31ByHh7+VjibUtIdVj/PthElJqa6GaCo6sAAh5
         RJD5eudBQiG06P1G0HysYFKd9rx8HuidiOss6vpXoHRRi3kFDw9J50FH/UtprG17WhWn
         8T9gwuI9xBq0NmPCGtYK+AS4IyfH9jYVyMy9bjUft86lN9c1w+xIEOKKdbjQY+cQGLlA
         Y2bI14BQY6erkBICTvHUokWjg/3QT63JT+29uGm9X6zV00rHodmDjEa0Nyf6dX/SJOig
         Kfv0tUyMYwCgm+M9RrjGnaY/4OxRytgDI9tiwv4BUcP6bAxpcw+AK8lpDLDb7SlSAhKA
         9fmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798825651; x=1799430451;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BNbysCFqb5qOWt91wLzlXbotc7TCn3Qwr9AfaCKWymE=;
        b=acG91QjUbzf/3gpoCcHDWyZpwH5KWixOhQcMUp5Vaty/MyVMtjx2nG2hAX/n/2QSaF
         xemP3XaBgXWgW4IO4Y5nB9EgCQKuF7jbcUMUkXuEudp+ivUp8sB1vLoERK6XinWo0ybl
         QaU0dwt+Sgu+Kex/ZrvdsQKdDRWsgs/Iaa4HwXlYQYqjkZbTVc99r/VmVnfggtlWeOvu
         pHaOpuRO8HWuWkLV6wJNOAmqhh+XcI2yTzj9iiiMr2jpntsAjkc8cn5/+/06gEYXpzbS
         SNFRfXQTSJX005iZurGl53Uw9OJTPnQ/w3PZ2FfHonkRjH3hydH4HijlGGnpWQs/472T
         51QA==
X-Forwarded-Encrypted: i=1; AL+hErFCWNoB4DgK+hqO62Y/eZmPztWwdpldTIL8G85JSpKzXb3TY3hodL4R0Qd0AAznXbHD5k3I6Hz8TNnoUh1+@lists.linux.dev
X-Gm-Message-State: AB4q+uHeYW8YIp1bF+Xb4LXorUzDnk5oX8aJ31nPLSpXwSA1gvz0Ma48
	+YNyaLGxCXK+2GG8dLGIROG5k10Rug0yxfUuu5GW4HaAQz3UKgrFXZZr
X-Gm-Gg: AZFdTZfD4B4So3xQIvy/mt4PBJNRqjkRTS7PDxpomc4PftwZSJnW0PJd7h31Cugw5Co
	FDqGUwP+QjfYG6WyTgAt8BBpR8vz8Slhbqi7EKWvocjzIkiC85aLtmuUdZR+7OptNRCteb1QX2g
	/5QtgVTaFFdcgip+o7vbh/5p0j24ysoV7m7GJmx55+S9E9kcV5d9wePjIJaYB4PR3qsvzIJr8yZ
	P1XNoa+98MJK61QcQ+pchao8a4voqXvZuMmyAO8Z4dLT/mCLLwu7p9YCiKTR9hHotKrGcP2npaU
	fUFz+MWgdTSaIoCu6Ry5CmC11Zg+BaeV1miGOxe4+z9luZEKuT5dJl9lrGeY6nGlM+fvKQD0YJw
	AntHmN74hSIsGVs8Pcfv/ZbraCmX3f6F6q2rHZUOINy0NGgQMLC2Dcu4p3zAM+U9PfUzCHPROJ6
	X+As/uR4gkjJB9R5sksy53EQq+/A3AG/HjM5eRkIFiJ7Fz/l0S0mP2DVPMeBoV3F4BYWKpXjObO
	ydBbyoDeKhLSA/NIDfR3m6yHyEXOQDfC4fNYOxAvHM24A0QSYQHSADlYbNIC8U0/CT9KIw1ukbF
	tMxOTm7USmGp3vTBxKE6RsZYKy3ZfCQVXP6rlM3wPR/tcDCr7lJfKC0Acs2vx+ka9Y7fLAxrz/t
	n6yC6SSGg7hKvo8+Mpvr3yYiPPzwZjhJMPzdLTXwE
X-Received: by 2002:a05:600c:c107:b0:4bb:6687:5394 with SMTP id 5b1f17b1804b1-4bdcf8ba145mr400043375e9.9.1798825651278;
        Fri, 01 Jan 2027 09:47:31 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm945066925e9.1.2027.01.01.09.47.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:47:30 -0800 (PST)
From: =?UTF-8?q?St=C3=A9phane=20ANCELOT?= <sancelot88@gmail.com>
To: linux-media@vger.kernel.org
Cc: neil.armstrong@linaro.org,
	mchehab@kernel.org,
	gregkh@linuxfoundation.org,
	khilman@baylibre.com,
	jbrunet@baylibre.com,
	martin.blumenstingl@googlemail.com,
	nicolas.dufresne@collabora.com,
	doruk@0sec.ai,
	linux.amoon@gmail.com,
	christianshewitt@gmail.com,
	linux-amlogic@lists.infradead.org,
	linux-staging@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	sancelot88@gmail.com
Subject: [PATCH 01/10] media: meson: vdec: do not clear the isolation of the HEVC core
Date: Fri,  1 Jan 2027 18:46:50 +0100
Message-ID: <20270101174659.883-2-sancelot88@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
In-Reply-To: <20270101174659.883-1-sancelot88@gmail.com>
References: <20270101174659.883-1-sancelot88@gmail.com>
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

VDEC_1 writes the whole AO_RTI_GEN_PWR_ISO0 register when it starts and
stops, except on SM1. This removes the isolation of the HEVC core (0xc00)
while that core has no power.

On an X96 Mini (Amlogic S905W), starting a VP9 video after a H.264 one then
freezes the whole board: no oops, no network and no automatic reboot.

Only touch the two bits of VDEC_1.

The analysis, the patch and this text were written with an AI assistant
(Claude Code).

Fixes: 3e7f51bd9607 ("media: meson: add v4l2 m2m video decoder driver")
Signed-off-by: Stéphane ANCELOT <sancelot88@gmail.com>
---
 drivers/staging/media/meson/vdec/vdec_1.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/staging/media/meson/vdec/vdec_1.c b/drivers/staging/media/meson/vdec/vdec_1.c
index a65cb4959..2a61ae80a 100644
--- a/drivers/staging/media/meson/vdec/vdec_1.c
+++ b/drivers/staging/media/meson/vdec/vdec_1.c
@@ -19,6 +19,7 @@
 #define AO_RTI_GEN_PWR_ISO0	0xec
 	#define GEN_PWR_VDEC_1 (BIT(3) | BIT(2))
 	#define GEN_PWR_VDEC_1_SM1 (BIT(1))
+	#define GEN_ISO_VDEC_1 (BIT(7) | BIT(6))
 
 #define MC_SIZE			(4096 * 4)
 
@@ -147,7 +148,8 @@ static void __vdec_1_stop(struct amvdec_session *sess)
 		regmap_update_bits(core->regmap_ao, AO_RTI_GEN_PWR_ISO0,
 				   GEN_PWR_VDEC_1_SM1, GEN_PWR_VDEC_1_SM1);
 	else
-		regmap_write(core->regmap_ao, AO_RTI_GEN_PWR_ISO0, 0xc0);
+		regmap_update_bits(core->regmap_ao, AO_RTI_GEN_PWR_ISO0,
+				   GEN_ISO_VDEC_1, GEN_ISO_VDEC_1);
 	/* power off vdec1 memories */
 	amvdec_write_dos(core, DOS_MEM_PD_VDEC, 0xffffffff);
 	/* power off vdec1 */
@@ -207,7 +209,8 @@ static int vdec_1_start(struct amvdec_session *sess)
 		regmap_update_bits(core->regmap_ao, AO_RTI_GEN_PWR_ISO0,
 				   GEN_PWR_VDEC_1_SM1, 0);
 	else
-		regmap_write(core->regmap_ao, AO_RTI_GEN_PWR_ISO0, 0);
+		regmap_update_bits(core->regmap_ao, AO_RTI_GEN_PWR_ISO0,
+				   GEN_ISO_VDEC_1, 0);
 	/* Reset DOS top registers */
 	amvdec_write_dos(core, DOS_VDEC_MCRCC_STALL_CTRL, 0);
 
-- 
2.43.0

