Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797757498;
	b=v4f2usQkuwA9kRyDvnVk0V7M1ZH+7j2tVvapjJ1k0xAxgYGpkWXPYZ3tMVOgOJ7wqLQf
	 jbGEFM2PTu0J8g7FLus2/5YzOtaHjJbg/M7MJ/a7ltuBHaPNZKuupza2zugAfUlE1PD3+
	 mLCrp/vWy9oYwqJaJ32tUBAdOWUMf/RegbW+hYtHIS3nJg3Xr4+BLRWEd0l2WRjgXvmKe
	 8ki4cpKbSWlnIGXV8cmoiASH9bpc3Cs4gI0BycuprUam7i0f1nFAz43YhxiEKof9XFfRN
	 BEiuyBcT1wcEx0lSgqpyfr5lAVXP5rS/h6CvZyqht96Bjz4TA5E3L0ph7dpaqQ+SoJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=91rKra1gjZzI9du10sLno6XtKBkhmvh9q8LvIxD1+ng=;
	b=BJ11nRc2GVeEMa0nqxIfU7V1XWQnE2I5R3lIaaOqg/cEeJnwdvunpJr3uQ675G+88kt1
	 OKi4W7i6ILcjl5/Hn+1X4hJVOqecJ/LwYwITiPHW+qitjwt8Hohj6cwKuux0h55mdMZTi
	 A3JxjNdqsGLt9VHYbfvlfAos3WpW9tqpCQKQx5Fs2l4p6x0mKnQmYfV2RATYo4ZsgQVnJ
	 G8fnCeX12J+drMAiIncx3nU9ANDjpH9cylWav7HFjklkmnL6vCKxHeAKa4NKVaZYjRjk8
	 0uNk7HCclO80dz82bYFu7gIApMZopwCpEw5IXIQO0gqrmuShK4OU7EVni+hvteixf1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x16IAjqU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52E5E606A337
	for <linux-staging@lists.linux.dev>; Sun, 20 Dec 2026 09:04:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52E5E606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x16IAjqU
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-681dc3c31ddso628894d50.0
        for <linux-staging@lists.linux.dev>; Sun, 20 Dec 2026 01:04:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797757497; cv=none;
        d=google.com; s=arc-20260327;
        b=TH6Qkh5sckHOI2IFeXxHY/wm2DWbqyDYTbrn/9prupUvA5H8J4BDLrvMTPK+1WF07R
         ClbgIt9NRcstH2kZsKcarqw3AtWSMEIa+9SQXfiSq5ixxo5pv7hukHVFSWlv8Th6e3qG
         FD+QrGaERzNHnYGBVDAJ0M59JcBSahilJ7MCfQKetGyHNhBrVyaUsloh+wHXTRF+7jGJ
         0bL5e0bAfjeydIAsYlXB14L1V3zIf+8ULHreYvB7ChvBPmrjxWzReQHIwVvdh+058VAp
         3iI/dF8EtNUdtmALR9H3BueNPTPrcqxZlCwjO7eJ+9khE/ikcqRx0q8Jya+H3sgKDFpA
         19nQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=91rKra1gjZzI9du10sLno6XtKBkhmvh9q8LvIxD1+ng=;
        fh=YyI5zZlKSlLhh7vYGfXk/hLWkGHI627uMjJiNLW5XFU=;
        b=Dfrqq3ZsW3UR3e3HQoFQOBdtrXz9dNFOf0r6QQ/ZZv+Pq5Zjy4csNL9wdiZNYWJ1c8
         5YL3b0h2JeOdC9i+hCCkZYzxLafaAW3pX0DD9vtmuTnooDvfTzGzVBaEd4KMKFvQHk42
         2uHVfSGId5SYbI/AhxxP8ZOy2dxDT2wpnzyh6pagxiP40h/usXEw1Ceo7FvnteM80hBK
         VBekKxi6Vlh9MD6KW+N2TrQkYaq8g17CjPHpXjgxuEnHxSoVMa8ELmUAKsOMZM9NNkoj
         9X9Kv9uuCF7ix5VJs26FErME+XucxyFK6PcmRQVnSbh/T+Gw89muX/woEci8rKUGVtEu
         Hylg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797757497; x=1798362297; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=91rKra1gjZzI9du10sLno6XtKBkhmvh9q8LvIxD1+ng=;
        b=x16IAjqU06udbInw4JWyhTaaQjcpZPo2DJvoRG2G7CRJySNNL4TyxZjx/yHMMeOej6
         ZpMAO+LyXH72kHlpY9cTmc146uQ9YGNDR8OC+dN8r8iIZMoUWcBDi7fvMltO5ip7eeOA
         lOQ3OyHDli/bGAzLFupYszCeyA6gIt3h7X/Do/cOjypmET7/Y+myymzNmAFeUEO+ipkY
         lvzychUs3VqJstpPwRL4ho8e7Yn6eiBGIoaSzPhlzsoGd/3Oh7wM7MXXxTSSmD5qKmjz
         T7JyRValKeniy5iwRuq+OU77YFAJNcvbl+3ms46xHui5+4ASr/xf2LzrxK7RqF01U1yn
         cxdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797757497; x=1798362297;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=91rKra1gjZzI9du10sLno6XtKBkhmvh9q8LvIxD1+ng=;
        b=DWj1zx/Eq5nKqt0yFMMV2u46JUe/5yPujQhGDFQNzhp/HTd5l217JwJn7/tUBAhBIl
         eX574mEZJ36QfPtgLL9ZnSFsCXsjmEWNcYn3lMg2Vy3ztt9yldZhWn6rknVdfARcuxA8
         YLHf9OEbg3b/57EMT7Oy/irrga+2uYT+74zyAfBg5zvncfltN+T6/ZM3Yt7cRqq6Sl1V
         VyZ8O66Lj15TWmgMAOhjcVe2c1zd03uuXM+iSom9RW50PlWxDk9WjfPDkMyjDs6UtNTB
         Gk84C4+NIOP7QS6PMS5O+tH25E8L/N8Rn9JxDR3ABzcJgufTxv/UztPLif8Zp9iQEvnR
         hDSg==
X-Forwarded-Encrypted: i=1; AL+hErGkCKHUhWdInIXxFtkz33sv3amSQ2yD/Yj1Cp7Z77vLXIBJqGVtpHJZYDRce9fj156JntZ34P8xDVstclMz@lists.linux.dev
X-Gm-Message-State: AB4q+uEefJOBdVmR/r+WRINfHgR6oRhTxqrX2pwijfAU+fSimEnQCwbP
	CeNGkReNZD3r7ZiMjTjZ6GaVtTaa8SZSiqlUH1SPxh+QKNXcRaF4YQ00Yq6YFE4g0XhPsWDVH5O
	43BMhGi/U7AqGHUj9wBO/YtBAr2N+nDU=
X-Gm-Gg: AZFdTZc/mkx+TO7LIwNLk7w3JBrTPuk7QGBv1lFFW+O/INTDKG9P3p60nuDp6JEDM7o
	aScLBmFXYqH/G2mUtf2X0q+TNssecuwoqCwA+knxioVl3yXm+3PisLc3BI96D9ghCdP/rfUA89U
	LFcV8mzzp4nB08G2WrIs21guZOEz+9LfcLFScqNhkRyMBZ23pQAV8YQSBL7xC4hMJSJYqn/6OFJ
	c7aD6v9IgJwpyP9FdxFQ8AUBl0RJWwlTUSwueFtprGVWB4FPevLz5BeJLulX3Ogsw+sr0eJFDsp
	x30B35UBgIv2BiQnYVzTmYdi/sqmbJY/5VaaWxjmSRcaqYFMo1mnxqubZJGByEhxcpkZwvdnvCx
	EX7fFehjkl0ADejdMCfPey/1g+ZoiaVUTXMBMABDP42amNOTa9HgBAGyl
X-Received: by 2002:a05:690e:1181:b0:681:e3ba:e9e2 with SMTP id
 956f58d0204a3-681e3baebf0mr792405d50.51.1797757497308; Sun, 20 Dec 2026
 01:04:57 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 20 Dec 2026 01:04:56 -0800
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: dongdong Cao <dongdongcao84@gmail.com>
Date: Sun, 20 Dec 2026 01:04:56 -0800
X-Gm-Features: Aa3M54pULeUvFjrAKKmAwU0t9rhXxNxKM0Fpf-ko_eJlQOKchdJnR5RRiD5qd9Q
Message-ID: <CAL-Ay8j_r5vp64GYgB5KHMkxJTS46PDvephfdfr39TZr3fR+Mw@mail.gmail.com>
Subject: [PATCH] media: staging: sunxi: cedrus: Drop shadowed sps declaration
To: mripard@kernel.org, paulk@sys-base.io
Cc: mchehab@kernel.org, gregkh@linuxfoundation.org, wens@kernel.org, 
	jernej.skrabec@gmail.com, samuel@sholland.org, linux-media@vger.kernel.org, 
	linux-staging@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

From: minyu_c <dongdongcao84@gmail.com>

cedrus_write_frame_list() already initializes sps from run->h264.sps.
Reuse that pointer when computing the motion vector buffer size instead
of declaring another sps with the same initializer in the inner block.

This removes the Sparse -Wshadow warning. Rebuilding drivers/staging/
with C=1 CF=-Wshadow on x86-64 confirmed the warning was gone.

OpenAI Codex helped identify the warning, remove the redundant declaration,
run the build checks and draft this commit message.

Signed-off-by: minyu_c <dongdongcao84@gmail.com>
---
 drivers/staging/media/sunxi/cedrus/cedrus_h264.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/staging/media/sunxi/cedrus/cedrus_h264.c
b/drivers/staging/media/sunxi/cedrus/cedrus_h264.c
index fc54d99..e3d5b27 100644
--- a/drivers/staging/media/sunxi/cedrus/cedrus_h264.c
+++ b/drivers/staging/media/sunxi/cedrus/cedrus_h264.c
@@ -140,7 +140,6 @@ static int cedrus_write_frame_list(struct cedrus_ctx *ctx,
 	output_buf->codec.h264.position = position;

 	if (!output_buf->codec.h264.mv_col_buf_size) {
-		const struct v4l2_ctrl_h264_sps *sps = run->h264.sps;
 		unsigned int field_size;

 		field_size = DIV_ROUND_UP(ctx->src_fmt.width, 16) *
-- 
2.53.0
