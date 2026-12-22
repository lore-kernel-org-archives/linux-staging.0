Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797941144;
	b=UaCTBK4kxe9TFeVoXu2yYvIGG3DNlDI9WhAwOzGNPZm38b5j93urPIQU/QvYmgC0+9lk
	 Hp31nxaAywEI3fBvhzKxdzq4RwmDmZm1HFKkOKE+TrPAIOFoqu3n7YKfS0nkyv7cjGhvJ
	 uGzAgb3n5QyfvqMkQIIGZovyDts96stUuAQVK3j+SJRVvL6qFKAKRge80gwPjjjyPwL1V
	 Zp0OfiJ2GaXffdsNYbskOeU5LoRsfLXPuARs2GccY5ju3Y8aTAk1Tj7zB3XwHXGOQM14u
	 N7Dr2Y2kRNo0ixcfEYc85Yy+3bN/vcHtU7LNghtugxk6boRzxXfxIL4XSScihajWB8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941144;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=k6QAuPg7DUgHjuaL8VjiJtnpjmpZaZjDxpp97T12K/g=;
	b=t6+syvWfxnzQCcX1c8xxscsHl1X3ERO3M9pDXcW0FWvROLvog98YfWl5ly6hLnxgG2rz
	 eZhw+dhG6EzVAue6cSkx4SOESuxI2afZ1COC3b274uw0FV7xKEYNORCVohwyu/QxwK5Ae
	 KbMU4BgPirhDaQxbWNq2I+BI/3HWIHiBWjxlO8PxLiZCc02+VfH73iJvPHfeOHChpdq3v
	 TzQ6klh7Mv7lBPNlSIOhRLI5Mu0rzdW7Nv8crxzhPb/LEzLIP6xod+c5ztD6yjRXtiaqy
	 5Xb/92mhAIqd8cQaMjwhJFHfA4e6GuwIoJc0dMF4LvSYeFU5iXePu7gS0VtGbCDODiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hog4Ws05;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F0FB606A31A
	for <linux-staging@lists.linux.dev>; Tue, 22 Dec 2026 12:05:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F0FB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hog4Ws05
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4f06b3122d6so377221f8f.1
        for <linux-staging@lists.linux.dev>; Tue, 22 Dec 2026 04:05:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797941143; x=1798545943; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k6QAuPg7DUgHjuaL8VjiJtnpjmpZaZjDxpp97T12K/g=;
        b=hog4Ws0540MozjL6N8iQX84m0gQcDPtI61sBopQexoJ/xxgk+VvGImPzZdIXSTVLqE
         SgmXSHDT3/N9XMMQRX+agfejeSTBnosPhmOYLsYNlZkCXQKpfFrcCIKUCWMcFEZkA3JS
         SVlN8rpTPX3JDobe7ylKHPrq1M8JCReQOiL5t0QDEOW4z9xfKKet48jCgDg629+L1G/W
         36Z/emniG6k3vxRQqx6I7gSKzeqHdfX6+yBea3v+eW+va5jBH9VuhKiXeYUtOFiF2Nvp
         ALAxy2ZBYeUWGvxvawsjKWRf+oXo89FUUFfpxZxx69XCAnknN5zZ4HqsDGkFamrd1hq0
         ajRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797941143; x=1798545943;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k6QAuPg7DUgHjuaL8VjiJtnpjmpZaZjDxpp97T12K/g=;
        b=JmkMCHhovKcs4s3K/7lvPxCTI5FioFf79AvE5R5JHUvmotwH3OoWu+qBIsEghmmc6C
         QCkvxZ3r/fXnSgoGnsTjbpcZLcpxrwWbIAEzioDmNVBc4FW/rE/iK+L8bsiZV2IisM3h
         Z4Jw82Ho9di6XmlbkgbEqp+PhKJiZZKRNUwd8ktgYNCBYP5POcaJeWg6CwU0+WCF//yl
         HwU51x3vTlfBVDKHfO8CSc4AHEblxyhZH+ZSfelNV0BuUX+HZV8BPJ1JQGp9M0+K26es
         356d/P/mgpDk98WA7jaMWRVCU+62BUOlt2yChsvAaXV2ZMeM5JgksS0Y90ukPHYQukBY
         oPiw==
X-Forwarded-Encrypted: i=1; AL+hErGVKJC9Vn6C2eOa5y5nUdF471v5438U9cJCIrHVXQadtVeG5IuC7uOW++6i2hNWm0n4dErj5Wqnsa9fIYpd@lists.linux.dev
X-Gm-Message-State: AB4q+uGZh9uFtO0mrQXZJfZMmJpZtJmjghZWg3zgQsG3RdpXQ48IU9r7
	JgqRAg+Xd67R4mexIfhQK+3V+HGc+jtikolARsGsdhqChB7cybuQTSZIQwBZIUrNpdo=
X-Gm-Gg: AZFdTZc+sIZc9i+54ZFzISFN3P7/lw8jDksJZGdNR25lFwuL/3B8opqJJieVDS4hqjQ
	BdO2XMNbzP0X4o9RU6DJTF02s/SpXjojpy9zoud2BGL6AIStCy6xx9Ox1Oh7qkrXDshJD042uKa
	tf4svqX499CaP05tKWGp/1yZZiBN4Y17QWC1/vj5KUVpalcxWSMyOr6wh6M3AtTYagrPmyRpPBq
	OdGmVD7SGWBVfPGBRSokfn2TKDLnwNvtlO2+BFy9zMVzzqkp1u5yxmkuieugqBcZ7QnNm2QqNN+
	Wuip1bDItculT3yqs3DIMjjtGuT/lxdGz2thyrDxILJqJtJsIlEGHWXSBq2ztuuGCzOBjg67eSQ
	UhmqaRK0pwN48oynj54luix8/lNuD5cvbYZmrlysF9MiFLM0+uL+3ZR2Sb8eBDx1T2zpSoYPGRM
	AaoWraw6EnMbDMTxTtNRwF1ctXJ7mFtCc2y0FLkm22Vh2993ahZilpcpDUF6RFOIvfx9RWTJunI
	iF7UdCI2qudPQwCXJarD0Cl6mBG0SfjQZYzKrspw/nOw0dFs99DtboEGxcsL6nqwSqqwAuTX9Nb
	H5nV1Ljrba7hnHeMpN9aBV/u1Q4oxmD8x0vTgCIxOYCEXiKvbKOXDJdqdhagT9eFhnxgnJe7fSA
	Lv9NFnIXGxf74xRGOS8bpfGjwY7PsYv0191ViXoaIIIeWFK52eakW+Q==
X-Received: by 2002:a05:6000:184d:b0:4ef:fb02:713b with SMTP id ffacd0b85a97d-4effb7a23cemr3299803f8f.2.1797941142776;
        Tue, 22 Dec 2026 04:05:42 -0800 (PST)
Received: from lorenzcoder.home (217-149-165-214.nat.highway.telekom.at. [217.149.165.214])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19de514sm22979409f8f.35.2026.12.22.04.05.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:05:42 -0800 (PST)
From: Lorenz Barta <lorenz.b.barta@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: dri-devel@lists.freedesktop.org,
	linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev,
	Lorenz Barta <lorenz.b.barta@gmail.com>
Subject: [PATCH] staging: fbtft: align arguments with open parenthesis
Date: Tue, 22 Dec 2026 13:05:16 +0100
Message-ID: <20261222120516.21812-1-lorenz.b.barta@gmail.com>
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
Content-Transfer-Encoding: 8bit

Fix alignment of arguments on the second line of write_reg() in
init_display() to match the open parenthesis and clear checkpatch.pl
warning.

Signed-off-by: Lorenz Barta <lorenz.b.barta@gmail.com>
---
 drivers/staging/fbtft/fb_tinylcd.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/staging/fbtft/fb_tinylcd.c b/drivers/staging/fbtft/fb_tinylcd.c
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
2.53.0

