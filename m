Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819367;
	b=dfpweFSlMgmDxHUDDihuzVno8XgFsWoMwbTR32F5xyoOJywsjCbETeDXxi2IzlWIRoTH
	 MYA1d8QlRDlWzfkS+MGKtuld7J8SGA7BZP3W2TGkhALRzsCgtewJ+ngI2g00UU/YPdpQ2
	 JJ7CH9c8n3LmZAhNYalNgPkkJKdp7mJil9CvSkxecPHQfrsaMiIXcUrP/kXQDaEaYkQyZ
	 l5eU8GOB8+JSCObjqa+9FN/arvpb31PYuib7v5W/qeVGRLFLYqUJ+7oQl3TLEOOKZNbEH
	 acVyZI52gKP3KU2+TWDhp3Lws/ZRLf9iusgB+gp2D5kl3aIOxdvL9MYD20xs5OO6hnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=O+2+6luYP/MlAqobwi5Bto9fsVvQdt4xJPUyvmEi4kA=;
	b=J1FVdP43IUzGUIF8smguD01WmesHW6nQWfkehW2j73chAnJ/RP08aBpDG0B+w0zy9NUb
	 7jJsBNAlHN+6PskioIjyEvmW3W289o7V+zDUWGQ5J2jG5O492VJbdK4e9wTYwrwO5sgyW
	 ZZepBrE842AxAd5tSautxbRJrft5622Y3HhkvTHNfGSuJ5G+c1Bxdbvvc5A2EBaZE3nRz
	 Dsyq9yqwHdzqlCBRK9aO02R940u99+6ol+gLVJ7fFVy9e4qwTQtCJLDnK95/+tyVh0PgA
	 fuKRrYCLE1dF+uM2L5YlJILtSQjLvWWvLxWv1O2isDb3S7mr6/AwKjOE2s6lYmRfVDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h6pL5zmd;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD70E606A31D
	for <linux-staging@lists.linux.dev>; Wed,  9 Dec 2026 12:29:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD70E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h6pL5zmd
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso1684455eec.0
        for <linux-staging@lists.linux.dev>; Wed, 09 Dec 2026 04:29:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796819366; x=1797424166; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O+2+6luYP/MlAqobwi5Bto9fsVvQdt4xJPUyvmEi4kA=;
        b=h6pL5zmduuZYE/xntQ2k4SpXRMYZHOgLnVPSjSUaVMPuCPq/Kfj7myiIzYh5UFYp0X
         XFztANoz5ZxdiHTvHEfWTAT1hDz7r/b11lkv+Dutm/zYEd8GNDmOhR2bsnHgqECDPzgK
         kjj/c6rxi41Y43xNRkplWqmwdJBThXIN5pjhGkSCpy2wULYTZNmpUcZiqPCwnvcZnz5S
         QMBbgdB4+wAD/f7xWFJmvMyOhdxrWubvVyMzcDLKnyRKniCuUwwZjehGT4BTWrJp9yrS
         ZjmHYsLa4ZDcGGEdOtJgsyjoVLMkcbYDZs0phqsOvafSz4G4ehzQr+UZBzsGopa2tACX
         bvBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796819366; x=1797424166;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O+2+6luYP/MlAqobwi5Bto9fsVvQdt4xJPUyvmEi4kA=;
        b=YO0MbWLNBjOzi1fkl8/ykIPhAzx8FmcFmpKixeW5tbY7XZN7M8ktms8nGn9FxdkgiJ
         T2LDIp/VEEf4ST7mifXd7vfeguapau/O9nIr6o5wf0w1jREOuasS3saleVTuLVbJzb4D
         dMss22YQf87fInvxkRbusyEmdRXp+rD2Hyo3slfHdn2k6pnCGIjlJwS+KUDxEs4gMUYr
         zMnwxsQhEwis9vAPK2EQFutyAEzEvpt+woeIHD0yRu79ex8Y3a00fwcpzon+WIrqxu0B
         5vjlhJHpysvBPh3VvgOq2lpJFEf8uegxZRMojxGmFOlx/uvQM9760/A+sG0DZmSReubB
         jQtQ==
X-Forwarded-Encrypted: i=1; AL+hErH82GJdD70C4GMHU+o69rZXoMsTNd3aJaKmN+yRkEmWTWIqoSk0Hqmao9Orie6+IoXPeyMBdHXio/1XCbXA@lists.linux.dev
X-Gm-Message-State: AB4q+uExCmonFle9kdiBST22IDXjeoXWigfnf8k95Gs7FaiCKPAzCX77
	Mn4BGAi+TSFWCWMqZyX89OzFUwHjBLkIJOXJkVHeWSJa7a8w6z7z50oV
X-Gm-Gg: AZFdTZfWu8p8XAUxjy0pLjsscdajnqCQqjVmDsyoUcWF+nlCPwc2BtB5AJ2SOqZqlbu
	p39mI4ZHXHdmyg9AryQpgYN/hwaNy4213i32B3zgILxJ60cM20uh2QeA+nH5L9PcjFiGh/kjUdn
	NEHmbkkm3JWnz6D4JUEmC2RuiN3EgMCa5vBVckDT6K4lE3xUPUJCB9KRkld1OD2eoaMrP8q5c/q
	uPlIUAsx7F4HPz/N5O4C0nOh+fZXyZPfu6rHAFXmhQ7HSjTfeaSQDVFEhpeikim8fEx2qzhYbzZ
	HTzNNuJ9reYMXBAUNUgdKfV8rta9YTI+E7ffRGd1xu2Kap2p8BEFePX/Wg8DSaJ0udNX3Fad6nk
	a4EttjVWkWz+PfBawoVvfowbk7zIqXT1/T4mekVfzWI3q38QO4x9GrrI3FeGJH/hfqKcl9hwc6P
	JYgbQA0iZpZlaCM4NTm77XUmbfHRieXmQhadL2FNCrjRFcFvmJSMkUIOM8F7Vpc3dguEg+DPBKo
	584KLGwzQ6orq3QBHT0OgcM1XEkQhoxZ0fpRrFVMiBrMiFgu6hqHjVqxE1WQbCXqYHR5abe23tJ
	K3LiyfBDfUTnii5g8O1Zm/ROeECZ+C6K5qOqMrh3Ug3XF/HkOqDQxAwq2j3DcgkcRqr8XFo=
X-Received: by 2002:a05:7300:e60b:b0:381:9593:9984 with SMTP id 5a478bee46e88-389bc5dbdd6mr3452823eec.37.1796819365565;
        Wed, 09 Dec 2026 04:29:25 -0800 (PST)
Received: from localhost ([2401:4900:1c6f:9276:7ac0:1dad:83db:ca84])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becad15fsm8806498eec.2.2026.12.09.04.29.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:29:25 -0800 (PST)
From: Punnay Sharma <punnaysharma805@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Michael Hennerich <Michael.Hennerich@analog.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-iio@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux@analog.com,
	Marcelo Schmitt <marcelo.schmitt1@gmail.com>,
	Punnay Sharma <punnaysharma805@gmail.com>
Subject: [PATCH v3 2/6] staging: iio: impedance-analyzer: ad5933: reject frequency code overflow
Date: Wed,  9 Dec 2026 17:58:57 +0530
Message-ID: <20261209122901.168754-3-punnaysharma805@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209122901.168754-1-punnaysharma805@gmail.com>
References: <20261209122901.168754-1-punnaysharma805@gmail.com>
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

The frequency code is masked to the lowest 24 bits when it is written
to the start and increment registers, but we don't check that
freq * 2^27 / (MCLK / 4) fits. With a slow external MCLK the chip then
runs at a different frequency from the one written.

Move the conversion into ad5933_freq_to_code() and use it in
ad5933_store_frequency(), which now returns -EINVAL when the code doesn't
fit. The 10 kHz start and 200 Hz increment defaults in ad5933_setup() can
overflow the same way, so fall back to the highest frequency that fits for
those.

Fixes: f94aa354d676 ("iio: impedance-analyzer: New driver for AD5933/4 Impedance Converter, Network Analyzer")
Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
---

Notes:
    v3: if the 10 kHz start or 200 Hz increment default doesn't fit in 24
    bits at probe, program the highest frequency that does (Jonathan).
    Shorter commit message (Jonathan).
    
    Tested in a virtme-ng VM with i2c-stub and a fake external "mclk"
    clock. I have no AD5933 hardware, so this does not check the real
    output frequency.
    
    500 kHz MCLK. Before: a write of 30000 to frequency_start returns 0 and
    reads back 14374. A write of 15625 returns 0 and reads back 0. After:
    both writes fail with -EINVAL, and the register keeps its old value.
    15624 still works and reads back 15623. frequency_increment behaves the
    same. With the internal clock, 100000 works and 100001 fails, before
    and after.
    
    Probe defaults. The start default overflows with an MCLK of 320 kHz or
    less, the increment default with 6.4 kHz or less.
    - 320 kHz. Before: start reads back 0 (code 0x000000). After: start is
      9999 Hz (code 0xFFF972) and reads back 9998, as the readback rounds
      down. The increment code is unchanged (0x051EB8).
    - 6.4 kHz. Before: start and increment both read back 0. After: both
      are 199 Hz (code 0xFEB851) and read back 198.
    - Internal clock and 500 kHz: the same codes as before (0x04E217 and
      0x001900 with the internal clock).
    
    I also checked the fallback in userspace for every MCLK up to
    16.776 MHz. It is always the highest frequency whose code is below
    2^24, and it is only used at 320 kHz or less (start) and 6.4 kHz or
    less (increment).

 .../staging/iio/impedance-analyzer/ad5933.c   | 29 +++++++++++++++++--
 1 file changed, 26 insertions(+), 3 deletions(-)

diff --git a/drivers/staging/iio/impedance-analyzer/ad5933.c b/drivers/staging/iio/impedance-analyzer/ad5933.c
index bd85cb37ca4b..0d195ede2fd3 100644
--- a/drivers/staging/iio/impedance-analyzer/ad5933.c
+++ b/drivers/staging/iio/impedance-analyzer/ad5933.c
@@ -187,6 +187,24 @@ static int ad5933_wait_busy(struct ad5933_state *st, unsigned char event)
 	return -EAGAIN;
 }
 
+static u64 ad5933_freq_to_code(struct ad5933_state *st, unsigned long freq)
+{
+	return div64_ul(BIT_ULL(27) * freq, st->mclk_hz / 4);
+}
+
+/*
+ * The probe defaults can be too high for a slow external MCLK. Use the
+ * highest frequency that fits in 24 bits instead.
+ */
+static unsigned long ad5933_fit_freq(struct ad5933_state *st,
+				     unsigned long freq)
+{
+	if (ad5933_freq_to_code(st, freq) < BIT_ULL(24))
+		return freq;
+
+	return ((BIT_ULL(24) - 1) * (st->mclk_hz / 4)) >> 27;
+}
+
 static int ad5933_set_freq(struct ad5933_state *st,
 			   unsigned int reg, unsigned long freq)
 {
@@ -196,7 +214,7 @@ static int ad5933_set_freq(struct ad5933_state *st,
 		u8 d8[4];
 	} dat;
 
-	freqreg = div64_ul(BIT_ULL(27) * freq, st->mclk_hz / 4);
+	freqreg = ad5933_freq_to_code(st, freq);
 
 	switch (reg) {
 	case AD5933_REG_FREQ_START:
@@ -222,11 +240,13 @@ static int ad5933_setup(struct ad5933_state *st)
 	if (ret < 0)
 		return ret;
 
-	ret = ad5933_set_freq(st, AD5933_REG_FREQ_START, 10000);
+	ret = ad5933_set_freq(st, AD5933_REG_FREQ_START,
+			      ad5933_fit_freq(st, 10000));
 	if (ret < 0)
 		return ret;
 
-	ret = ad5933_set_freq(st, AD5933_REG_FREQ_INC, 200);
+	ret = ad5933_set_freq(st, AD5933_REG_FREQ_INC,
+			      ad5933_fit_freq(st, 200));
 	if (ret < 0)
 		return ret;
 
@@ -307,6 +327,9 @@ static ssize_t ad5933_store_frequency(struct device *dev,
 	if (val > AD5933_MAX_OUTPUT_FREQ_Hz)
 		return -EINVAL;
 
+	if (ad5933_freq_to_code(st, val) >= BIT_ULL(24))
+		return -EINVAL;
+
 	if (!iio_device_claim_direct(indio_dev))
 		return -EBUSY;
 
-- 
2.56.1

