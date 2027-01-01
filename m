Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798829898;
	b=wkq1HRd8LpEpceedKEmwYAdPLYmq3eXOgslAIhCeI70P7eDo2HJX+UAokxBaUG8teY0x
	 eKVh4kGn9AlPDx2y2UQzqsG/uOUE9zuF+jhSA3DsLqNmsoNzlCMx4SH804yTcEu4h+uxs
	 HtXMD0j2OcbMCzFQLcXNdZZftlOP0ErlaSo/8cpqOC6LuZ+cvT05EpQYbhGX527vXkyOo
	 Q91Q6lFD/G/EhNdkniTGSUVp+uwafwie8ilthbRy1J2MEximjFUFaZU3rYy9ZD7oM0KNt
	 SXf7WhCjzknqaLZ4rm91OIw9gdJ3GK05m+s8hkEPdOQjWvKcE7iJSzmvCRQOplTXc4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798829898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qLNXR2NKnZ5SuESL6UfhyWN/0it8mjJgwM4YyCD9DRw=;
	b=YkzgDV4dFbLF0/4JC6DFGf4ogDZfNHX8z1kWbsmU0MHcXTd88Ln3dQ2EeexB/Z8KAg4f
	 00+8o9a0iXxj4f+DRE+isJNK1085QyBHFwZX3X5FiZK97dt4Z/JmxF6B4vWgdU94PCgcx
	 41Cyb/MaH7yO9DKZoAb0eonZ1sNCIJCWvz+OP6k1i1WadfLn38Hu6BS4MOQlx1xKcOl/T
	 X64pksr7JZb46bQVpfOCncD/t9woq1oJoLcbTMk31+Dwuh/7XRiuCs15JLREY50WD/Mry
	 V2seYw+StdYQkBZuCSvHiGu3c+7RY31rZ4ywZgjWXneFxLbxxaNAm5jGPdm7DmDntjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="j/09FOhO";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 772F3606A31F
	for <linux-staging@lists.linux.dev>; Fri,  1 Jan 2027 18:58:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 772F3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j/09FOhO
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so60005985e9.0
        for <linux-staging@lists.linux.dev>; Fri, 01 Jan 2027 10:58:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798829897; x=1799434697; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qLNXR2NKnZ5SuESL6UfhyWN/0it8mjJgwM4YyCD9DRw=;
        b=j/09FOhOs2ch61kMWoBU+QfVtPBUyVcmwgQAslku+xWOLHneTeyd+E3xGxFGYsWIFu
         n3M2rijAtR0HQ6CYvJIVS62toG5adErt1quZDee78cfnp1TRxzxY2IdGGwz9mmMmlrvS
         ZcVOSz2pmfFyWHWew8dlJEeyRFZH0K8aVm2E3c6oM212huVORvXvwmkLBwHrjbtJzI06
         vaXqxP8DnSdu9eIC5m5K7llS6GAR3Qy6fSM9nVd4wXcwCEyzomlkYu8xH4jVYv7crcbo
         SuAUBLdpTTN5zdzNfCBZ966rnZw2oDp2njBvU1X77XW/qGwlHXxfSMdoP/3zidd/8p0Y
         /SIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798829897; x=1799434697;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qLNXR2NKnZ5SuESL6UfhyWN/0it8mjJgwM4YyCD9DRw=;
        b=XN3uqvBY0XtWjyG0MTirogG1MMlgD/pS4+53nvTQti3AyrdZMQWXmenXf5YSL1p6uj
         NwIUg28lSf1Dl/4DAhISH4qBE6z+DkYz7MCF/H1015b2QoAQOBuF05zoMVC+h6ivuwnH
         HRLSiKzMYHi6n/CT9nkwBqtOWdjOuQWB6eR4oefo0+uYVAwBQHera6kz/ISOAoKxJiOz
         t72wtdqTqVD3bAMicdaI9E1gD55T9tYycbznOW9vddAmnAQSEBvRNpfF1Ynbwzk3iRZ7
         BsfSbee6o+bt6gUcYGqw+xlqDYk5FqJnm6IILZzSqu6GdWkU2nt6leVR8OgAOommovPQ
         xrfw==
X-Forwarded-Encrypted: i=1; AL+hErHJZM36zgL4LLUL+PKn+s6zCSE1XVg3nhicx3ABlxS/6DXhfMZKhpZMvA+g4TkNbJPhKrOq5msykpzogGBB@lists.linux.dev
X-Gm-Message-State: AB4q+uFMNB2N3UNXxWYySVrLYTJDoEU0w9QtQWJKjzfi8aXS/Tyf/snQ
	kqIPrbAIfKWC44L/TFyO7rTVznwfmc2NSf/4EFc2oA/E8a2rRA0GrLxW
X-Gm-Gg: AZFdTZePizGHYKFVGAn9vfZxKBha207RYzKzAK1LWOAbtpsdFB5+CF0+8rOhAHb7HEG
	q5ffbr7eE+Amf3Z05nnsm8aK8CIdwlQ+Fo/4e1Wqo3giPnfMT17xeeRWT2M06SFrj/nD3jbeuuB
	GFJSmxNetT3Gi6dBGHbuvmRXisEFdq1VcA9fPRJihjsJjKHAhQuWXPqrO+iXhiGSbJXVZk2fSGg
	B7DybK/hXBfJYN8l0/NnRtDVVxVxq9QENhZWiCpGanHWhF92XQFJpoSGUXs1NQWxAQBUX/7DdFu
	W+Zie4bUWuB91GpFeBMxo74ZpS/IIR4f9dpCAuZY46q/JqnKJaOBdTuGVNnSIl2ocvUxS/+rwl6
	uIBJNK3JU9H5y/PUn3et4RHmx3ihXrs2HL/0V/bjOmxEgOyAU4YRbIxdRgj/g0k0dG2kaJx2DrO
	Y2+TNGnQnJL1PP70i2o6W5f2yzhtlyACuA3+Ve9Mxl6Ml3ZZm8Jwy+1Zomn3YMDN+9MIOUJkTmA
	95EYRBW4oHpM5nZqMPr6xTLmI9fa3N9UVyo/kXBL6kyFmWlXLGpo4EyJqfr5fb9uQko3hErD1qs
	dWnIBei0xgaOYPxjF9Y32MMv3jdcppleU4Yi92AKm7hIwSXB25UJO/eHROVc/ewSlwY7m4wMgJu
	S6qMqk3xj2H3edkSTNnPXaoFuko2gdeTbYk3gigwa8eWFW8a7a8DmI1jdiETjkPSt70ev2C1jO9
	VTr8bWJHk6ykDZkaNasZ8JBaTdN4hKrso8NcCJoLDHSpDphIifbvS6XogRmU+4JLdlG/8NYzufR
	9dZD7pX4g1Af3tWmMXVfrPruFXMNw==
X-Received: by 2002:a05:600c:8b84:b0:4bc:245f:67ab with SMTP id 5b1f17b1804b1-4bdcf8c0617mr471556995e9.35.1798829896979;
        Fri, 01 Jan 2027 10:58:16 -0800 (PST)
Received: from localhost.localdomain (p200300f4af3bf000c813c5f2bfb2feb9.dip0.t-ipconnect.de. [2003:f4:af3b:f000:c813:c5f2:bfb2:feb9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf3baa405dsm384603325e9.14.2027.01.01.10.58.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 10:58:16 -0800 (PST)
From: Aditya Dhruva Bhaskara <adityadhruva2003@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: dri-devel@lists.freedesktop.org,
	linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev,
	Aditya Dhruva Bhaskara <adityadhruva2003@gmail.com>
Subject: [PATCH 3/3] staging: fbtft: small style and delay cleanups
Date: Fri,  1 Jan 2027 19:57:02 +0100
Message-ID: <20270101185705.34878-1-adityadhruva2003@gmail.com>
X-Mailer: git-send-email 2.54.0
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

This series contains three small cleanups in drivers/staging/fbtft/
found with scripts/checkpatch.pl --strict:

- Fix continuation-line alignment in fb_tinylcd.c.
- Replace busy-wait udelay() calls with usleep_range() in process
  context in fb_ra8875.c and fb_upd161704.c.

Note: These patches passed checkpatch.pl --strict.

Aditya Dhruva Bhaskara (3):
  staging: fbtft: fb_tinylcd: fix alignment in init_display()
  staging: fbtft: fb_ra8875: use usleep_range() instead of udelay()
  staging: fbtft: fb_upd161704: use usleep_range() instead of udelay()

 drivers/staging/fbtft/fb_ra8875.c    |  4 ++--
 drivers/staging/fbtft/fb_tinylcd.c   |  2 +-
 drivers/staging/fbtft/fb_upd161704.c | 18 +++++++++---------
 3 files changed, 12 insertions(+), 12 deletions(-)

-- 
2.54.0 (Apple Git-157)

