Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511644;
	b=HMvxgEtFHFQ+yuzWvk5/NKMKljyxC8NcCTgudol6nFU0T3+cBA8U8DKB4Q8zU3SwAAtO
	 GU3Zjup0CsRheiuZGvkkVnOd7x7ZDOUmnH9TtiPO7wCQ0RWCf4cjw1UABkdXIXsyU2vg6
	 m6pDmi8vAdF/Bkq19ZHBXkvue+bgMAq5quO68ZAHD9eULDg/fhH49OKluc2bZTwN7WDku
	 jUOnzgtMukrxTVKEtyAwpy6m5khBjZmPhRHANaqFvoXyEVsr5NBFqbCdvXtu3x+j+KBPS
	 9MR0xctKtZOHKosK8EXVObkGaokP6YU0Oj1RHRCVHRk4GzBEc3wu5VlQwa4RyXSiqwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OOKPoTbgkZ7ZBwiKfuwbz6dax5hc2Qb3/hy/B+uTVd4=;
	b=2RrSD3n40GgyCqTSzVBDVoYBO8Am1+YhjacvE5oHL869s8QR0hvVv35djkknGxdAqJ3C
	 hmVGVZTT7PPOSrDC0fYLYp/B45XfK4w8RmO7c+vJfggosIXUSZ85Y/EGpy6ke4gM0o93A
	 IAvnW0v9ek+CEMvbmMywD4B+X1irs1kGDkyKaWcBN3NzaUAh0aLmn4hm1i2ZS4bxSqOw3
	 nAze43uUr06Kw7atqq385j/G6AXqcc6zb5LcoJ+p+Gn4WLwA126t31X/qBAfqKzQ6wOEC
	 RW/mWALlBeEFWsNAeQTfh1MtfdzGyRFT59+rnTOYrJAYfsOHHaAxmks2/RMkwHB4Fmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M6wfYQts;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EFB3606A31D
	for <linux-staging@lists.linux.dev>; Thu, 17 Dec 2026 12:47:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EFB3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M6wfYQts
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f5298ef30cso6431355ad.1
        for <linux-staging@lists.linux.dev>; Thu, 17 Dec 2026 04:47:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511643; x=1798116443; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OOKPoTbgkZ7ZBwiKfuwbz6dax5hc2Qb3/hy/B+uTVd4=;
        b=M6wfYQtsItreJIFinbUyh8AxIQlr5de89DGU1Pm4WOeqLcBXGFFpEr+uYI5YazmY5E
         noznJ2H1SzKLd439BMzcydORPbklLYkLsr7ne3p3Zm6hPAxBPuK2P14y/B5gTgIQPRue
         47QQzALHa0OCY6YXKfrTQ8ZK6mQXwsIhf1unbgNXj8X7i+ALmvJWwCDACpLX9OXWSnTq
         QsyCNrTrSJY4XRDwvBjhvW49difI1AK/KOgUVd9VL1CW5DEI9XOchpLaia5Fsl3ofVNj
         du12IyopIi4QiJzRGD3pN91KIDdLoAnJnzIkIfgbb7kHbGby1B2eDBU+wx0DVJaHwdjU
         O8Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511643; x=1798116443;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OOKPoTbgkZ7ZBwiKfuwbz6dax5hc2Qb3/hy/B+uTVd4=;
        b=uglgwloW1DnkQ0NEdh4xyPbQp2DdE/4u+FMlWZqAlRjm6/c4Ecar9ETUXuAiPqd08B
         KlKsrlL6fuYV+mccWBiV5T+S3u/U96Vq84D65vbekyLko3IHS3oSL0ORx+sFDZV2D+ym
         hS3gi3bJWnWYD7SJoBDAd+vjcdUKLcgh0WMVLE5+y31N0ugx0pfZHIF05yVYq4OWxlHH
         ao8o9DZg7gs/Wzsz5+5RQJUKnqGDRuIaIph2YFTD9NeMFTJNOOI8jkDufYOHPZGese7X
         JLtOTLfReskS1QI7a0QBoKyydgpIkgXZdjKq2d18hXz8BC8sXNc5sh/z9u8h/+ypKGEK
         0tLg==
X-Forwarded-Encrypted: i=1; AL+hErHlvjpDCQffxaJPNTLYi8c4PipLWLx4dGZBNWMPATB5t88984RKYmCo+oSYkA3T/XePOxTYj/DARN/WPLlg@lists.linux.dev
X-Gm-Message-State: AB4q+uFr7j2fzvmN6vsVN6iQPRYtc00Hsa+ZXzjeuATkvStPukyzPhQr
	YjpEDiTTxByl97fRprEAqcpFvLNEgNB71dBmmoDJDh0DUheReONEGsSH
X-Gm-Gg: AZFdTZeMPBYBgJCg1vDV/0WCuQVhWkf65iiAu01Zh9ijOCwZ5QTakl2YjTHBUwgmpjQ
	uHt9cxgLz02mFouRiuct/salmmtQEBX5hMDh4k+lU3AH76ElcGQ+PtB5b4IHPQIyLkmZC8GFdqm
	zDaW9vlb57aqQX2MoEEoKj/oJrtW//IOPgXdP82EBnzA8YdfI23DlZntkld+9DBy3MeNqw7pArE
	4h3NIAlJRlVcaqQqv+oFZvrpFGgrd0BsLOxS++BfzhqXyztMa0vuF2Px+Y2HRgpdJDPCW9Tzc+t
	IMYxWuuqfYgopxf7kTqNLl1ByopP9xEOpFUyTHqEaltzCYvcd3GVmZ1TdOSxIyYGzyJGDlHt7dF
	wwcIRKvqKxT+zBor9nFUKNB5P+SpAPwLa9C4zaa9iEPzZgy/yd7SBWb1xzAFabBHz99wsfyoElN
	TS1JR34TQwQsOx+6KTesC/J05xftOQOHjnid05WFZ0lr37Me94jcI71EoaOvbogDnOiRBw/X5DF
	93LGx51sn5KjMyUU5YxtL/y5j6p3f3aT/l5RU29iQegJ8Bx8RwsRWn7J1L/6qBa/nIg9gDdiMY4
	gv9mIfKWHGDoE8tQi7dFIpM4l24v+CAw7NLirBIcp5zVpZA57VEPbz2ZFK/Wna0UoFADszZL5O9
	URUbUwq9IqA4XySpcWw==
X-Received: by 2002:a17:902:d4c4:b0:2f5:3278:9d2 with SMTP id d9443c01a7336-2f548c78365mr18470315ad.25.1797511643349;
        Thu, 17 Dec 2026 04:47:23 -0800 (PST)
Received: from LAPTOP-D7M84332.localdomain ([104.28.223.142])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a56d02sm72952585ad.32.2026.12.17.04.47.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:47:22 -0800 (PST)
From: Prapti Patra <prpatra1782@gmail.com>
To: gregkh@linuxfoundation.org
Cc: sudipm.mukherjee@gmail.com,
	teddy.wang@siliconmotion.com,
	linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev,
	Prapti Patra <prpatra1782@gmail.com>
Subject: [PATCH] staging: sm750fb: set color offsets on the requested var in check_var
Date: Thu, 17 Dec 2026 12:30:33 +0000
Message-ID: <20261217123033.45259-1-prpatra1782@gmail.com>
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

