Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797076929;
	b=W/XKhmu2MJC6goKaGi2R0lKxdLdueHwP71Yhw6K+yVEG5atuGiH3gevucIzwf5vwtMap
	 ltLSne/zAaXnXyFODg2occmycfZDMr084euGfK7fL4memDizcBENYuo6gNhdnOMmPAwlj
	 7/NhvQgBaSkfD/axOmpzV0uBWKSnTEjmzTPm0atsrnxq7E13LmYxuz8A/73S4Opp5uuNZ
	 IXyFXoeKhlPKRLg2K62bDRICZH2FMCxaqc/e73rdOEYYxSDoOVZnR9GIU6jDne7O99HXa
	 Y9TefIAKbug/pCc2qfCyaWsDeWY+wQYKP/BDHE8gmnv6cCrpo0QM8M0G9vpGDMu3R/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797076929;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=k7kt+Uh60VzZs56UVsH1uPg6YqXWuVRC1XbyNyqLFbA=;
	b=GEujFJkylrh7xzP67hJFPmtV+vpQCruwS3pTFdCDDRnKKMdRzPlDY3gEY7ZKxFyaajmL
	 9FNiO/S0ZSf8nTKwoqIukSUfeQ7rzDOKTUhO0mCO4pTEy5qC5zAWhD/rEoVIHjioZXEga
	 ESsrWN3+4nmVJ7yI78tlngElOJMIBkOVdPbqmi5pyGT4nwMcCeMVxEYVbklZFn/JbgC9Y
	 ZFRiX9dDao2LTRMa4rMw1c8LOrsgm2EsjJavpjE5bVFsRgMM9ZxeybD0IWQYOX/2AJ8DX
	 Cc9mVv0TddW6bWarGS3FDizbFkERkn15TtumTwk+EhbBsrH5egp+VScgifjT9fO9DXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YjitzfFf;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76552606A31D
	for <linux-staging@lists.linux.dev>; Sat, 12 Dec 2026 12:02:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76552606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YjitzfFf
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f02f04a426so15880935ad.1
        for <linux-staging@lists.linux.dev>; Sat, 12 Dec 2026 04:02:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797076929; x=1797681729; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k7kt+Uh60VzZs56UVsH1uPg6YqXWuVRC1XbyNyqLFbA=;
        b=YjitzfFfCwrT7abblvJynjLYtlmENbzXcvYE5C5yh6HOvRuFtkBobhVXHFdP/HW3kG
         YjEABSFGh46/MneoVoLDUZ46A52Y63EmyU47jvTK6wne+KTmh9DuX+W9NFqVOcBAmG4b
         +b1UvGsRBn7VYZRoacuBIT98vP4ex7QnvrmYvSg5TnfvbTICEZu0116WfDVqhw96b4NP
         oPUquxKoe6o3UnDDG2tJAb4S95EM7WAsnBiYktGyDvVTfsyEXClyKdJNOADDL3nIRSlk
         bccM5jHnuBMwjDqSQwD+PRvCdYywk4H3U+7zvzQEshLfsBY5iFPH2kx+/L/PH2cBqpbO
         HyIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797076929; x=1797681729;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k7kt+Uh60VzZs56UVsH1uPg6YqXWuVRC1XbyNyqLFbA=;
        b=ksqQ9k2l4WJ3dRof1vOoH3Bdkj1nPQcmt6nmJC6zh9wnScFi64mqVSKsGgsaJoxM0g
         2W+7mPyPCqpXMw1kWa0SzNgPwAYK8BfN7FXPYFGKFfVb/OQmT0+g0anjV//R4T2jK73+
         YksVE1bBuDEgX2nAMFydtYBwHYKYW9v0wWHFzPHv2nxG/5jzIwNJx1lyKEJgkLfp6Cjh
         6dDTidxTQpTMpuqxvpmKr3YAzpucNf2NVtN7H4PPjk0ckNKvKBHXmq6WuN1oXMcDqbIQ
         GBpbUvODruDiKkj4ZlCPQIr25adjk1/7PsY6AZfNKtiQBBqxPz/xQ7vzHaWxd/GUJ1BD
         y1UQ==
X-Forwarded-Encrypted: i=1; AL+hErHSdnikuukJFwA+LirBRQw8xGgbMwWusmXDfQ7V6ID4qA46KT0VzoHBBoTqKknSk9VAaG4zOAfHk+8jgb9S@lists.linux.dev
X-Gm-Message-State: AB4q+uGzzAae+xntON0qOjPNU4ncKwL/0gK+rIukcUD+YLLe+qrTD4lj
	m1kckISttj20aESXz0hU3e+UZmIe08pwytJTvuwfURNI39NbBhUDZeR3
X-Gm-Gg: AZFdTZffA+kGERO0m1QCT0pBo/SZHOwW88IBi5aVTlKQOYGx7czsSLvJ15fJMskw+TL
	/DMcEnXja4ToZfsJaAeadpg38cZvwON73u9YnGebZpKzfM/DtfcmVYPIfVsfrMYsOvENcXhahbn
	UXZ/9oVcqAuIIw2nx/7C+zSPPEPv8yyBEZ8xHS9947iQslCMvb1XgkR9bzmh1mf9G/fE/3wBo9s
	NeHmIBN3RsmuWkId+TdZNxTR/xT5yh0mm7GawI4eWPTEGKn2nkNJ4UWcqHrYqcNyCXIOQXHMkuc
	mnFCnINW7vdZsloWcUtmRAPO1908UqhwR4z1+agdp52y5PoE1oBVO4WRSSxg6+HuIhynSACVkGo
	Y/Yco8wWHO3HFMiARaF16P8qyFQBbxHd6HG1bUjuSFU1EIvlAlDiYMVTGFRLGHLt+3mvHyZAUKh
	45zZKVKrkj1iSsd/q5qFR2I4C1UbG9iLcBUPWyi7kUo+DGF89qQgUuPvZPRWbUg2I3xchEoSmkU
	XzgcFIUypP76FTI0+8CfX4EsSSsWfCcRmdBw+l+23b6pGKeYX0tZt3QBLV+gAPAI1S7SXd7yuiM
	kh1MdROqLbMJ5sKdkr1rV2L2JRueyNorsCig13d8RoXLWsB4ew8ejRdyn9iikpOvHo/IgQ==
X-Received: by 2002:a17:902:cec4:b0:2ea:192a:13b8 with SMTP id d9443c01a7336-2f49f529827mr12827245ad.20.1797076928729;
        Sat, 12 Dec 2026 04:02:08 -0800 (PST)
Received: from Vicious.localdomain ([103.37.82.147])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3078e42sm1922175ad.22.2026.12.12.04.02.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:02:08 -0800 (PST)
From: Ashmit Kumar <work.ashmitkumar@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>
Cc: David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux@analog.com,
	linux-iio@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Ashmit Kumar <work.ashmitkumar@gmail.com>
Subject: [PATCH] staging: iio: addac: adt7316-spi: Fix DMA-unsafe stack buffers in SPI transfers
Date: Sat, 12 Dec 2026 12:01:43 +0000
Message-ID: <20261212120144.6836-1-work.ashmitkumar@gmail.com>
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

In adt7316_spi_multi_read() and adt7316_spi_multi_write(), stack-allocated
buffers (cmd and buf) are passed directly to spi_write(). Because SPI
controllers may perform DMA directly on spi_write() buffers, passing stack
memory is not DMA-safe and can trigger DMA-API warnings or corrupt memory
when CONFIG_VMAP_STACK is enabled.

Replace both spi_write() calls with spi_write_then_read(), which uses an
internal DMA-safe bounce buffer.

Signed-off-by: Ashmit Kumar <work.ashmitkumar@gmail.com>
---
 drivers/staging/iio/addac/adt7316-spi.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/staging/iio/addac/adt7316-spi.c b/drivers/staging/iio/addac/adt7316-spi.c
index 459dd7416b1d..92836075e2c7 100644
--- a/drivers/staging/iio/addac/adt7316-spi.c
+++ b/drivers/staging/iio/addac/adt7316-spi.c
@@ -34,7 +34,7 @@ static int adt7316_spi_multi_read(void *client, u8 reg, u8 count, u8 *data)
 	cmd[0] = ADT7316_SPI_CMD_WRITE;
 	cmd[1] = reg;
 
-	ret = spi_write(spi_dev, cmd, 2);
+	ret = spi_write_then_read(spi_dev, cmd, 2, NULL, 0);
 	if (ret < 0) {
 		dev_err(&spi_dev->dev, "SPI fail to select reg\n");
 		return ret;
@@ -65,7 +65,7 @@ static int adt7316_spi_multi_write(void *client, u8 reg, u8 count, u8 *data)
 	for (i = 0; i < count; i++)
 		buf[i + 2] = data[i];
 
-	ret = spi_write(spi_dev, buf, count + 2);
+	ret = spi_write_then_read(spi_dev, buf, count + 2, NULL, 0);
 	if (ret < 0) {
 		dev_err(&spi_dev->dev, "SPI write error\n");
 		return ret;
-- 
2.43.0

