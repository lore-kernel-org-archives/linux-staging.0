Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798829904;
	b=SAOkZw9edpe6u3t+iH/HbkfYEOoqCbYUxEHf9XV0kcSK+OndNXi1KBKPZlTqfwjZyFss
	 mAGlTUjBB+CFXTpFATBuHgM6ZVHFPnAIsB6GF2T2ai80xSDMJCuc4n+Jo3iUvFG+4t1Z0
	 bOnqBJk1sPsayzxwSV2aHqwe+fvOLa9C+MGxNJQlRrY5Q00tYht8sz41RIH1UUEqR3Ura
	 D89iiTG00LpCWlJHV8dq0ses6vXghVhn+xUjzo2dC+RhRsCOUCChWL6sKfyoPdn8vRHdc
	 q9KcHtUy1mjV5eGX+nUMD2JfTWabSC6kqtUeHNkhbEehj0MMeaMy60kyorrKcyCgCFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798829904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1au+DuwVt+9UCBL6zebfdiPIzERIrJqNKjVoSyXEdfI=;
	b=OD99KNVN+jk5y5tld4TwpVblHYmVC7UQxCHZlo2mYgwjsKBMF6LV+fKqfbqVIkfL5CR4
	 mI9RvQFq8EDgSucZQdFpH8ZqKNGoWvF2pd6/8nGdb6FTF7KaJI1kNhgg1avCDDdbwO/AJ
	 QEWsr2J1PcehOePXhM5ES2wPV/il9rSQJRHXQa0W445mfHW6kFKffKb1NXXDk6ZZ9Gs4C
	 3K4RY0Yw5leKAzsbpZ648T92pzVhFKG0ILdeMkNulpkUbUxxXoYHq/SHdEmBuAH/1VsAN
	 hVG1i3aVGWNeRmGnFT543BJQAvaqmvfF8BWFIHga77/iFYLNOu4aRnuXMxl/f9QU08g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PNp6KU2b;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 112EF606A31F
	for <linux-staging@lists.linux.dev>; Fri,  1 Jan 2027 18:58:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 112EF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PNp6KU2b
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so61608475e9.0
        for <linux-staging@lists.linux.dev>; Fri, 01 Jan 2027 10:58:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798829902; x=1799434702; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1au+DuwVt+9UCBL6zebfdiPIzERIrJqNKjVoSyXEdfI=;
        b=PNp6KU2bWicvZ+KDbR2Veg1p82zPo7gpUEXk+cq3ZOnNebZzwT4oAKxi8xFqkeO8Qa
         3K125C4iUHhXbwg1H4EzQdyYdne0bioqVwSgq92lMrZmj3/S7yAHmJmmElRhJ/PZKErG
         hT48HH8Kt2qVKOOVlFdb/MjmAWIONnIznrm2VF26U22LMOiH6/zhY2+V72CclWZa+AHx
         B+a0R+dKDozR9E9INzl3ciaKws62x+BgX9DQONPXZ9mzsGNCzkzyCgx6xa9F16RJLiAR
         QsWL+myLgPqNU5w+Fw86aJaRTVQ9l5nIe5ODaCGJlnYEl/bvp2ZeNRuw5nroPX50bsQu
         /7Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798829902; x=1799434702;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1au+DuwVt+9UCBL6zebfdiPIzERIrJqNKjVoSyXEdfI=;
        b=rC6iw9KpmVwiTW8kbrGfDjpvnoBDDTrcqA4mxtJiYCb4jWb5JIM/BZUYJyxl/IAT41
         bfcUThMSqXhMTSSlqtosV/GBxgR0hDLgQFvsMLqZ2Aat7Wz+vpUgg2zG1JoxiPyIZzAp
         QXyAnu+BwldDV3VJF3Rw0SJTpeuHZ1sejlRMG0O0bMMzU9VcpUR2+2JY1c3r7Bi9Ogii
         RscKy485S5jF+fA5vR6MbwMbYKCbrclzSJRwSvz+Dt1OI98QMfvYYIH8LeQhPbTPPDgb
         4NqnMEbkK1lkBOjmpFlQdvWe+41/6htUh84UaKCsCgX5u2P7qBGJWe7spSTpPQiOUmPE
         W1Cw==
X-Forwarded-Encrypted: i=1; AL+hErHWlxq+E1P8Mgo+xIkocqmyy/8Xv/P0LfOTX1QUlOspTf5HQzaOd9jLulPKMl7OrB7RuWkeVulgvib2TQ+/@lists.linux.dev
X-Gm-Message-State: AB4q+uHpHxRPPJSv7fL8lf7v9a7922Zzc0ThG+67nBv70hDsIFMsETPo
	nqFSzKKla6/Zvms+YyWcHd3dAfpyphs5fTUoWkQE2wIEsoTbKB0gdT+5
X-Gm-Gg: AZFdTZf6ksnNlafsmDsiarkzU8RE0K4WWtk1CYRHew5tTCHA2AJX6r/9sEYMEAWc0TE
	DXpD7cUa3y+Md9D3ePGWw1fLJ1ZViDivElaFxbOvntkM/HolDRXMWUuIJ+GWNGHK+PMe5oCEzKN
	7sI58Yhdxco90PjfmTChvDdgdmwz26hZaAifx9DSmqs3TwradZXd1i4kskge4fNBh2kTJ7H4UOj
	Br8YwOLIrfOQ5VBVdDCaW3I50FhFa/VuyyJHEpjuNzguGfki2/cLCvEiJ4BgV/RKWy82D9+4tWJ
	q4sJI9HzvyH55FkOwsT/58IvstlMBPA4vqMnWI2id7l3EYcIhnQK/zk+Om8k02/UgLcvnk2JzBv
	8z2/NIUJDWr9qUMUYOemB6T7tAwmLEYj4zrUiuyjFKqNT6bTwv9l472PRY/xahpOHlVAgqvn2z/
	LSBSuq95KYOvY0TiT+5RxV9p1nwW8MU8M+xmxXdUmjWLUmWj68LyVFbZb5u/a96eXaf+yQT9nvI
	CJwNf6wz7CEZSSB2b/ubX+t6bBnfir2OesCCNOmnmaDRKBXPUcTwaTj4ArYrsj/BvI+rNmwOwxz
	XcSeN+BBtl9UE6BO84McQjmV9MkD3Jt4af3D8zS4BE9k0X1Kzztko/sal87VuDstG3iPtJerieX
	PwmXyDnGEaFoWko71bs6Pq/NJaH0ODj/22AJvw+U+7SAwNhPr+T5PXCAWzUOo0uqR7FQJEeiL+I
	n8+OxHPvKBEVnATszxV8JDiRvCayFI5AGoyCGbihzi7mu0UxJgW6/a9hpzGBhckGYCwAzt1vr/u
	cg+uRnIKeNbo1J4cD56nFA01/M5Qw==
X-Received: by 2002:a05:600c:524d:b0:4bd:83e3:2db4 with SMTP id 5b1f17b1804b1-4bdcf8cbf4bmr554660265e9.18.1798829902419;
        Fri, 01 Jan 2027 10:58:22 -0800 (PST)
Received: from localhost.localdomain (p200300f4af3bf000c813c5f2bfb2feb9.dip0.t-ipconnect.de. [2003:f4:af3b:f000:c813:c5f2:bfb2:feb9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf3baa405dsm384603325e9.14.2027.01.01.10.58.22
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 10:58:22 -0800 (PST)
From: Aditya Dhruva Bhaskara <adityadhruva2003@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: dri-devel@lists.freedesktop.org,
	linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev,
	Aditya Dhruva Bhaskara <adityadhruva2003@gmail.com>
Subject: [PATCH 1/3] staging: fbtft: fb_tinylcd: fix alignment in init_display()
Date: Fri,  1 Jan 2027 19:57:03 +0100
Message-ID: <20270101185705.34878-2-adityadhruva2003@gmail.com>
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
 drivers/staging/fbtft/fb_tinylcd.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/staging/fbtft/fb_tinylcd.c b/drivers/staging/fbtft/fb_tinylcd.c
index afa8f1c740c5..d58b1247262b 100644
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
2.54.0 (Apple Git-157)

