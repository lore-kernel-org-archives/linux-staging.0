Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.250.124.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640007;
	b=ibs6ZZwgiPYdVMfliuIOJ27UwOw3L4og4KbOHZD7LJvp5WbRoOEOtPiYALGfLqD6YjAc
	 8TGmJGu5ghpL9BXESwWippbTv4Tofdu3lM+Ntlf0BaXJOz+qvs+hQkrw367puf1tGxiH4
	 ZARkEUIFzmykgiEwRp/1oV8TZULprtiXsOsgYlaTRz+1k6HIHcs6jNrbCbcaPy0c6rge6
	 srBXPf1AAfSWcCkL1cc+kumsAJDvAdoq2tulgr/QS+sshBlU8X9Fp8yUyPgYraHOCMGRM
	 0MEn0V+kYn6LXjkdOemGU2sirr+1FvvTZShmzkr5Gmw9AhqLXWqGRiCoC/WKlDsQ2lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640007;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7w4O+wK6YFTocHkPKY4tFSjc8HzpZWxIoQyhcIgU7DM=;
	b=HfN702rN8qp7iicyUn/JThZW2Wl+LZyLQiaRQN3HfefaFYUmY6iISLvazIE2T22Fj529
	 kbW6X9TfuX1jjD7JJHJY9pN/W7cCVPOCM1O3CDJu9LuTWiAqfvNDLNlYVeUS2RBL0S++N
	 KjBDj/rgooCKAsBMBaayGm8xrP6WFhfSuD56d9Ey1fs1CycBFaOdjz12RnFLYjPamonA+
	 bJQlNbSZfAcjllFB4IhfpCDw1dGgRcV6J3EogsS9aB+a/a7kZJi7/vuYQszcGxp/SsJEr
	 08Oj1P3C7ebj8O0rzow80phHtX/o07XJNtvulr+QN5kD4TYPLAlQ4PI1yTrLuoS3ydA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ya.ru;
	spf=pass smtp.mailfrom=ya.ru;
	dkim=pass header.d=ya.ru header.i=@ya.ru header.a=rsa-sha256 header.s=mail header.b="Rf4a/+1N";
	arc=none smtp.remote-ip=51.250.124.101
Received: from forward105a.mail.yandex.net (forward105a.mail.yandex.net [51.250.124.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1447F606A31F
	for <linux-staging@lists.linux.dev>; Mon,  7 Dec 2026 10:40:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1447F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ya.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ya.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ya.ru header.i=@ya.ru header.a=rsa-sha256 header.s=mail header.b=Rf4a/+1N
Received: from mail-nwsmtp-smtp-production-main-66 (mail-nwsmtp-smtp-production-main-66.yp-c.yandex.net)
	by forward105a.mail.yandex.net (postfix) with ESMTPS id 85DC1147EFE;
	Mon, 07 Dec 2026 13:40:02 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-66 with ESMTPSA id xdNLcMtf80U0-Kch07GUf;
	Mon, 07 Dec 2026 13:40:01 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ya.ru; s=mail;
	t=1796640001; bh=7w4O+wK6YFTocHkPKY4tFSjc8HzpZWxIoQyhcIgU7DM=;
	h=Message-ID:Date:Cc:Subject:To:From;
	b=Rf4a/+1NiNexeXXXiFFtOP1tW3+g6R3YoEJ0n8/oC9FVeC3/Kb1EBGt0JSY7Yqw+m
	 ID8z4nXeWjFfhtiU5WTahMsZrqMMWfrpdCGLf1EIIAZiCGb2ysM3q8eJ3+8xxNMUrw
	 atK+p3HBh7rxxYKSOAJCvQd+GrVyNW8KtyDp1iFY=
Authentication-Results: mail-nwsmtp-smtp-production-main-66; dkim=pass header.i=@ya.ru
From: Alexandr Pogorelov <nert81i@ya.ru>
To: andy@kernel.org,
	gregkh@linuxfoundation.org
Cc: dri-devel@lists.freedesktop.org,
	linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev,
	Alexandr Pogorelov <nert81i@ya.ru>
Subject: [PATCH] staging: fbtft: fix alignment in write_reg() call
Date: Mon,  7 Dec 2026 15:39:34 +0500
Message-ID: <20261207103934.2020368-1-nert81i@ya.ru>
X-Mailer: git-send-email 2.56.0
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

Align the second line of arguments with the open parenthesis in the
write_reg() call inside init_display() to fix the following checkpatch
warning:

CHECK: Alignment should match open parenthesis

Signed-off-by: Alexandr Pogorelov <nert81i@ya.ru>
---
 drivers/staging/fbtft/fb_tinylcd.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/staging/fbtft/fb_tinylcd.c b/drivers/staging/fbtft/fb_tinylcd.c
index afa8f1c74..d58b12472 100644
--- a/drivers/staging/fbtft/fb_tinylcd.c
+++ b/drivers/staging/fbtft/fb_tinylcd.c
@@ -38,7 +38,7 @@ static int init_display(struct fbtft_par *par)
 	write_reg(par, 0xE5, 0x00);
 	write_reg(par, 0xF0, 0x36, 0xA5, 0x53);
 	write_reg(par, 0xE0, 0x00, 0x35, 0x33, 0x00, 0x00, 0x00,
-		       0x00, 0x35, 0x33, 0x00, 0x00, 0x00);
+		  0x00, 0x35, 0x33, 0x00, 0x00, 0x00);
 	write_reg(par, MIPI_DCS_SET_PIXEL_FORMAT, 0x55);
 	write_reg(par, MIPI_DCS_EXIT_SLEEP_MODE);
 	fsleep(250);
-- 
2.56.0

