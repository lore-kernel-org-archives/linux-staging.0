Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327945;
	b=F+i2OOTOsgea6XZOzR1hSOwxiFrL+57CECtF+/VCst/YuTCGfdxvPN6YLXZtA9UGshOE
	 reQARsqwwxdlG7MAcC8GvVpzx8x3XnMOQsliaqEtNPMLAPippWEQ0N43zLgMD6mh0vPMn
	 ACbktcADbitSMYeRQtvZjeUnWu0UUFdxpyyTrFSeHiL1F/kZBv+E9cieQavCEEZcXxZQZ
	 8Ybq4ifXqXVaST2NQeeKd/7AROLbVEX0zSzQXbBI412pSyC60k31sBfmEt0rcQoBkeCgF
	 z1TTl0/vSsco1LGS6NHjojGKHlBbejW5MDU0ug1eU0EoN/dEoySpz6vzhdi7sfMIpKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kzX2P0Ks+pV6T3qb79QMIFVTqQbrxsbCNImAJ047zOI=;
	b=nav8vPbpzJ12VVWB3fcFE67dTbo6u2/OQlVcdc9u4M5+IOj+1fLhNGKsj8Gv73Pgldnq
	 LI1J16HTK6NhUZ97QunRbdbDpHiXLKNZ/PyhmLQXcmxI+o4fu/hI61tclJxmG4tq7pw45
	 Pp3WCEiG2NflK1LZldN48WGFMfoCTMmCTR9fkhWohejwbVixzFITIMOJlWH4dtbRnkP87
	 NFwl6ZjiYxoOOxda40fhGR3ZXfyITHrPZFT01UGAaqgphJczBW7RS5NwWwEdrNtxyCHJo
	 C8cIL7K/2nhEXSUWbNvk85HUvnC4bSCrG/g992rbkP2C8MCG8GX9AzDYFIDuq/XU0pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="f1/9xwwQ";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92E44606A31F
	for <linux-staging@lists.linux.dev>; Tue, 15 Dec 2026 09:45:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92E44606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f1/9xwwQ
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd84544573so3731245e9.0
        for <linux-staging@lists.linux.dev>; Tue, 15 Dec 2026 01:45:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797327943; x=1797932743; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kzX2P0Ks+pV6T3qb79QMIFVTqQbrxsbCNImAJ047zOI=;
        b=f1/9xwwQtu4oyqPWMAgNGAm4YIWFq6IvzsYhL211/M2WXKkNsFVGGdsLX+xeFBRoHS
         m4v7JsGBAR3XwEjiv7pUuyDJGm+bY3WqWrdktXkpe9M/DNuN3VlQ1lXUK/+JnioYmQL2
         6iAyZe5C3CRW7DW4fMRD+D/21F9teEW3EBs4bwoh25kLa0XdSADPyTdh/60189HtAfnz
         ocoBYLiSxW7064f52P/avvexlyrZYjb2hpbMmW8n40OVXhmCeXRJzZvPxLmWeNSvvUfl
         Phasbh5uxFnxJexXJXK4qJI0ODDcJTYBjnVD/y/rydRuqeJpl2m3sSZ11P/S+oq9VID3
         85yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797327943; x=1797932743;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kzX2P0Ks+pV6T3qb79QMIFVTqQbrxsbCNImAJ047zOI=;
        b=Dgq/Qr303iFJzwL5qM9uz++vmdSetnAm8/LRH1EwSIBJsYhOmrddVoA4h9Nog3IyQK
         o7Y+E6ZL2JY1PV+GAow2bVLd/H3dUWJcx10ZDhC4zoIeqWin3AWwGDdBiodLg0Ilx1lu
         nhRnBidSMacQBWc49XPiG+v6eRq67N+d/KETh1z8xPpu5uwWuhK0v25DjCE9KwQtkcD5
         UUaARBDaku4/yM3uTM6paKW1zQZw81v9QG3zFQlMFjmCLoAbKwleXC7Udh22YxCZWKea
         47QguL0XlaiowHdQVajRwdpvED6dRsPW6hHCQvZawzKJA6/SYXkkJ8qZSUYYg/j9U3sI
         sQ4A==
X-Forwarded-Encrypted: i=1; AL+hErFlCeVjuVVY5GE0nm7xKgUEEVJfOC7RzFqgtPZyB6yfJva+GxrHqZVIu57x69cUeOawMaMHCn6bp61H7FWF@lists.linux.dev
X-Gm-Message-State: APuU4Z9SQRUdswG+RTz/7KMkJ3q8kcZQC3gGYZZhI2QKyYsXPncJQHDu
	ThQOymkV6ZJmkiE4AN89zsQrWvmpTIsAf5n8iJQL7OHbHuYdxVsfkN2+
X-Gm-Gg: AZFdTZcCDQTdihpKXmd1249T8c6V5lU82JOhjIWeFnHWzAG31vgAlZMC9BK9KvYGUXO
	+aMh0a50esdbsMNyj/mq0g9uZ5OwFbUKfElgXLz1CKG5G1owPVS6cxn9l53qaee5lxy46gQZo+W
	f7behd44HWWQnrIUn1gcT21mCaPWYJR3XtwrtwSHQ1IT9LSZp7ugNx/xy9qs/1OmRLUQROkSnn+
	HU4MXY3+MhzSfLNIm+ba9ONH8s3+bIWUcqoIuPbN1eA7I//8o7jc2VFX477g9pK01ydge7g1IV6
	oAGgCwEkYY2gDn7lv8xYuLqnfJfuRcopxGpfKhfZhmIvPAhH2I0JtvZVJGze0N1O5GdHel/arTa
	4kFOpL+fqK59WQJIlG5830qu70rCm+0luw1Cnq4p2CSI5M5m0lwyoSqWf8L+zhJaZ6s6nWQ50ak
	7EoBLMgX2PN3MyH2BaEsQR0RZq2bIoV1Iqm+eLFHW+B0Y6oN6Y9KykXTlxoZUhllNT+8Uj6mzW7
	M6X4y4NQTqu1iHecWR+XKKVCWZoum9WZec5bcq/gOHC0cOMc3sBhuEDLIiD/y/MC8erQvVhlHAA
	oQlDPGrvKAk2qz6ysLF1YxG6Y7XzFw==
X-Received: by 2002:a05:600c:5251:b0:4bd:8c73:a94 with SMTP id 5b1f17b1804b1-4bd8c730bfamr24028995e9.7.1797327942765;
        Tue, 15 Dec 2026 01:45:42 -0800 (PST)
Received: from mar ([39.63.123.171])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8c775a68sm40821795e9.9.2026.12.15.01.45.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 01:45:42 -0800 (PST)
From: Muhammad Saqib <saqibscientist@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Sudip Mukherjee <sudipm.mukherjee@gmail.com>,
	Teddy Wang <teddy.wang@siliconmotion.com>,
	linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev,
	Muhammad Saqib <saqibscientist@gmail.com>
Subject: Re: [PATCH] staging: sm750fb: remove unused variable tmp in sw_i2c_wait
Date: Tue, 15 Dec 2026 14:45:35 +0500
Message-ID: <20261215094535.5522-1-saqibscientist@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <2026121503-appraiser-cherisher-232c@gregkh>
References: <20261215063332.118721-1-saqibscientist@gmail.com> <2026121503-appraiser-cherisher-232c@gregkh>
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

On Tue, Dec 15, 2026 at 07:40:18AM +0100, Greg Kroah-Hartman wrote:
> Please see the email archives for why you just created a bug :(

Hi Greg,

Thank you for pointing that out. I checked the archives and saw Dan's
explanation on sw_i2c_wait() -- this needs real hardware testing rather
than silencing the warning. I am dropping this patch.

Thanks,
Muhammad
