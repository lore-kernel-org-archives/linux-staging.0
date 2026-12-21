Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797848651;
	b=s1lFpi2o/GzolHerQ7iBuRBCmU33oyq01Gx7laAXAfSXvG4ZpqBqLXKX0FQkR/A8vA4e
	 7TyL5mpKuUCCaBe9c9zBhY5TL94h63BPd/SQiXH41L440oOUB1nbHIPiGZ+afMkULqNAJ
	 6u+M3iPfG0v7T7gluPVN3ap2wwcDFn8ignE2EN3E8jzL6E84qrcCiuIwQSr+T7b2mqG0q
	 qCyXYZnfeS/cVfr7QeYPUl7lVwue3yD5UCxMQpsTlPTvhH+l7S53vr8q/PKQn7JHv7fL4
	 h4OSYkL5RyqboJPW946dbzWu38gFtCxtRjxMifcHpv4J5X/woVtsruvTRW1VE90aTEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dTIXa9EXDb0jX9fAzEEBpBuABSwE7V8ogZrg5J4fuqo=;
	b=Jv0IpmTsFgH3/0SYOcQhNySCRKOsZpOxlojFtzOZTqEB2EW9j1AOMOeDS30jNrZulkNq
	 cJkGxf7rcZeRr4w5JLTF5n9cyjEv62b4+JCK+I/Vlas2KId8bb6BybWyQ6w0Ca6bkZWiK
	 sJ1s+ojAOdVCO1O0tjOmKB1qSiIvdmZE85nYBFU+sMFydu1yacKgvxN/mfQMZCtp76y5h
	 10rRwdbathZXSnrHaKZAJpNS5iFDrVvJsaaciOAFTbubWFfzwlkUbRLeWoJYpsT1FXvoC
	 oHevk1DsgjeEE+BZvobcj68sJaBlZ3Qldgbi+BfAgzTNaE+I4KxGwG/sFfKZGOP1FbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LJ7YoWiI;
	arc=fail smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52EA1606A332
	for <linux-staging@lists.linux.dev>; Mon, 21 Dec 2026 10:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52EA1606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LJ7YoWiI
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-680a8ef2164so4095950d50.2
        for <linux-staging@lists.linux.dev>; Mon, 21 Dec 2026 02:24:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797848650; cv=none;
        d=google.com; s=arc-20260327;
        b=hWer1Nlv99EtvgkRoorWNlg2A+6GAER/8jkuod4UEaH70fktKHrIvEkhwsStGt/QgB
         R4rPorcaiIm64eoMlwY+nwXhReAAWBPPu7V/yRCWxKsJIm1kjc4Jsao5z5gr50zK2AWa
         lrXiBmD+HQAZcsqWn1FQL6IRVrXqaLn2OhbdCZRIG7Lzy5J26wmzP86/vESZqN4Za5xt
         p4dqPGyWvoaoVf5U1QtKlJae3DTmnOa4LeLr4FPsM8ObWlpPxKgs7h/9sPBMI2aj3WOC
         jHo2he1xFvQvKDfKuNoZSxAhUhESSMZ6JLYvT1XIgKU7CKWTxHWdmiTeUqXaNtJoY4VZ
         TNYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dTIXa9EXDb0jX9fAzEEBpBuABSwE7V8ogZrg5J4fuqo=;
        fh=cQuOpcRVC+QWlAVsCZuB4diIb2qa+UWiXasBc7k0p2U=;
        b=EmyisNnVdpB+zngVLnsitEcPyn8B3W8W8Mqh6rufFEvYTTpcgP/symf0Khsvt+oaBu
         MzFIcwznHTRRpebJrH230KZDVbOpk6rZhGTsaN6XDYIat4FvG2yulgo7Jd7oVh9nykXZ
         jKWNxUnSWASGEYfVqp6mLunBglZDGKHRw8+R1G43nBC6OkE9UTLA0S5+PlXF3Ia/dRKS
         SDEUOqgkOEd4yexYQwMJsmiUHDX0G8xGQb6dbmjc71ytKVS0uMLaB8TpmcHvtA2kV46L
         9ZLySGhJahzZuk8YTEIbaFjRSUcqsSxxmC+EnQSbq6TY5iYqw7eB8krCMzNPdooU4Fs2
         LoZA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848650; x=1798453450; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dTIXa9EXDb0jX9fAzEEBpBuABSwE7V8ogZrg5J4fuqo=;
        b=LJ7YoWiIjro4uFXzBxX2woCYzf+h5IYneOBprNST54MDZLD1MMWNN9GB7P0uAyihVf
         QApK+iXdOkXFaQ2t5KFphxE/Qzq2wD8iw6Vu20Jnn99TroMQyXZcNTWNRkd6Rp1MsLfB
         bdvxhzlN0cSu9qWXIKVlTc1tm8mF3rsyQ/62Gd+zQDXNg4aoqcq7yNu1aEwtfmvumkHf
         VqZWDMtoDBAYfI3kfzBz/HzxZN2/dixCIBMZXq0YRSEkPM2yJ7TMHRMQPneM4/KoLQ7w
         fxJ3ZUfJLvbQhnTMQhUcc+NHqGyNbzf1/r/KSvnLUAuiCaIC52uBeXIZVaVeAMfWEdy8
         tpSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848650; x=1798453450;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dTIXa9EXDb0jX9fAzEEBpBuABSwE7V8ogZrg5J4fuqo=;
        b=XJwyD71G+KlTQogPgnyO5uxo6LaDmxAehWjvRTVHEcatuDwq0cutT59txFCrgDTuw5
         H+JKf6uZRtO61nwOsAo4vuW/+5zYdPazJkwRzONMfMn16RQ8xG+5fCSqBHhmZ9pU11NF
         nus+iGRttio62UfX4xQSO7G2MNV3O6oihlbRGncJqlXApzwH5XsSuA3DTQMfJcJdg27H
         NGzmkG/vsODRkLSp9wzxTtoblEaQ69Yt3ExcqXATk0+zUqseOX/XR+sP1EyU1xQoG2MS
         q3f2On7ABqnUvEk4KjScQdY0NB1wT5cSKDn+nbf83hhQ63TiM3BReyiN7Bfqb+FqdP8b
         tVOg==
X-Forwarded-Encrypted: i=1; AL+hErEiPw0Tnvi3MUY2AHd9LCve00lHRf1gA5qpNwc1bM0jk928zQOv6jpp5oI5G2ha75QsIIa6ru8NA5EUkREc@lists.linux.dev
X-Gm-Message-State: AB4q+uF8ohSaD2EtJS3Tgp1eQGqSBvVIMfn58QF2eLDdWuRGaV0qE9FB
	A4F+9KlOy4Te4+KNM+Kxx1UsIclwOnCtk31dBeVKyHZUQPtOSWO7JF09cJYUrV+qV6heKt3kwaZ
	L3XfJoSvh7SUniJ06rm3f4+wBoH1t4V4=
X-Gm-Gg: AZFdTZfoyfMQ6IFCitSe8pWv46SPgt9yFE9gnupwwlzpo5SnhuqbCyRDxcEZaQECqtP
	Dkrbd9QmLJpluscAAJv8h7Ccf5RlnvZgzy2IMwrX38kcJaC/9vG7Sekik0ixwTUeCpKpPCAxzrB
	gi7QmsWtqYewYTgSbDnAuSbfnjFfV/fDeBJN1mcnC/H0owNfo9FkNHYPfBAxfaE8WakzgigUH8Y
	J0LDgPOohifHJd9+rxEZa6n3ywTNdkbzwKf85vkoZvB33TK5omniQIupuUyHz2LnEeBXCxwjXqQ
	aNgj8vA0EM6VJwon175B5Pr6w2zDwoIUalzYVqnGVVxmoxJK0ljm0buVJbD1MsSKoVUy+89PXsv
	99fWFdjSo+U1CoSVTtycd8WJ77ep+ujkrxq8P5gQWmIBuqPaM9mD5nQLzyHqGIr3NA+S4G4hjth
	0e2Fj/lQetNHuNPG5VTOsHsX49DCD2fOfN2v+DMcMCS4SZxzfU5o7crzf17GuxsTMZHt8OIoH8V
	Xy67acVqyx+SXP3nZdYftqBIJcnVbMSq9aY+GeFV0W8izDAEsw7bVn7ti/KnaZ1kNl7CgtrxOjQ
	firVpso=
X-Received: by 2002:a05:690e:1090:10b0:680:c3a1:37c4 with SMTP id
 956f58d0204a3-681da787c20mr1549498d50.30.1797848650452; Mon, 21 Dec 2026
 02:24:10 -0800 (PST)
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261217-kernel-fix-atomisp-u-digit-fitting-v1-1-1d015f77614e@gmail.com>
 <2026121713-congenial-lustily-ee3f@gregkh> <CACm3iL2WLwagvr8upgBZbe0FphyQB-y6306ANiD8zg8tN2HNkw@mail.gmail.com>
 <CACm3iL0Vp5ZYvJ-NGi70dYHPJFu9EOu8Q0hq5obBwFmqD8dJOA@mail.gmail.com>
In-Reply-To: <CACm3iL0Vp5ZYvJ-NGi70dYHPJFu9EOu8Q0hq5obBwFmqD8dJOA@mail.gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 21 Dec 2026 12:23:34 +0200
X-Gm-Features: Aa3M54oOjP_-E9o7mFaR5rt7VhfN9shTKALvzd78v5uiRHm5ja5p1-kiH5jMaYs
Message-ID: <CAHp75VduJDpiC=Z91gJGpypoE0dpCwxOg2h+3a-1Sm--7PLyZA@mail.gmail.com>
Subject: Re: [PATCH] staging: media: atomisp: rename uDIGIT_FITTING() to u_digit_fitting()
To: "Jessica H." <thedirtypanda001@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Hans de Goede <hansg@kernel.org>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Andy Shevchenko <andy@kernel.org>, linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-staging@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 11:36=E2=80=AFAM Jessica H. <thedirtypanda001@gmail=
.com> wrote:
>
> Sorry, I checked sh_css_frac.h again after replying:
> there is a signed counterpart sDIGIT_FITTING() right above it, so the
> "u_" prefix actually distinguishes the unsigned version.
>
> For better readability, I'd actually prefer to rename them to
> unsigned_digit_fitting() and signed_digit_fitting() (or just keep
> u_digit_fitting() if you prefer a shorter name)
> .
> What do you think?

I think that even if you go for this, do it consistently. There are
other macros named in this style nearby. But note, this is not what
the driver really needs right now. See what others sent recently (last
half a year) against this driver and what was accepted or at least
reviewed and hence confirmed the wish to have that contribution in the
tree. This one is quite a low priority, I wouldn't spend my time on it
at all.

> On Mon, 21 Dec 2026 at 10:14, Jessica H. <thedirtypanda001@gmail.com> wro=
te:
> > On Thu, 17 Dec 2026 at 15:30, Greg Kroah-Hartman
> > <gregkh@linuxfoundation.org> wrote:
> > >
> > > Why is "u_" still needed?
> >
> > Good point! I'll rename it to digit_fitting() in v2. Thanks!



--=20
With Best Regards,
Andy Shevchenko
