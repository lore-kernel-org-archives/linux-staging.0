Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795958064;
	b=4W7TM9BHzZJTr8YJpaBUUzsyfpo84UWJTEcABh11jwp84n+RIbLVq6kkfCU1VpwazqRI
	 gxR8fKS5TEdl/jZUSOvfEQwE+7HkPH3qIZFHcq1G/PrW2ci8zYD72r2AR0Gs+J6/H+nNF
	 TD1aVVhI1VMbus+/PPm5vyBcRF30uq32ObeIxm1CA0R/933A329dHQ9Xd3E+AL+wuh1bF
	 ygMiqqakPfoTMnHNIGGPwzWpRTvQQPzzGPYyLhJX+DV5ylGoGfhCWOkoOMNZylGLAq5Yx
	 hp0Pp24KcA1yzOXV6TOXfBjFr+U75LiGq48DDoJExtJoLYl8ZNZ2LnI/+0CDCUbKTdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795958064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CdiQnlyqAma/phJCfJ9em09nT3rBueoV5mCizmYUSnA=;
	b=tdUL4xPMLURopyPWsuszcouWnT/mp7eNCKjMc3y126mSg/raQwdZI8Ypw9x9xbu9NHe2
	 Ynu4GPz0aD6S7aXmUiV2kZuP6NVcDKSsqcav+kgTCA/TkP1v2g3XSDXFDC27rYFGtzHas
	 HcUJGEbVs0jMLO0FxbrSVynP98SzvrpP521cNJdRQTrZQ7zC4oG3KyIagiDUWjULaUzNL
	 K1lvk2d23Z9L5iZNe6LhMOvdWWSy/OZcQMURHFamCaJUK9FaybC9W+MZ99D0f//bQ4tmd
	 +RPtR42bP+HLCKN4TYNKMsFLLQEIBmAZXBoiRaqmSwtOMXiFdQejUJ+cM2Sy1mCMTEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uuSttuBH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9869E606A31C
	for <linux-staging@lists.linux.dev>; Sun, 29 Nov 2026 13:14:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9869E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uuSttuBH
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-85a5455bd3cso5233434a34.3
        for <linux-staging@lists.linux.dev>; Sun, 29 Nov 2026 05:14:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795958063; cv=none;
        d=google.com; s=arc-20260327;
        b=DNYqyn0PRXSWEPHmYA0D04rLarrdEOra+CaviyzJXU2+lmJDb/gJyERQJSugIgtzrU
         yM/Akwjj4L2A4MtmXuHGBVZ1fM2U8xRv8+IwCN5N0X1PxY/ob2m5l8jhy/TpZ3JD/eox
         qSyIwYYHUOJvuZe5gjNub6wfZgWGVrSW7Y3gEo04VgfmVMCK6SFApXSk7870aV+HfATz
         aP3uhW7/fKoK+hSLUjp84SWd05/sYBO75v6yqQ2wo6hhI8ONAcg6AqbVAF8ATgSk3oVK
         fEYExOral557Hwnql/3eFb40sa4QB/7Jz8sgwg7zNphC18oqw8rjsxVgo+cTgtf8snJA
         teFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CdiQnlyqAma/phJCfJ9em09nT3rBueoV5mCizmYUSnA=;
        fh=AXcviX+RxfxIBem5abQqRxgHQ1gpS00OL7SmcD8EVXY=;
        b=hymzfnqiXI4DZI8oUbzvicdTHEBcytf4p5TR40ki2/i3dB6Au1egD/E2cg2GARWrXf
         KW4+0zThN81+YHCPRSXdflFtQR0YmeFLcMp06u3f0FPCxY0vfM714iQDtnSNC9Dp1IPN
         yrHuZacAMml/PUHZrfx57bh9BEdmkm5WaVWx5IlJANongSoakypYKPs2lvS/49JBvG3w
         Gb+tuSXm4WI4ddjTAyZiCYLwyqXahuTY/PBQCZeCmJOx37JVM5Hl9hzc+52bqVIIJlI9
         eQAmcaULlqiCmHq4qmzcrkzgKfqmGu98ictEoTCtuT11lEBxHYnkZpgJqmtEWvidLgCu
         EzxQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795958063; x=1796562863; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CdiQnlyqAma/phJCfJ9em09nT3rBueoV5mCizmYUSnA=;
        b=uuSttuBHZe2FZg+zW59fMzI52kkQLub+8Un09NMCLfw0UvTx6LLih9zuSPM3dVrJc6
         TnK7wGKYpUAedugIRdq/z2Ae8NsgWHp4ivDSaSSQ9Pea2SFsog2KoQHfg6hYOqRw3/oH
         R0pQPnZWTVgxN0QiZYnzw4Ek1zxJcia8JQXxqjg9Rd15g7Xdgz4OfTXqPomaqhjPDhQL
         CYAbbFCW+ZeYvy/2uDwK6LwV11lEMPrUk4G0lRhb5YFRxENSZhVfJtF0OEqN6MeT57cH
         CM5ywS5ZLELTODif3goR1R6NCvQVwn/skvmOWrG4vAAnrk51rVFCfk+Nq5n0EO46E0N+
         nxbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795958063; x=1796562863;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CdiQnlyqAma/phJCfJ9em09nT3rBueoV5mCizmYUSnA=;
        b=Dd08qu6wKfx4Vt3Bxf0enuseS8TVhhWzvnGYKKGKsZ3yCNvXADDfZA9qyugch3FtPt
         V/P0afpHLoJCsXnl8995FvBwQUqV2pnwyNImiZ/FPV47Ko0ymLq2jSnrFn3ux05egWg7
         kmphZyMalSTP8o/qiOulWjt/XL9qp+5DNnIM/w4oRZWRABVhrUElvcz5EcF8VqMhclzk
         6NpWI8kfh/QB9vMKQYgM77XOAOLLi0bDfyEse2irgppj7kO+DzX6aKEmhEZnQi6CzdaG
         rF5Zp26rqoBLbZxYpx2xppWYJihYKJBwZxWeuIYO1duzBZxW3x9Y0uu92DaJLTeA+wtg
         ruiA==
X-Forwarded-Encrypted: i=1; AL+hErFkt5pdXgOGac0nbY81JhcBXxbboPE3eQhSpZCyec/mHGozYbCHFKreHXfQGszK6Wvv19sDBcq9PjWNYaON@lists.linux.dev
X-Gm-Message-State: APuU4Z8V3kdhlRhpop/0BLTQ6REhyBwWRj2HwT3v7CIhMn3MCkib+N9P
	L0kw+6t06QPfrGwtw9rLAv1PXAzQ/8X49Izj8wVwXOJRrna+c7+KAWHstbWz7bDYiw90h/x/YqU
	uwnwwgXLKWpYa+xLyHacCFg1vMcdlJRU=
X-Gm-Gg: AZFdTZeaO7udNKJVtMthH8gg6Km3ff92tR1Xv4Ddapz1ww2dtt9fxqGeARHbfO0odER
	OV4Leyyo+RzmgOx4HAWFvWnqmgC+bAFLWZWRrH84SbQepsEbAb0n1Ljsne9Q4Ln8ksS1iEcs3gG
	hOwDu3n8rAk0lu9MiSngwS+4OPKlhx35nYuV2MRD6gJeQkYLTye0J6h1Jvb5wYJGOqE40YIty6R
	tFtT2xwdMuHkh8mvAIQz11Y1eLeTVfqcy9u/DuPWCc6A6HitqQ35d32DXswK87J+S3VOfoy1Xu2
	F2L5UYjFYFGmrZBasGcr1IHCJY5ERjzJpnyRFqFpZX1yYUad7j0lVkWc7b3VB12KT8TzziMGCP6
	k6XM7eEOIpW8XWNA4l3YX1d0OzhxCaMru0C+VPzSBprldUpDxsCjBlN7r8a0=
X-Received: by 2002:a05:6830:25d0:b0:862:c685:84b9 with SMTP id
 46e09a7af769-863157cd1a0mr29652154a34.10.1795958063661; Sun, 29 Nov 2026
 05:14:23 -0800 (PST)
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261111163819.143147-1-himanshu.bakshi478@gmail.com>
 <CAGLmz9+PdyZbZ4u5UJ+n19nwoYKR4gOgVYMoogZ7CdmNG-=M2Q@mail.gmail.com> <2026112955-revivable-unwelcome-6b95@gregkh>
In-Reply-To: <2026112955-revivable-unwelcome-6b95@gregkh>
From: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
Date: Sun, 29 Nov 2026 18:44:10 +0530
X-Gm-Features: Aa3M54plQ3jr7uWCsKmgn0xy3gvCX0kTUILeCOMrRdqDd1RUXKMM4fm7rNuPYcg
Message-ID: <CAGLmz9Lq2xY1vgSN4=-pOC98j-1aDCj3PrKB8c27k3ZBrc259A@mail.gmail.com>
Subject: Re: [PATCH v4] staging: fbtft: remove unused fbtft_init_dbg()
To: Greg KH <gregkh@linuxfoundation.org>
Cc: andy@kernel.org, error27@gmail.com, cenzhang@linux.microsoft.com, 
	dennylin0707@gmail.com, dri-devel@lists.freedesktop.org, 
	linux-fbdev@vger.kernel.org, linux-staging@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Andy Shevchenko <andriy.shevchenko@intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Greg,

I've rebased the patch on staging-next and resent it as v5 in a
separate discussion.

Thanks and Regards,
Himanshu

On Sun, Nov 29, 2026 at 6:00=E2=80=AFPM Greg KH <gregkh@linuxfoundation.org=
> wrote:
>
> On Sun, Nov 29, 2026 at 12:09:38PM +0530, Himanshu Bakshi wrote:
> > On Wed, Nov 11, 2026 at 10:09=E2=80=AFPM himanshu bakshi
> > <himanshu.bakshi478@gmail.com> wrote:
> > > Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
> > > Reviewed-by: Dan Carpenter <error27@gmail.com>
> > > Signed-off-by: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
> >
> > Hi Andy and Greg,
> >
> > Just a gentle ping on this patch, It received Reviewed-by tags from
> > Andy Shevchenko, Dan Carpenter and Hungyu Lin about 18 days ago, and I
> > wanted to check if anything else is needed from my side before it can
> > applied.
>
> Odd, for some reason this isn't in my queue anymore, thanks for
> checking.  Can you rebase it and resend based on the staging-next
> branch?
>
> thanks,
>
> greg k-h
