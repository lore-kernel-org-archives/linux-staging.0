Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797084450;
	b=H4MfzNfmP6W5DP89FhMa7x60yiGpP7hfXbTe0S8qAbK3g/p4UeGGFmUC9eZSSRxL5gdB
	 v/MFMvim4c2QWOjd6LzT3W2L6zT8Adlq/lnO7kfrZ+2DXgPaUO1wcHBi9xMHPLykZUsS5
	 CcTQSYexg2+DBqIGKMLPma7iyByRPUysBntDUQ3HE2LIQtCDOgDxXP2SCPlI93VGFiAuh
	 h0fD7irCw70K2Kj1p1E9bdHpbGmnZuphpStphRI+07/H355YcVf2KO6rYPcUfznejVeSe
	 lZAVAcVYLZh9yrxGYZmhaVXfWwgbjNyQb4Fp1j2UwMl5ETG5R0opQhik76jve9kABuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797084450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=9Lyk/eC7Uv8XoWiVVixG3OMAu6anHHmDAK9eZfnKtKY=;
	b=rpL/undeGIeh9UA+RgYejQNPIZDZRifDUwFr9KWmAfEjTs5aujcyKtWAxHbY3fOnA/Io
	 RjeapkF76BTzGf22Vga+Fv1Up7WGPntipbteynHcdOzrp/vVwL976ckwhp8itHZkh9QQg
	 D1KgvwNAikc1YELibFXrqBhyXzLDyPMQ5hkP9hcUV0/usYIxWKl2viVcsrft4Q7ldicJX
	 1qsttvF7qKRyNj/hD5mDyDpmXnYl62al9UrwZiPKkoF0XxOQbakkHEHPyB9gKtB/HPgxd
	 RTJfrkrLH95Ydu3PHpp2D5aSMPrRnPJ80s7Ycqn+rAMZI8jNOrO8DGC7h7J/Przvtrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="y/ESsY/5";
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E37EB606A325
	for <linux-staging@lists.linux.dev>; Sat, 12 Dec 2026 14:07:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E37EB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y/ESsY/5
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f0213202fdso11148215ad.3
        for <linux-staging@lists.linux.dev>; Sat, 12 Dec 2026 06:07:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797084449; x=1797689249; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9Lyk/eC7Uv8XoWiVVixG3OMAu6anHHmDAK9eZfnKtKY=;
        b=y/ESsY/5Lt7ysJGK4HpYDET02wNP5zzqM2Yuj98GG/L8enZR7a7k5628oSWEdBCXUk
         fRxqzQJNO8kPyXz/oQ9vvzs/7/YsZ7ureVL6o/ScNZBWPRXGms+KDlINDsYKGJxS2Ycy
         HWCQsodZLml0FmB60pLWgid8c/muvV+E/vjHXa3rEjH59uTJF+i6mdU7Z4Byk3yEv1B1
         jT+8qEZRUYS6o5MWiNE+M9OFzu/MbHBXaDMyVPRTgTbBYhiNWp97cyewT0ufoFI/jfyl
         nvXJqgdU4Qr/EqMY9dEHYqlbQJNLStMcYo2EKTF3bmucaHhH0qW7dBc7BeXrNZ405MHf
         R+Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797084449; x=1797689249;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Lyk/eC7Uv8XoWiVVixG3OMAu6anHHmDAK9eZfnKtKY=;
        b=cxqrQ1aOONMQFNrDFxtiv2MhOoll6V4UuiusreusTsT53vFHyG8tk5Cko+NkiYUu5m
         J2rUxVQACnYAlkGJiCvgWgY3J2uzeW0DXLA9eTAQMdQKLfoMG9b/6DNcN0hsGlrzfDJN
         AR+uAVuFJuNja8moih2gtvuOa/Hd/EGQwkV52AGGEit9xIPt/zGJuli83MF3Nnpv30fy
         QiTTqGeT72IDnIQPlJueGsU/yKLmvE7SEPCQdJwccf77T4tuyJwYwpmWxGohjcr21EvH
         L2NML/xaJfJez4pr6XISYDWuEWzTfOt8UMVWIWWkfe2w7xr+e8Z5GiF/pS1zCmmXS3XU
         XrEA==
X-Gm-Message-State: AB4q+uHt2WE3np3Ysq68TUQs2YK4Vj2mPIcUTHFJ8XOgCv20rsKj7//v
	mi3nmEPTe8nth1ALllUm4ZxxAg7GBUdFq4REbV+rqBfbMikqf1Nil7Hp8hITXZZ1
X-Gm-Gg: AZFdTZcH5FtsKS9LweekhAMmPJugKNQFYdkrXmguujetd9ssXnnUAGyWMhDwQNT6q4v
	bKYgbRvwVXOgoCv92wJp97klOrJHdpag2PXd6OXOJVDK1uTo1lAG1dVE3WoyVlPhpDZtaGNizdr
	KV4AYJk3hUpm3jsYEdGr+yZdcarNkGxIQXGFwj+0wwpl1uZqMSv2Kfz2h6yZkxjy+wG/Qa61KNb
	VpVuxrhx8aFddLWMxiY5x+9CIP3tenM7MmvB37C5SlMnVrfBDbYGfTTMAsZn+ixaiBWwsRVrLEE
	GTuBNvJZm2T7c5aP9uavc/RIOBGdhNllaiSu7B8td4JFUUU4v8W5u5y5J71ruyVAXF9wHva7QS6
	y5C/LWVRY47UEhQMm2baEB1T0MtX5mmfpAxFas+3YZ8SER1G4NpBjzlP2G6yGCqXfXI5EXZIWCz
	FKRH98Sw+nHXHrg5i0AcxV6SiyGnURW2Yl4qM1NsqrODD2EHiL+cDcgnd66xX+9gO15kAswqQGS
	lq6BDHVQSkmoQYWKJzhUbXCtbvXGOjDi4C5X8ksyjqSyucPbIfnnPeAogedyZSvSCydAjM7UfGS
	2OZm8lbvKWXFAgcWrGgsQkokYFoTUO6nt+HmHeX1J7Ip4qzBXryKpWy4UNYrCbKUbzoJYjee6nz
	fiVAFcMYK6QhgHXXfCaREa8K8p6rJ
X-Received: by 2002:a17:902:e889:b0:2e9:5829:9b48 with SMTP id d9443c01a7336-2f49f579ad3mr13189035ad.20.1797084449073;
        Sat, 12 Dec 2026 06:07:29 -0800 (PST)
Received: from kanishka-Inspiron-15-3530.kiet.edu ([59.145.191.142])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307b72bsm3788975ad.19.2026.12.12.06.07.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 06:07:28 -0800 (PST)
From: Kanishka Solanki <kanishkasolanki456s@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sudip Mukherjee <sudipm.mukherjee@gmail.com>,
	Teddy Wang <teddy.wang@siliconmotion.com>
Cc: linux-staging@lists.linux.dev,
	linux-fbdev@vger.kernel.org,
	Kanishka Solanki <kanishkasolanki456s@gmail.com>
Subject: [PATCH] staging: sm750fb: remove redundant assignment to info->screen_size
Date: Sat, 12 Dec 2026 19:37:01 +0530
Message-ID: <20261212140701.156692-1-kanishkasolanki456s@gmail.com>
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

In lynxfb_set_fbinfo(), info->screen_size is assigned
line_length * var->yres_virtual and then unconditionally overwritten
with fix->smem_len a few lines later without being read in between.

Remove the redundant initial assignment.

Signed-off-by: Kanishka Solanki <kanishkasolanki456s@gmail.com>
---
 drivers/staging/sm750fb/sm750.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/staging/sm750fb/sm750.c b/drivers/staging/sm750fb/sm750.c
index 8a00804b3d13..bf4582eaeeb6 100644
--- a/drivers/staging/sm750fb/sm750.c
+++ b/drivers/staging/sm750fb/sm750.c
@@ -779,7 +779,6 @@ static int lynxfb_set_fbinfo(struct fb_info *info, int index)
 
 	info->pseudo_palette = &par->pseudo_palette[0];
 	info->screen_base = crtc->v_screen;
-	info->screen_size = line_length * var->yres_virtual;
 
 	/* set info->fix */
 	fix->type = FB_TYPE_PACKED_PIXELS;
-- 
2.43.0

