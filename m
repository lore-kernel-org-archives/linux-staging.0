Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141278;
	b=0wXlEbhkEuO3igUJPhur1piFu3pwPvn5IM5mv6BUQkZX4SigPC/o03sYXQ/myJsxyMT5
	 8kT0ypyEOEnu1gSH7zolkMaOsuC0IRQgc9HYA5xCmNiKCkrqWKMB7r7Fms+x/FLtsGSZE
	 rhCNK/6te2mdePoxN9qTh+tWcOq1HRp0FGzk6y6h30xETbz3BWS1HcwsHHFNH5pQHq5kJ
	 zqM5g/yGb0OV3ALeKezyWyx9leNHat9N17Iu13T/79x0P94YDOdcwtpq7ZEQri+b4OHJk
	 8WLBBu71XV15oSSX4XuQesqtfX2r6BT7lUoGvBrgSFfMwGzV7S5PdbIIQmQlpyS9eRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141278;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=ftr2ycWary1TDstOqYPc7cH1Xqpjd1qjMZ4MGpJeEcs=;
	b=QN7jM7GaBqO0GDPUBUqmb55xYIH58bsgk3endvyyPJdoZyGSfL9pZRAorQKOxnOnBg1C
	 F6c+BepXw2xlVa0SE5VsLftG26IhUaAH90z7DN0sC6fqKCT1sqRtSbxyhWhjMAHAiOBzb
	 Mq0opYkvRDEAQGrTzTpowyfpG91ozkRofUVyXKW0pEgMTlTzMEN8dn2LNK8tqHZP2M2e7
	 1Amd4Y2KFLw7K0z6pNqtzTG2bUHt58+OS6nEz4LF73YfJyFtXIXbKYUczQN5wkkLiXiNL
	 J6NoKwFoUlYRCjVUwkvkc7USinL/Pwe9rhc+bTXV1wWcaUUMxfiInio/VGPhS7XzSUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ts1l8sms;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A33CA606A327
	for <linux-staging@lists.linux.dev>; Tue,  1 Dec 2026 16:07:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A33CA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ts1l8sms
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so107866485e9.2
        for <linux-staging@lists.linux.dev>; Tue, 01 Dec 2026 08:07:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796141276; x=1796746076; darn=lists.linux.dev;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ftr2ycWary1TDstOqYPc7cH1Xqpjd1qjMZ4MGpJeEcs=;
        b=Ts1l8smsClh4Mxc33uPjz9J4utyxVaTXlZRJccQ9iiwsDQ9IjCOsNvYkEo62rp7ygw
         dBgiNT0iIKMYDOLiwOAQQSKhFNapTdYQHB4KSBJAB4k4UZhl3z9lzy9zleu7PsxsDiND
         QYssvXzYSVTk6aw7TjqW3VWRtAJmMhmsvsWseQZFleuGVkAtWNdFsZN/jY3Lx7glEaDr
         DyO7SxDEqlSrZ4ppvgqUCECfeDiyatdJPOY7yrKoO/Nj8yWNd/n/mVjwqZTWsIspHpUr
         dmgtRrAtiRtovo8TZ4waU0htUiC8f5/EMhd0k/8RoDUPToLYW2ecTFkLgw4Vcl2pHA8w
         OdcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141276; x=1796746076;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ftr2ycWary1TDstOqYPc7cH1Xqpjd1qjMZ4MGpJeEcs=;
        b=j4EPFk01GgVTgSlRDp2+t4PzIvXsuHriXG7DReGs5xAIEQjpstDZJyTrNlGah6d2YQ
         yCLbqayS7AvtM1k9k7+MPW/NOlUpLLa34jmrxze9IBCRBGsAChm9x0emC8qlWttHk9j6
         at2j2ohIHb7VZHxTBTmj3J/NQt1/InUiZzFsVLzwFi8pwAovKzwJM1VfGpeBuNqYNFws
         x443qB4a+WnwuG5Pk70yyGjFIq1dUMf9wZ3nE0vWsV4UnlZGZbKw1GeqXpiB507zX/np
         eMtWsGBd3fkLj9nFaFsFn8ij43zjvo/oqklkcZUG3p2kXfblzkZyYXYJWDTPrC1YckO/
         mb2w==
X-Forwarded-Encrypted: i=1; AL+hErHhoVPj1VSefurAFyZs+vVww212n1Stgl0uMg5GhROtAZLr0unAwkjpOu0iVi59DVoJLN1+SAUlD4dtHLWn@lists.linux.dev
X-Gm-Message-State: APuU4Z/4w208Z6aC75WAv7bc6piosmRQk7QVs+KreZPZ+ajXBAtA9e69
	n7ugA5Ja6J8rqUGee5NfN7YLCJg1kaPhSbzZt92ukktoCChrhNtqMVI1
X-Gm-Gg: AZFdTZdL0NiSDiXE5m6oO0t6aCdz8aByFxTK/SwfQhooQKAVN2Z5oUOTg7gQOOkFwyc
	ZOgwmSFQDYh1zW6UZeE9YNR8kGAmi9n1G6OwCPRh1t3Bawep3kJoz509x1m8Xa5d9JrFWFz3sj0
	IPPtWKDtxpXgTWWtd+I8EKfHfC84sl1IOK/FUmwhY6aKgnAZH6QJY572hB2W2nd+5KnYRieO+0G
	/FGPmz3hmWa0nyF94Mari7MsoTlWCOVnvKSFwbnlweZUtiZqaPYvhAD3+xVRguU6UDizIS4X/cz
	kSjpzMV25nH9AkDg8MSZy9kP1M4I4MXRGKd/jUjM0XBcRygKrvqNiYrXkh24Aeg8ZwT1I+89PqS
	+gx2NXEBgztHEG8tl7hHInVtKnvcSThPLLduLlqIhk3wV76+LoDHnxB3LXrsGD93KgVRRoKWR30
	7Wamur50+NSi+TMU7ZVpGgjEmltyiw2Uk+/IJCIq5WlpHLIfXrhZAXBWl988lK80FGQTaM0bjNb
	UNg5H6YjfSOhIduTAzUdS+FcfL7T67XTHr5KP6cmyHXmSWiXk8fxnJN3ORHioZJtAvnyJlBIwqN
	aTpULicFp445LX2mfX5t6ToaHlIlZ2Su4e2V+0uLCRBOh/+47n0rwplan4dU2Bst10dIvH6P5oY
	ZRQq5UxtrEIFI5ZaNZLjIuqCLECd+gOzh/ka8DSqaNUMX7wZR9vSRhWPqZQxUyjTpG4/hrNsXj5
	xdisVSa1Pmw9FVxwyRnnhKLOBgx4qwfwg+liWcjCqGPeaxHpwin9Cai5AwnuqYT96I9WXo1xusp
	g+Ho0bdM2NdOUt4fSkTjMVqb0K1yCl8JaYSitakZiyTyjpUmBGr1hvgVfUcb4HF
X-Received: by 2002:a05:600d:6512:10b0:4bb:685e:cc41 with SMTP id 5b1f17b1804b1-4bba3e35821mr317243445e9.8.1796141275814;
        Tue, 01 Dec 2026 08:07:55 -0800 (PST)
Received: from jernej-laptop.localnet (77-38-7-250.dynamic.telemach.net. [77.38.7.250])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8849e598sm1038567735e9.8.2026.12.01.08.07.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:07:55 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Maxime Ripard <mripard@kernel.org>, Paul Kocialkowski <paulk@sys-base.io>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>,
 Hans Verkuil <hverkuil@kernel.org>, aiyengar1990@gmail.com
Cc: linux-media@vger.kernel.org, linux-staging@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 linux-kernel@vger.kernel.org, Emmanuel Gil Peyrot <linkmauve@linkmauve.fr>,
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
 Dmitry Osipenko <dmitry.osipenko@collabora.com>,
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, stable@vger.kernel.org,
 Arun Iyengar <aiyengar1990@gmail.com>
Subject:
 Re: [PATCH 0/5] media: staging: cedrus: bound and check the bit reader setup
Date: Tue, 01 Dec 2026 17:07:54 +0100
Message-ID: <KlrStotqSi2pajqlEaiobw@gmail.com>
In-Reply-To: <20261201-b4-cedrus-bitreader-v1-0-678ded51faf1@gmail.com>
References: <20261201-b4-cedrus-bitreader-v1-0-678ded51faf1@gmail.com>
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Dne torek, 1. december 2026 ob 16:26:56 Srednjeevropski standardni =C4=8Das=
 je Arun Iyengar via B4 Relay napisal(a):
> Cedrus sets up each slice with its bit reader in device_run(), with
> req_queue_mutex held when called from the request queue ioctl:
>=20
> - patch 1: the H.264 bit skip can wait forever, hanging every close();
> - patches 2-3: userspace bit offsets past the slice can lock up the SoC;
> - patches 4-5: H.265 and VP8 ignore bit reader timeouts. Patch 4 is
>   Dmitry Osipenko's 2022 v1 [1], rebased.
>=20
> Tested on an Orange Pi Zero 2 (H616), 7.3 based kernel, with the bit
> reader stalled by holding the VE's IOMMU masters in reset. Before: the
> H.264 skip spun until a VE reset, H.265 offsets past the slice locked
> up the board in 2 of 3 tries, VP8 decoded until the watchdog. After:
> -EINVAL or one -ETIMEDOUT within 30 ms, no lockup in 9 tries, and 42
> conformance decodes run afterwards match the control. On this base:
> build only.
>=20
> Developed with Claude (Anthropic) as a coding assistant; I reviewed and
> tested it.

Which part of stop sending patch series you didn't understand?

Nothing of this will land in v7.4.

Jernej

>=20
> [1] https://lore.kernel.org/all/20220914150105.209484-1-dmitry.osipenko@c=
ollabora.com/
>=20
> ---
> Arun Iyengar (5):
>       media: staging: cedrus: h264: bound the wait for the bit skip
>       media: staging: cedrus: h264: reject a slice header larger than the=
 slice
>       media: staging: cedrus: h265: reject a slice data offset past the s=
lice
>       media: staging: cedrus: h265: fail the job when the bit reader time=
s out
>       media: staging: cedrus: vp8: fail the job on a bit reader timeout
>=20
>  drivers/staging/media/sunxi/cedrus/cedrus_h264.c |  31 +++--
>  drivers/staging/media/sunxi/cedrus/cedrus_h265.c |  40 ++++--
>  drivers/staging/media/sunxi/cedrus/cedrus_vp8.c  | 159 +++++++++++++----=
=2D-----
>  3 files changed, 143 insertions(+), 87 deletions(-)
> ---
> base-commit: 95c189b26efb07257888ccf9d873a5c366aafbc6
> change-id: 20261128-b4-cedrus-bitreader-49a8ddfb794e
>=20
> Best regards,
> -- =20
> Arun Iyengar <aiyengar1990@gmail.com>
>=20
>=20
>=20




