Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260022;
	b=Lo0aSoqpZwoSbkHYqcX7cfJx9rZImPHEyRjSmdB5Tqj8FiIVEFejAuJgxGZ3x6yVYTHR
	 WXaZcuXVYK48cKWIM1aEwRS4L8zrWf7u5JTY1eyFntqvmMEElSN7RkJ1bi0cS3LPjNG76
	 y5AMmrXpN3CGDSCmsMCJ89LCOGANv/q8d1bOWKh8LqHGdV+7ERVR5WqgqaE5QeNI7qRXY
	 OG83ZKecN6KIFPfJ9X71ZhNK/VA/b15fQJlBX/6Ok6ZBsJ8FtppREUQTgoIXSAjrLm1Ch
	 cDQtYGgpxhqUQp2cqpt+5RmG8xZO5sypCN7QGnTkjDGPEt9pWjgWKAIukoOkZ69uWug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260022;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v8I8XnA/ZkMPuBR9//sD+H7UGYVYgWz7iLyDBW2hH+U=;
	b=G67awoH1fLZJzCblltS2ZsOXldKaQ4PthgLyoaU/x1FygTo7ClZzPmAlf5i5wLP9B0nx
	 Eb93X11eTcwaPCT4tp/iAk8C22SJxTIQckj26Zajkud4QjATotJ4AOEl0nklgr/nkI7jg
	 caq6lsJnCVxbyVFJR2JtYyuo8QSvJA4AnCo5aKnWG4slcnqXn/wUJQ1y4d2aOy2WVi1nE
	 wvtySQscRb4aXoTZaz56n2fxquKTQcfx4eLqo3HCaMYuBmdPP05QFf2IJZ3B/V9ylBQVP
	 MmhteLcU6KbtVIC80dVkaaaqaQkZlWFVCJp3Txh9LMtM8qeVlSXA0XvawKjUmJQ2yWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pBfY4Adx;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 920A1606A680
	for <linux-staging@lists.linux.dev>; Mon, 14 Dec 2026 14:53:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 920A1606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pBfY4Adx
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f045b921caso20010705ad.3
        for <linux-staging@lists.linux.dev>; Mon, 14 Dec 2026 06:53:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797260022; x=1797864822; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v8I8XnA/ZkMPuBR9//sD+H7UGYVYgWz7iLyDBW2hH+U=;
        b=pBfY4AdxXNHvOjx/uorWacrnang7MUo1xu1mZSMFTsjUphWddWs3AT/aqmJIZ2RFPM
         DD0pphMdrIqzoF/jGyd1XOAVeZroAJQcb2AJOHE/bvKk7pZXe4VIZ17eL63TjVMNUx/s
         sAFrRGlrNTbfLyOWSH2doo/Sz2IQqUtRcpnWHZ3syw1srPrNp/+WUh9tLvFGnPu/mdBD
         WqAPcbX45lTadP1OCQfK6gOjlU+y45U4CTe5/UGD+hrxRkPK/pF+710xTZ7uPc3vvayr
         Q+ZwG/KVbPmzjNAau8Q736k//ARe3o6rOHJ0u14sySaKZEJdfqJRje7t5uBUQ0hEYxJZ
         8Jbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260022; x=1797864822;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v8I8XnA/ZkMPuBR9//sD+H7UGYVYgWz7iLyDBW2hH+U=;
        b=Pa9hUHr0Iery63mA9jQ+XyOgovqTX+BSDvZiYU43FcVjo1QVCg6ZwScleGTrSsaz2G
         NDd0SN+hMN6zmLmWYa0s1/QQe9zoZ/x3ubgsOHEW5OzbukXKVPZsI2/TMKoDk4b5aOtg
         9M7BkF6XXJ9yJvZAZeCQubVZ0ii67QNUptxZoEAALu3/2/iV4dcvFuiLtYhW6b8Af0hK
         xGYwxRypSWZPEhuWtmW9OJWugyBrodwuyfhgpF6+KF41suOvkMwDz5F+TruhonCibbfQ
         8XWWbmKkjnGpTxP/IWvpsKbs37GWl1nRYrC1l6Jd3Olefpa2ib4WV0GVgb6chVereegA
         W/NQ==
X-Forwarded-Encrypted: i=1; AL+hErHUO5jwb+4qbOpI2PMy7cJeyydTfo2INhxfVtANPpk+M2Wktb5QnOEJNJiVOf0ALn8eO51xGIbRV2lZTHVO@lists.linux.dev
X-Gm-Message-State: AB4q+uFLWV3Bj2QIxEADT5W92TbYEqw7GQdD0YsH+XYmcpZy5i9YpLfX
	i6yFbFBvOAbV3hc14zzRIk6tTUB/AeHMjF04DdEPSN25cRGcv/B5O0z+
X-Gm-Gg: AZFdTZcFLaZY/sOKAIBOvcdNdQv/BwwlduTLS9wgWksVIq4OiRSps2CNt29MINOr4FC
	g5QTQcKWGHHVYEPjOY3Fg/Jc9DZuU/Q4ja8DaFK1AcDmqXSCj+Kw0fL/4Zy8s1a7oODBzFrI2sU
	6NZ6Q40JlLQYuIQx9cgoo//d6A4dhZGelwr4aONdppLkNu2LN9K5f1bXoMM1sCcp7OTpSgNl2Yq
	x6gYc88wEyC2W7Ox4lh4iK350GYJ9IgM1RYAnJxRAQU4z/LbT9l5/CqvYFRH3SOxTFlHPC0W7gD
	HMz+/ozhY+UqRtlD0Cnd3lGNg8FUZj24hYUgmeoyIt4Sys0BEepb8sqsohhnjVCJjLhCdWs4+i0
	tO51+sW2jc8m/UDqfWIOOIlRnT8NKTVuP6uYcSjRWSCysfLfT9P3Ep4Cg47tjstTXsIoJbgZGS4
	9XfsL3gfeGzTdHFHt4+ASY/umWqb4kd/+F1T2qbZ8kfum+LGQHaZjFig1VHRrBjhDMM0BxY1gW8
	WTmjc7s0BszBQkUvXINHGiCjVmoDSWXW81He97+FuBpUwz5+Sd+KwNFi75VlB+dcULrcxLrm+MT
	fm5NKFqWv/Jgc+hIAlqi+5U1iSfHZgti+MkAZ/6TEJryhM+5uSblCdqkuJuWq/MEVOfrLwxAz/8
	LBFoqgM+vDsxoa/ZW
X-Received: by 2002:a17:903:320b:b0:2e9:3dd2:a90c with SMTP id d9443c01a7336-2f4a9296ccfmr46608425ad.20.1797260021953;
        Mon, 14 Dec 2026 06:53:41 -0800 (PST)
Received: from localhost ([2401:4900:1c2b:b6e3:8617:d4dc:874d:91e2])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71e28sm47389805ad.53.2026.12.14.06.53.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:53:41 -0800 (PST)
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
Subject: [PATCH v4 6/8] staging: iio: impedance-analyzer: ad5933: clean up frequency handling
Date: Mon, 14 Dec 2026 20:22:54 +0530
Message-ID: <20261214145256.196744-7-punnaysharma805@gmail.com>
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

ad5933_set_freq() takes the frequency as unsigned long, but it is at
most 100 kHz and gets stored in an unsigned int. ad5933_show_frequency()
still uses BIT(27) and 0xFFFFFF, and casts both sides of a multiply to
u64 although freqreg already is u64.

Take an unsigned int in ad5933_set_freq(), like the helpers, use the
frequency defines in ad5933_show_frequency() and drop the casts. No
functional change.

Suggested-by: Andy Shevchenko <andy@kernel.org>
Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
---

Notes:
    v4: new (Andy).
    
    No functional change. With clang, and with gcc for i386, ad5933.o is
    byte for byte the same before and after. gcc for x86_64 builds the
    same code (objdump -dr) and only puts the functions in a different
    order. In a virtme-ng VM with i2c-stub, I wrote every value from 0 to
    100001 to frequency_start and frequency_increment, with the internal
    clock and with an MCLK of 500, 320 and 6.4 kHz. The return codes,
    readback and registers are the same before and after.

 drivers/staging/iio/impedance-analyzer/ad5933.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/staging/iio/impedance-analyzer/ad5933.c b/drivers/staging/iio/impedance-analyzer/ad5933.c
index 775a3628c965..844030cfd955 100644
--- a/drivers/staging/iio/impedance-analyzer/ad5933.c
+++ b/drivers/staging/iio/impedance-analyzer/ad5933.c
@@ -214,7 +214,7 @@ static unsigned int ad5933_fit_freq(struct ad5933_state *st, unsigned int freq)
 }
 
 static int ad5933_set_freq(struct ad5933_state *st,
-			   unsigned int reg, unsigned long freq)
+			   unsigned int reg, unsigned int freq)
 {
 	unsigned long long freqreg;
 	union {
@@ -307,10 +307,10 @@ static ssize_t ad5933_show_frequency(struct device *dev,
 	if (ret < 0)
 		return ret;
 
-	freqreg = be32_to_cpu(dat.d32) & 0xFFFFFF;
+	freqreg = be32_to_cpu(dat.d32) & GENMASK(AD5933_FREQ_REG_BITS - 1, 0);
 
-	freqreg = (u64)freqreg * (u64)(st->mclk_hz / 4);
-	do_div(freqreg, BIT(27));
+	freqreg *= st->mclk_hz / 4;
+	do_div(freqreg, BIT(AD5933_FREQ_BITS));
 
 	return sysfs_emit(buf, "%llu\n", freqreg);
 }
-- 
2.56.1

