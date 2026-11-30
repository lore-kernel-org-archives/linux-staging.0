Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063388;
	b=f5efVaB1M2c1o3tR/4zzewqSJEafu0UPu7kCSmFSxRiomEDuviXF+HKhmmNk5FItqDa+
	 s2PgCmYjgNFUbcPEKJWAPJyJCyLTrq6pfLh+zq4BPP27xfAIVXI/wcVcVwDYpf1ZUuLQ/
	 HmyXHNURq1GWfdzBImJaS2k8+6S3g/z/swOOY0RuXo2Q9euP3EmUFXW5KOy2a0RPEgwKm
	 DXo2NSJxXyUayASfuwwx/cUvikpqWmCerzHRY6twrBgKxEqwb33QLquqyOzKpln4qUczl
	 vR0HU+WbeAaNVeh0E4WWbdDvhuRDno1gFpmkBqxnrVFDrsYqQGEBt7VrLXQjwINXwqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=46xiGicX6GMD9/LPI/9ZErX4De24KAP7GTIJcoawg0c=;
	b=J/u7zEmXLx8c0bcNieUn8wvsfP1ZimuVT8kjE1DsboSnEDnALzQJBuTO2mUEFc59H7VP
	 ++GqWcNmNF+pqjl0gmS0cvLECnDeLrV0b0FWJWB6/onftehIl4BLA0809d6KkR8hjG6Ox
	 skSNAjGzuLlzuUr93wSsQhxJA6tUxs8iYVFmCrmj3uh+MVym3QHugmj7kOdOZ/9Hs/Cwz
	 0sLM1d6U18hW6fLorIgMlvmjA/5ZRUPkWBa2hvSUwCQdd9QMNog/SEDPIVjLUJvdwNHNT
	 tip1w3sbpN0bYMKvyqO6uwzyRM8NUoVv99O0qKUBPEopSw45dG69+YpzNCWBLs21wbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SZbdeItL;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57F40606A332
	for <linux-staging@lists.linux.dev>; Mon, 30 Nov 2026 18:29:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57F40606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SZbdeItL
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386c71feeeaso7920015eec.0
        for <linux-staging@lists.linux.dev>; Mon, 30 Nov 2026 10:29:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796063387; x=1796668187; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=46xiGicX6GMD9/LPI/9ZErX4De24KAP7GTIJcoawg0c=;
        b=SZbdeItLgH8ilbNmq6b7uRWLRk6TagVTmwyNCQlJdEADHnioJTLhQvf8vjQVzMwHeo
         A9bvhc2YN+IjLoLUsg+wlxDlCtcQrFTdYajDZuvtYjwXr3TPW1OleRRws69+sOOMSAlp
         Vw+Nw4BY+uy+o5AsRvISgDwp5L+RB+ZPqz3cbp+GpywXSbgjZ0+0dxGyiG/97w8EQNqh
         EIQJD7jJEe7D5jNsp8HNT2m1aZPjKoIWeFDAcBTtmfXi9Dh7JquqpBo54szsXq7Nj5M/
         nhKMV8PlmHL/OHu763+Tw1MJIc+qqvRCb1eQNCCyAax6LAXvu+uq6TiZyr30Dr4RvmBT
         oH+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796063387; x=1796668187;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=46xiGicX6GMD9/LPI/9ZErX4De24KAP7GTIJcoawg0c=;
        b=NbKHCiIXf1J6RtPqV+eoCFGtFO9P9a1apvu/g2h/m3B916IAq0dDiCTZyVZ9CRUgk+
         wqUC1/1Q58fOiwxQGianYiPA9+CxOYw2TQG1bb54pS1Cf6wqSK5ILeIcs/q0fkt7wirC
         LrZizHuPC4b1kXYqC3HRvHfPPl3IclsIllguU6iL1zoZm7PLVvbnVR/98+l17KHgEyLj
         tPR0wxP9JvG7I9L83XVFyFBUp+2uW7Qj9GSgnqbqySj79zP1JfiPe8eLryTNUEJI3w9A
         9LKI4GN3uGwCNfq5rJfhH/qOqOENr9IHM+kgqhoqD2tMvaQk0s++hajP6ZWnQ/hSWalB
         rB4g==
X-Forwarded-Encrypted: i=1; AL+hErHUboz5UDhO2mqUzna8hb6znhaQ41vHpqknUC6ndqTX2AQ5EjNbhlD1RmQqqCkdcybRaHFTwm4/6mWAM4Af@lists.linux.dev
X-Gm-Message-State: APuU4Z/Qz8c1y1nbJVLaVUbgqaOBaI5ElLFPWWpdV6wZAJd8FBFHqMwv
	XJAaFAd8VUgL7jw/hcLoxAAmN0Ns81srCckodFvvKA9ezu+Je0wT/p1o
X-Gm-Gg: AZFdTZdhhRPd8KzuplkuzXfDmntMu/+73R78y+JFFcBTWEehUqomZONhcoERc8pIMMM
	EExpTBDQtv/y1hL1jV6tX2cKrsYlNG1bUAh9u4F2hwuFboSibOfveHtgXgtTLWjN2OnJKSiXF2u
	NCTB8YPn7ZQ6HOUoOBO6CMCH2h7eH65QJ3ndaxyWaXx5DRMwMcMh3VF6Cr5FUO5Rje+GH54cm0B
	Ml3N3mC/KlcRtqDfxKu7/FrvnnXRuBZ9SM1ZRa4srjLzP0IUdVK2mOH2Mq0E/lwmSSx1e9ZtAAi
	xhpYtGvPwcacBDDRDsHJiB1P0svrBxhEme8rYItecmdw5SYTSvapR5PYZFK4bnsdew/+EIxbVQe
	QNOFWOYFfXO73n7t9vwrjsPTVgWl6qMI6gYQ4YJvpYU9/mDrAZDCc5TDPqHZelJrrVMbGNUzvYX
	55hIC8e/yrqQiKo10Z+xMI2ttRTVa/unotjknxScVC32oRr37h9h9wp5dfLQ76lUKMJ8Pt1XDpi
	1AtQZ/KoMI3ld88LjnX+lcCZCT1CtzeBZZH0rWRhr/GyEabseltOuSY00fFGcmcY2RWYRBkqIRs
	+2aGl+TUOz5BMIqTHtZsZcVw6/x2o7BbkY0cE1S5
X-Received: by 2002:a05:693c:87da:10b0:386:aaac:7017 with SMTP id 5a478bee46e88-386aaac73a6mr25462222eec.26.1796063387363;
        Mon, 30 Nov 2026 10:29:47 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm127684682eec.11.2026.11.30.10.29.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:29:46 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Mark Brown <broonie@kernel.org>,
	dri-devel@lists.freedesktop.org,
	linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: [PATCH] staging: fbtft: fb_ra8875: replace udelay with usleep_range
Date: Mon, 30 Nov 2026 18:29:13 +0000
Message-ID: <20261130182913.247536-1-vineet789thakran@gmail.com>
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

Replace busy-waiting udelay(100) calls with usleep_range(100, 150) in
write_reg8_bus8() since SPI transfers execute in sleepable process context.

Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---
 drivers/staging/fbtft/fb_ra8875.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/staging/fbtft/fb_ra8875.c b/drivers/staging/fbtft/fb_ra8875.c
index 0ab1de664..edd467c6b 100644
--- a/drivers/staging/fbtft/fb_ra8875.c
+++ b/drivers/staging/fbtft/fb_ra8875.c
@@ -210,7 +210,7 @@ static void write_reg8_bus8(struct fbtft_par *par, int len, ...)
 	}
 	len--;
 
-	udelay(100);
+	usleep_range(100, 150);
 
 	if (len) {
 		buf = (u8 *)par->buf;
@@ -231,7 +231,7 @@ static void write_reg8_bus8(struct fbtft_par *par, int len, ...)
 
 	/* restore user spi-speed */
 	par->fbtftops.write = fbtft_write_spi;
-	udelay(100);
+	usleep_range(100, 150);
 }
 
 static int write_vmem16_bus8(struct fbtft_par *par, size_t offset, size_t len)
-- 
2.43.0

