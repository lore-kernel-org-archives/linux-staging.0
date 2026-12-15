Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339873;
	b=nUJm2DEN8+CJG7OUdgDMWY8nVtYEeeJ2PWLCWgevTILaVLPxMP/hqvDDFlQiWRXq2rB/
	 0fosUR5wzpRkryfl/fYNycbke4kI56EYlLoB5FQ/IsBAyaHsKFqrCQkD0xO3H1t1tPans
	 82P6QsYo+krVnR/LY3LMCDC4Casq2o0Ur6tHZ2w/NkwQMr0teYnSiBcIdjEpKUHsTO3yI
	 WDBFsJ+9vlPeo8EoIXas/dM6zx/R53sDsuMcc92QQlkdhuyk6ZdhDK7IsbPxzw2U6BB1U
	 PLmR0YlPFE9nm/LOMru9Dlc+XMBvuVvuYc715xTcKFSi1jZeSIXyi1V/S5ny1yeartQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Jn9mEH6q+NuLUTnZOlzgLzsrukskN0ckZZOHfNEk9WI=;
	b=p7VDZ0Eb9xof4osPeOJOcnLhNfCsvOSpgZBporekvB0IAhY2ohft9tJOQI/gpidL09j9
	 fHk5GgB+tjyfh9ZiWlSsBZAGLyESOxker3lcX5xzthTmOXlLp7UMNhg8xgEwBmNj+Aad1
	 +jCqeTaJ8zwxGEUJRwc+ztGDG/lEsSsTWVwGtpZw7b8zbmwhgMeisNloO1hJYJm3smYcK
	 7SesvTV3A4mN8SWgJAHZ66tEI1+GHqP4ZR903N+orM9Y/6vl65NhCW1Hl5fvCnOkDziGj
	 hWPM6M3TYTEyzmoe5jfmMLRAUWAPqVqhNfaRf3K0HD1hGxtwoLLNzpPEv2zCKCWUppw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gUZZcor/";
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5E85606A326
	for <linux-staging@lists.linux.dev>; Tue, 15 Dec 2026 13:04:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5E85606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gUZZcor/
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b41e5a1719so297907a91.3
        for <linux-staging@lists.linux.dev>; Tue, 15 Dec 2026 05:04:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797339872; x=1797944672; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jn9mEH6q+NuLUTnZOlzgLzsrukskN0ckZZOHfNEk9WI=;
        b=gUZZcor/neLI63Q5REriQPXbih0DEsyI3H59+cMooiEOHRgMqupzjm/dexRBQLVVef
         AJV/JjEtB/jAcKj4TVEDjtn/LYz+JypAOtYXNZiGHtn95m0QE5mnklq6kEuRQD2mQjm8
         fOoHSh4+zpS7dyW4eTmumCUCTT2zNCbolVzLH1qS5uovSFm26s8JrM4BrJwHBAKa32Cb
         5PFB1lS6ykkj5edBZXpqMD5j9Oj3IAumoxO3VJocSLElX4nANmglKTXtkB0klqDCbHJ8
         /K+7PyyP78kfKtAd1py1djfWiUJJ4C/HtmJZSK4qCOwglAMI0iQQRGzQLJAV4XGaC5EY
         OSEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339872; x=1797944672;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jn9mEH6q+NuLUTnZOlzgLzsrukskN0ckZZOHfNEk9WI=;
        b=wcMojBlxu4X9feVrP+6rULOaj9Cr9RVqlCYFCh8T8C2O03zTsFdOXfKNtBNZa13m0e
         RcPdOYSYp8V1otYBO8ri8FuTctjpuGiY+hCQk+gj3x7G9xRt8BtN3EuO2Hgdf+BHkRMl
         NX0h0OVftvmBZ5llM4DnVjrWtCxdWE6arMnz9P1tgVXasJnUiMU5/yZpExSnpssmQROT
         aPi4al1d+DSgT8QBCzZHcSj8COdsoAL9a7y5jbTGWHFw4ef9F7lncThx3Y62lt9our3C
         3oUC8zt4JvKnCAL3PZCzwJqMimLPg5hHmB0wSRW7J0JGGDT+W5aQuVLsiV7geC33XoD9
         R6Nw==
X-Forwarded-Encrypted: i=1; AL+hErHtCJJZl497C4JiJaMofJZhG5/ss8ZGwYIWyspmnF6QWSADfDBoxgtSm9rL9of8lMqJZ5gDr9bUYbvnXZeD@lists.linux.dev
X-Gm-Message-State: AB4q+uH2406RCvIknTYSgVVoJKuIGlW6O8WL60JCP90RZ0kqL0S23y4p
	aoVRkjR0U7Yn+QzLMShdOhRJ0/I6N+RVWLi5vaxxUdmk76TWOl3KZGIR
X-Gm-Gg: AZFdTZdCP/zr40FL+9d/OUF3pXwL20YPELS7uogl91fnzgC/b4y1tJkhWQYBU+YS9fD
	Al7/rNrtEb+Sw1ce3q4ji7X736diGq8LYnShnZ5ieXrwx1KOYGkT/bENz0ukfp/Hqvldz0SZrOf
	6SRPE7j5wULGLJM1vX4SVUusHRb+ZqaWp24jp1UIqdx0h6DH5lg0CUmzMDUivBBmwcJNMqJhwF+
	7h/ot923Xb3EwJC0MR17Li1fJc5KAmBIWZbqgLCm4D2/AYMCyb10rowRvLjcTLXfKn0kZdrc/wn
	dHwUbYXZyfi26Je8wVNswc6V2WxZtK0LqBYlnX0Ac2uYvsAd+D4q9EDEReomoRawHIZduWroGl9
	1zZylNix/5WRYrmiQRgd9GKAshSSIw7HFgOgsMWlPXvW5mchI3jWKXIctnTUtc9GznoXY9pS7ZB
	/6uYNM/mPkleRCbsatUDF63PwuK4isfWPtnBeu3eCc5S6WEf/WqnWfrKLwcYZATgOU9r00KoVwB
	59c8WLzNY8gTlew55Jn9mx2kBxfF6PsaKl7vK7kY7ojZ6VijRu3wLJDX6ZqJHm4JYUewvYDYgd7
	gL/Y6Ztp2yDCc4O8HB/1ZbX5aiZ4VLSgvk4OLD/zVMwZEN6JBFhW5cB3/SwXQsbrg+cm3w==
X-Received: by 2002:a17:90b:2b4d:b0:3b4:ab19:ae09 with SMTP id 98e67ed59e1d1-3b931c3bffamr1803834a91.52.1797339872143;
        Tue, 15 Dec 2026 05:04:32 -0800 (PST)
Received: from Vicious.localdomain ([103.37.82.147])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95e13sm3931458a91.5.2026.12.15.05.04.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:04:31 -0800 (PST)
From: Ashmit Kumar <work.ashmitkumar@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>
Cc: Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	David Lechner <dlechner@baylibre.com>,
	Dan Carpenter <error27@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	linux@analog.com,
	linux-iio@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Ashmit Kumar <work.ashmitkumar@gmail.com>
Subject: [PATCH v3 2/2] staging: iio: addac: adt7316-spi: Replace spi_write_then_read() with spi_sync_transfer()
Date: Tue, 15 Dec 2026 13:03:46 +0000
Message-ID: <20261215130347.3369-3-work.ashmitkumar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215130347.3369-1-work.ashmitkumar@gmail.com>
References: <20261212120144.6836-1-work.ashmitkumar@gmail.com>
 <20261215130347.3369-1-work.ashmitkumar@gmail.com>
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

spi_write_then_read() uses a single global mutex and bounce buffer shared
across all SPI devices in the system, which can cause lock contention.

Add an IIO_DMA_MINALIGN-aligned rx_buf to struct adt7316_spi_state (kept
in its own cache line so tx_buf and rx_buf can both be mapped safely within
the same spi_message), and replace spi_write_then_read() in
adt7316_spi_multi_read() with spi_sync_transfer() followed by memcpy().

Signed-off-by: Ashmit Kumar <work.ashmitkumar@gmail.com>
---
 drivers/staging/iio/addac/adt7316-spi.c | 33 +++++++++++++++++--------
 1 file changed, 23 insertions(+), 10 deletions(-)

diff --git a/drivers/staging/iio/addac/adt7316-spi.c b/drivers/staging/iio/addac/adt7316-spi.c
index 64b3d41b3fb3..592b1eb10800 100644
--- a/drivers/staging/iio/addac/adt7316-spi.c
+++ b/drivers/staging/iio/addac/adt7316-spi.c
@@ -29,7 +29,8 @@ struct adt7316_spi_state {
 	 * DMA (thus cache coherency maintenance) requires the
 	 * transfer buffers to live in their own cache lines.
 	 */
-	u8 buf[ADT7316_REG_MAX_ADDR + 2] __aligned(IIO_DMA_MINALIGN);
+	u8 tx_buf[ADT7316_REG_MAX_ADDR + 2] __aligned(IIO_DMA_MINALIGN);
+	u8 rx_buf[ADT7316_REG_MAX_ADDR] __aligned(IIO_DMA_MINALIGN);
 };
 
 /*
@@ -39,6 +40,15 @@ struct adt7316_spi_state {
 static int adt7316_spi_multi_read(void *client, u8 reg, u8 count, u8 *data)
 {
 	struct adt7316_spi_state *st = client;
+	struct spi_transfer xfers[2] = {
+		{
+			.tx_buf = st->tx_buf,
+			.len = 1,
+		},
+		{
+			.rx_buf = st->rx_buf,
+		},
+	};
 	int ret;
 
 	if (count > ADT7316_REG_MAX_ADDR)
@@ -46,23 +56,26 @@ static int adt7316_spi_multi_read(void *client, u8 reg, u8 count, u8 *data)
 
 	guard(mutex)(&st->lock);
 
-	st->buf[0] = ADT7316_SPI_CMD_WRITE;
-	st->buf[1] = reg;
+	st->tx_buf[0] = ADT7316_SPI_CMD_WRITE;
+	st->tx_buf[1] = reg;
 
-	ret = spi_write(st->spi, st->buf, 2);
+	ret = spi_write(st->spi, st->tx_buf, 2);
 	if (ret < 0) {
 		dev_err(&st->spi->dev, "SPI fail to select reg\n");
 		return ret;
 	}
 
-	st->buf[0] = ADT7316_SPI_CMD_READ;
+	st->tx_buf[0] = ADT7316_SPI_CMD_READ;
+	xfers[1].len = count;
 
-	ret = spi_write_then_read(st->spi, st->buf, 1, data, count);
+	ret = spi_sync_transfer(st->spi, xfers, ARRAY_SIZE(xfers));
 	if (ret < 0) {
 		dev_err(&st->spi->dev, "SPI read data error\n");
 		return ret;
 	}
 
+	memcpy(data, st->rx_buf, count);
+
 	return 0;
 }
 
@@ -76,11 +89,11 @@ static int adt7316_spi_multi_write(void *client, u8 reg, u8 count, u8 *data)
 
 	guard(mutex)(&st->lock);
 
-	st->buf[0] = ADT7316_SPI_CMD_WRITE;
-	st->buf[1] = reg;
-	memcpy(&st->buf[2], data, count);
+	st->tx_buf[0] = ADT7316_SPI_CMD_WRITE;
+	st->tx_buf[1] = reg;
+	memcpy(&st->tx_buf[2], data, count);
 
-	ret = spi_write(st->spi, st->buf, count + 2);
+	ret = spi_write(st->spi, st->tx_buf, count + 2);
 	if (ret < 0) {
 		dev_err(&st->spi->dev, "SPI write error\n");
 		return ret;
-- 
2.43.0

