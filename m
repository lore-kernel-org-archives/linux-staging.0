Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797257322;
	b=pwRLwfTuLaO5CilZ0Q0lyllJYLS74hgJXNuY/aeoZAe094oySe7TYJAiAMcfJfs4YycO
	 gQRyevucJxsd1AQnhPQnf5oQeHQXJlzmrKrKLYDXatJ7HcLS+bki0LzAzHmVHEWn5QrOD
	 c2ASBi4PwZNt6kjch43Zj4cxfDcxCw06Oi8CjvJL+HFnEXdFzO9Sith/rHEhgSEeS9i6Q
	 D4MsK51iqr+GTIEXz01ggdRq6mjP3tNo2vQgdRjibN8yzoHDwJbGC5tI9QYhaJcjwiK9X
	 3u5xctDQXWQCqEHr80gq2gWzyFoRwF6ed9LMquJDi0awG+7HYBka6oRbGDUirB0n/+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257322;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sWlGkAjOZxgfS6dZ/tq4TaLOW/sJkfz7iHSGYPRZvAs=;
	b=jr9jFPiJo2QbHOaA5ADqcWq92OQPP0237rMDE+IUZGEcVHir4lfC9tS7KIqdb2qRwWPe
	 Mk0dXbEkjBZsgdM2cx5VM7PuTB4+SO1rjD1X4u90uzvl9m4orZs/kamjej/t/S2OIsuhr
	 +g7NpgbWgVGxq3zQSuGzEo13QzFFNFmG0mjveTEJ0UxMbm7YTR44/TaqTdp1QgJio+h7m
	 FCzbtvNYa7OuKVeDB1ATzqP439m9hroynSkX35rb+1I8EpYBaRyZgvrmRUoN+jsG1ovAe
	 InDN8rCWLfC6eL1HkDe8LLzx1vJWwMOhE0KBEz3y30vd1aUYeWMH12XPU1BEqSdLgrg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SKpEcpn1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB88F606A31D
	for <linux-staging@lists.linux.dev>; Mon, 14 Dec 2026 14:08:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB88F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SKpEcpn1
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b4c2da74c0so23563887b3.1
        for <linux-staging@lists.linux.dev>; Mon, 14 Dec 2026 06:08:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797257321; cv=none;
        d=google.com; s=arc-20260327;
        b=XHfQ+SSvaK81/MPseFyncNpIYRxe4hHQ2eBv4wNxE/9R14ljRcKBLBPnGJeZwY+IC7
         yEdneizJn79VA3t+5Q1nyI9plLJ0qArNU0I9fxFZJhbxO1XEg5T162c2nwEMEXj1T0eV
         qM/zUTMyQJp0YGPKaf9csfWIK0RBPWaOuQmyh5bq+w4mz7S7dfNB94RUhRndTtDWc+g9
         6J8xilFzAH7EHQv8z7zDHo7UOcPRKD0jbvrGIqla7VPa+U7FL59jgIN8DpBMKx0yJLUP
         zEbc58txKOUgdAZEDu3zk5OHMss+Nv9p2K6JjqdyDNntdhTHjzmte62qIroGXNkRqFRb
         nk2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sWlGkAjOZxgfS6dZ/tq4TaLOW/sJkfz7iHSGYPRZvAs=;
        fh=yzC958I/FWV/EQuZOT3egy3setIfnRg/03ReGVugooo=;
        b=auzbdplToKytIQDwQgBJ3JZ4xuR1d3P8x1NpFgbzA+GsTRTybWbAr0dTmvUBZ1MNkr
         a6NAjBbHGO+e3nRCNIb2Xktp4C21zrdf2ip2UNfiWAV9CvUTcCxT9Nb9419vq9cuxCTc
         gqtW9H0oUEaywBPI0S4IfxmsVHiTPxDqo+uNPNFd3zmTq1j4J3y2ATEkPIFTEmA54X4r
         tLgfMAJWeP3ypRAUl5imkSlHnblnKo1U4O+4SV1iqKVfeixXXaBw8Iwt4xsX6kO008in
         FqNDPbfNXNxPFHHicZvuzvrCJ72kuid+rKGIVPYAHrYepxYpXYZ3J7I0SRCShMXBmsHx
         Ltig==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797257321; x=1797862121; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sWlGkAjOZxgfS6dZ/tq4TaLOW/sJkfz7iHSGYPRZvAs=;
        b=SKpEcpn1QqESvCtjnS9O7mDPB3wr21PFORjDmCyXY6+SkPhCTrQgGBTnliuUta/arf
         n6xfDbVpuxHNGv9+rzudN2e1PmN5NEv2+8FepuDiqJe/v9hHA3IjigMKLNhRTOXmGYmK
         t610xpNnn/jR3ds2DMos5tDh5VLIhyvtRLOpIZwFqfn7Vw9GIzxXd9k6qOb79kM1CrCS
         edopU3yf3n2MhBMcgqSQW4gb1iHuK7vL9re04GiMPug2dPQOlgjmY1723PQ2BpZWYpYC
         Uan4U/XbYTbwk+I/zkGMGUr7ACrwdKo66Zv6OgVfEqTIgyLow48B+rMOVw6q7C0jiGPf
         HtFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797257321; x=1797862121;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sWlGkAjOZxgfS6dZ/tq4TaLOW/sJkfz7iHSGYPRZvAs=;
        b=nNIyTGzWu5xIBo2U3aT/MzRW0Z29j8riM8+Vl84tiOKChwE7HRL85gH58sQeN8o/NA
         NhzkBDQjpopTcLWYJhbZd32OjU/Y45ToqV709hM0msDMFYk7iOpmeM3MkVqbGKCEHTU2
         hnLAsMWlPogbIlYhxlmviyvIEAkAr5l4M/T/637g9cglei+EvvCc3CPSygq4ql2KN3Ak
         fyqUY0Xy/wDxJSpj/AvkeLJhQEM7IRZcrzfOZZyINx8z6sC32OgflTZDZu4Hnh4N8kuL
         ErNQg1O48t+13LLk0MUbUxKII8nbIPHPghzje/kd4nSuW02/ATiq/N4iEt8mwEJT1Cd0
         ew/w==
X-Forwarded-Encrypted: i=1; AL+hErGCRc4ZVqZEs0NHC+RMC6cHsIatRH2Lei63DrTHHpDO452jngTpgy1TiyLb8Zc4c4+eH2bYJRZYsEUoiCHP@lists.linux.dev
X-Gm-Message-State: AB4q+uEsFRzi5NToNXWdDCbnV24LhxoSM8HKiKn7GLlIx3wgsSGzzlvl
	KI53FfnLLmbfctoDrtu08apXnmUPs66bIkXiYorZoGSTBoHxT+1ofmgikyBWhwMlyoXlnaNE3YZ
	zotNQpTxQMHV90nAwgGdrk+y8Sx5Dr7Y=
X-Gm-Gg: AZFdTZeXawsOa4Ml3donfHrJDe3nhI1F2Vgyo6UiGISyUQ/AKKuA8kvxiKPm3PeYMpu
	2n7eruu3kl5MQiPmvSoAd5j7R1o7U+VmiTM0n1rW+THFt1SJnKUdepfwr8gxiVMWLVIl973GDaW
	Ykh91V591t91+AFA1XWPPSHAiUmJEqf3slzkpMGih+ORaXoIrrMudd59Wp3ZjiEY6M9V/Azzzua
	v8KOXVLfBjt+ND+av4VjvBydn9UO6TzvL9f/5t8cS/wr6i0Mc4+k3yyCc8lBLWmaUzK2NTnaawJ
	pVafksmmqTEmC8CIyPWR0bDUkrszyOtxmpjigMgoRJNi6u6G+NYgJcnEeDfCHADb9IU++zmvFsD
	oMVce5mzRhGpSTF7jBsU0SZ239skYDE6LwTqvwChHdsA67oYxv6Je+qmvXg==
X-Received: by 2002:a05:690c:6f88:b0:8b2:9c73:95aa with SMTP id
 00721157ae682-8b7776f53d0mr26447897b3.68.1797257320978; Mon, 14 Dec 2026
 06:08:40 -0800 (PST)
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261212120144.6836-1-work.ashmitkumar@gmail.com> <ax23xaxI3gyR3EDr@ashevche-desk.local>
In-Reply-To: <ax23xaxI3gyR3EDr@ashevche-desk.local>
From: Ashmit Kumar <work.ashmitkumar@gmail.com>
Date: Mon, 14 Dec 2026 19:38:29 +0530
X-Gm-Features: Aa3M54qYTbK1II7r24Rud-v2S9uzYpc1_S8FH2xSYlwlcM6LMINWYw52Qjl2IOI
Message-ID: <CAPDQrT_L4ipO14A5G1W+t1tqmdC0xd23YhOZzV4hDL7etmiJjw@mail.gmail.com>
Subject: Re: [PATCH] staging: iio: addac: adt7316-spi: Fix DMA-unsafe stack
 buffers in SPI transfers
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Jonathan Cameron <jic23@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	=?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Michael Hennerich <Michael.Hennerich@analog.com>, David Lechner <dlechner@baylibre.com>, 
	Andy Shevchenko <andy@kernel.org>, linux@analog.com, linux-iio@vger.kernel.org, 
	linux-staging@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026, Andy Shevchenko wrote:
> But is it just about memory? The new call is asynchronous, right? It does=
n't
> fill the buffer while sending data.

Both spi_write() and spi_write_then_read() are synchronous: spi_write() cal=
ls
spi_sync_transfer(), and spi_write_then_read() copies txbuf into its intern=
al
DMA-safe local_buf via memcpy() and then calls spi_sync() before returning.

> Alternatively we can guarantee the buffer to be from a heap, then no prob=
lem
> with spi_write(), right?

Yes, using a heap-allocated (or DMA-aligned) buffer with spi_write() would =
also
be DMA-safe. I used spi_write_then_read(..., NULL, 0) because
adt7316_spi_multi_read() already uses spi_write_then_read(), and it avoids
extra kmalloc/kfree boilerplate for small transfers (<=3D SPI_BUFSIZ).

If you and Jonathan prefer switching to a heap-allocated buffer for spi_wri=
te()
instead, I am happy to send a v2.

regards,
Ashmit


On Sun, Dec 13, 2026 at 2:38=E2=80=AFAM Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
>
> On Sat, Dec 12, 2026 at 12:01:43PM +0000, Ashmit Kumar wrote:
> > In adt7316_spi_multi_read() and adt7316_spi_multi_write(), stack-alloca=
ted
> > buffers (cmd and buf) are passed directly to spi_write(). Because SPI
> > controllers may perform DMA directly on spi_write() buffers, passing st=
ack
> > memory is not DMA-safe and can trigger DMA-API warnings or corrupt memo=
ry
> > when CONFIG_VMAP_STACK is enabled.
> >
> > Replace both spi_write() calls with spi_write_then_read(), which uses a=
n
> > internal DMA-safe bounce buffer.
>
> But is it just about memory? The new call is asynchronous, right? It does=
n't
> fill the buffer while sending data.
>
> Alternatively we can guarantee the buffer to be from a heap, then no prob=
lem
> with spi_write(), right?
>
> --
> With Best Regards,
> Andy Shevchenko
>
>
