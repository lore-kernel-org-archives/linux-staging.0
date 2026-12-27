Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798381759;
	b=0YSpVOUOQoO5e+ODucEISuWii8eS4Ch4Ue2yLEUud+zzoVkjCQHlSc5AoZ5cy0PzUNX1
	 /xDKuXLeE2kF1BcbJNFc0qc5Qc9PnKbmBLbpTj8eSeaDj86Do5lerRTEH5gSR6wKV0hYy
	 v3PS3e91roAl/mUa9UCheSRHouKG8m46LStwoiaaHj+152QV7rSt75G4JWi4R5j0yDW+P
	 ti+AEBa+iB5oMdoPLH802cx/YqSmfe+x18uJFvnodhYT0obT8LcvfJ+jIYQAMNktHAs3B
	 WF2g4lG9sgVp0DqC/SAmEq6/GV4zKZpyy1cQ0iqey65dFqTSSMkgARRAvyQduMCs20w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798381759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=OcyR1t8j0zFiAdAjjyvVnZ8HzugccHNnWTVz+IhQop0=;
	b=jczBT+8s3SZHCKzGDi5VyCj7VvkkOydupdphBJSBaQk0l0WhpNb4cAILjVnLZxR1Zu0K
	 vOir0TFenFN3M3799mL2dEo3LAaiqsUjzRqSwp8F5bV4+PN9Zp/gi36YOYXjOuQ023IDn
	 LgZcRo50p6GoGoNP/uYd2sJ1PcuFMmRDFH5+tRodiOyVu1I4ACMbGcks4qUdp/Zw0EeL5
	 Qs3dGv/KDiEXvKevUtcLbW21YykzD5UExZMwbJGI9uluYXU8+c3/uqI5Ozwq3wrJI9F1/
	 rqjfEpQw8tG8RkCfeRus599HtzwnVxob0hWeph6eOASKBGDLRwvdjsKMLeRPPZhIDmA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ag9OKHu5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.70
Received: from mail-lr2-f6.google.com (mail-lr2-f6.google.com [74.125.230.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2169C606A31A
	for <linux-staging@lists.linux.dev>; Sun, 27 Dec 2026 14:29:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2169C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ag9OKHu5
Received: by mail-lr2-f6.google.com with SMTP id 38308e7fff4ca-3c4123cb68fso4819511fa.1
        for <linux-staging@lists.linux.dev>; Sun, 27 Dec 2026 06:29:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798381757; cv=none;
        d=google.com; s=arc-20260327;
        b=L55IvgKUHXjvwcwxaRG9xyl7uVSas3rtlsyRe7SDyW4SNSab4pQilLO1U6gLDDuOx0
         I4138jgpvKQGwwqQQ4k6VHccFpQOzHtaCf/bWkDIbwGVmqgSU2qC4YdSrS1RsQIU3i9B
         yGYtvPThrO5g+L79X+M1mpgaxiva4/3Wp6/QdsBK0UfJZwSv4ThqhH1wMc9p83vbTFKK
         ppNqJSzjC4WEEGsCH/5uy2pmCVgsnndpIhHOO+3t8yBmvoO+EN5QEOGonFkUHh7yHHkk
         7O394+F8QG73B4gjnY/4lp57QQDBeHiDcpK20EHhC8qj/He2YwOtdMjm9OHehlCRtMH0
         EbPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=OcyR1t8j0zFiAdAjjyvVnZ8HzugccHNnWTVz+IhQop0=;
        fh=EutEQozA0gDxbDjg95+M/n/Io6dYPk/c9NjYkuLcfcs=;
        b=mlpVi8Jfga5cHcLCzVt1/kfhdmOWswvSuw14Qrlc3XfjxEFZU2biVutoqrI4V5e1pC
         +SN6HwDNbXwRGFrAJu6JrXLBKBVPV1WZNuaHOSNLIjX1cTJre246ZtVaC3sgYnzGMcvs
         fxMLxbSydqwy3dUHDOa9lQPrTWlBmla6g7VlljMK92jyXbPVPem44phafetfJulXaXQe
         BabNyXUJQ1MfKLk2y0nTSl2emuFF+2oWf5FbcTvX6ks5WoQgD4cMsHaEpCPaYa9XzFAP
         06lODbahuaMN/zWFBtNVYzOAalKn5FG15Q+n0UAqONOR7NorBFkVj4bPVRtfvtAU8zzY
         zN/Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798381757; x=1798986557; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OcyR1t8j0zFiAdAjjyvVnZ8HzugccHNnWTVz+IhQop0=;
        b=Ag9OKHu5xzhgKT/V+efE9cLrknJVd6LwF2oN8e+Uws+c16UXex7LDxYMsOI1dSqgF1
         va9E1xe6rBfRe0EmhCalmjXR0pY+kIlMtPeUQhOHQPS+8qc/LP2cGpb+YkdX/cST0BRr
         3eOUZTlfcqgEe8HpziQ5F9ms5GiwAviKIBsgHPfq3qF0nYsyne6Sr8+paSQglD24mNgf
         6p0wjxxOvLiGY64oKG/LsZXjnIh3Zm3/9FaltlK41YdtZOe+tkZLGebw/+Snz083Eimp
         QuoC76lKRP6aye9UFk5wzk/77CC/C10MyA+el4EvdGhui4nDk/lFj+v9bQgJf9vd2A2K
         QE5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798381757; x=1798986557;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OcyR1t8j0zFiAdAjjyvVnZ8HzugccHNnWTVz+IhQop0=;
        b=R+7AY+sqVhRctyBWDZXUcN0xkYK7VEo5EO9cdb4EcK2GmnCHeqoo7wvuoc2W5Uqpp7
         W4Nc7lsn351f5dnLzDEHVI1ROA0FCiLzDWB+ViDp4aHVwpzVS0hy04RfMU836QyQEo/o
         c9huuKY5eUq6QNeZTUzKAPR423LKDXjI4dVLuPsbgUMf9Ki8UCJX9wAunQumreGzojKx
         3NBqWwaZeRuLhhstRMhws2V23o2qHCVLIpuMYY6I64hF8CRrRwjSHqiQAKhz9o56Ay1X
         hmwLVQM3BG+NEcxWZtq8sN0e22bjC3m0g+58bqRpu3Zr6wFPp87XKvBuHvfBwWwIs5vb
         aLLQ==
X-Gm-Message-State: AB4q+uFOgBXIoHKpvwiE8+sZOS/h7wKr7yq3PO/f7DxHBFtbHcPx9vCj
	daXQ8FcTzXNXZemIMOSJKm1Yh3LjiayRO0X0ReJ3XvzrAVZVFd+I86wKw6kjf92q1DvlQNHt31f
	+NZtqHsL1uo5DQHKJq7ngGQOzdYCYiRQ=
X-Gm-Gg: AZFdTZeuKzhOT8nHOD2S1N4wbsTmE2WlXi/Ec1+id7AFOr0Lt/3NayzTn8neMCibEky
	Rd91u1Shf6lOY9TOqIZrYHSN6d9EC48r67Pkbi5L1j52RMK6GLhOjhwoGC6cKSRYyZ2NWuJtwt7
	rLIECgjTZOR/9ZjzRWXHccmTr44zVHghwl6WVBKeR2m+x57uprHioJ2NJ1qgUg7Q4Z5g8ZEDZSC
	2N195a+3vCUqBQobF0zVavt+KtfMSbVLX7EYyrwPboWHEBD/HDcqFJ5oZj8XNDKf7r5kgyE/GAN
	U/PK7jgCxTf9ZFth/+fQ+Nnas29hYOmiasLWPC6FZFxZMGWsNUn3+aVnUU9Uy1RK9r//R3ips+N
	m0v2WNPmk1/Z1JMKd10n7rgJGj4HE9XgdP5vFAwM6nKez3oJifbV9GIdUWCXZkqGYzSSJfH1/Nv
	TSOxBJSfklB8+IwFD+WGU4nqEG366xFN/2vzP+ehYRibivMBmIJyGWkvQ8DBX1iIsNCCb0dUHbh
	pC7sSHSjM5cW+GC8Ig=
X-Received: by 2002:a05:6512:132a:b0:5c5:debe:295 with SMTP id
 2adb3069b0e04-5c5debe05efmr1512733e87.16.1798381756978; Sun, 27 Dec 2026
 06:29:16 -0800 (PST)
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Yash Dodia <yashdodia.work@gmail.com>
Date: Sun, 27 Dec 2026 19:59:04 +0530
X-Gm-Features: Aa3M54p1tLnXLm5wIuao48axnl_iMhD9bVIpMrb3zypoFPp_4Xlwt-hkYF_S7Do
Message-ID: <CAMB3tSm_CWkPYEh143Nd0KvVSw=TjYCGSOwib6-YNp84b-VdDw@mail.gmail.com>
Subject: [PATCH RESEND] staging: fbtft: zero-init init sequence sentinel
To: andy@kernel.org, gregkh@linuxfoundation.org
Cc: linux-staging@lists.linux.dev, linux-fbdev@vger.kernel.org, 
	dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"

Resending as plain text. The first attempt was rejected by
linux-staging and linux-fbdev for containing HTML.

fbtft_init_display_from_property() allocates count + 1 elements so
that the pre-increment reads at the end of the init sequence stay in
bounds. Only count elements are filled from the device property, so
the extra sentinel element is uninitialized when it is read into val
after the last command or delay entry.

Use kzalloc_objs() instead of kmalloc_objs() so the sentinel reads as
zero, which is neither a command nor a delay marker, and the loops
terminate on the index check without consuming uninitialized memory.

Build tested with CONFIG_FB_TFT=m on x86_64 defconfig; no hardware test.

Fixes: 4bcd9eae7310 ("fbtft: Fix the initialization from property algorithm")
Signed-off-by: Yash Dodia <yashdodia.work@gmail.com>
---
 drivers/staging/fbtft/fbtft-core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/staging/fbtft/fbtft-core.c
b/drivers/staging/fbtft/fbtft-core.c
index c69ba12d4..d0281168f 100644
--- a/drivers/staging/fbtft/fbtft-core.c
+++ b/drivers/staging/fbtft/fbtft-core.c
@@ -849,7 +849,7 @@ static int fbtft_init_display_from_property(struct
fbtft_par *par)
  if (count == 0)
   return -EINVAL;

- values = kmalloc_objs(*values, count + 1);
+ values = kzalloc_objs(*values, count + 1);
  if (!values)
   return -ENOMEM;
