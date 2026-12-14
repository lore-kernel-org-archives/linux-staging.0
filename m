Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260032;
	b=U4QKjATfmzfkDL1QIr8KrFEOmZaFJLbwcs2Q6GFmWaBWKd4++io6IW/sYF9xD2m3XYK0
	 8IDJa8VzWewBhhfGBVoR13G6hFCDLsoZbq8nDnFKU3Yw1jTog1BjfUUupma5yRkam5OH0
	 uDkSuORS55Cj6iMUQ4Bn8UKn+uEteJYk8Wdxle/bvqv+1//C/etK6Tg88e3V8bitP8tKg
	 52wRJVI89zvrV79IVG2mDBVfuEacGGR8XKE7z2llXngVtA2WonNymwgvZf6tmsl9Kt8wy
	 BpueR8Z0j/b6TvSK+NW8z3Y0jdusxV9AWWErWF7HyqGvx8QRVV1W4ErrlcVKPOJSAWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260032;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=p0fY0ZyifsG9fPUdUDtIjlUlxMDU82nB1c8yPqrhQsE=;
	b=Jumt40mEv9vvyi8DSTMGHTilo7gkYXeHZ6gFk78nVN1ctG9u5WrXLyHiTi0fnDBK3/BK
	 lSThCJMkKnwwkgQ3nK0HSOP6szaii5RiifnZgt41TlCDLJG/7pT/bNC9yJ0cnlsestNOB
	 y+rXG+AilMpVNLExdBe6qlpbkAUPrvPBxtAyRR+55U7l2qSFbgEhq0/X9XiBJacBaAh4m
	 YnJXzmRoSmIDlxUKCCdurdCaEvIHPtpnT7/qhVav75bbM7zzDkZS6x6hlBOadcjGFKyml
	 fxooWQZ8WkiaukU0Jpk5e1BzvJxxPM1Qg8bswL4+GHRCO3AmvxU1P33QnBM4u0ZuK6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OkjTbvlC;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6656F606A69A
	for <linux-staging@lists.linux.dev>; Mon, 14 Dec 2026 14:53:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6656F606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OkjTbvlC
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f03eeda984so19220045ad.2
        for <linux-staging@lists.linux.dev>; Mon, 14 Dec 2026 06:53:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797260032; x=1797864832; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p0fY0ZyifsG9fPUdUDtIjlUlxMDU82nB1c8yPqrhQsE=;
        b=OkjTbvlCPgGHuZwDv7TtP1hp3Mr9xXuFWilHLC0ezqr1lO61OG3F7PRiOoNXdDj9p+
         SpthJgKoLLcTF/CScw8Ba1L/i6AbnFURckyv1eA79X32S41A/rLGV1msgYlqQoZ8G6+e
         0QhBBwbGb+D/R27W8reTyrG7GgOn8jq++FkKOYQflPiBwgv+eYspBfXr6KQXgzEYKNhT
         o1AFoK1GeHci5oUkyufJ2YhPgNaqbdET0zQsdByH+/s0zpLoUrz1P02AvaqlxOR76pgc
         kJyDV7sZ2VUiQA1k/dO2OmySZ/H6IbTznZ7haC5q1SYzLUOhHoeknOppRIs7Mo+t+gu0
         1wQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260032; x=1797864832;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p0fY0ZyifsG9fPUdUDtIjlUlxMDU82nB1c8yPqrhQsE=;
        b=jT7CG+jTZ0zww23Njf34PoAP9SeT6js4pqAzOsxtfHVOSfS6PE2bf7ImjOCSmt6mVn
         VABEinZTLvACHIdOvP5HEVAMRMoSVDQLnTRhaHJ7KudG6mOWaSG1HUD0MBrdOefspTEg
         fTz15ghfVqZug750cBQmNvWBQXTTWVxxcjZDKHn9PflRe90D+CPbyZHzFEDvMtVspE4/
         KkGC9amtZucpkoby4zL3TwgKRTI3l+3NI8uVnnODnTGxKbBmUlzKkjSd90AzWHRvyV0s
         0Ppu22sovb963vJe9Q7d/kSyTOh9ZBs0+CFRLW3JJGtl8KxCrqNg/eDKfjcVoRsXaZXH
         swRQ==
X-Forwarded-Encrypted: i=1; AL+hErFeN5LIOhWEIdqa96UItXLm52eunNCD8SHMsxvYmLlzy4aUTKBKQGRKvNTRz6CkJmAjx4waWL4nUTuTumd5@lists.linux.dev
X-Gm-Message-State: AB4q+uEQ4t3o+C3aGMBv43X4+oCogeAq8RcwcWmFOcO05K5+UZc+15Ds
	vWZ2JEnxGfy1wXtYPNf7rGgad1E/F7Ur0elw4NjCO4lI9TbfFpG0h4uO
X-Gm-Gg: AZFdTZf1tMoVvczAz0RRnEKn+kpmV9dHvNYKEu9B6g5kRTYZWb6JKTskG/IiYTw3Lke
	YeQulv+6MzwMqjKSPxZ+b3AzEKjrGCvs9IttueI2XUn3tpu/ArFh5ETmZjo2xTSTCYTgwLQzLGq
	Do2vGIsV6MgVvhRERKMpkLNa5dFes2azBUnBN1jk+AKh+ZS2H4jIuGFqIStw8vTmbCYhZEZ9KEr
	p1vE5pSEqoZP3GTy9/aZTxeDfy4zCItB99gTwp+TaRnE6D6D93bQm/iqSbGNh7OBe7HvD8BPyHj
	UldBV4xJnrHsnGn2LpAP7iILabLrfri3LWgHh5Ogy9B9GLbaiLsGWieEI/TguXSUKavG1wwVny9
	kK9wr6k4UYsvgYW/Egby4Y9oDbFKoBCDXjmm7lNUmB0rv02AoQUsEVojbSfB9h7832/lLMYasc3
	bbOKrdrGTjDqFtKpPWJXYlSrs8oKfK1WLqXrSSpFddpbFuQuHv4qCNES6zPXz89uBm1d6fQzN0v
	MOnpGCDYzbo6R9qfWBkpm9RMDHW53Uz6YfX9dUbZOeeQvCGpSkiLEfime6CfoGvEOQ4IWXjiUgx
	6EDjsEDaG9D5DS8ySqR5LSrAuFlv+BaHKx8XjmAy2X7/rZAPT73Gkzyn9Zmp9gXmx7VizAtLwl8
	mc3GHw1h2QxBkpfhHSTZcjWqVk2NtM8mc24PPvg==
X-Received: by 2002:a17:902:ce8b:b0:2f1:70a4:7ce with SMTP id d9443c01a7336-2f4a93e15e4mr53117435ad.48.1797260031659;
        Mon, 14 Dec 2026 06:53:51 -0800 (PST)
Received: from localhost ([2401:4900:1c2b:b6e3:8617:d4dc:874d:91e2])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71e28sm47389805ad.53.2026.12.14.06.53.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:53:51 -0800 (PST)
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
Subject: [PATCH v4 8/8] staging: iio: impedance-analyzer: ad5933: use masks for settling cycles
Date: Mon, 14 Dec 2026 20:22:56 +0530
Message-ID: <20261214145256.196744-9-punnaysharma805@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214145256.196744-1-punnaysharma805@gmail.com>
References: <20261214145256.196744-1-punnaysharma805@gmail.com>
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

ad5933_store() builds the settling cycles register value in three
branches, with a shift by 9 and plain numbers like 511 and 1023.

Add masks for the two fields and AD5933_SETTLING_CYCLES_MAX for 511,
with the register layout from the datasheet in a comment above them.
Pick the multiplier with one fls() call instead of the three branches,
and build the value with FIELD_PREP(). No functional change.

Suggested-by: Andy Shevchenko <andy@kernel.org>
Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
---

Notes:
    v4: Andy asked for one calculation instead of the three if/else
    branches. fls() now picks the multiplier (x1, x2 or x4), and the same
    two FIELD_PREP() calls build the register value for all three. 511 is
    a define now, AD5933_SETTLING_CYCLES_MAX, so the max_cycles local and
    the x2/x4 defines are gone. The comment above the masks says the
    multiplier field holds the multiplier minus one. The 1023 change is
    now patch 7.
    
    In a virtme-ng VM with i2c-stub, I wrote every value from 0 to 65535
    to settling_cycles and freq_points. The return codes, readback and
    registers are the same before and after.
    
    gcc and clang only change ad5933_store() (objdump -dr of ad5933.o).

 .../staging/iio/impedance-analyzer/ad5933.c   | 32 ++++++++++++-------
 1 file changed, 20 insertions(+), 12 deletions(-)

diff --git a/drivers/staging/iio/impedance-analyzer/ad5933.c b/drivers/staging/iio/impedance-analyzer/ad5933.c
index cfd5be67d284..fa7afb66c1a9 100644
--- a/drivers/staging/iio/impedance-analyzer/ad5933.c
+++ b/drivers/staging/iio/impedance-analyzer/ad5933.c
@@ -5,6 +5,8 @@
  * Copyright 2011 Analog Devices Inc.
  */
 
+#include <linux/bitfield.h>
+#include <linux/bitops.h>
 #include <linux/bits.h>
 #include <linux/cleanup.h>
 #include <linux/clk.h>
@@ -60,6 +62,16 @@
 #define AD5933_CTRL_INT_SYSCLK		(0x0 << 3)
 #define AD5933_CTRL_EXT_SYSCLK		(0x1 << 3)
 
+/*
+ * AD5933_REG_SETTLING_CYCLES Bits
+ * D15 to D11: don't care
+ * D10 to D9:  multiplier minus one: 00 x1 (default), 01 x2, 10 reserved, 11 x4
+ * D8 to D0:   number of settling time cycles
+ */
+#define AD5933_SETTLING_CYCLES_MSK	GENMASK(8, 0)
+#define AD5933_SETTLING_MUL_MSK		GENMASK(10, 9)
+#define AD5933_SETTLING_CYCLES_MAX	511
+
 /* AD5933_REG_STATUS Bits */
 #define AD5933_STAT_TEMP_VALID		(0x1 << 0)
 #define AD5933_STAT_DATA_VALID		(0x1 << 1)
@@ -398,6 +410,7 @@ static ssize_t ad5933_store(struct device *dev,
 	struct ad5933_state *st = iio_priv(indio_dev);
 	struct iio_dev_attr *this_attr = to_iio_dev_attr(attr);
 	unsigned char ctrl_hb;
+	unsigned int shift;
 	u16 val, cycles;
 	int i, ret;
 	__be16 dat;
@@ -447,18 +460,13 @@ static ssize_t ad5933_store(struct device *dev,
 		st->ctrl_hb = ctrl_hb;
 		break;
 	case AD5933_OUT_SETTLING_CYCLES:
-		val = clamp(val, 0, 0x7FC);
-
-		/* 2x, 4x handling, see datasheet */
-		if (val > 1023) {
-			cycles = round_down(val, 4);
-			val = (val >> 2) | (3 << 9);
-		} else if (val > 511) {
-			cycles = round_down(val, 2);
-			val = (val >> 1) | BIT(9);
-		} else {
-			cycles = val;
-		}
+		val = clamp(val, 0, AD5933_SETTLING_CYCLES_MAX * 4);
+
+		/* Use the smallest multiplier that fits the count field */
+		shift = fls(val / (AD5933_SETTLING_CYCLES_MAX + 1));
+		cycles = round_down(val, BIT(shift));
+		val = FIELD_PREP(AD5933_SETTLING_MUL_MSK, BIT(shift) - 1) |
+		      FIELD_PREP(AD5933_SETTLING_CYCLES_MSK, val >> shift);
 
 		dat = cpu_to_be16(val);
 		ret = ad5933_i2c_write(st->client,
-- 
2.56.1

