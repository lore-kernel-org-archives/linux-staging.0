Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796572157;
	b=pQJKetKcQhHiZGyxxfM72y9XJCOwW0oGOMxXTktCEDihjy4P+SYMAUQCzREBpSPgCb/K
	 j91iCwP4tQHq2qWyYIT4EkGSLBjzI7AtFzxBoe5zSuG1xMNVELI2eMAdZyK9HaRF3DFfp
	 1dlRoySuB4NcOv51yH+X+EPgcl8SyDZt6PlWMzaXXj14stf/mOesa6ApdJzWZLSKWe9Xg
	 O7tJ0sWLtWv1djhqbfrJUMPaG3z/dQUhpE0+LZll4quVaN6Mzb7fElC69Oen7OgndvAap
	 lB5p1qy+IPQ0GnG18efUqdSALx7gwwhbWLRVgboL145JZ+ph0EpZjOZLQawC1KqzNOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796572157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QCScOkNxLLmxGdI6h0NYobSrkWfisE5mcF8BqMOZur8=;
	b=NbNO1IAkzIG1uJwSCelOmhMlQYM1N+TfUwS3kRZijz9tpQfKqc1hLMoi727BgfD3efPS
	 4kHOUePbg1O65/OVU8w0duWm6iXxYDXio55s8cjAKLqw9Bjpk4VEavP7bKBP/xKZ5k2Bk
	 QcrA8J/yd2ekN+ZfbPXH7rZSUzSC7p/fHFSULDM/azB+ovpV0FHXlXzAohtkGVVel6vQh
	 iA2Q/qoNDh+m4WLFbmAm8JIk9BkYqNkuBh+AkRjmbRtS7miZ6FXQBSoJo2rq7Yho/cA8s
	 t6G5vZk4X/+XoLS6Ul1L/KJsvGOJyRmHbr1mHEfWsShcNpBiNB0hgPD9uWKBEIcrvzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MH4YEHwU;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C401D606A31F
	for <linux-staging@lists.linux.dev>; Sun,  6 Dec 2026 15:49:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C401D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MH4YEHwU
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1a3c08d6928so3763202c88.0
        for <linux-staging@lists.linux.dev>; Sun, 06 Dec 2026 07:49:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796572156; x=1797176956; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QCScOkNxLLmxGdI6h0NYobSrkWfisE5mcF8BqMOZur8=;
        b=MH4YEHwU4q9kQxGU5hajH5KpM25Ya8yd18BUplTRNW66pdLUrBeBgPObIO6TaPxx/P
         fSYxP4Yk6AOU/muaEFImLvti7DqvckBkrzCX2i2iygXIEUsqVd7ZyH+VpVuFKxduWhbU
         SR3jpdToWnHQ+B97JKgIztZ/BfO/2QFs7H+PBShz1Sc8czHpKezwTrzR9i667AwcARjO
         748Weg6g4mlAg+yy7WZx0R3+ZkJpGgogqLdZ7HI4m/dwS3kjQ+qR3Cpd1K7qcD4FBjXn
         W2YK9U2t9UWASVE5P1RHA8tiSm14f410O9q3Xu4KoiR1shnr0rjGB8APVWZeOOveMg11
         rR7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796572156; x=1797176956;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QCScOkNxLLmxGdI6h0NYobSrkWfisE5mcF8BqMOZur8=;
        b=yQxlg7UI4f6k2LvyE0R8IN277Q0hOpLaMLda23nJJzFhHmxl1ygWndKOgG5wrQDtNn
         0xLrc1RrY89p28D5fUE1y3X4FdXTw8fD4fSsTuoIE+eRBAgesqYaUkFCLZJruedMqgp/
         vo/zoyeqOuBBQhzwmU/PhGHn3cvFkRZ0Ebdlb7N/Y6v9GZD3xrQ9xMRxn+P/QUzqixbe
         hQtGyXUuF2W2KewoeRCWoir+8Zr3dUcUMIAMMDDN7hdquXS+osaJGCBmZKAgsjfT7DFj
         okXMQ+PTNZlTvWbRRI//e3RfbXcb/8mxRula39bbAS8aYFpFYHn+Jnm/DIfuRdgnWkQG
         BZXA==
X-Forwarded-Encrypted: i=1; AL+hErEtlkFNhS+55IOU4yQ/u/O0iKBungGCZ4XLx6+BecElsPXUm3qkAtRx5SypyiQSHeLmwmWxTRC3CZ+C95bn@lists.linux.dev
X-Gm-Message-State: APuU4Z80NZNvBYrQDov8Hw4ewTF2t9bTqWcMzguL0a9V7ZDv+99XRcbZ
	81igfBpl8qw7D7j8TDxPqElLPcCugAqG9CgXeXSGz0eTgw0bWJkL9Gq2
X-Gm-Gg: AZFdTZc4/0TjHXwVbuq2XwHTtKwjhSc3XqqooCvHwEc3lHQ7aoaC5atKe2zgGkFZfc/
	A1GruE6TWfsx5U3guBDKTQVSPd8zdSNOCvpasRzHf7S0fAiS1IDm336Kk2OLdBGXg/iElRomKGn
	DaaCGIE1PeBtEFicTgH4Mb4pGmzJZVJJOL/SW4RCERDLGcaqvSJOpJzypak4od9Y2X+8CWZHWGq
	AI6nDCNrTMCr35XxtwzShNLMU9Rnry0xz06AuDy18Y83rrUCSNHqqaB0tYF5tLbb6o0ve4AZm91
	he3SLGJK76oPnTsFP6QX0MuOeL6wa+gwdTre/6MXwycz95EkucaqV5B+wtimqsRyf9pPKR0kvGc
	j87Bk247q8GV4guYdDHY6sT5ffUZm/ev3caHNmO0ryRrORnhbMgojcesMthOGRWHOaQ9uAUBDxF
	TaSB1Nqc9f4ehuy6X0R6dEFL/jarFFIJx5vd+M7WafGrAaQflbuI4VKwx1MwZi6UF+KXDQMeoHN
	E4hu7skyztz1HQg7RgDBP0dR61P+Q5dyT5QaZ7df3GcyaTZjPsuuuttM0WVXEBtKQK3t0WT2/i8
	sFCQiMNh1jde7yGpG7yoHxlXfXO3LpD3bwFgmdA7p3cF9YJj/vwruQ==
X-Received: by 2002:a05:701a:c9dd:10b0:1af:16c4:d06b with SMTP id a92af1059eb24-1b5d71035b9mr7310937c88.10.1796572155876;
        Sun, 06 Dec 2026 07:49:15 -0800 (PST)
Received: from localhost.localdomain ([106.213.86.251])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6487115sm25674480c88.15.2026.12.06.07.49.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 07:49:15 -0800 (PST)
From: himanshu bakshi <himanshu.bakshi478@gmail.com>
To: andy@kernel.org,
	gregkh@linuxfoundation.org
Cc: dennylin0707@gmail.com,
	cenzhang@linux.microsoft.com,
	dri-devel@lists.freedesktop.org,
	linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev,
	Himanshu Bakshi <himanshu.bakshi478@gmail.com>
Subject: [PATCH] staging: fbtft: remove macro trailing semicolon
Date: Sun,  6 Dec 2026 21:18:59 +0530
Message-ID: <20261206154859.87489-1-himanshu.bakshi478@gmail.com>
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
Content-Transfer-Encoding: 8bit

From: Himanshu Bakshi <himanshu.bakshi478@gmail.com>

Remove trailing semicolons from macros and address checkpatch warning.

Signed-off-by: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
---
Testing:
- Compile tested only
---
 drivers/staging/fbtft/fbtft.h | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/drivers/staging/fbtft/fbtft.h b/drivers/staging/fbtft/fbtft.h
index 40a7567df1eb..dceadf052d64 100644
--- a/drivers/staging/fbtft/fbtft.h
+++ b/drivers/staging/fbtft/fbtft.h
@@ -277,7 +277,7 @@ static const struct of_device_id dt_ids[] = {					\
 	{ .compatible = _compatible },						\
 	{},									\
 };										\
-MODULE_DEVICE_TABLE(of, dt_ids);
+MODULE_DEVICE_TABLE(of, dt_ids)
 
 #define FBTFT_SPI_DRIVER(_name, _compatible, _display, _spi_ids)		\
 										\
@@ -301,7 +301,7 @@ static struct spi_driver fbtft_driver_spi_driver = {				\
 	.id_table = _spi_ids,							\
 	.probe = fbtft_driver_probe_spi,					\
 	.remove = fbtft_driver_remove_spi,					\
-};
+}
 
 #define FBTFT_REGISTER_DRIVER(_name, _compatible, _display)                \
 									   \
@@ -317,9 +317,9 @@ static void fbtft_driver_remove_pdev(struct platform_device *pdev)	   \
 	fbtft_remove_common(&pdev->dev, info);                             \
 }                                                                          \
 									   \
-FBTFT_DT_TABLE(_compatible)						   \
+FBTFT_DT_TABLE(_compatible);						   \
 									   \
-FBTFT_SPI_DRIVER(_name, _compatible, _display, NULL)			   \
+FBTFT_SPI_DRIVER(_name, _compatible, _display, NULL);			   \
 									   \
 static struct platform_driver fbtft_driver_platform_driver = {             \
 	.driver = {                                                        \
@@ -351,11 +351,11 @@ static void __exit fbtft_driver_module_exit(void)                          \
 }                                                                          \
 									   \
 module_init(fbtft_driver_module_init);                                     \
-module_exit(fbtft_driver_module_exit);
+module_exit(fbtft_driver_module_exit)
 
 #define FBTFT_REGISTER_SPI_DRIVER(_name, _comp_vend, _comp_dev, _display)	\
 										\
-FBTFT_DT_TABLE(_comp_vend "," _comp_dev)					\
+FBTFT_DT_TABLE(_comp_vend "," _comp_dev);					\
 										\
 static const struct spi_device_id spi_ids[] = {					\
 	{ .name = _comp_dev },							\
@@ -363,9 +363,9 @@ static const struct spi_device_id spi_ids[] = {					\
 };										\
 MODULE_DEVICE_TABLE(spi, spi_ids);						\
 										\
-FBTFT_SPI_DRIVER(_name, _comp_vend "," _comp_dev, _display, spi_ids)		\
+FBTFT_SPI_DRIVER(_name, _comp_vend "," _comp_dev, _display, spi_ids);		\
 										\
-module_spi_driver(fbtft_driver_spi_driver);
+module_spi_driver(fbtft_driver_spi_driver)
 
 /* Debug macros */
 
-- 
2.56.1

