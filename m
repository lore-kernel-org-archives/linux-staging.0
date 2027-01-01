Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798829908;
	b=3aNNkkMz/7QFm6JXkxgvdskt+9OgKENvQlB2K4z91pGb3vt+g2SRizhYxcKiRVBZFFau
	 L8PRfktKb1hlD8dFM5Dn3sK4wNv7CpKV0BoLKgRGcAOHJURsJ/dCw7N+9pOy0odTAtCHo
	 7QndMgzP//5IjPy6D080qGPrTIvD6bdiZJfZ482INoYC5E0zNUqYmmBZM+q84nhE2q8Wl
	 Cgltly3O62O2UhMVvd7sLs8eABXpwnLhiVMO/2/OgSf2XlrSdXtGneb7pp3+dggyQ5U5d
	 admlMByO4S9KGi893nKVUe6qzl7+Fl3Db7rYjmUOuMaWHqGOYKTUwq1Ne3XasoRycWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798829908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eZVxr6lkdhc0mF2I1tGzSHUXy0Uazapu6PWsiAW/DAg=;
	b=r24eAYsyfLfPNxS1CPk8Onlk1XQFBWzkX5erUp0kICMKWHWzfiEVMb9TNh6mZKC1tkN5
	 Di5nUZh6XgODp4V2BPHxITiFfDEtCb4cbagpgO8RNOhtk0B7xhUKRHidcVIYKS7vYV6XO
	 ZJTxylVH4FUMump5IyM4RfAjCV1Imn37vxzVNKxbBr84mE3W8bTky9mUr6jvxi3AQlKvj
	 267pKxSe8cDdcz+mLjVfAILwFCe/cHfbD/PEnJghOvy0J3CRSkzVO3qgbiaQ6fZYtBsCt
	 BL3l3plhddYg75k/YxYwysmwuT5ZGOzXOppGVgXNUieG+0VM3K5JTLDPrDkBbUXnWPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w9llY2Ca;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BE6E606A31F
	for <linux-staging@lists.linux.dev>; Fri,  1 Jan 2027 18:58:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BE6E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w9llY2Ca
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so79460985e9.0
        for <linux-staging@lists.linux.dev>; Fri, 01 Jan 2027 10:58:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798829906; x=1799434706; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eZVxr6lkdhc0mF2I1tGzSHUXy0Uazapu6PWsiAW/DAg=;
        b=w9llY2Ca9iqPG0EyPB9pu1ck+tF1XTluq3x/PN3ZJUKraa1yV+F6E46d6Q4IjBmFF/
         X5XKn79O4xtjm+z+2ulwn7GKs9gp9VTg8/1sndzL0ZrKJMZeUv/wB3dgP2wxQRqmYWj+
         17B9wu4kVwUDm4UT67wQ9Mr8djdT9hskFpURWBdeHuk7p3l9KtCxghi/pUdC795pfOYY
         HqBU7qchWJ3BfQr6n5tQ8TmSVPUojGB3vvHAQJgecPpid2bUho93rPPuGh1hF5Fm1K+d
         SLozJqtqGjLEPUP3Gby5/qiqn5MeqKIYPB37nsIGla5+5rcYkNXngjEA2cXBELHnsklq
         Zryg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798829906; x=1799434706;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eZVxr6lkdhc0mF2I1tGzSHUXy0Uazapu6PWsiAW/DAg=;
        b=qwlsFhyPjCh3bfyb3xsGUztuqmolvaDn6i58aAkTgYq2Ie4XWTN9IzkfPFlsLNQou9
         0nNCuw2R+lBiKdojKuOt21RPEUVSVi1thl4Ey47ObdXoapAJyP2Ecdoq9wq+O6R2CKV4
         /WS6c2XS2lBVPEe+9abKgs69omLCzCw7SwtB85KsbxAjMlBNlhyYnnMrrZwWRTVGKhGt
         ZiH0a42i6h30NZXoa25OAXE5uroVWUROqO7hM7VR/Ztcx3UeFyUppWbu1Ilmi6PEJ2xe
         5SKhdSzJhIHsjydThHXa2RIN/CCp1vCAe4sczkph4UYDFcNkgBjKFpaqYfJ5SImJtp4q
         E/qA==
X-Forwarded-Encrypted: i=1; AL+hErEYO7KpySrBc0fGmMeem+Q/fXuw9PI6zOj7lcuuch7JV5YRWoBwNzeUL5MFZpICxRv7Jwm0+EYYZpGUTmnP@lists.linux.dev
X-Gm-Message-State: AB4q+uFixkho8CishrHbzVldRP0s9OXC9cbCp45ZGyUw5ehLvQE35PZR
	Oh0fNynL4mSpeXEjJ2ruHq9RK9DPmE8XCvfbIBc3uPyooWpxtH4VIxPs
X-Gm-Gg: AZFdTZfj/mDVU1OI4BFDKVZLL3z9TJ9ARBjpILKFwChHJH+AkxylAGxbCJTBftizZ/9
	bhw6lMXT0s/cbdq8Ehn9SQ3p5WkI8BfWgAg/zBdhWQN4rNh18o44TRAC+kDyJZ4acskKgT6SMd6
	XOlE8dZK5JiK+5/8LMZe0ENClHd2UCf2kx/97Qr7lJbhUA9m/uHumOYcSaC+bPO5dX0moUNub2F
	sJklmGf4QVafjec4GrepOZNkzk4/zbiTBHngF2vqyKqwcl61o0ixuCQ4qcttRYHU+Ljf7hW4WeN
	pd+/+IPKOWiFf9RVLqqeDEbP3xgpyMW6I64Fr8AYKJ60vY3j8ezyFFQ0MmRLO0kanyLC/pPJNCp
	ySFlP5Dmx2ZTRohgSrJi9dWVo3LKVyAsTO7xAD9uyhwdGUqw/GUsO4zLjd63vcwupga5j5ZjjR8
	l0DGqoJ+TYJQtLdaKjLPukb3r3B+kplEnD0baKuyWa5995b+HRlfFGjqtYOHetZ6gD+8mtFV+1v
	08awmgvF5oveF9LnBXEopUSBLJhLj6wo9XZUd6T8gfHaWYIyEK6pupMZgAP0jq6PZuCAofH3IJU
	krP6V4HF+cu7f0F4tVwUaHLozvuMOrck4Lo92++lcWWyqs9O44UWzCrC3FDqYhb15ulPRm3H9SN
	uZK8U7q3Q33jWHkA7iwYTf9lDoefHuR4sigAdXm80Q54mZqq/GCnbNU0ugPX5tTe80bE/LRvtf3
	OzxvtmQqzxnlcg5WIK6ZD0cnyBretiKCDl52wHOJ2sjoSTqEVJS70gLOPMy6EMVsEbX2fchNLIM
	m+5pzue+XkJROjB3/4qpOjQ0rY8FA==
X-Received: by 2002:a05:600c:34c9:b0:4bf:4d6e:52ac with SMTP id 5b1f17b1804b1-4bf4d6e5336mr33971045e9.22.1798829905905;
        Fri, 01 Jan 2027 10:58:25 -0800 (PST)
Received: from localhost.localdomain (p200300f4af3bf000c813c5f2bfb2feb9.dip0.t-ipconnect.de. [2003:f4:af3b:f000:c813:c5f2:bfb2:feb9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf3baa405dsm384603325e9.14.2027.01.01.10.58.25
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 10:58:25 -0800 (PST)
From: Aditya Dhruva Bhaskara <adityadhruva2003@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: dri-devel@lists.freedesktop.org,
	linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev,
	Aditya Dhruva Bhaskara <adityadhruva2003@gmail.com>
Subject: [PATCH 2/3] staging: fbtft: fb_ra8875: use usleep_range() instead of udelay()
Date: Fri,  1 Jan 2027 19:57:04 +0100
Message-ID: <20270101185705.34878-3-adityadhruva2003@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20270101185705.34878-1-adityadhruva2003@gmail.com>
References: <20270101185705.34878-1-adityadhruva2003@gmail.com>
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

---
 drivers/staging/fbtft/fb_ra8875.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/staging/fbtft/fb_ra8875.c b/drivers/staging/fbtft/fb_ra8875.c
index 0ab1de6647d0..edd467c6bf1a 100644
--- a/drivers/staging/fbtft/fb_ra8875.c
+++ b/drivers/staging/fbtft/fb_ra8875.c
@@ -210,7 +210,7 @@ static void write_reg8_bus8(struct fbtft_par *par, int len, ...)
 	}
 	len--;
 
-	udelay(100);
+	usleep_range(100, 150);
 
 	if (len) {
 		buf = (u8 *)par->buf;
@@ -231,7 +231,7 @@ static void write_reg8_bus8(struct fbtft_par *par, int len, ...)
 
 	/* restore user spi-speed */
 	par->fbtftops.write = fbtft_write_spi;
-	udelay(100);
+	usleep_range(100, 150);
 }
 
 static int write_vmem16_bus8(struct fbtft_par *par, size_t offset, size_t len)
-- 
2.54.0 (Apple Git-157)

