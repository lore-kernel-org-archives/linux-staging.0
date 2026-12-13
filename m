Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797202780;
	b=b08xQRGo6oNL9A9RDWWx64sQRW74med0kOZ6F24S1goNR3y+MzHvVTb99k8Yw6dPDErl
	 p06erZiUQGYLXyf+9Nr8FBBxj9GYUS8USDTDBZ98h0yiv5DNcuGK0zYLwxwxuQkZkEDtn
	 No/t9fkQ5NKPyTA+FQ6W9LbtDRNcenXY5K/QZvomy7eppnLX6wL+GEg3a38n6Y1L3lDaK
	 qCRnPXCrpyuea59TIMBH2GV2lWWcIT5FXh3lH3lktdE25HyrCYJKscwy9UCHlJlz4bD9u
	 gOPfG81JSeH/h1XJfxEgJ2G67Ux3MqDXRnTp0C/s8q2GpHwKgu13KSuA8we15Q8ytig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797202780;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=w/ndok+YYuSR/tTsWGVCqpodKo6530qBG09XH+KfFdc=;
	b=muy36gxPzbWkuIYRQeZBwR9SBH89rxoibo+Dqi3EDkA5lMyGDPtQ7+QOPT72vfbBR4Le
	 NWAHjIL8sijmxW0ONADQnE5aY0bEBEJ2Pn7jLPoatcl8thQ0yE8xzhxZmg2HT3mhsHznt
	 hmQMSfJdZwszFzsoi6UFsmjjNWX2qctkFpzLsxMRmvpsfKUF0spSpBbVy7U5RfZR4BaHz
	 yj0Cd63brdrQsm348KPucohsnReCTjgkFWcVmWjHQHOgaYSwzzlp+GE1JmqPk29l+M1XG
	 MGxpyaedhkTbmMeFW1ILDAsvDg+B9/mBT2OwvTV+6+/CtU+dsql+ZWmDqhgPbFT78OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HN7zujnE;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46D0360A2602
	for <linux-staging@lists.linux.dev>; Sun, 13 Dec 2026 22:59:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46D0360A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HN7zujnE
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f01f296937so22993625ad.3
        for <linux-staging@lists.linux.dev>; Sun, 13 Dec 2026 14:59:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797202779; x=1797807579; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=w/ndok+YYuSR/tTsWGVCqpodKo6530qBG09XH+KfFdc=;
        b=HN7zujnEI5KmX0tIaQkgotAnWEChrKqduLi4lwBTjhBkZTTsT6weGC6JgzdaY1054s
         V90B1kGRpzvH0+QzmMvcuwIowhC72Gm2BZfbc4vGdzyMf90Je1u09N5AWYj7FC3cL90w
         7JYzB8IUAaqXzYntgd/wT0eOUA3CUjj7ZaJyXV8KQ4l+u2veP9U4MyealgyyZ+agnfsu
         h50/IsTvsMXOubVXpAFzLEvAfFpE3k3J0UYlYATI/ASAngt8y4XVrblk1a/fylBhxjrj
         u4+cwoAoUI7WuPfxa2eVtIPwX0eU2gyWl7g+KjVNiwRSTTqx3t0midOraYome3YU6NMd
         8PWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797202779; x=1797807579;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w/ndok+YYuSR/tTsWGVCqpodKo6530qBG09XH+KfFdc=;
        b=o9/bCjb9MV7oF+VTvOcWo/QzP1jHyaHC8btRgSsF5U/4hHadFI/6CfQMaVXTXOc5cv
         H2EVJint5vuFZOQQOy+VoemsKaF7xz3mXLHIsFqUTGnxPsYen6emzdzD6ea+WvdzwFmi
         mM93cDRtl4BwPHd9eNCWFtBgfE9shDUR0SObtOtesYRev5yY510wVaDJLKqsc2GuiGmt
         NItUKg+dNJaoWOeDaLrYQ8Az6pxpmiHbOYf1q43TB51tu9jYkaNSXhNLFQZxRuytsHQp
         FJOLNUFzGkWrX2Ywu7m7YYtAo1MirlTW2EGCOAQDuMTd5RTu3rSqEBrv+LMbq5de4pMU
         25kg==
X-Gm-Message-State: AB4q+uHOUPTW+HB+4O8j2ntWRVSGsYROgoLG3KJ1iH+n4U0mvXToKOo2
	QuC/wcRmYsU6Vmk38FF9sUls9hLviTta6RnP/VU8LjmAp9I/3cI+ktNF
X-Gm-Gg: AZFdTZcn331cS9lWsmENfQUEXfJzj9xHyITW4wNS8pwuNoAmujxWApQGzGNkUEC5U2l
	DwkXU6yFCia4jBHY6Neidszl51q2LzBPSemworKt02YXJcF86M0JtV1ZhKSi73vyhljzhGNoMyf
	1ayaDzuX3TYgMjO516aTXPkWBXCjuS1QCFw0MdbdRRYZMVN945gjNs/Rp/xyXt0eNYP7/zg8QrT
	6u6shzyoWRXR7NTY5aFSfgSNNwh9l+X1KTuET+eWu+d9aDBzk3hWshi3sfjarfSS+3B6Z2t8e45
	xdlgfRlcozLoTs52N8ddptgoayM15TC3gMMZHjAOlZipPety3Op2P1xArKYkKL5pUlbvfPUSZLU
	cnTZ6J07/gbdDIprwl2IVVlCKNSJEzd0gq4aCG+A9/1pvZ2kBrLxmJ5GAR0/hEe8q6dbEodpa+g
	O94imSSKrQUARr4m15cw9vFN/+gJ3JoWR7uDDRkFEp2YfYb61v7TFEMzkDad6PV0P5d8MBdp16r
	llpGP5gEqzOH0UPsPARLuElStHcTXXu+kk5N1DcId7JKUX4vWoLpt2+SJmjP8mUTpVUX2BRXCV0
	UsEugxhUEsvosmLP7Us3idrbtXurC8rCgiMQIHp6DJ8/ojTWlqAcby0T+yBpO/IDTjlurTyX
X-Received: by 2002:a17:902:e552:b0:2e9:8ef0:cf6c with SMTP id d9443c01a7336-2f49f544ca4mr44152765ad.26.1797202779478;
        Sun, 13 Dec 2026 14:59:39 -0800 (PST)
Received: from LAPTOP-D7M84332.localdomain ([104.28.223.142])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b2d6137esm24506875ad.1.2026.12.13.14.59.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:59:38 -0800 (PST)
From: Prapti Patra <prpatra1782@gmail.com>
To: gregkh@linuxfoundation.org,
	sudipm.mukherjee@gmail.com,
	teddy.wang@siliconmotion.com
Cc: linux-staging@lists.linux.dev,
	linux-fbdev@vger.kernel.org,
	Prapti Patra <prpatra1782@gmail.com>
Subject: [PATCH] staging: sm750fb: remove unused info field from struct lynxfb_par
Date: Sun, 13 Dec 2026 22:59:17 +0000
Message-ID: <20261213225918.14744-1-prpatra1782@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The info member of struct lynxfb_par is assigned once in
lynxfb_set_fbinfo() but never read anywhere in the driver. The
fb_info is always reached through the function arguments instead.

Remove the field and its only assignment.

No functional change.

Signed-off-by: Prapti Patra <prpatra1782@gmail.com>
---
 drivers/staging/sm750fb/sm750.c | 3 ---
 drivers/staging/sm750fb/sm750.h | 1 -
 2 files changed, 4 deletions(-)

diff --git a/drivers/staging/sm750fb/sm750.c b/drivers/staging/sm750fb/sm750.c
index 8a00804b3d13..5fee8e3ada9f 100644
--- a/drivers/staging/sm750fb/sm750.c
+++ b/drivers/staging/sm750fb/sm750.c
@@ -770,9 +770,6 @@ static int lynxfb_set_fbinfo(struct fb_info *info, int index)
 			break;
 	}
 
-	/* set par */
-	par->info = info;
-
 	/* set info */
 	line_length = ALIGN((var->xres_virtual * var->bits_per_pixel / 8),
 			    crtc->line_pad);
diff --git a/drivers/staging/sm750fb/sm750.h b/drivers/staging/sm750fb/sm750.h
index 32f58bd7b547..05aca64534f0 100644
--- a/drivers/staging/sm750fb/sm750.h
+++ b/drivers/staging/sm750fb/sm750.h
@@ -150,7 +150,6 @@ struct lynxfb_par {
 	unsigned int pseudo_palette[256];
 	struct lynxfb_crtc crtc;
 	struct lynxfb_output output;
-	struct fb_info *info;
 	struct sm750_dev *dev;
 };
 
-- 
2.43.0

