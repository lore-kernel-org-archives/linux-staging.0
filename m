Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797483440;
	b=FA4yh6m482fEVvrb7zDw5qEX2CGBMvGHfjE2on7QfwfrU5iYMfyPSLsDFboypsNapRMi
	 6jASrvEXIM/mjKr64UwlxYdoP3Tc4/qAgdxYSbapPUkLf1WjtVyBUYiaVEQ1oPFn2cIY9
	 dC4Ld698MAKdiRD97p1w4BgDA5eGqRTrxqv1RBtUVE29l2atjaKLvlSmmpYBH1JmNHmVi
	 5/30XxXuQ57M7n2BzRvystOYq3C6BnBl/N7sBkvmkeLq9ViY3ll/4f2pkByTX8vZ6ToW9
	 YDNn9RH6tqG77MkO704orkvEkvWI3LBMgzBN02lfCN4PBgz+XjvwgtvthWaOMRDB9rQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797483440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HNOikayLrG5mySuS85shnN/w7lNaAhaOiZhxh4SLJWs=;
	b=XpxmWubUlAloakhblrTvsvt5EH9/Ta67aB1OoOkqn50thlDwlx8Fn0gFZpgXsmIAcXk0
	 oSwD0CKAg3raXejLLKyfl+nsQTYkTjWaRGMV5O5hiTB3csssxYQTLU6Bor10cMrvBIJWk
	 Bu5lauaJWRqt5FNGt41M4G+RxM8bJTfOxyvrukg5D18itLMNpWvI5m8VZAPYQfZlWNq9a
	 n6NFlHZC/UR6zyKLWz/lCybccCIgh2aqOlZLCwwrykecfv0vsyc4HOChQLQg/zIyEZO28
	 MM/+/KQET24qXEnPzyo3MoOCw/77Vs2jeZJ9166uyeA7cC7g7UoEBjZKBAE14nSrwog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rKQmxUDs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85899606A320
	for <linux-staging@lists.linux.dev>; Thu, 17 Dec 2026 04:57:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85899606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rKQmxUDs
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b4d26094beso2788497b3.1
        for <linux-staging@lists.linux.dev>; Wed, 16 Dec 2026 20:57:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797483439; cv=none;
        d=google.com; s=arc-20260327;
        b=GT0woPJl8efx8IBAMCQGXMkPEp3S1HoivZjVBUTS+y+P9HLDmIgp6dPQ9sRo3jPjE7
         CswK0XpLh59EYLG/KC86bCjd/ZXOcwgVy4/a1VeYwAD6QV/CHkzsbZASmhDosdSXCt/V
         KjpGzWBvooZsC29/FxMWa67+kVLKsr/rntAssMQTkX5YWH5Ysfj9yYBKdVp8ucyGfuny
         Rz4ESV8TERIqXFoVjYJL0RhWR9ZM5KAIqYv99uHpQaIRDRU16g71mHyz7LVq892IaqNz
         OZFDVqrdmV/N6UAAggPH92xgFKtvn+S/Fz9w5tdnULbIwINrYxsYS7ZQhNnnC1xrBoir
         hz7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HNOikayLrG5mySuS85shnN/w7lNaAhaOiZhxh4SLJWs=;
        fh=CbpNgNOg8dZcaIGYrWxTMZTnFmqCfWExBK7PuhZoRg0=;
        b=bGvsziPMoU9JYapHwaAii+wi5jh2Pkbof8Kia9miblk8/DOS1/ZuCuxmbW+++xLTz0
         BvfYiE4ry9WLQYD2H/mZ0zn0+wizbQLUbfUg6O9a4EjZz313JQWRufFoadg4DCOPFv4w
         yuxPSAfDTQgFyR0mIW8L/7W8H4w+zNEFaZDpcnQetfAlAOYT9bToitKC6HcZvYPsPIzr
         LbTRCey+UjrS+dZttjkp8W/w69PzXCe1l8u+kyrtSW2OhykZ/h9W4bPAShDT8FH17Rep
         P3WhC3CEqO8VLtUrCOucV9OUfZ3Tt+g4tvGxY3YiqFeTsE/nibDDN0FvFeDOEI0LOtWd
         JQjg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797483439; x=1798088239; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HNOikayLrG5mySuS85shnN/w7lNaAhaOiZhxh4SLJWs=;
        b=rKQmxUDsh+C/7I8pa26a1CIj0DJ1a3j399nODpV211esiAGEvNL8SAEMrt0czEdNa4
         QdB65RkkjNwjS5sB3k2Gj4PA+ftMSXWuurwd/AQr2vuxdO4jSfuCQA4IZAU35Vtn7j2M
         Fo4r1bNiI0ZTVGIbwGUUn9vfKun3Mc0JBQXiV2QB3GkRBYOnLvb7sCIEpi17VhY4ADRm
         Ycq2OjtPmmbch6q5iv54aTLiZ22/A+7sO2wxGr7GgYw5YcXWTArUQRR0XTD7wMQGulRr
         Y4T3EvbhEmwwr6TJVY4+vRlBpuuCFXV3QY8s1ebr+7s+0Q07YUtSR4LvAIWTs8rpSNbO
         U2EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797483439; x=1798088239;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HNOikayLrG5mySuS85shnN/w7lNaAhaOiZhxh4SLJWs=;
        b=RuR8zrbp8zNPFrRpsuNR5CPNl0uANxgci7ZQ7jMBbfHSZWqN4m+HPKDKRhUQbuUR/D
         n+qbAd8fJ/Arnqv4yL1tKQxh/yCqeOmlWIdmxyH6lBxP6fukbpJ09LzDaPOWAF3NUHzN
         gEVEcB/kMjUlCn3IwFDC5lQ96bPu8WUw9fd8/yAMNORSKXmDGXaYToUkHfZqZ5r5lVvQ
         IXBGLO075BFYvl8ibDc7AKRPif3iRIxBNvTfm7QGjIf1Xnhvzg01PfGehZJzkcTHC4/6
         Hy2Ou3CRAXr/WaIkHlHeDgrhFYBhi3963JJEWM71LoryA2fBhlH98k77ByqSMPrliosO
         U2ig==
X-Forwarded-Encrypted: i=1; AL+hErFDVP5MPslm9DoqLvLSie6W4J/3uqC7HKaOT3VpoK3CObnL1SHSLhydhRqPuPRBPnfqm5XAZRmL1j6LeNaQ@lists.linux.dev
X-Gm-Message-State: AB4q+uEi+kMgAPAp2V5lI/Ek6WVkjUEb++9cmAoK06NL/g2zrsXs+qF8
	Ws317r5LOs5Mf6AsF4UI9+zXCCQDDMFToZLsdz0xHLriu6lx62c6rUr/C3x9/w5O7mWbmIEuGff
	AFz/2K+80lb2I60YoSQQHAOMuk6YK7IA=
X-Gm-Gg: AZFdTZf4rwtUXr4TWBaMr76j3p3rAYdU1oEmmdXw9PH11uSCZ1MI3ZzjaE/+LiFW/2d
	9nvhSfOw26vw5T8tfmdCE3XyfGBySUNuDRSL4VFgy45z9d0vpVHAY8Q1H6uWcn8n0L1rMgX1yGu
	YgnoghIoCbsXIy05MPMwOH46PNvPvc1gzPK5/HlshbG6X77LURzMxirV27kDODA4mnIzVh+2L6J
	IbE87ZcSEBNKOCqzLOkBi1q4p51F8O0I0a6hEvh0CPsAiRRfdTizZS2OnUT4twKf/w8c3p4VtTr
	fHt9eBsffwfUDedGEFvhfUqLnKOxvuB3F1F5y6g0hUVBIC/cbq3o03/RBOaTv9dFZJEuxR/r8xD
	qNZ/fOtcOWhaACDxQCfZfVWb+/7mNdCSMr25ZvUk4CiWoDa0SGWB7WeUK6GPP/+2FJwDXyB7NPw
	WV/qHu88hZXGOiLNUxSQZWnU7MiH707WcQULE4T2wPQlkitixz
X-Received: by 2002:a05:690e:13ce:b0:67e:a0c1:4aea with SMTP id
 956f58d0204a3-680bd5ce455mr267026d50.78.1797483439482; Wed, 16 Dec 2026
 20:57:19 -0800 (PST)
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261214145256.196744-1-punnaysharma805@gmail.com>
 <20261214145256.196744-9-punnaysharma805@gmail.com> <ayBAS9Rj6qJfRpqe@ashevche-desk.local>
In-Reply-To: <ayBAS9Rj6qJfRpqe@ashevche-desk.local>
From: Punnay Sharma <punnaysharma805@gmail.com>
Date: Thu, 17 Dec 2026 10:27:07 +0530
X-Gm-Features: Aa3M54qMPoGmZh4o91gi2OKsiS07ukHeKxfvHliLuTlfAm8nEspCbJE3EBAgFRE
Message-ID: <CANw-i3mn26940U=Kzr4eA4uC5LPHSzpo2dM=n=XsyK0BD6rj6A@mail.gmail.com>
Subject: Re: [PATCH v4 8/8] staging: iio: impedance-analyzer: ad5933: use
 masks for settling cycles
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Jonathan Cameron <jic23@kernel.org>, Michael Hennerich <Michael.Hennerich@analog.com>, 
	=?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	David Lechner <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-iio@vger.kernel.org, 
	linux-staging@lists.linux.dev, linux@analog.com, 
	Marcelo Schmitt <marcelo.schmitt1@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 09:15:23PM +0200, Andy Shevchenko wrote:
> > +#include <linux/bitfield.h>
> > +#include <linux/bitops.h>
>
> > #include <linux/bits.h>
>
> Now this one can be dropped, it's guaranteed by bitops.h.

Ok, will drop it. bitops.h stays anyway since the driver already uses
sign_extend32() and test_bit(), and I'll add log2.h for
roundup_pow_of_two().

> I would suggest to move 511 to the comment, and use here the (BIT(9) - 1)
> form that gives a hint why this limit has exactly this value =E2=80=94 bi=
t field
> limit in HW.

Hmm, with your version below nothing uses AD5933_SETTLING_CYCLES_MAX
anymore, so I'm thinking I'll just drop it and put "0 to 511" in the
comment. Hope that's ok.

> I think the 2047 which is actually
>
> AD5933_SETTLING_MUL_MSK | AD5933_SETTLING_CYCLES_MSK
>
> is okay, which gives me a thought that all this magic is only due to
> the reserved value of 0b10 in multiplier part.

I will clamp to that too

> /* Get the order of the value in terms of multiplier */
> mul =3D FIELD_GET(AD5933_SETTLING_MUL_MSK, val) + 1;
> /* Round it up to the closest power-of-two as required by HW */
> mul =3D roundup_pow_of_two(mul);
> /* Rebuild value using calculated multiplier */
> val =3D FIELD_PREP(AD5933_SETTLING_MUL_MSK, mul) |
>      FIELD_PREP(AD5933_SETTLING_CYCLES_MSK, val / mul);

Oh nice, this is way simpler, I'll use it. Just two small things though.
The field holds the multiplier minus one (x4 is 0b11), so it needs to be

FIELD_PREP(AD5933_SETTLING_MUL_MSK, mul - 1)

like the (4 - 1) << 9 from your v3 mail, otherwise x1 goes out as x2 and
x2 as the reserved 0b10. And

cycles =3D round_down(val, mul);

stays before val gets rebuilt, for the readback. With both of these,
every value from 0 to 65535 gives the same register and readback as v4.

And yeah, I'll keep the division as is.
