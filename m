Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339867;
	b=tg/KuLIMwmK2ia6g57AVfJX95JVb5tyGpJGmYKYBzg6Y8jWU4wulaGeSW5+jkveOk9Rg
	 53fipvoS/TG1fMxl/wDbYEF/YE0WHBy95OmgEMxnU0p1otxD8LamYQysOfjDtHvoVT3Uq
	 myKoCJ0YyGTRVKCPV/9mazb3kTqbFpuImKUOLkAjS6WGrIdeMmtSs4tbAHf+YP706WI0G
	 FnKjMP7EMKd011faNQNhzaYWTtjz6UVNpKZ8UhdhWzI8yASvUkwaUAzhgYixVgTqkbvEL
	 l69Qi7OxxzbLGMlP1wePgqcFrCEgOFZngImSyAdtw42ADfLEUNGHbr3/xSVLvJXZ2iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lsgCZtgrRbj3ajtnnrOyBki0Tu767W0NMp3p7zDLlFw=;
	b=pres0rRtFSbnKlypno6YqZQmOjpmcnFHpx/+x0xNCSgEewEIvxAH9T+RsNvgsK1tRRZm
	 niArW1vMln7Ea7JfJXPALPNpIWFKIJwwg9IYU16C+mRcPKIBCeyCs3xpNi3Y1TIMVIWC/
	 9Z+ANASGtOqPjaIa/TH/+YtxZeJ2268tSg6aG2VRWrdBijVkFWM9Z1U0gmvZGe1FxO7Ym
	 6sRoCkBOXGvGD7mQHBlWIRQEFSMmsuy4s0q1etqpOeodRjJkhXmIc5LzBExsJp7Yqn6gn
	 vr6W2EodrnKGnyrQ6RzBXplz8nN1eguAqHWGprZfO3JsnKG8K5azr0xJr2tXoHN3eYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JIDHCSB8;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6230C606A321
	for <linux-staging@lists.linux.dev>; Tue, 15 Dec 2026 13:04:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6230C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JIDHCSB8
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so389720a91.0
        for <linux-staging@lists.linux.dev>; Tue, 15 Dec 2026 05:04:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797339867; x=1797944667; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lsgCZtgrRbj3ajtnnrOyBki0Tu767W0NMp3p7zDLlFw=;
        b=JIDHCSB8S1TgRdTEeYiP/Ej/g4sQP8LRkPfKGrr1bzg9U0Nk/ZhxOmKvWftaoDy05z
         sK9eTi/8diu7hIMNrtAFE8Wvl9Hp+5jCXsyF9WttG5+ZShbcWepga8djUPvo//Gjgn31
         GRVs0T8+LiVrygXcO5rs3yfXlDEgnsnO9l0/gx8qNkj427E/YvatydwO2/+YoVkeqICr
         6u3nNCK6DL25SQZuFgC+C64Fq1wZ3FOVTvdB7ns3dUujlU4BoQaswnHgj74z62UZlaXK
         lp3IpTtewJwpMJf2hXW8Q9kdj4epV81wjdcGubK9sQg3QV36VpTdfp+jVJ0394vXCVqM
         z6Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339867; x=1797944667;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lsgCZtgrRbj3ajtnnrOyBki0Tu767W0NMp3p7zDLlFw=;
        b=m4ZfuGL+31FKwfky8JAJeVgCjRxQuzV01oDh7BOzSRpw2lphellJv/u1ra3C681Rge
         LicaeOo2URCNOtQKmlReQh1Hb6ubLoLxM5tXPH+po7f26uchpdsC0fCRXgXiBkZ2SDr+
         yc3kp6eapaqqddzr/ep8niFY7IY16xAf7TwLyL0mFq5ZSmk9VjYtDtJFBGTP2tHLZ+Td
         JCb5EdkqiavRhIByyftZ7YC+hUwfKO05uz92tTZjoYN5QBDFHGmt3k5NUj0pemDQMB0d
         d8pQ7FLKmVKzA8TBTZ29ymgzHn6eSHKaM0OVIeUzMw+fmnVCpuLMyEclVkMTfcQEXxWu
         IYCA==
X-Forwarded-Encrypted: i=1; AL+hErHlONxCmJMwJpP9U/d2sZtuFVrgftGxX0JItn4fpOTyjBOJz+Te8axjDFF4IDjEG5IDQ5cxOw4k4BdpgsDl@lists.linux.dev
X-Gm-Message-State: AB4q+uGnzNSyGj6PAz43F58IVOFrjTYFl79YOXH5+3uJ/ykw5lrSsUib
	p27ufnOeIFkqgau5+QbimINcTsoA4Mo+V6posEK5Ofli3OMKDHTQ9FNEYkiVAcTG
X-Gm-Gg: AZFdTZdhuXdX72MVnyYOyNGpc0eB5EYazo7j+5H2iTy38BIJ514cptKJAtQm0X3deVv
	y+cQBGg64WjTlxvL/l0FeZKFagx7WDK2I4w31PHn8TuY8wScH3lZQqHPmP6yZfSLIXJaoSWMUb4
	OH8Q3JsRBluv7dBLOIpgFHV55zpwX+WCSE4j/FNCvK+LiehxKjO7fdbfSIm46UDQnmjyIYzHK6Y
	cAxhC5Blq7al38d3BrPGpGERdFQC3V2iQEc1E6gcssM0s1Y4WFb6S/2OuJmaGAyTh81PXGwm2ye
	7gHqCTrx84wqaERS9jtrPzjI7NriSWq4Yy9ZW5pVZu0QH7pvXUv8zXsbayAUddmhFjNqIa7VF3U
	gwDuEHfpuK6zuX+zd4WaZ+sy80NMuFlflMxrNj/fktPuQCbBFT31shKUOhj2o2UqPG7o/rrnsGO
	UU8D99+CDjTf/TB6TyyLe/0xeVhjnO9YTbbgk1GNqbfLIFddPZd0JCd5CtKjROWG31BTtHM50Gg
	qYu903suUHqlnvdfrgRLhBxVmOC2D+W4RYEjFEDP/y4cLpnFz6J6CcZNNAzvWW+sQs7qPHUEKTo
	oAUzLb3BdXGUl95y2zIT4pfXkDLgwNVmyN28h5BYfS8GzrrUgG+hkXtOzt6O9Pft35a9+jGD57v
	ZCBjFXZHfhlHXgY4=
X-Received: by 2002:a17:90b:2750:b0:3b0:91ce:672e with SMTP id 98e67ed59e1d1-3b93135c45emr1989598a91.17.1797339866648;
        Tue, 15 Dec 2026 05:04:26 -0800 (PST)
Received: from Vicious.localdomain ([103.37.82.147])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95e13sm3931458a91.5.2026.12.15.05.04.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:04:26 -0800 (PST)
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
Subject: [PATCH v3 1/2] staging: iio: addac: adt7316-spi: Fix DMA-unsafe stack buffers in SPI transfers
Date: Tue, 15 Dec 2026 13:03:45 +0000
Message-ID: <20261215130347.3369-2-work.ashmitkumar@gmail.com>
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

In adt7316_spi_multi_read() and adt7316_spi_multi_write(), stack-allocated
buffers (cmd and buf) are passed directly to spi_write(). Because SPI
controllers may perform DMA directly on spi_write() buffers, passing stack
memory is not DMA-safe and can trigger DMA-API warnings or corrupt memory
when CONFIG_VMAP_STACK is enabled.

Add a per-device struct adt7316_spi_state allocated via devm_kzalloc()
with an IIO_DMA_MINALIGN-aligned transfer buffer, protect buffer accesses
with a per-device mutex (devm_mutex_init() and guard(mutex)), and use
st->buf with spi_write().

Suggested-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Ashmit Kumar <work.ashmitkumar@gmail.com>
---
 drivers/staging/iio/addac/adt7316-spi.c | 74 +++++++++++++++++--------
 1 file changed, 51 insertions(+), 23 deletions(-)

diff --git a/drivers/staging/iio/addac/adt7316-spi.c b/drivers/staging/iio/addac/adt7316-spi.c
index 459dd7416b1d..64b3d41b3fb3 100644
--- a/drivers/staging/iio/addac/adt7316-spi.c
+++ b/drivers/staging/iio/addac/adt7316-spi.c
@@ -6,11 +6,15 @@
  * Copyright 2010 Analog Devices Inc.
  */
 
+#include <linux/cleanup.h>
 #include <linux/device.h>
+#include <linux/iio/iio.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
 #include <linux/interrupt.h>
+#include <linux/mutex.h>
 #include <linux/spi/spi.h>
+#include <linux/string.h>
 
 #include "adt7316.h"
 
@@ -18,33 +22,44 @@
 #define ADT7316_SPI_CMD_READ		0x91
 #define ADT7316_SPI_CMD_WRITE		0x90
 
+struct adt7316_spi_state {
+	struct spi_device *spi;
+	struct mutex lock; /* serialize SPI transfer buffer access */
+	/*
+	 * DMA (thus cache coherency maintenance) requires the
+	 * transfer buffers to live in their own cache lines.
+	 */
+	u8 buf[ADT7316_REG_MAX_ADDR + 2] __aligned(IIO_DMA_MINALIGN);
+};
+
 /*
  * adt7316 register access by SPI
  */
 
 static int adt7316_spi_multi_read(void *client, u8 reg, u8 count, u8 *data)
 {
-	struct spi_device *spi_dev = client;
-	u8 cmd[2];
+	struct adt7316_spi_state *st = client;
 	int ret;
 
 	if (count > ADT7316_REG_MAX_ADDR)
 		count = ADT7316_REG_MAX_ADDR;
 
-	cmd[0] = ADT7316_SPI_CMD_WRITE;
-	cmd[1] = reg;
+	guard(mutex)(&st->lock);
 
-	ret = spi_write(spi_dev, cmd, 2);
+	st->buf[0] = ADT7316_SPI_CMD_WRITE;
+	st->buf[1] = reg;
+
+	ret = spi_write(st->spi, st->buf, 2);
 	if (ret < 0) {
-		dev_err(&spi_dev->dev, "SPI fail to select reg\n");
+		dev_err(&st->spi->dev, "SPI fail to select reg\n");
 		return ret;
 	}
 
-	cmd[0] = ADT7316_SPI_CMD_READ;
+	st->buf[0] = ADT7316_SPI_CMD_READ;
 
-	ret = spi_write_then_read(spi_dev, cmd, 1, data, count);
+	ret = spi_write_then_read(st->spi, st->buf, 1, data, count);
 	if (ret < 0) {
-		dev_err(&spi_dev->dev, "SPI read data error\n");
+		dev_err(&st->spi->dev, "SPI read data error\n");
 		return ret;
 	}
 
@@ -53,25 +68,25 @@ static int adt7316_spi_multi_read(void *client, u8 reg, u8 count, u8 *data)
 
 static int adt7316_spi_multi_write(void *client, u8 reg, u8 count, u8 *data)
 {
-	struct spi_device *spi_dev = client;
-	u8 buf[ADT7316_REG_MAX_ADDR + 2];
-	int i, ret;
+	struct adt7316_spi_state *st = client;
+	int ret;
 
 	if (count > ADT7316_REG_MAX_ADDR)
 		count = ADT7316_REG_MAX_ADDR;
 
-	buf[0] = ADT7316_SPI_CMD_WRITE;
-	buf[1] = reg;
-	for (i = 0; i < count; i++)
-		buf[i + 2] = data[i];
+	guard(mutex)(&st->lock);
+
+	st->buf[0] = ADT7316_SPI_CMD_WRITE;
+	st->buf[1] = reg;
+	memcpy(&st->buf[2], data, count);
 
-	ret = spi_write(spi_dev, buf, count + 2);
+	ret = spi_write(st->spi, st->buf, count + 2);
 	if (ret < 0) {
-		dev_err(&spi_dev->dev, "SPI write error\n");
+		dev_err(&st->spi->dev, "SPI write error\n");
 		return ret;
 	}
 
-	return ret;
+	return 0;
 }
 
 static int adt7316_spi_read(void *client, u8 reg, u8 *data)
@@ -90,14 +105,15 @@ static int adt7316_spi_write(void *client, u8 reg, u8 val)
 
 static int adt7316_spi_probe(struct spi_device *spi_dev)
 {
+	struct adt7316_spi_state *st;
 	struct adt7316_bus bus = {
-		.client = spi_dev,
 		.irq = spi_dev->irq,
 		.read = adt7316_spi_read,
 		.write = adt7316_spi_write,
 		.multi_read = adt7316_spi_multi_read,
 		.multi_write = adt7316_spi_multi_write,
 	};
+	int ret;
 
 	/* don't exceed max specified SPI CLK frequency */
 	if (spi_dev->max_speed_hz > ADT7316_SPI_MAX_FREQ_HZ) {
@@ -106,6 +122,18 @@ static int adt7316_spi_probe(struct spi_device *spi_dev)
 		return -EINVAL;
 	}
 
+	st = devm_kzalloc(&spi_dev->dev, sizeof(*st), GFP_KERNEL);
+	if (!st)
+		return -ENOMEM;
+
+	st->spi = spi_dev;
+
+	ret = devm_mutex_init(&spi_dev->dev, &st->lock);
+	if (ret)
+		return ret;
+
+	bus.client = st;
+
 	/*
 	 * The device powers up in I2C mode. Switching to SPI mode
 	 * requires sending a sequence of SPI writes as described in
@@ -118,9 +146,9 @@ static int adt7316_spi_probe(struct spi_device *spi_dev)
 	 *
 	 * TL;DR: Do not change this!
 	 */
-	adt7316_spi_write(spi_dev, 0, 0);
-	adt7316_spi_write(spi_dev, 0, 0);
-	adt7316_spi_write(spi_dev, 0, 0);
+	adt7316_spi_write(st, 0, 0);
+	adt7316_spi_write(st, 0, 0);
+	adt7316_spi_write(st, 0, 0);
 
 	return adt7316_probe(&spi_dev->dev, &bus, spi_dev->modalias);
 }
-- 
2.43.0

