Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513087;
	b=sn3LqAwdOG23GlW+FPrZZ223ChUW/8JTgTyZY8GbPmrpZT2+Ts/HXltLbYqEZlMN2Zz4
	 w/3JtQXXCkvc5y2y4VS5VJ5BE6mGyKFovWd85iYf1SlbsJmFZJvyYjFYbdp83poPRO4VB
	 MhXIDa3Dm5ecC9OjkvDz0ZpLcrz650ZQkDvkDa2P97DpOL3fCrnBgVY7AF+32lYHXig8Z
	 dnh1ysoVFhXtgFTUf7bRCUu2SeuEdmzNVacw+bTYUQxob4ulO1IyPd0U1GaAlrP/SBxiH
	 dJFNhTUSjtDSnwQlXZcaudbEDkUgD37CnKllBcG4QHJPlIpwOzuw3BErsHAgR2WVf9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OOKPoTbgkZ7ZBwiKfuwbz6dax5hc2Qb3/hy/B+uTVd4=;
	b=QtYBsM5XnaJc8ZZ2TXVUbmM3MXCrhClYvG9AagvIjrEA1LfMSMzJ1hts9wbdAHHPoKlx
	 +EbP5/2fYq63h8we1DyGjEHaDJ3Uyz0eO10CB8dcC84iQT41UbvgaLnmPuOxWorysvFEq
	 Bl9t7tSieY+UoRimExnBLUoSzmT92LdOXfZTtOqZYblv/kRWYH5VrJF2GLssHZAZLQlVj
	 p9Mjtjvo694bUZl7/MOu+Kb6xLMR+F7XCFPQT2jvJCpgb88hzDpXtMvdcXN7INQd/05r3
	 uQXcQo74WGTLpDGaDtKKAtIyjHi++E1yDBjVO6AFmSenPBUKSZMhq6kxHhUK9Cr5q7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XyhVisyE;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43322606A32C
	for <linux-staging@lists.linux.dev>; Thu, 17 Dec 2026 13:11:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43322606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XyhVisyE
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e07f81c279so589903b3a.1
        for <linux-staging@lists.linux.dev>; Thu, 17 Dec 2026 05:11:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797513085; x=1798117885; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OOKPoTbgkZ7ZBwiKfuwbz6dax5hc2Qb3/hy/B+uTVd4=;
        b=XyhVisyEAaELkXjJFGWKVAFExWuzWGqJGKIulZmUyvs2AUuHNCSkZZIcHBzRyoq/ti
         dL2QEG2lRLBzJ8pgK7Be7JUYCQsCW69swUC7D8ykqVXI42tkRPVMiOFZM6LYnvOI7bAc
         lYC4Qi8h7KhAq9k0UsNjnOoolvNeBdEv0oJ2oVGETGWgKAiNGnke5cXHoq6GQDyD6H3u
         BWcjDdxYrHW6ZdxhD/xsJl0miux3CGjLHRPLhi3LgVBnJy2IQYWvB9LX/Mu/aqXZjinH
         5VDIxml8GdqkaDROF3GE0IjC6jGDRHXtgpCy/gLqKy5/V9SBJvIuJRY7Q6Hj84wNfYJB
         MMlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797513085; x=1798117885;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OOKPoTbgkZ7ZBwiKfuwbz6dax5hc2Qb3/hy/B+uTVd4=;
        b=mK8IOEZ9JYCSOLzVBGvpWu3gx/ACoDBzTLCb/je/7tp0vwrFLLkOAy7hQVcesqCaTV
         4h1BN89gGDQVVLd2nCaqHrN3FIHqngoK+nBSI9Rhr/xVFAF5diJnskORUrKRsr4SfGOE
         rSAWMmBTKenQPQEnoto3cGsKhgvJ3VkDZhb6zZqHWYuN380yl9bcI8+dVGwnJp0+kDXW
         MJjRt9MkVuGH9aSs++OO+UYzSxUvFbKJ1Ph9OFjuyGpRvzs8qWLmaGlD0DVColfWmy38
         PM9u5ZUqEj13x60bJue9aDhgQOa6pik3XFM1ztsPhbd4ms8FassMAVA6Mbw9DDgVtONs
         n2oA==
X-Forwarded-Encrypted: i=1; AL+hErFpBHOCFc9QSp0i/c82NkRSKS8nCj+km7cvaJZDglBQVYD5UEOenBlXyeR9spM70Q/tV+BbUN3cTLL7XORm@lists.linux.dev
X-Gm-Message-State: AB4q+uFg1ulb4DthYibgJ1rQ9cIvbRwMiyaxKL10gSIZhh7xBugMyGtG
	tr7uM0hE6dORdPXE8/OEbiO4MCZw1mGWO0TpgrrmWy26wtYAAX7Yt2jE
X-Gm-Gg: AZFdTZcQG5/dw2Y2LFAxO3cDNkhXHyIX4RY5sR0FCveX+fPDRarQ62nv1+7OZiU7zyL
	3WIFPWh66LZmQxkRZQ4e8DTV5FFLo3S2sPkRSSbNmlcnIEKf5eLNO60VlS3SM/5u+KVHgBT3Wky
	Zej+lSd0tHSJMwTJVSE/dHVaYA2F2rhNaCIEGgJD4IB5Y3YSriIdD2HJ9hLVx7O7RjBdkCO7HwW
	y9haTwhswGkoK7Q6xnfPZ17jvhdtX154ZDY+/puqHYO5d2oTCnHoeKb0OtXUkxAbahtA0wvidYp
	u+SuxFKCVuwWTgsFfSGKRJfzIMOjwhLYVggZOF/pWhEBXq9NWMrPg5G5gmcNhXePEGfGMpSqBPx
	HHb4b8Feah6noRy5QOJVqp/RF49NNPuCzZwBlK2ac7XGokcBeDIMWMSBOxA04YgAdC4gomHTR7Y
	9hlKr9OiifMate/eSobk0Am29DAnioM/YjBRXqPTJIU5hIKVKaQrQyTgsp+6kd7iS/DjH+jiFXg
	zupAHOSo5O/3LRXgrhR5K2zwUUnZ4baQQOPAe7e3vdnm2kIEt0WLmkmQTKPHlXPHtcKBgj2hhIk
	1dgjlWPTVRV2vZqkH/NpAhgVgMHRbIkCIegRlSVr93Z++v3SuJbHUM0QdZVe0U4VtjAYeRF7
X-Received: by 2002:a17:90b:55c3:b0:3a0:9c9d:eb18 with SMTP id 98e67ed59e1d1-3b96fff2818mr1588113a91.54.1797513085507;
        Thu, 17 Dec 2026 05:11:25 -0800 (PST)
Received: from LAPTOP-D7M84332.localdomain ([104.28.223.141])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703c94sm8253076b3a.15.2026.12.17.05.11.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:11:25 -0800 (PST)
From: Prapti Patra <prpatra1782@gmail.com>
To: gregkh@linuxfoundation.org
Cc: sudipm.mukherjee@gmail.com,
	teddy.wang@siliconmotion.com,
	linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev,
	Prapti Patra <prpatra1782@gmail.com>
Subject: [PATCH] staging: sm750fb: set color offsets on the requested var in check_var
Date: Thu, 17 Dec 2026 13:11:19 +0000
Message-ID: <20261217131119.45654-1-prpatra1782@gmail.com>
X-Mailer: git-send-email 2.43.0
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

lynxfb_ops_check_var() is meant to validate and adjust the mode the
caller asks for, passed in @var, without touching the current mode in
info->var. Instead it calls lynxfb_set_color_offsets(info), which only
looks at and writes info->var. As a result:

 - the red/green/blue/transp bitfields of the requested mode are never
   filled in, so FBIOPUT_VSCREENINFO copies back to userspace whatever
   bitfields the caller passed in, e.g. a 32bpp layout for a 16bpp
   request. FB_ACTIVATE_TEST never reaches fb_set_par(), so there the
   wrong layout is all the caller ever gets;
 - the "bpp not supported" check tests the current depth, which is
   always valid, so it can never fail for the requested one;
 - info->var and info->fix.visual are written from inside check_var.

The live mode itself ends up correct, because fb_set_var() copies @var
into info->var and lynxfb_ops_set_par() then recomputes the bitfields
there.

This was introduced when the color offset code of check_var and set_par
was merged into one helper taking struct fb_info.

Make lynxfb_set_color_offsets() work on the fb_var_screeninfo it is
given, pass @var from check_var and &info->var from set_par, and set
the visual only in set_par, where info->fix is allowed to change.

Since an unsupported depth requested from userspace now reaches the
error path, demote the message in check_var to dev_dbg() so it cannot
be used to flood the kernel log.

Compile tested only; I don't have SM750 hardware.

Fixes: b610e1193a91 ("staging: sm750fb: add common function to set color offsets and visual mode")
Signed-off-by: Prapti Patra <prpatra1782@gmail.com>
---
 drivers/staging/sm750fb/sm750.c | 57 ++++++++++++++++-----------------
 1 file changed, 28 insertions(+), 29 deletions(-)

diff --git a/drivers/staging/sm750fb/sm750.c b/drivers/staging/sm750fb/sm750.c
index aa5cd32f587b..d0a4851aa9ba 100644
--- a/drivers/staging/sm750fb/sm750.c
+++ b/drivers/staging/sm750fb/sm750.c
@@ -290,39 +290,37 @@ static inline void lynxfb_set_visual_mode(struct fb_info *info)
 	}
 }
 
-static inline int lynxfb_set_color_offsets(struct fb_info *info)
+static inline int lynxfb_set_color_offsets(struct fb_var_screeninfo *var)
 {
-	lynxfb_set_visual_mode(info);
-
-	switch (info->var.bits_per_pixel) {
+	switch (var->bits_per_pixel) {
 	case 8:
-		info->var.red.offset = 0;
-		info->var.red.length = 8;
-		info->var.green.offset = 0;
-		info->var.green.length = 8;
-		info->var.blue.offset = 0;
-		info->var.blue.length = 8;
-		info->var.transp.length = 0;
-		info->var.transp.offset = 0;
+		var->red.offset = 0;
+		var->red.length = 8;
+		var->green.offset = 0;
+		var->green.length = 8;
+		var->blue.offset = 0;
+		var->blue.length = 8;
+		var->transp.length = 0;
+		var->transp.offset = 0;
 		break;
 	case 16:
-		info->var.red.offset = 11;
-		info->var.red.length = 5;
-		info->var.green.offset = 5;
-		info->var.green.length = 6;
-		info->var.blue.offset = 0;
-		info->var.blue.length = 5;
-		info->var.transp.length = 0;
-		info->var.transp.offset = 0;
+		var->red.offset = 11;
+		var->red.length = 5;
+		var->green.offset = 5;
+		var->green.length = 6;
+		var->blue.offset = 0;
+		var->blue.length = 5;
+		var->transp.length = 0;
+		var->transp.offset = 0;
 		break;
 	case 24:
 	case 32:
-		info->var.red.offset = 16;
-		info->var.red.length = 8;
-		info->var.green.offset = 8;
-		info->var.green.length = 8;
-		info->var.blue.offset = 0;
-		info->var.blue.length = 8;
+		var->red.offset = 16;
+		var->red.length = 8;
+		var->green.offset = 8;
+		var->green.length = 8;
+		var->blue.offset = 0;
+		var->blue.length = 8;
 		break;
 	default:
 		return -EINVAL;
@@ -359,7 +357,8 @@ static int lynxfb_ops_set_par(struct fb_info *info)
 	 * and these data should be set before setcolreg routine
 	 */
 
-	ret = lynxfb_set_color_offsets(info);
+	ret = lynxfb_set_color_offsets(var);
+	lynxfb_set_visual_mode(info);
 
 	var->height = -1;
 	var->width = -1;
@@ -465,10 +464,10 @@ static int lynxfb_ops_check_var(struct fb_var_screeninfo *var,
 	par = info->par;
 	crtc = &par->crtc;
 
-	ret = lynxfb_set_color_offsets(info);
+	ret = lynxfb_set_color_offsets(var);
 
 	if (ret) {
-		dev_err(info->device, "bpp %d not supported\n",
+		dev_dbg(info->device, "bpp %d not supported\n",
 			var->bits_per_pixel);
 		return ret;
 	}
-- 
2.43.0

