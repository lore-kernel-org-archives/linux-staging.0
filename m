Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339863;
	b=G+HKHxQ3KwLMZot6efnp7wfUvBBWrVA0Canj0mU3Qg1Z4iI0auRmNL+WChqo7WUSeGoh
	 fKSjN8O+En6A5TXSu4xHyJRcBSechmZzzQuE572oXOcEKsgE4pkLF+auiodUAuXhR7l/j
	 jNE/WkvWednDvOMQFW7rCBRCvslIE4eo6fBWIOUYeq21BdDNs+LsC9PrjxtrEBRquDUB8
	 W9hpvGhen6r0HnPmqn/Ng5aWBzJad+kZKMBz0D+TvOWx6yAhh2JUmprDWj3Y71vsZwlWW
	 zflvWvOzk8CRYFBxnADvDARno+QrdhdIcd/7/pOLc1JQiU+beZdvcuQ8eAz9IsRk2JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=m5MNzfxYAe0ARc1G3+IPscUfIZBS6CsdkKTa9R+zEOk=;
	b=e/eiaZbssqSFg6QAC9zeRHEp4vr6jDYugBrI1IdsuNhkc6XIXeTOhPbEGrmeAAF+7xwf
	 xgyx2N/3CBFZyIL0iolVbo6gZC6foFBrTOChedC+oKjNisauWP2yv6XaxjTHyCdEDBrOU
	 Iv15AvDtntfLfss8ZbDAwoPeGfg0rGaVyUVaW5VB/L8aW8CFO5md3UfxHbkM3oskNtyN4
	 dFtKviVNC1ynSowTaqCPZlswdmw/S54ggxniBsXnlZDr8vh1J2LOP5SnH0Jzpx2JV8AFs
	 30uFzJrSBNW56Zh6d5xO0HERveLA/Vu0wqZBEEdsKF8AP0i5kCzJqvBq05JosevrzKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q70ww6pQ;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5753606A31D
	for <linux-staging@lists.linux.dev>; Tue, 15 Dec 2026 13:04:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5753606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q70ww6pQ
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so389670a91.0
        for <linux-staging@lists.linux.dev>; Tue, 15 Dec 2026 05:04:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797339862; x=1797944662; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m5MNzfxYAe0ARc1G3+IPscUfIZBS6CsdkKTa9R+zEOk=;
        b=Q70ww6pQd6ItKRG4q2NQtCd9LgGT43mC8HaBHX7xq+Qd46DurXY6EBjFxd8zh1eU7l
         XWmKZciFvxZqaJgSRngG0yCup0AjxcYneinRGq7ZXDuV0koreAt6IsAj/ZlIR8Eh+oL+
         Hi35LzevHAJZOEgtQYaD1SFwmFQTIa26iVWvYvsdS/fODOO69Yw89uUW7lozjSvzMUOH
         +lRg2YLfFOUAOnEKe4jjceJxV0oTV3XhO60UgChB2h2H2j0QF94GoNmAKQh0K9W0jnDY
         iICliWnUUfJhKNdE0T1QkFox9UY3s259qbVCK3pN/DEFLd8INW1glRw0Z7WK3ruS/AGr
         6qUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339862; x=1797944662;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m5MNzfxYAe0ARc1G3+IPscUfIZBS6CsdkKTa9R+zEOk=;
        b=yk2X9iUTlZyb1GilpsKHgB3JCGW1/ceFvefxeuyMk9/9/gYolDrB5H0Ih/qZf0EpnV
         PVTXdI0rUKDJ8XIq9yBgRXx4r5jL2rt2+i5IipEm8qI1n9EauittcSuraIPinkzXDlbP
         NPK6p1fiSHbCYwte5DzCPEaCiXAN2wma/ycOZ4IwVkVYGGHMololqtmR6FZnt/jbf4Gi
         MHgeevPlMFCQKZqMfrMwn67WeGWXxAj/MwsHB5F8XzV3/avPtTL35N8hh2t3L4fdnfu+
         0HOjNJDVdE9GnFcx6ufnd+JXJZXY5jj2LioAEFGt/vexzUAliHPd23Ohx0TcRMKGo6ZW
         hBqA==
X-Forwarded-Encrypted: i=1; AL+hErGb03B69XvFiZXbmYEfHX/F6p/K6dvJGIahzz1iCsFEAJJUwIHTIhwlf9EGyPYYT6Ujmn/r1lp+GUu/t5fj@lists.linux.dev
X-Gm-Message-State: AB4q+uEKonCwa6h5rjriABzrG3nPONtAQMdyK7vzKN94PDXVYXi+A0ao
	M1gcKNfuQKCtXiFLaJVtzbSM+p2LMk8ZaST0UBgDSYmwiGppGN4tf093
X-Gm-Gg: AZFdTZd7zPRIGqQhD34yQPh7ShRE9UEpubGuhhwycr2UfmFo5kDLIm9Q6KyUjth6oMc
	4BkSMhHALuqdfCwYcFTH18oWDIpalP8Z2Ps6Ds8K4VKftnpfhyo52q9eWwpWH0QaVha4NChcORy
	2YdaeUDqq2R6ZqjNB3Y2pEAkaIHEe+JOcjNJK6hMKqzGzQHZfOl4Dl10j7o8/UimtsPmjUuSYOs
	wchw09+kwrtLF24tAVVZVcCACDdsWvR2kRLUXCc2SlfwNDilsejY0ty5DsfRiX3yyUtAyGovHUJ
	sJ1wS+49JgNT9TWDQWVGcMXI1ES6v1F37iBjyFqAm1I7o5XRqNQQaMDNTCMGVWBa4B9E0rxzs8l
	0E+jil6z1XpiEU6/RxdyX4032miQBktCG6K/O2J0tGqKj4qWPgzbYD7LKXCC/yrYnX5pPLBQnoT
	ZIu71TjtHhny2FKBli9AmbxEmruTY8bGg6j0u2B69UwLOIDbKVROGd7aSz9oE837qKbUzaamgwe
	B/essrmkGPvZ0UrGRNOy03y8SkkVk/WVoWs0RYuqydy6aZLgOuQle2muANJs7/fWzZCbZQXcpLC
	b1T0wF5qlCvLemjzbYmHodUDQRWYa3aK7I7ezjK5fMLlLNDmarBt8x7RuqZtRRpDMkbI4Q==
X-Received: by 2002:a17:90b:5903:b0:3b4:d312:8fb4 with SMTP id 98e67ed59e1d1-3b9313be383mr1994750a91.43.1797339861153;
        Tue, 15 Dec 2026 05:04:21 -0800 (PST)
Received: from Vicious.localdomain ([103.37.82.147])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95e13sm3931458a91.5.2026.12.15.05.04.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:04:20 -0800 (PST)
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
Subject: [PATCH v3 0/2] staging: iio: addac: adt7316-spi: Fix DMA-unsafe SPI transfers
Date: Tue, 15 Dec 2026 13:03:44 +0000
Message-ID: <20261215130347.3369-1-work.ashmitkumar@gmail.com>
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

This 2-patch v3 series fixes DMA-unsafe stack-allocated SPI buffers in
adt7316-spi.c and removes the remaining spi_write_then_read() call in
favor of a per-device DMA-safe buffer.

Changes in v3:
- Split the change into two logically isolated patches:
  1. Fix DMA-unsafe stack buffers in spi_write() using a per-device
     struct adt7316_spi_state with devm_kzalloc(), IIO_DMA_MINALIGN,
     and a per-device mutex (keeping Suggested-by: Andy Shevchenko on
     this patch).
  2. Replace the remaining spi_write_then_read() call with
     spi_sync_transfer() and explain why rx_buf is cacheline-aligned.
- Drop the unrelated #include <linux/interrupt.h> reordering.
- Add the missing blank line after st->spi = spi_dev in probe.

Ashmit Kumar (2):
  staging: iio: addac: adt7316-spi: Fix DMA-unsafe stack buffers in SPI
    transfers
  staging: iio: addac: adt7316-spi: Replace spi_write_then_read() with
    spi_sync_transfer()

 drivers/staging/iio/addac/adt7316-spi.c | 87 ++++++++++++++++++-------
 1 file changed, 64 insertions(+), 23 deletions(-)

-- 
2.43.0

