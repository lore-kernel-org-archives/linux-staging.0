Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282069;
	b=YyFKDNRpml4hHT1aF530SC23FsvOVsZ0rhDEdTkniM+4PLhbYoHvg5GaNo+OggV0kEGW
	 hgSu/FYlCZbL/9VoBtBBpxth7/2j1XGpz8m69mZwajkzg1PHv22rws4jTt9Pfv5Jk40k3
	 qxtwHfLUF4XCfyrOgsLOQt6XPCm2iL/OSGoWmHzF00hf3X5K969LEY4veMBt984m3sp66
	 mISXP0Aeb+K8qBiPifR2xCuB4J5MSX42MFh0L/VtHnt9t1YSqKkB+58+pXpDhXBVeNU04
	 qXskZmMyLPLz7TQ0CsfCv/iiedUAkbXAHuwqW2oZztOU0oiejqeMTk3HaDlnaN81EuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282069;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aG0RZVfTXgNTilyT8qvpK/3KaKgMa4XFf3w5evhmWRA=;
	b=RWZ5HwIjvEtjMWASO+lCwFTuuFWn2DT1e2Tns2AeXRdoDuBIAm3e4ZuuYxP7xc6yy6qV
	 oQOK2t5RLHI89s4KA/b9XtvO0Mw4Tb3j65JZNq1YBvrQHOurCo4GRswHLnT9QX+fjo/Rs
	 duIuZKvO06hc9dT3nj00sPzuMcqc+yv4VTdb89ADMUawIqGSeGzQ8q+J7m2Gsf4wl1M4R
	 7zOTbEVlzfcgs7bZNqCIWo+Uj71cgbUlI2tbhA3BX773SyeCQNqJvNZUSrMQBt/admnao
	 3BcNTodtDYbjn2xcRzS6D/XYwb3P6spLl5/8iFYcL5IbdJ0jTOifxQKbd7JOT4Kp8RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rJdGcOlb;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D040A606A326
	for <linux-staging@lists.linux.dev>; Mon, 14 Dec 2026 21:01:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D040A606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rJdGcOlb
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b877050391so288458a91.0
        for <linux-staging@lists.linux.dev>; Mon, 14 Dec 2026 13:01:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797282068; x=1797886868; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aG0RZVfTXgNTilyT8qvpK/3KaKgMa4XFf3w5evhmWRA=;
        b=rJdGcOlbbXvfMPzI3tCBaBGQe2ri4pS9as8bM/3GZPloWRHrHwwl/RGMlg8q9E9Vgz
         9U6JIVhD2lQEFw11XBUZH4vdNZRxN0wvECVclRlw315v9eKynHq2citsBr+vShVTF5cb
         jLZD20P0ALPzwoF7o4ScM7XdauJ/rMvFWVOS4z5ysw+8gDCGSYDZAgNIQkGlek9VlIi3
         pYlV0i0qwpacFg53WWv7ZxTuzrCk8lKd67GI3ZJXJcM21TaCElJCeSeftg7aBSIozdS+
         8QGhW8jYsw18Yyk4ZEryYfxeD38pQ4MBtYK9Yd487OXcNDrz+AmFbeKGJ3fz0T5UGjaS
         W0CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797282068; x=1797886868;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aG0RZVfTXgNTilyT8qvpK/3KaKgMa4XFf3w5evhmWRA=;
        b=MWUBBhkV7XwM61H8/asD4Qeie4nzchTz7z7UILt3UNsoXzOALBM22xbVhtq0SYTCrH
         zNoUc+8rZiOqB03p4ScaJ7EMkbb0SYbKQac+OtGWNZHxr2NIhgX5LI3yYslTBvzCKBHW
         EST1DIPJLpLt95tfwnlgcnX6KYIRRC+Wx0jI8dq8TTFxayHFfYotLcliZ36HMedTemZQ
         Kp7t+scAI9MBBVAzwdXBuKxQe3ti71ZFdz8+jMvW359NQsmnes2YbBuqhyQXcytD66Qa
         KQ/uTRtgJbfsDLcQ2Up0sHmVkKSbEbtqWjPtr4ZJ9cB7REkArqxZTDtpKsXMU+OxASqG
         pO/Q==
X-Forwarded-Encrypted: i=1; AL+hErGp9xsBxW4hXlB5lt1rWcZeh7n5S7znNe62mm9CUVq7Du/PD8PpEDBpUmOapyErL5rK4oSFIsPLEXU9j4tf@lists.linux.dev
X-Gm-Message-State: AB4q+uGR1/JrsAsn9FaumXGHI6Ia09G07OGX0X4Mc/ZF0bpJxdKfxXzd
	kIiR4uxwvMVU/Co6u/ge1OBwySPO7ZOFn0nH2vKpglVO6vTgMQ7+ruYjlYi4ZExT
X-Gm-Gg: AZFdTZem2k+K9aPSJNhfzBYixos1VFIugfRBOeOvMErqSjSfL5RK+886IwvULkxO3u4
	2npzOYnRRv88Cps+b/HpqoQg3SonEfyeYTraXU9pUdOIZnyjKxsgLcnQ2I9pi/x+hKZDFuTX95B
	AFouc3i0hfrWBwAUKZwaV9og/MKVQfB7Eqqb8Jvv5anUSRyu7qbjqmywSwiNN62Yk2KXCCISc8L
	KkQY3izDT511R3vCEswrd2adEcDouHK5g61OUMG1OpktRBfpFSDe07y2g000rFvIUnhcgD2MR3s
	bdVJtA64R+VxdeJCN7qWnSyi9l0uTG17Hth9Ys/HzS83FHbiWVjkPZGHlpysCbdLNP1vun5RI9p
	FKEDSioCmRhEmG3hjcV7NuGyKoKHVN1fI2cafskBaKE/Vlpi+sjZ3cdun6rgKK1p6oPp0nuQwXI
	FE/OWvg0sjf1dmxoa+eLJKM1EN/oRuhTFk218NmTs7xPT8QYkOMALmt9dGAZEuJIQfTFmf5UJ2Y
	CESxHc40j/qXDs6xJxuIEDgYp244/ax+VQ1T2LqzVC4yAXcb9kP4yCVnyji9CTYxriVL3xQbKE3
	ZBjFKpq0HVBi2h9a1ptlfL5PEwHTVdlSq7AMxuViqpphCFK6NAtucaJLnGyfpzb1Ng+Zeg==
X-Received: by 2002:a17:90b:1a8c:b0:3ac:9669:8461 with SMTP id 98e67ed59e1d1-3b931993455mr116341a91.15.1797282067774;
        Mon, 14 Dec 2026 13:01:07 -0800 (PST)
Received: from Vicious.localdomain ([103.37.82.147])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3078d56sm54179485ad.13.2026.12.14.13.01.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:01:07 -0800 (PST)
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
Subject: [PATCH v2] staging: iio: addac: adt7316-spi: Fix DMA-unsafe stack buffers in SPI transfers
Date: Mon, 14 Dec 2026 21:00:39 +0000
Message-ID: <20261214210039.6309-1-work.ashmitkumar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212120144.6836-1-work.ashmitkumar@gmail.com>
References: <20261212120144.6836-1-work.ashmitkumar@gmail.com>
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
with IIO_DMA_MINALIGN-aligned tx_buf and rx_buf buffers, protect buffer
accesses with a per-device mutex (devm_mutex_init() and guard(mutex)), and
use spi_write() and spi_sync_transfer() instead of spi_write_then_read()
to avoid global lock contention.

Suggested-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Ashmit Kumar <work.ashmitkumar@gmail.com>
---
Changes in v2:
- Replace spi_write_then_read() with per-device DMA-aligned tx_buf and
  rx_buf (IIO_DMA_MINALIGN) in a new struct adt7316_spi_state allocated via
  devm_kzalloc(), using spi_write() and spi_sync_transfer() instead.
- Add a per-device mutex (devm_mutex_init() and guard(mutex)) to serialize
  access to the shared transfer buffers.
- Add Suggested-by tag for Andy Shevchenko.

 drivers/staging/iio/addac/adt7316-spi.c | 88 ++++++++++++++++++-------
 1 file changed, 64 insertions(+), 24 deletions(-)

diff --git a/drivers/staging/iio/addac/adt7316-spi.c b/drivers/staging/iio/addac/adt7316-spi.c
index 459dd7416b1d..815c2834c790 100644
--- a/drivers/staging/iio/addac/adt7316-spi.c
+++ b/drivers/staging/iio/addac/adt7316-spi.c
@@ -6,11 +6,15 @@
  * Copyright 2010 Analog Devices Inc.
  */
 
+#include <linux/cleanup.h>
 #include <linux/device.h>
+#include <linux/iio/iio.h>
+#include <linux/interrupt.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
-#include <linux/interrupt.h>
+#include <linux/mutex.h>
 #include <linux/spi/spi.h>
+#include <linux/string.h>
 
 #include "adt7316.h"
 
@@ -18,60 +22,84 @@
 #define ADT7316_SPI_CMD_READ		0x91
 #define ADT7316_SPI_CMD_WRITE		0x90
 
+struct adt7316_spi_state {
+	struct spi_device *spi;
+	struct mutex lock; /* serialize SPI transfer buffer access */
+	/*
+	 * DMA (thus cache coherency maintenance) requires the
+	 * transfer buffers to live in their own cache lines.
+	 */
+	u8 tx_buf[ADT7316_REG_MAX_ADDR + 2] __aligned(IIO_DMA_MINALIGN);
+	u8 rx_buf[ADT7316_REG_MAX_ADDR] __aligned(IIO_DMA_MINALIGN);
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
 		count = ADT7316_REG_MAX_ADDR;
 
-	cmd[0] = ADT7316_SPI_CMD_WRITE;
-	cmd[1] = reg;
+	guard(mutex)(&st->lock);
 
-	ret = spi_write(spi_dev, cmd, 2);
+	st->tx_buf[0] = ADT7316_SPI_CMD_WRITE;
+	st->tx_buf[1] = reg;
+
+	ret = spi_write(st->spi, st->tx_buf, 2);
 	if (ret < 0) {
-		dev_err(&spi_dev->dev, "SPI fail to select reg\n");
+		dev_err(&st->spi->dev, "SPI fail to select reg\n");
 		return ret;
 	}
 
-	cmd[0] = ADT7316_SPI_CMD_READ;
+	st->tx_buf[0] = ADT7316_SPI_CMD_READ;
+	xfers[1].len = count;
 
-	ret = spi_write_then_read(spi_dev, cmd, 1, data, count);
+	ret = spi_sync_transfer(st->spi, xfers, ARRAY_SIZE(xfers));
 	if (ret < 0) {
-		dev_err(&spi_dev->dev, "SPI read data error\n");
+		dev_err(&st->spi->dev, "SPI read data error\n");
 		return ret;
 	}
 
+	memcpy(data, st->rx_buf, count);
+
 	return 0;
 }
 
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
+	st->tx_buf[0] = ADT7316_SPI_CMD_WRITE;
+	st->tx_buf[1] = reg;
+	memcpy(&st->tx_buf[2], data, count);
 
-	ret = spi_write(spi_dev, buf, count + 2);
+	ret = spi_write(st->spi, st->tx_buf, count + 2);
 	if (ret < 0) {
-		dev_err(&spi_dev->dev, "SPI write error\n");
+		dev_err(&st->spi->dev, "SPI write error\n");
 		return ret;
 	}
 
-	return ret;
+	return 0;
 }
 
 static int adt7316_spi_read(void *client, u8 reg, u8 *data)
@@ -90,14 +118,15 @@ static int adt7316_spi_write(void *client, u8 reg, u8 val)
 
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
@@ -106,6 +135,17 @@ static int adt7316_spi_probe(struct spi_device *spi_dev)
 		return -EINVAL;
 	}
 
+	st = devm_kzalloc(&spi_dev->dev, sizeof(*st), GFP_KERNEL);
+	if (!st)
+		return -ENOMEM;
+
+	st->spi = spi_dev;
+	ret = devm_mutex_init(&spi_dev->dev, &st->lock);
+	if (ret)
+		return ret;
+
+	bus.client = st;
+
 	/*
 	 * The device powers up in I2C mode. Switching to SPI mode
 	 * requires sending a sequence of SPI writes as described in
@@ -118,9 +158,9 @@ static int adt7316_spi_probe(struct spi_device *spi_dev)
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

