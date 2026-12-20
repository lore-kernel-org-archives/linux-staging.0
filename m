Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797760229;
	b=clrc0vYMczRNZsavtBBMbE+rYdZ1nhVLggIr/PRInyA6qHySWs2YAxoJBBATkPL1XYwS
	 U3z5UP65xWfkEVQVYrMXQRJ6u7ZXcVA5ITSEesyhjx49/0TyPTFegl3x3YuhX+9lPKUl/
	 EOm3C0dHsE9lz9hwmmCtfyee81Xxvtmu4MyGoJ4ONFhM8XmAdU4M/iSop8miEVbnsgqaw
	 +KAKLHrH9JDSZ4XIfz67HJwEGN5bvvRhprOGBFjWUha61fjEn7blWOGu2nk2cVmxWRScd
	 0b22LItYVm6j/gWJ0KmZ6dKKF2SLUMpUExmMbJP+EPpk+3GMtFeJXR8MTM4RqWx4yXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797760229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bIZfZrBVQBpHQHmNuw3As/50WdBD98xu8QVA4vv34KU=;
	b=lSQ5naFeyvyaPY0TigyCtoUl9mAG/3nQP837izLtYJgnIVdaVbCtDuGT9qW2T6wdctaV
	 r7g1tnjmLIIEGjWWDO/d2yuOyCP/IZat0UucEh0IglRbvigqWgMBmBWwqSEr6csgJYHm1
	 0GRoOQQLLX/icktC7ZVlRammx20/ALfK/SBX8U1YO01rezoixS9OW5QY64AphkLw4C+4L
	 d2lafDsXSIH28DoZCLotF0IZLQK3Z3TW40aox9zwaFrw3yqy9cwFXVo4I/Ttb4zZzG/ll
	 rrXPWKQN8oXTe5QQfTIyOS7j9z/kKOm6acuR81yyrAGUVEkFdq8zsiKQUMEZOCOm21w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i4aNVOgM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE3B4606A31A
	for <linux-staging@lists.linux.dev>; Sun, 20 Dec 2026 09:50:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE3B4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i4aNVOgM
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ef97ca265dso216337f8f.3
        for <linux-staging@lists.linux.dev>; Sun, 20 Dec 2026 01:50:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797760227; cv=none;
        d=google.com; s=arc-20260327;
        b=W1/Ptq7etpW9HSuzdNzVZjDbPqYDAw7LAZUCmmtFROv46nU43yfr3cYUdLwR7oLfpN
         8w3s3SxuOdGQO/EeFrSVpxDX+as3O3x8zfutib8hUJfhyGx0lo+B2WdxPtKXgzRS+P1Q
         PVetEZ5Z5hkO2Rrhj7Yk03LIctFKVtxt+nqYpqpQoJ1oqSYnJWe1gKRQm3gpMm1+92k1
         fnmFApFakTYZrPEt3nkPi3swxdbKKU8Ina0wGEvAXR1k7plP6+ZnsSDQ/DhFarhAcM2X
         wSVJ64TW7Q6wjZHuUJVWbVjC/y9FYzsbRuz+i9jW3ZLdxeX5FeHDZY9LwKP3DzskZAAL
         sF/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bIZfZrBVQBpHQHmNuw3As/50WdBD98xu8QVA4vv34KU=;
        fh=N8p3CTtrRYQPaVM4lsjceyWc6vkwPOtxLvt8iKycM6g=;
        b=myt9N09STzYlnuvEJY3IkDNJFB82EBw8FBMUxAQipkgj8xjPIDtK6btiJBIZb36l4+
         /PQfeWSTPzGaXnXOnV4XPwBpUfOJdigzwXQp//H40f1/B0WMNVwlcuRC37zOhnOsr4Sz
         XtjILtk7gmn8atGRDFaPD5ogo7OWykul8MPLl156pcyafsZDLCX0ruwx3kO1eCZ5ZzUI
         Zrx8A+P87UYTRMMXxOoT28PYOLMN3pAVizriI73fOJO/bKDuZhvY+D822IW+sKXXmrqP
         zJqx6HRgS5VPFyEXcoMZiFs76U5BreNt27ljz+aX2mldzjc1eGRcts+QVPNEwi9Ts8V0
         s81w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797760227; x=1798365027; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bIZfZrBVQBpHQHmNuw3As/50WdBD98xu8QVA4vv34KU=;
        b=i4aNVOgMdAIjlt6VAWE58YVaqtv5SZj8I78QmmldfaCFNn237d4eTkh0Iq8JvDSzWK
         oTuvb1vL0GfmMFYUloseJLJWKle5L1DXNN7qtPNDdcZwmcaZp/cXuZrxGX6bC7yuLVOy
         BVbJpuYYxbAI10E2D81iD93SUDg/PAnwwthbDpVO7MJOfzyzSR2aGCCL6qraFasd4y1H
         WJ3xEtUK6wD1o+hOOJFQWXbO/X24iCdgi9A6c72oXngS9p793jcjfPQBUo2AEyt+vOEc
         udwiqt6o8wab0BP0IKqcTvlym+1sYZ7qTlM/JIN3f6KNnRYQvhFMtAP5MMeyWeqYDrZ3
         4aSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797760227; x=1798365027;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bIZfZrBVQBpHQHmNuw3As/50WdBD98xu8QVA4vv34KU=;
        b=AcvFTXlzmBjeucL94mpDRHZgTNHhaOkPD2ru0VIxxtS9+aHa3UkRZzSIVeM/D1pGp8
         UlIwbi7Vq1kCBAg1ObvNp9dXTenndZQGBXADGToMeYGHRpwE8Y7a1XfJ/de7+ujkJ+yO
         FcALhrUELFT8OabphKXqDWUjqTYuv4lCqzgaf2/QJYy6zH7MPWq/SVSbQETTlv+RItri
         rk78hsebkaRcVhHZ8SG25OcE/B27eyLs0wQTLg6CgzWaixKVVWu13bEIzBCuSMFrQXVm
         JVTXcWEezYQHsd5Zm2uF6sITZsSpuO3qaa17BlwFjG0rXewZ9kT48PiVYJgGT4evsuWq
         kEMw==
X-Forwarded-Encrypted: i=1; AL+hErG+uucH1Lsv9slyWpe5ewjs0zAHKSgsHMHzNC3NV4FbG4h7sEApczEj+bHC/wPfqgP4lfOV4hZHZ75XPiXd@lists.linux.dev
X-Gm-Message-State: AB4q+uEp0t76fwyFCvS2BuW/ZkLlz8x7fK3HwP8PaFkAGYI66PMpnsUA
	h6EwrfHLmqaBb9Zyt/kFCer+UdH41h4dyD5d24ZdwDw3m52w7ZAh+R+dvJdcQ57y/ySx5IapuNL
	sKehR4auUMQyboAUnlfms6pwyqB7T8ig=
X-Gm-Gg: AZFdTZeLXIGrvHu6VE9qQ/oNs88KPd26URFOe4GPiLwjsLI1co17PjsMBnsDnPQmcGB
	u8GU3WhnMz2uJ/RnOBx9hRWa7pKWbL8vJ/yvk2+yJ0ZzgpWquYsb9loNZu4rSyMW/kWK2DGlk6d
	oMoZnHiD8X+7JPo60nvZhAb5+6FcIrs0Av1zwJ7Ot0XZM5EBxiatgparXlun3By8RjiUEMbhUco
	9Qgv8m8xnLIe39stRyULafiIE/b4xkvdWEvBx/Cxt2I5ZMHJqNq6VZFMvlLAdgVH1fqsuGdUBja
	bHqz9a2NrDVN6a029ZYCRbX1BRNizVa9A1pBQ0Z/wPeMlUp4O8alIp9rzDIKMDw+c7CTRa/8qru
	O1LzWbo6jK8A+9Vr2uIZOTvDqtDbtQSJxXRtyscMzt1TRMf4GLdtT6a7lhw==
X-Received: by 2002:a05:6000:26c1:b0:4eb:b329:ea72 with SMTP id
 ffacd0b85a97d-4eef5a4a031mr6205350f8f.21.1797760226941; Sun, 20 Dec 2026
 01:50:26 -0800 (PST)
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261215203430.110683-1-matej.pacl@gmail.com> <2026121608-tactful-cruelly-943d@gregkh>
In-Reply-To: <2026121608-tactful-cruelly-943d@gregkh>
From: =?UTF-8?B?TWF0xJtqIFDDoWNs?= <matej.pacl@gmail.com>
Date: Sun, 20 Dec 2026 10:50:15 +0100
X-Gm-Features: Aa3M54qr15T8VMT7ul3r5gn6TKRQtbXf6ALU7QnaVXYvytrCrEFX5_l2UXRSGdk
Message-ID: <CAFVaNLu-6e_2faf4T+R5d=gey+y+XGxRuhifROukQTXaPwvgWg@mail.gmail.com>
Subject: Re: [PATCH] staging: greybus: gbphy: add blank lines after struct declarations
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Johan Hovold <johan@kernel.org>, Alex Elder <elder@kernel.org>, greybus-dev@lists.linaro.org, 
	linux-staging@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> Nope, the original is more correct as the macro is for the structure
> right before it, right?
Makes sense, keeping the macro visually tied to the struct is much clearer.
Thanks for the explanation =E2=80=94 I'll drop this patch.

Best regards,
Mat=C4=9Bj


st 16. 12. 2026 v 7:55 odes=C3=ADlatel Greg Kroah-Hartman
<gregkh@linuxfoundation.org> napsal:
>
> On Tue, Dec 15, 2026 at 09:34:30PM +0100, Mat=C4=9Bj P=C3=A1cl wrote:
> > Add a blank line after the struct gbphy_device and struct gbphy_driver
> > declarations to satisfy checkpatch.pl LINE_SPACING checks and match
> > kernel coding style.
> >
> > Signed-off-by: Mat=C4=9Bj P=C3=A1cl <matej.pacl@gmail.com>
> > ---
> >  drivers/staging/greybus/gbphy.h | 2 ++
> >  1 file changed, 2 insertions(+)
> >
> > diff --git a/drivers/staging/greybus/gbphy.h b/drivers/staging/greybus/=
gbphy.h
> > index d4a225b76..1de510499 100644
> > --- a/drivers/staging/greybus/gbphy.h
> > +++ b/drivers/staging/greybus/gbphy.h
> > @@ -15,6 +15,7 @@ struct gbphy_device {
> >       struct list_head list;
> >       struct device dev;
> >  };
> > +
> >  #define to_gbphy_dev(d) container_of(d, struct gbphy_device, dev)
>
> Nope, the original is more correct as the macro is for the structure
> right before it, right?
>
> thanks,
>
> greg k-h
