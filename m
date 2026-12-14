Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797232746;
	b=UdcAEqYDpAHoRmdQ4NhThQBA4APuqusn1kdwDsPuS3z/HTXxLvTQZE2mBecDivgP3pUR
	 CR/IpeXrQkBt0mrPQjFfbQvGrHCDCAthIk1WK2lK9H0+UwK9FNz2CvoikwebtzLmvEy2g
	 HjCG6PJH8McEJZ3M2V0JCaxmgelBiTadpXkFO6B8XXUCRvMGW0L31iGa+Kq9qT2X2amMk
	 yZdEAzixONJcvH6anoKYxa06CJmy/Y9pFNCMs9DdmS/VSvowUbmaDqYRy0jHWKr/znBoE
	 XUdDykHu2YKaO54+YHXPeXjZTBmc4NHH3+baw92IFrdSGAO/5x1k0YLJCi8jbLqnGLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=jEvACEaPSV/v0CInOd7XKwSkG+/mXYtXmSupaK1bXus=;
	b=c7822R1igp2CMO4oE6vlQpGfmCj7Y0cxoMe+XWMEzQzuaIbUqm92jPp4OGvmfS4jbejy
	 G7LayExodItO7YICAhlNqzoCdVAMR2WGUon2KbBMF34X2sWFEcp0oQcuunlG6weyEV3WO
	 7d/M/G+AHiHHXnbvWjOBMPPUiZ/oiEXsN4zmE5OnAtCrvfeZZPMAYuDJ9bh+C7XM5GnvF
	 sfpdtRHkPDIxcDato8xSKyEFB/9Lcw3WkfpGfYBj9PF/Ubcfn5uuIEO0zGb5zjcn6laYF
	 ZMV9bwmHaiGy3hTd0rl+KCDXsx/7dm+bDFCOBOM5Qtcsj3D3JS/ZoEyLvMzEWHWV7qA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CdfGYmGR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A57B1606A32C
	for <linux-staging@lists.linux.dev>; Mon, 14 Dec 2026 07:19:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A57B1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CdfGYmGR
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-67bee1f693bso1623085d50.1
        for <linux-staging@lists.linux.dev>; Sun, 13 Dec 2026 23:19:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797232745; cv=none;
        d=google.com; s=arc-20260327;
        b=tA9yr4bahUrzEP+qYoksnDZ8UkFT+L8/KVgJC3jIPveHDxMzn75Kh/eW58Rp+KPPY4
         6Soa8Sw6ZnM7XjcRisOmhtYNfk4yyJVZ+W2qNEI/0p30OlnIVfof5qRoBXRzjkfGFWkE
         oCPV3LP2Lmx6HK0xJ+Vi4HsWEScMLzjczausA8KoIlCbTRGVWceURVroaE/gOzZ0LqTD
         Br8SJEsfFyAPmPym/9mo4chgK/xoMDe8Be/PqBpYhlxzB8y8U1kuVKugKFYJWsLRFad6
         /1uJNmNvsn9gb6hJQsJUXawDo1GYM1KW1PBTcrb3ExmFscCqs5u+g+xQGZxpR6EWxpDS
         1C/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=jEvACEaPSV/v0CInOd7XKwSkG+/mXYtXmSupaK1bXus=;
        fh=cqI3rYBvJTPReZe8sZxRiIibe7uVLuK35XTGvf4nMt8=;
        b=CmZfF6vaSsOnheGMmzniRzu3BuBDv4/vcxCYPPonMFlISZ0JJJkj3AsN6gKgBx59Tg
         BmQtex1gC8NyRccpjspgOHSa8iZ93VeUvtjCmnBpQezKh/jh3sU/WdsIjy9o4Ncbt8ED
         YF92Ui7N7UqCYx9Jb/iA61JaxJDV1cSumD2w09TpgWaAUEzG0K4L1vgm2d3yywHnwfbR
         aT0xKSGtQZ6PPLYddY/3KKnumjMMB9plhf1zDNyNPYQygSWC5Itdzcux4exhJtDYdKpI
         4QXy+JFPEeCoR7+lIVaim64Z0q8MgtKpjK8sONiybwQrnIzwNOPIXkdNyxB/3LjjIkka
         4WUw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797232745; x=1797837545; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jEvACEaPSV/v0CInOd7XKwSkG+/mXYtXmSupaK1bXus=;
        b=CdfGYmGRZXOopYyMYSthsoXteppUerXQAfsv8T+6hZSOZak2vWGPRdWSSlpBtJZAL9
         AwZVgrnZnHLqszCxRsvpO+BQxJKdMVMAP3tYQlmjWxFxI/oc9oI7FMXAX/49Vl9ueews
         CVP7n3Xzk5O5h86wsuHWLcBGABHEaA550KmOPaN9IpTHWQPdP+k1TiwnC3F8vP4tr5B0
         qIeD8CqmIa0P2YLRrp8OrS1GO+C4Byhkik05Yp1awtF5ZR+7bHGjRsxYim5A9PZzjajh
         2y+QkBfHybkjPpbCAHcIU3j1HKe7o0u/2yIWNLWRtUcRD4ZPZsYsnDwoDYEYyiSBa8+n
         ns2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797232745; x=1797837545;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jEvACEaPSV/v0CInOd7XKwSkG+/mXYtXmSupaK1bXus=;
        b=c0pkAbznmfUvHNu0j6clJ1gOqn8Q2gxjesLD6dIeqNqqaiLykH27eEQNy8l/gV6J6h
         QcggvdtHfKx+F1cgObaCKUvrCk09Zc50eiMfhWzzLSPciikSZGsyqfZJ8o4ZjmopZVHn
         iX2RD9gx0HxY7KdDW4sAbSZzXOgF5UIrj9t/y1Pljnsepi3czQc/mJjtcan3t55ba1dO
         gNZvGXcU4+aY0WtcnKHQzhVWYgreyFJvGxBjs3ffBHezG6yAfPv58+LrQ3FIByyMTUVA
         2YHOJ/PKy+LSCCF7UwA9o2V/abttsK6y3+T/q3fKZFX/kbKn/kt8xcMQXj/epQouJpH9
         T5NQ==
X-Forwarded-Encrypted: i=1; AL+hErFWH9Z8XpHDGVELwBmLfisHbacXXJMq2CEGrkt1BJU5j+X2WmjFustupPrvh9NZbTjZtwFZpanCO3qC5v28@lists.linux.dev
X-Gm-Message-State: AB4q+uEgM3y0YVBBg/Y5tZuhkSTaNSo2azuZKtH3aogoduaAfrjfGCCX
	tGn3xskqQdEFckRUoT03c/3tY7mOgEnRU23aTnH2oQ0KNnpWxSvRwS57G/xtOO+q4vyMwu7LwLm
	DMrdW5KfKKu3idJ/nlFepNxZF9kz2J84=
X-Gm-Gg: AZFdTZcHjPpwTgVEvhiAsV/7ZScV/2ZRcN7+bCSvMyawTBtP82jEBgsIgxm2kGGe/ty
	gTZn13ragkmp6coZ8XaDQwYEsJbKMNRKykA9HXeLAvctlWXrwwVICmZMJgc8uEEfNwvtzTQomtp
	mlIVk7B0OYI/losyKcnHIWqq8v8EkC849HJ5yD2P2XjvIUsvGiYDe/87zFq6hp6Hr6tNc8FaCLQ
	DBwyoOY0AXAlKQWEuY0y2j4wp0TfzL91LVePxXTH5/zh0jTHPDUUA+kfp3bKDRXUJq+VTdTtLGz
	zmkbSfSlRawcqm6LdeooOGXWIvwIeMwwg8XhmtDY7z+2jpJsmx6trMrDXrtyV4rVd33CnXHm+hK
	bPrQfa0/7m3dwGkxwAvurf9QD5tYVwO+VdoZrX4tOettcXxVQbb/rvJBir8NBa5vuBphGA0tUbX
	H8xOrEUEOBx/GqGRkm3aPSsmF5ToZw2El+PaGX3t81AfRlig27
X-Received: by 2002:a05:690e:419b:b0:677:c92e:eee4 with SMTP id
 956f58d0204a3-68064506693mr2183167d50.86.1797232744629; Sun, 13 Dec 2026
 23:19:04 -0800 (PST)
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261209122901.168754-1-punnaysharma805@gmail.com>
 <20261209122901.168754-7-punnaysharma805@gmail.com> <axqyf9R0H-YKdk3L@ashevche-desk.local>
In-Reply-To: <axqyf9R0H-YKdk3L@ashevche-desk.local>
From: Punnay Sharma <punnaysharma805@gmail.com>
Date: Mon, 14 Dec 2026 12:48:53 +0530
X-Gm-Features: Aa3M54psAQJK969uwD7TvOJ41tUz2rliTGMoLiNgoursYMfg9Kah4d1YZkY4isw
Message-ID: <CANw-i3n7hwaz-f=XEND_SzP0PATX2qQkKRRKEcpxJJ8c_wY0ww@mail.gmail.com>
Subject: Re: [PATCH v3 6/6] staging: iio: impedance-analyzer: ad5933: use
 masks for settling cycles
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Jonathan Cameron <jic23@kernel.org>, Michael Hennerich <Michael.Hennerich@analog.com>, 
	=?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	David Lechner <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-iio@vger.kernel.org, 
	linux-staging@lists.linux.dev, linux@analog.com, 
	Marcelo Schmitt <marcelo.schmitt1@gmail.com>
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 10, 2026 at 04:09:03PM +0200, Andy Shevchenko wrote:
> div = BIT(val / 511) gives you divider exactly what is written above.
>
> If I'm not mistaken, all collapsed to simply
>
>         cycles = round_down(val, div);
>         val = FIELD_PREP(AD5933_SETTLING_MUL_MSK, div - 1) |
>               FIELD_PREP(AD5933_SETTLING_CYCLES_MSK, val >> div);

I checked this against v3 for every input and it doesn't match yet.
val >> div shifts by 1, 2 or 4 instead of 0, 1 or 2. And val / 511
rounds down, so 511 gets x2 and 1022 gets x4, where v3 uses x1 and x2.
From 1533 up, div is 8 or 16, which doesn't fit the 2-bit field.

Rounding up fixes it. This matches v3 for all inputs:

        shift = order_base_2(DIV_ROUND_UP(val, AD5933_SETTLING_CYCLES_MAX));
        cycles = round_down(val, BIT(shift));
        val = FIELD_PREP(AD5933_SETTLING_MUL_MSK, BIT(shift) - 1) |
              FIELD_PREP(AD5933_SETTLING_CYCLES_MSK, val >> shift);

Do you think this is OK?

Thanks,
Punnay
