Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260028;
	b=CNscWqN7Gal8QspDGEiyBn0dAf91WkxucfPAwUYnclmYJFBM/QxmvR7Tg8u6LT5KSzM4
	 +TF+E1CY3tlENssC/oZnQVbIa6IYIRSTI1Ia+jsafU8wsqebxngaA4ztiCVfyqefAEFzT
	 iwWH11kQMCPHH5HVb4ziArCeACjImaLMalLmKFUCkjfyEWJOMMpREuX6FYI1cjSQsZikq
	 ekfXAJF8URydhqEnvsbjXIcVot129MT86gDTKhRfD+mYHCk2ODRnRESOkY8BMkfVeUCTq
	 TMlrgXSoYMUsTNW4Gy6LD0MhPZG/OQ8SloamSKN17nXLLy54/CHuQsX6pipxXhwWvjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260028;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Hn4gsm3+P2y/qoerVB7BlDM3XOUNP0q5ZAhSDiWAKfE=;
	b=QE3PuNWTUwd+AbFcQOoxmkoCcH12wueYY8OPUulsFZcP6ZMGKEaJ5Nipfx1581I4R4Md
	 5wNbI68AYpYtPCW8zhIJOXpJarvYV2Vdd1OmBGTcqE0QWtT9adx76T0ixIYjmvIwouHYY
	 QE1SCqSNZaZvD5i9FJkl6/Xm2fK9RT6jwvyYfuscZ5i0up4m2P/2lW0fKdAVAmIdjWcTT
	 DckwvUvxZUa+3wGaQBFfxCnlIL6z0cLb8mY/vwi1qR6JfbEJEncZYZ9jbfbsdH6Qa+T44
	 jP7rosDtrimTG4WicZ9wlnmEIfHruZrDX5Cs/RPugNZVdroeitIoa/9cclyQVUEcvLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xVmDX0xH;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97D4A606A688
	for <linux-staging@lists.linux.dev>; Mon, 14 Dec 2026 14:53:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97D4A606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xVmDX0xH
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f04f61282dso17439335ad.1
        for <linux-staging@lists.linux.dev>; Mon, 14 Dec 2026 06:53:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797260027; x=1797864827; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hn4gsm3+P2y/qoerVB7BlDM3XOUNP0q5ZAhSDiWAKfE=;
        b=xVmDX0xHLQiTQJ1B7/lJKt7RF8frevpQICTpvVPUO1gZGg5/3wyGpyrWSQWMyqUSx7
         Ss66cDAuV3AV9f0bfBl2s0KYnLQRPmqOOwHSpOAOZdcTBa5igysRkL+2yI7nJfouti5x
         qvVsEbZJvzyhrHIZuaXtsCff5x2Olq4FDAJRtpag1d3S3N46tGlbCTG66Fz8ReKJjYET
         HW2WufjFLV68zntQDRccLe7uKbfOMGcdZfdLXBkPQVsCM4FHqf35BNwwJ5ndMx+tF+tb
         K00pyrRX7MJAQtCmXna1bNoZKx7073YBLDdQLD/IWt8TWuwFk/t7zkHPnhQ4oGYKXQVG
         ECfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260027; x=1797864827;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Hn4gsm3+P2y/qoerVB7BlDM3XOUNP0q5ZAhSDiWAKfE=;
        b=zfeMDvgsxzUByxZqj+2mm6iK8WmHew4+uUNsP8hwg8lBfxjXfTe8g95wYFUO9y4lNP
         75vcwR/iZxvhIFTRKfhdhQjRpd8TepMBIjCZbS3hgC8x4g1MmVc9Z0f7tchcrLLpck3+
         8+B5OcN+gwUSk3J6XghW2G3MTGIklQKOEwhyATWrRzbsIaTMMLQiuQnBen+dTWHZQMv8
         4IWx9Y70F62nHb2tlzcI8ftvnRE7emuZOHlbi0LRzI3tvu12/lbkIs6ruZ2KdB6/eM7R
         UJsUjubLY0pMOqYFu/6Xe8m4YQz010Pq0IvMLgEGLcmudNg0w5wYRS6eDDULPSt639G5
         542g==
X-Forwarded-Encrypted: i=1; AL+hErEUj5yo6JO8nBLNIZUQpCh4Qkn7shQUjgUGYUx7FhIdtr87psLH7H46TOf3gKm/O3z+sCbVu1CRmfH6uSoI@lists.linux.dev
X-Gm-Message-State: AB4q+uFwGJbxA2uGvDolN000lt37VKCgMf5SHDz/+HtCrq3duS9y6fTK
	964CQHibOpfCLuWnPz0QPsWPhBjSst3hh9IZgngWxc8sAIESIzj8y8XQ
X-Gm-Gg: AZFdTZeTE9IqInehYgSl13q0WB/DnpF1NE4v3gsMA0EoyuUS70ps1fwwtRdpk3NZEsk
	tbtWjILyK9SwuD13ztFDcf/u0tz6jZ6FOBUWWnuepKPH2M8/4NtKO81WC0+m+ifubbP61z+fSzN
	H9tm7Y4DlKOu3Z/jg3EfryLlcnz4vdYx20SV/Em1NU4dCJQt34HzXqVict2XTruXwIlpqbmrzpw
	RXWrtKgZblxV4gWbKZaffEyQ7H4BGhKXu+J/VLm/F5bu2yBDlyobJFMGrdMQhQczBZcvZMK+x9G
	QuA2LH5sFEy1D4N5e8UrDvtGec9OdTiHl4FQNB4VbrfXqI4OOLdwBos1X6kXpBPcRHAokDkDLY2
	6Ga0p4Sis1GCupNrsfnQ33lKMdzjWgdEaSMKfbi3K0OOS6ZXWFzipToWJKFDCkG1jv6lymBQeUk
	aNQ0FQBt0flSUKqO577RAw+fYzU7bEEzcAfHdluVDz4ewXk0jrqZpGB+V2f/rQL9u4bq/RQErH/
	zNcaCp+okX92KfXSTkKRIVG3gvom1TX4bPPSS2cJ5G+O761YWpwqpKN8YUZKLss/QnmlGWEVlfa
	5nEr41L/pVGR78gILBp4zJ1E+u+inKQduZh95YUJuedZ+rC1wlcq036DBQA9DMcX9aL1sp8NXkH
	8I3O1O+Z6YZ6hUfQy
X-Received: by 2002:a17:903:1a67:b0:2f0:340d:ddab with SMTP id d9443c01a7336-2f4a93e32femr46500525ad.57.1797260026816;
        Mon, 14 Dec 2026 06:53:46 -0800 (PST)
Received: from localhost ([2401:4900:1c2b:b6e3:8617:d4dc:874d:91e2])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71e28sm47389805ad.53.2026.12.14.06.53.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:53:46 -0800 (PST)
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
Subject: [PATCH v4 7/8] staging: iio: impedance-analyzer: ad5933: use x2 for 1023 settling cycles
Date: Mon, 14 Dec 2026 20:22:55 +0530
Message-ID: <20261214145256.196744-8-punnaysharma805@gmail.com>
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

For 1023 settling cycles, the driver picks the x4 multiplier with a
count of 255, so the chip runs 1020 cycles. With x2 and a count of 511
it would run 1022, the most the chip can do without going over 1023.
Every other value is already rounded that way.

Use x4 only above 1023.

Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
---

Notes:
    v4: new. Split out of "use masks for settling cycles", so that patch
    has no functional change.
    
    In a virtme-ng VM with i2c-stub, I wrote every value from 0 to 65535
    to settling_cycles and freq_points. Only 1023 changes: it reads back
    1022 and 0x8A/0x8B hold 0x03FF (511 x 2). Before, it read back 1020
    with 0x06FF (255 x 4). For every value, the readback matches 0x8A/0x8B
    and is the most cycles the chip can do without going over the value
    written. freq_points is the same before and after.

 drivers/staging/iio/impedance-analyzer/ad5933.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/staging/iio/impedance-analyzer/ad5933.c b/drivers/staging/iio/impedance-analyzer/ad5933.c
index 844030cfd955..cfd5be67d284 100644
--- a/drivers/staging/iio/impedance-analyzer/ad5933.c
+++ b/drivers/staging/iio/impedance-analyzer/ad5933.c
@@ -450,7 +450,7 @@ static ssize_t ad5933_store(struct device *dev,
 		val = clamp(val, 0, 0x7FC);
 
 		/* 2x, 4x handling, see datasheet */
-		if (val > 1022) {
+		if (val > 1023) {
 			cycles = round_down(val, 4);
 			val = (val >> 2) | (3 << 9);
 		} else if (val > 511) {
-- 
2.56.1

