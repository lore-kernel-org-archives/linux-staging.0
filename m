Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819371;
	b=PH/lXM1Pd1Dp82q2FWQU39ZDK1A0q5s+sozgrnfv7Frhn3hFVlHKm5VB7MTzg816ojUQ
	 Yx93QV4DlvVxK1Urj/IqsdPk9bEVZ9RwyTOslTdsCCfTqhW0eUKjCMIttFvJg51/Mk1Po
	 f6CHydAPLZgtJI0ZgPheWfv6xrDePPaGZFzVAOh3y9OHkhguPguZzhhsGmcPtJl4YdhaM
	 itXBB9bqLRBdd8NHYzwxeMXzI0M1x8oCiLwySpoRylnn7ZWJAzQm5HG3COkhjZ0QCuYhj
	 k0j7jbXCncSLHDmcCbrPZh8PpLw11OsPavfx/ak9PXvVRCtJz80lEiynJWILP4kNpiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IYcUJxmQSy6bYazNz0K0K82Z2YJe1qRKUJb82VZsLfs=;
	b=YAwrGod3ld3lDuMvBPfe9kv2ROZVPWsvh+cLC0tCz+5dY/14idoJhhvUYQ/mzDpNKTBQ
	 BBkEb+hR6DsIks1JvyFqBgZWEkyI7hF7ymS7Yyd+xfW6PFsH41qIya7h8hiNNabmE5jPf
	 u8T3JSunulVBVrwp+76iijlKHpBlN/xeZvylEkqPBwX/xVdcuiG82V2rCpPNk1EMx2rDx
	 /BS6vZUo/V5XkQgFQ4rfd9PA7NloZ7HGUUa7TVRfzlPuHQRqmDOia5+ao/bqg4yaNkbde
	 H3VBKK0Q0cErys/Ml2u36G1/itqRNutaQbk5jFSP2ZqzQDtyPKomma2uso4jDiK143Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n9YZ21Dl;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8468C606A339
	for <linux-staging@lists.linux.dev>; Wed,  9 Dec 2026 12:29:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8468C606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n9YZ21Dl
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-386c336eab8so2071302eec.0
        for <linux-staging@lists.linux.dev>; Wed, 09 Dec 2026 04:29:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796819371; x=1797424171; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IYcUJxmQSy6bYazNz0K0K82Z2YJe1qRKUJb82VZsLfs=;
        b=n9YZ21Dlk8A9GNScSdKOd3KgZVffXtD4QXKLTboubGNJWqON951xcVhUan132eznpT
         dIGdKJ9EbGkvbZdcwE0Na4poIxamR8rXCsS+2FNVk8xuRc70FVvcmijfpNBjat/B5fYk
         Rjg2ioG4WRawjQFs49ZBS7Jr6dJ3jVCv8vft0/fJbMTwFcQgj9IfQm4ODJ1KdXexEmOk
         dZmNJesh/KZovFLTwAcmldLvn8ORkvTFdGqLI3SZkDfqsmoeOw8sfUIEgQviVQIcDBFF
         R1TkJ5RbGTKFIu80ufH3djEKIqNEagJiYwPHkLhlWxqq+W+WcvWDIL1ib8IHqdPoDjUQ
         Lv/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796819371; x=1797424171;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IYcUJxmQSy6bYazNz0K0K82Z2YJe1qRKUJb82VZsLfs=;
        b=eJWmOSMD1wuvH2IHkelXqa7RSoPWl71lIbulo80mcgj+p3jgRVVEr/BQEAuFkIXjRG
         z1CO1vehEiekD8AowN8AV8avrANY15tJwGMbtSvsBg6lQEiNIoIuY7emMcgdNNoonqOW
         3CeWxOB63w0hyZqb+oV7qTdnz7nv0seJ2spIRTb9PvOxz6gw5NO595LVl77GmotFItzY
         oUt0pHvd51Fw/598+JgP8DUq8BvGoo6uig97t2EO9yD+QbkkD86bMtbMXua/R91cMvTw
         CsVT3udpQGuYlAr0+zFeLO4itQtJZmDpdj9rNTYoLAqvoxoP4Ux85Vj3VizfqN/kHSzr
         8rwQ==
X-Forwarded-Encrypted: i=1; AL+hErFIZmH0BbqsuhsSEygRW7mGz7Uhja8DQqK7P4+I+eqBFANFvnaek5mhTIP0FXUD/usKodaDUhqGOMHlU1Sy@lists.linux.dev
X-Gm-Message-State: AB4q+uF+BiR+RTXuiJ6D/vqG3cDuQI+7579xM03UVaLhm6KLtkl7OSiJ
	sSuXn0CpaE/wyebKTfStESqEx7a7XDRvkydFHI/1b7WgnrTSgtUrYBP9
X-Gm-Gg: AZFdTZegnY41H4tMk0ffSONvF8GVDcxC6607omzpGdng0oxI60Vy/Ephyo+Ew9JAxD9
	G1fcO3xKg14q2smh3EDnw2DNqNkNT7KI8UV8RbJX+Ee5AfsivyZbz31yhI/k5ZX/1P39LV01xu5
	eBRKXTgvy2P8ohT+PWQw4e3d6Air2hDuFHNyWo+IuhmC0ykk0XrEvd07+fCTSZRYt9qZrvcZhoa
	HIOkOCd0Xu4pgZusn2JFccmI8f8JcRMTLFGwVEC7vIwwaXuDH7ZAREAXAp52mPNq8Gca8NRcOZ/
	kCu+WRJ0UuN8+uNKqo2/M+0tMtcEjzEFfScZkaiZHsHBGEE/cEqP8mkROZXrxE3IVArcA6LbPIK
	qrxKQUzUQ6TPVBlyd3V3n49wqRmto2BfurrjR1cnL+oPA6l9xX7V3UiEnem3aNNwwLnw6U9/6Oa
	YSr2iSS8rpxEj14+3CJWdmIwItRZryBSIY1vYod3yYsHud9DeAFLKmKZkL9f+fGnJSVkqJDb0pp
	fzoELY7iezfqFk/iDK9gn01AGfxe6ZpzV5DmhHuwjH4d6FLTaooW35EAUfuYFx9T8vIY0GzgYrO
	L/DVJQzECh4iXy0mkhAOSMM2HO6tSwH5koQV8+hseQBwnaXeBMTfXAyx6IsFvD8Hjjp/yWc=
X-Received: by 2002:a05:693c:8110:b0:387:3d8a:d7f6 with SMTP id 5a478bee46e88-389abb3ddd2mr5245160eec.0.1796819370579;
        Wed, 09 Dec 2026 04:29:30 -0800 (PST)
Received: from localhost ([2401:4900:1c6f:9276:7ac0:1dad:83db:ca84])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becad15fsm8806498eec.2.2026.12.09.04.29.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:29:30 -0800 (PST)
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
Subject: [PATCH v3 3/6] staging: iio: impedance-analyzer: ad5933: fix settling cycles readback
Date: Wed,  9 Dec 2026 17:58:58 +0530
Message-ID: <20261209122901.168754-4-punnaysharma805@gmail.com>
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

Read back of settling cycles does not take into account the rounding
that occurs due to the register value having an integer multiplier.
Store the adjusted value so that readback reflects the actual hardware
state.

Fixes: f94aa354d676 ("iio: impedance-analyzer: New driver for AD5933/4 Impedance Converter, Network Analyzer")
Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
---

Notes:
    v3: shorter commit message, mostly Jonathan's wording. The 511 and 1022
    paragraph is gone, as patch 6 puts the register layout in a comment.
    Code unchanged.
    
    Tested in a virtme-ng VM with i2c-stub. I have no AD5933 hardware, so
    this checks the register value with i2cget but not the real settling
    time.
    
    Before: 1023 reads back 1023, but 0x8A/0x8B hold 0x06FF, which is
    255 x 4 = 1020. A write of 513 reads back 513, but the chip uses 512.
    
    After: 1023 reads back 1020, and 513 reads back 512. 1022 and 2044 read
    back the same as before.
    
    I also wrote every value from 0 to 65535. Before, 1021 of them read
    back a count that does not match 0x8A/0x8B. After, all of them match.
    The values in 0x8A/0x8B are the same before and after.

 drivers/staging/iio/impedance-analyzer/ad5933.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/staging/iio/impedance-analyzer/ad5933.c b/drivers/staging/iio/impedance-analyzer/ad5933.c
index 0d195ede2fd3..829e3be8c86d 100644
--- a/drivers/staging/iio/impedance-analyzer/ad5933.c
+++ b/drivers/staging/iio/impedance-analyzer/ad5933.c
@@ -429,13 +429,17 @@ static ssize_t ad5933_store(struct device *dev,
 		break;
 	case AD5933_OUT_SETTLING_CYCLES:
 		val = clamp(val, (u16)0, (u16)0x7FC);
-		st->settling_cycles = val;
 
 		/* 2x, 4x handling, see datasheet */
-		if (val > 1022)
+		if (val > 1022) {
+			st->settling_cycles = round_down(val, 4);
 			val = (val >> 2) | (3 << 9);
-		else if (val > 511)
+		} else if (val > 511) {
+			st->settling_cycles = round_down(val, 2);
 			val = (val >> 1) | BIT(9);
+		} else {
+			st->settling_cycles = val;
+		}
 
 		dat = cpu_to_be16(val);
 		ret = ad5933_i2c_write(st->client,
-- 
2.56.1

