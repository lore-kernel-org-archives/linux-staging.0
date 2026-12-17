Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539705;
	b=hz5J2kRGCJ36NQk3xekoWUMDQfGl+0XLssoaSLZUOjrTVNi4YTDdImZeTBL9JuqWiNg4
	 TuKF5M5xkrw07IyzMQYoBxQIGeRqUdq3c87HLMiyY8JWsMedt1QmzSRC9a3F5XZV5PO7h
	 4YKErS+D5Q97ZPsyDEtBoXwNY/nXKrQz4chj6YRIO3wr+TEwLV/V/D6LzlstwUw8td19L
	 ea1P0iostc/k44Kauc5XVP+uDB+daPQ0qkZtIzJrd3VGNTpe7ZTwMIPz/+0zJRuc486HV
	 Vdj0RQO1ixR1jVSEp3ZTAqBu2qX8sNFsjED0sNz9pK0crREK/JxQzlpmKVWE9DQjpLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=EWltVGc39HYDrMJT4lfOJ+1bSz2EDeHn7IrTuXhxuoA=;
	b=LN5nnilFwyFah6Vs1u0hfdYJXR8D7NrXXkHjiORlGd6E+chSIJpyaVKnrtGRsmnS4Fkk
	 dlwK4Nz1ceI8L/spRhxOokUQIaxZeEc929764kqLrYGkOeM4oh2G9uxUvklpCECXrEMSz
	 xAOSR3XiyfCOeGTxZXY2WMmrBAlY9ZSYwvYz1kG/nGo2945WZGXgNPZhdTTOEnFgg9rKt
	 UN39hNkaVaim4Zi+WkNYyh6gYfJk3IqLtLkXVjBabsK/L3i+jzvDir6yzjfYX65EpupQH
	 GV6ChADfPtjTfIMKOc1gj9s8aa2W7r+Pj/fwnauNfxXqWDJXI52L9Cuvq/gj/SNiVuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jtXVdLho;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C21B606A31D
	for <linux-staging@lists.linux.dev>; Thu, 17 Dec 2026 20:35:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C21B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jtXVdLho
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso10883915e9.0
        for <linux-staging@lists.linux.dev>; Thu, 17 Dec 2026 12:35:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797539704; x=1798144504; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EWltVGc39HYDrMJT4lfOJ+1bSz2EDeHn7IrTuXhxuoA=;
        b=jtXVdLho3fng22uBhF803fiKglojDtD1L5bFG3La56BfmWmA5DrpjkqrqdBI39JVEK
         cGN+R0qdHyLROpotQxu8AFpEGuKaxK21RsVIyLWpH/MHH/qfJTujNczaRmEMcmOAFO9O
         BXTg51gdarXkEn24ThAbZGRS5MQdwfMQd0zSpG/rEHQH81iAODGnx7hcscfuwkCy9RLa
         5xsSkqCoi9xw/ffJRN+SVnnjh3LdyRd3iwjhyGzgYwohrXydNmBmdporo3P4ZxUmdB7n
         iTZpyXgnHl02syaOGEm2BYuq9idrJloiWywQI4npMZYhiO3GRq9tIa8eeA0l/EVaHKuM
         5UUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797539704; x=1798144504;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EWltVGc39HYDrMJT4lfOJ+1bSz2EDeHn7IrTuXhxuoA=;
        b=WJLQz98GLZ6qVlaHNrQsStaNOli1/O7ZNoX93wLnNZ73SxyAjq4urIjRvy5E69FRhl
         sDsEfPRTxoTYHiXDIqLZsM8B2hL57nxPzBDAYEEUI/0kf0w8jLoGJ7lbqBQfkQOML1Zp
         K75Fi7jKmUVcaNW9GhB7l71++IWYsVbrd3R5RJP+8HgkxMY+9B33m/iS5iJdNBi7vTWM
         7wXRABmpT2GGS0EHaBSv3HqlWWTNKJQY0Dz0mgY2NC3Pj2ImWS67QTZMPuhRb2MCRRrA
         mrb/qIPxRdTzIOFdTN4Ye46jRnneLzifmeCOX6TVm7mv00fo6uYbTKFh5DHI91i93NxC
         pOyQ==
X-Forwarded-Encrypted: i=1; AL+hErEJQ1k+9IbaVQ2kuhKOiJi6QVuKj3XSpn1++ZsfOaLIjrCBZ2pGBKmPzqMvAV1Z2PlvPsRtU4rAenSoRXlI@lists.linux.dev
X-Gm-Message-State: AB4q+uHvGIG1Vaw7NSx31mAQlS6MIRMWmkGMoHl1ESC2x2XT5woDueOo
	6n0L1mBYz0RrXCtyoQRFky+s9VLwtwwmpE3FAQFea80KSeSNBbFd2GKg
X-Gm-Gg: AZFdTZd9gtVsAaImWj+Q3VaL8L+WYUwN63GUph88AZSdp/G2y0x1VSaF20YMv31eXZ8
	csM6eVJRSM2Uwww/TPfFmdPV5mExm27h4lTkBj/VgkAwjHQJib6zkhD/lhyd0iTLZBIY0s7FJBc
	F8fiXNq+uj2skeoV/JY7ybpbBxVOEC8TXsDYdHbVPh2OEkhEDDzMpljtmrehBCMuelEUzGGgfC5
	6YdAt31dWnHqoEx1vNupVk7dltua6hMFLlfE7Sdl3rs2MXW+voqGlIgwgSOm3YHTJakGzBjn4Sg
	aStHCY5lWeE4AnuUccV5KaluA3RwYlBy1Mn4YY92qvxWutpI0zgabo1Gs+s3vbFfJ6+5zIuBYP3
	2kQ1b1BXO4raqSOa040aHtKy/vmyDvBV3LaoAbqX0qarsI4c1AV0Y0tVD9dvNmZxtGdvIWFA3rE
	YaIJYlKNM30p79eKFsGV9QyuD2zPbN9fBOuD0wUGnR1Ds/wJOosS49TJlWozDfo8uAK6RujUF3y
	NDcRecv7xAix6XryRxjrDBZvQsqY46vCSmDmd625PAnxslCEMNnox/EhAvCLQAbXA14UhEOc9N3
	8taB7s7lJ0RonQqfEfTUIEcW4zJneGBFg1V9t6aKiw0tJgHzYU/CkG72ADeEr0GvX3A=
X-Received: by 2002:a05:600c:3f07:b0:4bd:9166:4634 with SMTP id 5b1f17b1804b1-4bd9e0bf808mr53672725e9.18.1797539703618;
        Thu, 17 Dec 2026 12:35:03 -0800 (PST)
Received: from Matej-PC (Cust-249-48.Ada-Net.cz. [95.140.249.48])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm336659785e9.15.2026.12.17.12.35.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 12:35:03 -0800 (PST)
From: =?UTF-8?q?Mat=C4=9Bj=20P=C3=A1cl?= <matej.pacl@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: dri-devel@lists.freedesktop.org,
	linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Mat=C4=9Bj=20P=C3=A1cl?= <matej.pacl@gmail.com>
Subject: [PATCH] staging: fbtft: fb_ra8875: return -EINVAL instead of -1
Date: Thu, 17 Dec 2026 21:34:38 +0100
Message-ID: <20261217203438.79842-1-matej.pacl@gmail.com>
X-Mailer: git-send-email 2.56.1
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

write_spi() and init_display() currently return -1 on error, which
corresponds to -EPERM. Return -EINVAL instead to match standard kernel
error-reporting conventions and other fbtft drivers.

Also include <linux/errno.h> explicitly for EINVAL.

Signed-off-by: Matěj Pácl <matej.pacl@gmail.com>
---
 drivers/staging/fbtft/fb_ra8875.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/staging/fbtft/fb_ra8875.c b/drivers/staging/fbtft/fb_ra8875.c
index 0ab1de664..04b3ba620 100644
--- a/drivers/staging/fbtft/fb_ra8875.c
+++ b/drivers/staging/fbtft/fb_ra8875.c
@@ -6,6 +6,7 @@
 
 #include <linux/module.h>
 #include <linux/kernel.h>
+#include <linux/errno.h>
 #include <linux/init.h>
 #include <linux/delay.h>
 
@@ -29,7 +30,7 @@ static int write_spi(struct fbtft_par *par, void *buf, size_t len)
 	if (!par->spi) {
 		dev_err(par->info->device,
 			"%s: par->spi is unexpectedly NULL\n", __func__);
-		return -1;
+		return -EINVAL;
 	}
 
 	spi_message_init(&m);
@@ -144,7 +145,7 @@ static int init_display(struct fbtft_par *par)
 		write_reg(par, 0x1F, 0x01);
 	} else {
 		dev_err(par->info->device, "display size is not supported!!");
-		return -1;
+		return -EINVAL;
 	}
 
 	/* PWM clock */
-- 
2.56.1

