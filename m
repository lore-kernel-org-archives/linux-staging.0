Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007963;
	b=yQctiobM14VSQJGybWcasWCJnEzrP9ckFpb/r/pDogOpaggJV5pBKWbZUtDnTfhKeLlA
	 ZeX2Uuai+qLAigK4FhvsbKvFU7pUawK1A2IHL122IZBoWwCp9qdV2jVLtc2glhBBKNx8d
	 8AaNphkh76lZDMhQdRwegpoOUa6J9hHhM9yDN14it3Txud72BjvX4PSJYtDr97sbwNbKk
	 Svqia34RY2s+o10FTx4aTYvFF6RpfI437+P/+OTcauCWkiBo9hMhSxMYN241/MeIkF+kj
	 toHmrVra9x1SVmK+mns94FCZ7yovhXggxz6QVM0fhMaG28P0mPq4bR4KbVJ4tr9tiyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007963;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=pwcbkBlVWHteWj+U8ozcjbdLisktbS9PiuvfMCNYPwE=;
	b=LFG/isUxaP+0Y1Zcfo5NGvJRH+IDqzhPib91l8X+Ue7hXpft7g6Ui84l6xr6sBvmFiFB
	 0xcjFWjxkYdn9bTYYwQgchIloPVkZwUU4EHNBtBb7zBd4Wn0d5kOsxmLKWYctNbjPy3Md
	 As7R5oLnC76byeYl5mR6xcs82NCu7AT5EU2LAGHGUABWoeQ9apNig0ydd1bDrecmx7y1Q
	 K1nHQjYnO+o3E9p23wC9sVPLe9aLF9fzNyTZIdI5eSRRr4ZvHy6nq20nn5a4NgJFQxALC
	 QrnwF0qsSzVRXOQelZAFCwLKwHbOsgnlH8SjIKvcDflKNFSuDUdYH/nEda1N7AY6Dqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=MTgQ9Yw5;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFF7F606A31A
	for <linux-staging@lists.linux.dev>; Fri, 11 Dec 2026 16:52:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFF7F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=MTgQ9Yw5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=pw
	cbkBlVWHteWj+U8ozcjbdLisktbS9PiuvfMCNYPwE=; b=MTgQ9Yw5jHYmXYY2w3
	14tvaNzuhNkrxBaO+T5PNIKRVzVFLs6opWkODyZq4HG/OjME5tWWRTHIKOG6EIgb
	8neDxXUNl99tq9D6ABYR9g3oU1D987/02G3Ou9lbbR+UL45NFupNBOdqOZpSBXcL
	A0uNlQ7AQGP1BqbPxO5b85hG4=
Received: from 151-fedora (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD338VBKhxrkZ12PA--.46386S2;
	Sat, 12 Dec 2026 00:52:18 +0800 (CST)
From: Zongqi Liu <13343032355@163.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Andy Shevchenko <andy@kernel.org>,
	linux-staging@lists.linux.dev,
	linux-fbdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zongqi Liu <13343032355@163.com>
Subject: [PATCH v2] staging: fbtft: fix unaligned access in define_fbtft_write_reg
Date: Sat, 12 Dec 2026 00:52:08 +0800
Message-ID: <20261211165208.492117-1-13343032355@163.com>
X-Mailer: git-send-email 2.56.1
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
X-CM-TRANSID:_____wD338VBKhxrkZ12PA--.46386S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ArW7Gr4UuF4Dtw4DuF4kZwb_yoW8CF4DpF
	WqkryqgrZ5Ga1jkwsF9F47ZFy3u39rJFyUGrWfJ3s0vr9FgFZ3XrWkKrykKwnYk397ur43
	CF1avr1UW3ykAFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0p_qXHDUUUUU=
X-CM-SenderInfo: jprtjkqtqtjjivv6il2tof0z/xtbCzwJ8kWscKkIFigAA3w

When 'startbyte' is enabled, the buffer pointer is advanced by one byte
(buf = par->buf + 1). For 16-bit data types (e.g., u16), this results in
an unaligned memory access when dereferencing the pointer.

On architectures with strict alignment requirements (such as ARM),
this causes an alignment fault and a kernel panic.

Use put_unaligned() to safely write the data regardless of the pointer's
alignment. The pointer arithmetic itself is left unchanged.
---
Changes in v1:
  - Use put_unaligned() instead of direct pointer dereference for
    potentially unaligned addresses.

Signed-off-by: Zongqi Liu <13343032355@163.com>
---
 drivers/staging/fbtft/fbtft-bus.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/staging/fbtft/fbtft-bus.c b/drivers/staging/fbtft/fbtft-bus.c
index 30e436ff19e4..4e1d7ba58d01 100644
--- a/drivers/staging/fbtft/fbtft-bus.c
+++ b/drivers/staging/fbtft/fbtft-bus.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0
 #include <linux/export.h>
 #include <linux/errno.h>
+#include <linux/unaligned.h>
 #include <linux/gpio/consumer.h>
 #include <linux/spi/spi.h>
 #include "fbtft.h"
@@ -39,7 +40,7 @@ void func(struct fbtft_par *par, int len, ...)                                \
 		offset = 1;                                                   \
 	}                                                                     \
 									      \
-	*buf = modifier((data_type)va_arg(args, unsigned int));               \
+	put_unaligned(modifier((data_type)va_arg(args, unsigned int)), buf);  \
 	ret = fbtft_write_buf_dc(par, par->buf, sizeof(data_type) + offset,   \
 				 0);                                          \
 	if (ret < 0)							      \
@@ -52,8 +53,9 @@ void func(struct fbtft_par *par, int len, ...)                                \
 	if (len) {                                                            \
 		i = len;                                                      \
 		while (i--)						      \
-			*buf++ = modifier((data_type)va_arg(args,             \
-							    unsigned int));   \
+			put_unaligned(modifier((data_type)va_arg(args,        \
+						unsigned int)), buf);         \
+			buf++;						      \
 		fbtft_write_buf_dc(par, par->buf,			      \
 				   len * (sizeof(data_type) + offset), 1);    \
 	}                                                                     \
-- 
2.56.1

