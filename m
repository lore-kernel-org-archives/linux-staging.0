Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795890659;
	b=i0N2RV/grKZWIm6W4tXAW23SrO9X0ys3++PvrvWWOTOhLCKeZNUslfji15WJj3v4/xvE
	 ejRDTqT2YzpuBcD7aMVI4UIVfwvxJVrL4WwJYYFXDYJDbA09gsojpYndQ9lpMJ0YTfEAC
	 MY3y9rq8otz7CMcOZkfkg09uVShoFxAqPVvLa+ALZ0BlRw5PMeOtbUG7vr6si1b6sSmOq
	 t7S1c6hPZdQPYzwuJfKhZLjotYXMempsB5EXzCI9QZVVnLyuMYq4RJfnwA5JJBr8L1sv7
	 snWZu/4Hjk1OwoJv3ZoVJ8XG24vPjGYEd8RKNvB/B5teFqK06T7VW09gaGEalP/2hWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795890659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=AyiKezli0RYx9Mvjbqu7vMXhiT3k6KCySiVoTo3XEic=;
	b=Ao9xlh3KCB0c4C4ntKvY83XyVF3TSs4kqccpnsUTNdEJ9ErHkCDp134spdcIWjHMKJ6k
	 R5ciAAwBiHsZW4YFwmz9/bFhCPuP+g+93iuuvXzmWJOWP3vJny5M4bMKtOwU7tkFaNsHD
	 PAS5HoJXajwX/VpmYbFZr3BC+Kpilaim5jXfFlE6fvHkBEdFEesxK5cYB7K5zSqvYfA32
	 gDKQlMDcRtcH4t7L4OYbd1i4OY05kgn5JiFvziEfUpGD3VUkDNRCmcnV44pZ+2cHoNa27
	 wtfC42fb6Fl5RZ1kaJzKvItIEZIQbGPDRqK4kdZvi1zvI8e1PHkZ+MVRPbTCmk9MegA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zbgoRJrc;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F990606A31C
	for <linux-staging@lists.linux.dev>; Sat, 28 Nov 2026 18:30:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F990606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zbgoRJrc
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso65030615e9.1
        for <linux-staging@lists.linux.dev>; Sat, 28 Nov 2026 10:30:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795890658; x=1796495458; darn=lists.linux.dev;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AyiKezli0RYx9Mvjbqu7vMXhiT3k6KCySiVoTo3XEic=;
        b=zbgoRJrcDAfKyvb+sKa2DasxqHOrIxv80DKgyACPqym8hmEGJ5dlIAvkRZKj+G5+Fs
         JXNas3iiyxWs05B7uSDWfCC6vcisJcZocUxSxRRpKsTdxFK3NCAkdl/UnxYrN9o+/822
         9HG6dhppvfN4W77IYlRYOX3eDXvfo/ElVmu9VUsaiFWkxWQt/ticPHq2fIgiD7NPBWbW
         12BE4qRydnxdA3NThKIKYtukHiLtlVhAgy3PqQUGze/9CIEVkHPqUvNzOc9bYTE/aGVG
         kS5vPqPjT2xa+ETW/p/tOn22bv3zd0myUUdOrkJWgceGla00m7k3fZsm3QQW7/wJ9dNX
         rO8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795890658; x=1796495458;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AyiKezli0RYx9Mvjbqu7vMXhiT3k6KCySiVoTo3XEic=;
        b=LtZZmgMOLpdurBCUD86epPmadwxsk8cp7b3Dh4eDe0Xsfrxp+6nbqoPDV55y8FG2Yp
         KDjGhq3J+IAtldQ+BXsG8i5d561VXPB8qpQ9E9gD5q2hEjjwOTNrM+RgW5nUXwmwAUvQ
         RQTcKgKJPbrwu/X1G2aAXlyE3XLvuPJs4wqerwLt2uCo7zt1CHaLEoY7DrFrYPYXyage
         npEkf+rg/DUUBcgGul09ULv86E3+Pr7eAAVh5Vb4Cos/g59n01ptY7gZDmQgutd+NvbH
         gfxTTIZRjKvqxQmIrpRDTIv7Dee8EMuY/aW9SLgPbf7Sb5wYqk6EI2MEQf9aVbqYMjrn
         nDgg==
X-Forwarded-Encrypted: i=1; AL+hErHUPSMaJZG2g2hMJOiIXsn67Bu8mo3/XLXLei6ZUIZKPyOHcB74IerRuTcnMLsMHLNDBaeusK9Sw5sKY0MR@lists.linux.dev
X-Gm-Message-State: APuU4Z+dR7EObSgpRVPRpgure/tDshbsb2saJkizSPdAdpvXHhHIWSMk
	lD9ag6IQSGWcHnGWp4IFZvmcaXjy7UV8T1a9uF+A85rwHffDWzgX8Mrj
X-Gm-Gg: AZFdTZd4egira2l34H5ELVlLbBwQbV7Ws83/i65jgn7dXh4jIg0/+RwvvJJa1lcKZue
	F4iNqTisn40YBPOJJeqh1dFIVvMo773Ak5IFY715UkNH8RjR6qU0Uk4LBxsXpFhlhLcy8Qy78rM
	tyzbOMAz8UuojS6XoekVKFygIvBAbzQIrJt+ayV11OaFI2yXy/zL12UFsIeqaB8OJToAtcsAl4l
	sP3WWUEBMWB4Xcq0PxnWBXvVEzT61URFYNsicsT/2m5EvfBuwFuzImuaH8QFXcl12je+7DSbc5w
	8GQj6f+3FY9VWkdrkcjVwTaDs0K5gz0Md6lBoGR++V/xe3+6HZZdRWF3oIIIESZ/bRdM3yLvA7w
	Fpf+ZF2F/CHBaMgf4E1XUbZWMT/a2I2oQEuig0BYjoy+LPm0lq2YD50pNUoN98hCmU/Vm8DMGdZ
	cuzeKDsgGMZDj7ciQMLB1jkpKbO6bvvlexhPfZw6e2Se6Dg1wgzAY607dky5kGnzSv4ePDEplgp
	4M08nc/TbiK6Aulp42QIcnQ5e6cbUy/p+e+mrt+HgayDntO3tO5WuPrfd6Sqqqk71rdk/FyMvCx
	zVeKT5En+cTOKXhY4gJmyWRTCebGzhWErvxhMkf4/EnMmDFBfPMoCUID4Noj+DrQO4bVgkTSl9H
	vfhmf62xPfyGqAVBVjygDGRxelW/JPIyEOfeh3rcyUs1pOmQzoXPE6ZuXDKD/vCQTHaBrTDAe2M
	GsQOQznsYi8g03DCnTW+mRsqB9YjJxAIK134pNDTJTu80F53vKPM1Y4DpIRF7tPm0xe+3W5zHGq
	g3+Ic872S/U2uMtdINcQUjqPg==
X-Received: by 2002:a05:600c:3b91:b0:4bb:7e4e:de53 with SMTP id 5b1f17b1804b1-4bb8881059bmr690441835e9.12.1795890657825;
        Sat, 28 Nov 2026 10:30:57 -0800 (PST)
Received: from jernej-laptop.localnet ([2a00:ee2:6a02:9300:bb69:6bcf:1b11:e85b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853368d3sm772328825e9.1.2026.11.28.10.30.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:30:57 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Maxime Ripard <mripard@kernel.org>, Paul Kocialkowski <paulk@sys-base.io>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>,
 Hans Verkuil <hverkuil@kernel.org>, aiyengar1990@gmail.com
Cc: linux-media@vger.kernel.org, linux-staging@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 linux-kernel@vger.kernel.org, Arun Iyengar <aiyengar1990@gmail.com>
Subject:
 Re: [PATCH v2 1/2] media: cedrus: fail buffer allocations that do not fit
 with -ENOMEM
Date: Sat, 28 Nov 2026 19:30:56 +0100
Message-ID: <RfFbI8ONQVOfjM3r1bq-gw@gmail.com>
In-Reply-To: <20261128-b4-cedrus-generic-fixes-v2-1-af8472be660b@gmail.com>
References:
 <20261128-b4-cedrus-generic-fixes-v2-0-af8472be660b@gmail.com>
 <20261128-b4-cedrus-generic-fixes-v2-1-af8472be660b@gmail.com>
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

Dne sobota, 28. november 2026 ob 18:35:52 Srednjeevropski standardni =C4=8D=
as je Arun Iyengar via B4 Relay napisal(a):
> From: Arun Iyengar <aiyengar1990@gmail.com>
>=20
> Behind an IOMMU, vb2-dma-contig builds buffers from GFP_KERNEL pages,
> so a buffer pool that does not fit in memory invokes the OOM killer.
> CMA allocations fail directly and are not affected.
>=20
> Set __GFP_RETRY_MAYFAIL on both queues: the request then returns fewer
> buffers or -ENOMEM.
>=20
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>

Acked-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
>  drivers/staging/media/sunxi/cedrus/cedrus_video.c | 2 ++
>  1 file changed, 2 insertions(+)
>=20
> diff --git a/drivers/staging/media/sunxi/cedrus/cedrus_video.c b/drivers/=
staging/media/sunxi/cedrus/cedrus_video.c
> index ad4ec3490775..9b2d24e77fdb 100644
> --- a/drivers/staging/media/sunxi/cedrus/cedrus_video.c
> +++ b/drivers/staging/media/sunxi/cedrus/cedrus_video.c
> @@ -602,6 +602,7 @@ int cedrus_queue_init(void *priv, struct vb2_queue *s=
rc_vq,
>  	src_vq->dev =3D ctx->dev->dev;
>  	src_vq->supports_requests =3D true;
>  	src_vq->requires_requests =3D true;
> +	src_vq->gfp_flags =3D __GFP_RETRY_MAYFAIL;
> =20
>  	ret =3D vb2_queue_init(src_vq);
>  	if (ret)
> @@ -616,6 +617,7 @@ int cedrus_queue_init(void *priv, struct vb2_queue *s=
rc_vq,
>  	dst_vq->timestamp_flags =3D V4L2_BUF_FLAG_TIMESTAMP_COPY;
>  	dst_vq->lock =3D &ctx->dev->dev_mutex;
>  	dst_vq->dev =3D ctx->dev->dev;
> +	dst_vq->gfp_flags =3D __GFP_RETRY_MAYFAIL;
> =20
>  	return vb2_queue_init(dst_vq);
>  }
>=20
>=20




