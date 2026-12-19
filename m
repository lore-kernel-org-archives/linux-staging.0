Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797677359;
	b=rlRrtuQ2LjBSdpABQCEM6l+h/xiP6CSlH2fS7kkAhszr0owR3hhEj0evnTj2nw7JBv0F
	 zPOhPbwdHwQJ1pWij9xVv3KEF0xsnHeGgTuLoTPCfGFXbYRz0KQRzRdMDFKyloeM3kI1X
	 wXXuz0r869jYtihIvGlD2C1/dEArVC5bXrLvtNefNdC01Snw/RfseWn1F79Kh2z9yJWsG
	 y5f3vCiGtTnWpZylD7qfG7wHeVorzD7gECEC1EuGHX8j2IoEt26gdEWemARywtchLSQFb
	 PTaVBz1j3OVl8zqyefBnXNsY02CUC/9t8/Ttaf8goNAzNsYhz0DAy55AOnz639dOeMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797677359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=9a5jwnxuv1vpTH/QxZeN8dbaf+KOi6kBJjpRe+dESSs=;
	b=5Bf7r+Slr5Or4+zsQIV4f3ktlFWBfLkiCcgp1Vvvc6k79bW6/cSlJltcVVcr8+D2KzYE
	 FUM/seNhnDpPDW6mj5ZXaFdHDutXH37mKncdfWiXRbjrOlgVYv3P1FNatdOllXMAP4jKk
	 YAbH9YqlOd3UjCPJU3XwXuKmNW8hHEvGCj/p/6QLKc1WgbNKY6LMtff7Y0V0b1J1l5Gjc
	 Q9qjMfk22IISj5C6YYFPloWPEpSuE22n/ZtbtqadPwI+wzAC1q4EDAPaG/IDtLLvsjOuO
	 WaEXkDn6hDFzlCd19nI5Sx8cTkGkYiWt/2eo6xBmlOwgEY4ocYBVBomZxEqCmrLagOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eTNnPwTY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D189606A32F
	for <linux-staging@lists.linux.dev>; Sat, 19 Dec 2026 10:49:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D189606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eTNnPwTY
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67db23d8892so2357855d50.2
        for <linux-staging@lists.linux.dev>; Sat, 19 Dec 2026 02:49:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797677358; cv=none;
        d=google.com; s=arc-20260327;
        b=obaNkiJilm1obPHk9E52NhlL6jJcI8tBDpP4zDBjFcPLW7cYE2XqOt0+JyIK1jnuE4
         MrV/c9NAyvj4lpwTkejDQ+wS453N1nF31yXxDp1TrHQPdtlRZ7nA/LJZnjyMvZ5ok5kS
         joYTiK/Pf2+F7/C5BqFs6XahxEfMDqzgez+WCHkPiXKsFs8mPD26YCvHfkKNUZAmmwWw
         QTmK/QOJBiLsc1EGW8FhZ2EoPj8Vodc104Bad/CgH1uj4DWk8uGYgekHBUeo/yQSWO2H
         NZshXiNzgRJM4qJIfUh8ETR/ot8KGE294e1mV6fwAIKK6OttO+uVbp+QLnRJkVv1krES
         UuCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=9a5jwnxuv1vpTH/QxZeN8dbaf+KOi6kBJjpRe+dESSs=;
        fh=eJqo9DVqmH3vBGjZ17cO0+cxvcNf3JKvWgHZ7ifptKo=;
        b=CndPws0wo86/eydPr1gNKLB2guYkQBkYf3Qv4HZ4IFgwlhSxokgYXebAsOR7zks6Dj
         3QJBiH/tX8c9Dla7xN2TZHKEQjfdAlnfVERX3LMkV7nXhaSKXEviiposuMmO1Tz/l0Fs
         fywN++uNTaxFwZYH+na33MWltNgvrabSOTMAmfMovdMfJyiLvunkY+UG8Q6LuwmMGkw8
         NplXXrYCyLZnidPI+oOMMUwnGDtqowpJZW7EgeApX09NZi8M1eH4kqAlg8F0lpaQlJLv
         9QUxZcUzxfP4ho0+iEtHF/NABLyPWa7w4Wjz/g+1WxzHMTnXGOysGmZyH7aMmj+r30Rm
         ES+g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797677358; x=1798282158; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9a5jwnxuv1vpTH/QxZeN8dbaf+KOi6kBJjpRe+dESSs=;
        b=eTNnPwTYsJ3FfKV6dZjZautRkbzKmfUQ9qMY/OkiSH84uFh3FrZoWY0ZWYDfCz9Zpy
         axliA5fH6wsn9yKz22bPo6bmka8pyqWHcJKeEnf1/IMEuA244A4D2kUlBBpgbwIJ9DRc
         vs+nhcmnNb74UhpVdm7K9au2qHgxgdSlXg7SWgUDDGKRMghJgL7t6YYAMExleroeqO6+
         gg3eclQEpipuFh+PyJNKUZJ7SJWHivV9/Guhocv0I96Tfz+mr0NkI7rTpLVFFWb+FaPj
         n52oLV/bznRiVLUqLw2JJVVABFmgj6xjj0bZzP2pIC+GU8wbAfhxFdZwkQh5idJWPbYA
         /aLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797677358; x=1798282158;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9a5jwnxuv1vpTH/QxZeN8dbaf+KOi6kBJjpRe+dESSs=;
        b=JqdjIcXMyxbrrMl3C5HDfy7gcZ6qqvEJnZmPeCBUZzl8KnySCmTNwa2lH+l/EyoKkb
         GMCtfR1Y71/EguCWn+PGmYdqwzQ0yARunuQ2aDLC39NfmJmx8uTckKGI492UjfUNODwB
         OWWBM2qmctkv19wBmxj1vVAaqTBUQ6ProyhyylRpNAv1F9xP9cOs85+sC8GxyV3me1fm
         dmNiaS0YEUS+2LyxhH8festt9w2/krE1lp9P/I0qGkhb2k9A59uH+facO2uY8t6YYxK+
         pZRnIiVYNzeMufLw1L2A83kEBELQmFQ0I0LIXD6LeTDLmYRwLdJvmQpUPkreZ3PvvUNy
         TanQ==
X-Forwarded-Encrypted: i=1; AL+hErFFec0xrPSTOj1uykpo69GPmboBC2Foh/ncAYuaKLVYxxFIbdKNylh6RzzTcg9VAPWaurHY2HnNOOcRSuRP@lists.linux.dev
X-Gm-Message-State: AB4q+uH7TT2jk1rTsbZxSS2zhnhiIYn2xV0i85zClxKLVjlnAfDZBHHJ
	T/xYdI5FofESupOYegJlkE50yrXR/+6SK3J57uKotYw9mZU/kVYZbp+xtuApn2MYiygCD6TjaEt
	JpfP/enVBkt8jmitsFXf341QTgweNLzw=
X-Gm-Gg: AZFdTZcJyfbE5doU/vPCW1IFz2YkM23BIKPnxobnwxJK9T013R0KFEsti3bcassPfsL
	An5ZGZMSVE8f+R476MGRxg7j7HgGmQRM+uzy+hejFAoUz1nNyj41Ai1AsSykVxfSnmhVMIUcdVG
	knj8R3ADLGYXj3yixIaV6ITP2VneYpT7CZxGViusfJ3MhCb6XDP+tsa5ZycZh+gCqCZKSMCecOk
	2BHuIHg+HFpX3Hhvw975TOV+4ozRmQ8EyGPHjmKoqNrEYMOkceqrd0X723JcNXrvTHaVGfXZjhY
	gCOHV73GXqDvDwAuBIGEqaoqT3dWTYpQCn9dxhTku4zCyDUjBYx7dZN6JchBSE7y2tykCLIj1uL
	qLmnxLKOH+9nimDfJ+/8N8RAxwzLvEqdJhArZNpWqzbLIqc3xk8MuT35z
X-Received: by 2002:a05:690e:1446:b0:67d:d80e:bdd with SMTP id
 956f58d0204a3-681d9ecf9e4mr442553d50.51.1797677358048; Sat, 19 Dec 2026
 02:49:18 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 19 Dec 2026 05:49:17 -0500
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: dongdongcao84@gmail.com
Date: Sat, 19 Dec 2026 05:49:17 -0500
X-Gm-Features: Aa3M54qV84P9wfR_Z9bYB8Q6COE61IYYYdiQo1Iq_Czpny54rw63l7x0X3VUtbU
Message-ID: <CAL-Ay8jXD=sVEBbwZF_bbZd+3vF3WS+T22PeQrUwHJBJL0=L-A@mail.gmail.com>
Subject: [PATCH] staging: fbtft: Align the continuation of the TinyLCD 0xE0 write
To: Andy Shevchenko <andy@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org, 
	linux-staging@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Align the second line of the 0xE0 write_reg() call in init_display()
with the first argument. This resolves the checkpatch.pl --strict
parenthesis alignment check without changing any register values.

OpenAI Codex helped identify the checkpatch finding, adjust the
indentation, build fb_tinylcd.o and draft this message.

Signed-off-by: minyu_c <dongdongcao84@gmail.com>
---
 drivers/staging/fbtft/fb_tinylcd.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/staging/fbtft/fb_tinylcd.c
b/drivers/staging/fbtft/fb_tinylcd.c
index afa8f1c74..d58b12472 100644
--- a/drivers/staging/fbtft/fb_tinylcd.c
+++ b/drivers/staging/fbtft/fb_tinylcd.c
@@ -38,7 +38,7 @@ static int init_display(struct fbtft_par *par)
 	write_reg(par, 0xE5, 0x00);
 	write_reg(par, 0xF0, 0x36, 0xA5, 0x53);
 	write_reg(par, 0xE0, 0x00, 0x35, 0x33, 0x00, 0x00, 0x00,
-		       0x00, 0x35, 0x33, 0x00, 0x00, 0x00);
+		  0x00, 0x35, 0x33, 0x00, 0x00, 0x00);
 	write_reg(par, MIPI_DCS_SET_PIXEL_FORMAT, 0x55);
 	write_reg(par, MIPI_DCS_EXIT_SLEEP_MODE);
 	fsleep(250);
-- 
2.43.0
