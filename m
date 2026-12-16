Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797418164;
	b=TzZzjDzy9ZQdavl1EsJk5awGASANX74u8z6fqYu/aypKq1TfxpdUWExtbJRMcyKuZ9j1
	 22JKT6qbttw3HMpsrOLJoAQGHTAx5ldXS/ewc+GqKAUWOfNY7KTTQI05a2wtziOQTKb6x
	 mNRuoSJzB/h9bG6PRtQOdN+RmVP8OBggFIlfJNFHikUwQD3pD41ClD9D3GlJL/hze/62w
	 ZZKEts7mQIVwP68GnZz2M+pT+9riekT7BHwpwQ/7XaFvXL0Ju5UKIoZFpF4vaLwQheuma
	 PFzrxB034FdeW4wxUCsBKKHDCCKtgzMIjHlItLJOyyGGgU0Tc2zQeDPu8649uJgCcCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=d1kKxpxDJNW+b6dYyIcVBLpZhGrApQsHPBwCSFvssA0=;
	b=aFQdl5Y/o/wss0C68UBnyj/dGWNhw7BH/uwBgttLM6RLR+tgvSb9NTTjSqDUA3I+zqMO
	 yGWrrwoO4HGudhUro8kXFH8iO4olg47r37i8ef9mbHN7IV73DW86LfU1CVc48TZdXv1jf
	 j0j/OO6WBTFegtFX6dqIw8n0qQZfGh55ut56yh/mdwMl3YlvY/jylDnNxYrsrJQ7FLRa8
	 rfit8of1UIuxWUQBWdYASDCfs3QYfMyb/KDpzWKiPxiP8g56d36EPxYN1/O6gcUkKS+93
	 /FuDUMbawUVml3VUD70NK2PELQ3hQx2+cG3DwWTYT6NQlVZIdP5+69RmXxy+fGxHHtA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sMAeTqK5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B26F6606A321
	for <linux-staging@lists.linux.dev>; Wed, 16 Dec 2026 10:49:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B26F6606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sMAeTqK5
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso2713734eec.1
        for <linux-staging@lists.linux.dev>; Wed, 16 Dec 2026 02:49:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797418163; cv=none;
        d=google.com; s=arc-20260327;
        b=WyW8RzGZJeGiKR+yEahcWWT0S2SNlNk44s52e4o1gYo29azjyUWv/2jvOdQZbioXRB
         /u2fW//3P7S7inRVn5aoZUuhjGw3hIARxA+9hYUTyVOzBgM+3nUixMA1+1f/U0e4YgAP
         tdsJYZxcW/3C4pw5AYYPRoejioV2qpFVSpFmZ79HCbkHzSTAnMmCkdScnoWOt6/QkDU8
         LCDwFRTFhrlZK+kvfIDA6uCmuftGJ3AIkEoVFkhAl9TY/A/BU7EsvbYXrkXAR4gojNb7
         En2lpTWIV1UIJ4A+nURgRA+06MIAMtekOAgxWXk26LXU49RS3ObqmDzsfQoZNjmtKg3u
         r82g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=d1kKxpxDJNW+b6dYyIcVBLpZhGrApQsHPBwCSFvssA0=;
        fh=qvJG2bzGMpT8B1MD7nGD5Df3F/a77eo2GNIWi+8xApQ=;
        b=XEAOJHLxVhxDcexMJH/LpA8rTeHwL8KcheKz5YhuJNBizBgefcGeDE4RWhVz6mXbPb
         CBGd6tHWlSlTGtlQA1HSHTCPARewcnB+VAP9LYP9kaWJJt5nlYWWY9iXQjpMtG1SxT5D
         dn5M6QvnYFgyMZLL1F4tL2bGsrBR6k2dDb+o5zoH4iD7d8sJo6V3IkcbmEIjRS/msx1T
         hjmoKyZE6oSRab1S2nzRT2S+eoCph/TybyBLJ3O6UbiHq0lnzzrJsW3XGTeUnyrOhwXS
         y6mZn6BwKyTcgvHF6ZHRCqc1Zj5wSwPNMfMnJE4xQMx2/7rm7wzh7Z7RhrmiaweS0pRR
         9fNQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797418163; x=1798022963; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d1kKxpxDJNW+b6dYyIcVBLpZhGrApQsHPBwCSFvssA0=;
        b=sMAeTqK5DMYlUJZG8m8BALk7w0ZKp8MBBJCNZs2x8dipuskEb0ILhRklEKJYXtwv+U
         H6l4hOAswTjJB4MMAxdGsk1Nv83WJEx6XEeWhIHz53lLhZcf5eitZbq496Sg90WcLzOf
         33CQHcPKTQ76NrQB2Mut7gwbimNBS1RhW/Wb86BSS6p4XdU09xjztyvhZ+JYK01ulVga
         bVa3LLdInTNTYUJefr2I5Cdn/W+ISwpjWMA4j79xmkuu1MkXwWAmEy93Jd64iGqy9xdN
         aiI3cWYDgg0QXmuhnilJjJ6bQMf2UyUSJjjvbX79Pvqa5EzPCoa/0olNwcI7C4POkfXo
         4sjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418163; x=1798022963;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d1kKxpxDJNW+b6dYyIcVBLpZhGrApQsHPBwCSFvssA0=;
        b=jJ3EgTZJhdV7qDjr6HkAgbECd8eMXB3xJtlkyRjuWTGc5edCWq22IwM7z8c7kg3NHi
         BAKNf1vKFPNAwEZS8RzKdwCF2Lkp3sXbG6iI9SdfcO4ITG5S2NbkZi12xv1BLXvBWsdP
         m1kzsSOiLLd+UtmrTcLyQIYbUi8V5hyTcQaZsBQvjE9l//Hdsfxa9oftbfTgal0QdEAo
         RGvtFnTNXuDu4b9c5GX6cfU/NyI4gObapC0Yokjgu3L+eeEnGvgjfGZXrqbn/mAAymj8
         EG+ec2Dkpi8Qb9Dj7e6IUZ5u9vcOA/eq2LuPBLoW124A5AruTgq4BRzimRufI2KQR8nb
         pcJw==
X-Forwarded-Encrypted: i=1; AL+hErFg2LMt/YRoYl7oPbZHixndnbV9CIf1D/poC6qGVaaxkaMfXeGe4DYeJcrIqIsDrMIotOnMHrRFxoqAR+eR@lists.linux.dev
X-Gm-Message-State: AB4q+uGyQxB6c+YkDx3/MKnTD93htuiDZtAuS1EV31hVoQInW1xUccl/
	eDhCJCSBkLoRTVwge2Jn+Ppp0eHyV8sgrnwId7H3urERJox3pcds9V9kK/q+PtDau2zMVtIVXdo
	k+X1hYkhoQsyFJRZORUzw9+x/ANsompM=
X-Gm-Gg: AZFdTZchmJuR7MUMXcQ5PfjhkVs22deeo+2l68t/mXjLOZCNJswht8/yx3eepkwSoN+
	H7PrfYqc1hAUMoOhFvrVufz7l72ID9sNuKIXqig8qDXNNoDVC+1Mv/3kLlfIyc6AoLfQ9QmJRk+
	8AmmABfVORAQhq1pVxID/hYdMe0n1nYMwadyOnBcfaTZATh0mXhU9Vj9F/5e4deMHNI7krA3L9I
	oVNRu8KIn5kEc3be8uKhqI0YSoIlCTKTQGBhD4CRhcAgfiRQeDieG9/zChLWQ5Zs01ovkiUYfnz
	/NCXaDRyVSTzAmWt84PtblE3HRc/j4IleU7tfyOPrtuEoj5hbggym4gJvSDAoegMfr0Lr/z0yiG
	v8YOLSzrczTcgnn+6/UG3W7q4OxjUFXjH5Vc2HmMwhNmdaN8GoopaXWjNMMHbqqzyfeYUlwnUQf
	YExHguxP/EVW7WheUOjWK59ILvlGSzUdLN+xSHaCtG5hniGmM+x1Q=
X-Received: by 2002:a05:693c:88da:20b0:387:52b8:e54f with SMTP id
 5a478bee46e88-38a575fcd99mr1684247eec.10.1797418162630; Wed, 16 Dec 2026
 02:49:22 -0800 (PST)
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261216093133.148097-1-clamor95@gmail.com>
In-Reply-To: <20261216093133.148097-1-clamor95@gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Wed, 16 Dec 2026 12:49:11 +0200
X-Gm-Features: Aa3M54ohbnN0cQp9t2fhtcsVNcGSYV3Bm6MMmjCEKWAyws89UplrcCw1fKaF4To
Message-ID: <CAPVz0n3LE7KobfiGKUn-9YkNu8J532eFffu1XbRyEgasPqJ0Bw@mail.gmail.com>
Subject: Re: [PATCH v2 0/3] staging: media: tegra-video: vi: fixes before
 moving to /media
To: Mauro Carvalho Chehab <mchehab@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Hans Verkuil <hverkuil+cisco@kernel.org>, Svyatoslav Ryhel <clamor95@gmail.com>, 
	Luca Ceresoli <luca.ceresoli@bootlin.com>, Hao-Qun Huang <alvinhuang0603@gmail.com>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: linux-media@vger.kernel.org, linux-staging@lists.linux.dev, 
	linux-tegra@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D1=81=D1=80, 16 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 11:3=
1 Svyatoslav Ryhel <clamor95@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5:
>
> Sashiko reported possible preexisting issues in my patchset that
> converts Tegra Video from video-centric to media-centric. This
> patchset fixes them before migration to media subsystem.
>
> ---
> Changes in v2:
> - added Fixes: tags
> - added vb2_is_streaming() check into tegra_channel_queue_setup()
> - added commit, fixing tegra_channel_setup_ctrl_handler() calls
> - removed video_register_device() comment
> ---
>
> Svyatoslav Ryhel (3):
>   staging: media: tegra-video: vi: Run channel_queue_setup() when
>     *nplanes is non-zero
>   staging: media: tegra-video: vi: Setup controls before registering
>     video device
>   staging: media: tegra-video: vi: Reject HFLIP/VFLIP changes while
>     queue is busy
>
>  drivers/staging/media/tegra-video/vi.c | 49 +++++++++++++-------------
>  1 file changed, 25 insertions(+), 24 deletions(-)
>
> --
> 2.53.0
>

Hello media subsystem maintainers!
From Sashiko report, issues with commits 2 and 3 can be resolved only
with removing VI controls consolidation, so commits 2 and 3 will be
moved to this patchset[1]. Commit 1 can be applied as is if you see
fit, or moved to aforementioned patchset as well, if you would like
to.

[1] https://lore.kernel.org/lkml/20261208190645.69219-1-clamor95@gmail.com/
