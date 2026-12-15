Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797342963;
	b=S7xdCMYKiNriA6U2Uky1+6DhkY6/XGGHPteFlO/5uudV+0dBEPcaVHKLUkIXzwPSDTzn
	 UGvucp6Prdibde6zGg5gnJXigipFBVckYSY6VETi4pCNlslfzHewoU3j50cjpxM1ymWAp
	 Y5CaWC8eWbdHOTv8NTJcm6npZRvQUWrpLfxveF2WNtEw/nwi9ka5URO8cfWiZCHTyEHSr
	 OjVnmkv0u4X4tDLeyF6Bvfw6Pp54wfYW1swyN2kGjeXbzwbI+DpowTMH90EQPAM1wtHfm
	 g+VaSCrn76xsonFWZNGvjagWY221P1/I/7rixXjOWD0Dxc1lGCK5eVq3tp93ht0dZRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Luhy9tfMFtfFgLZ2vHP3OCw+YC86Gu1ry7GVZmQ8WNQ=;
	b=ShduccLoLszi6uoegABF7Q1+CodsX9qJrM0OEKLLnECGKqvjHW7GLie4Lz13n3h3wgC2
	 aE4MCKDYdczJW5YfvMxTqDrGgQhRAYzrK6qSSS9iDCk/4BT2xQCAN/WzyB+yEO0ys1mxG
	 snmLcKY4mPDweW4N5Ui0TL4kgEcFNTr0hibLbjN0dHulYTM5PTpHG0YIoLxT7NmRgz7r9
	 yEeKEUQVNWteWtVblzV1eQvzADBrCnwbdBbyv2ZUm11sCmXsIvP3OVzWYaxX6J71FMXD5
	 OpNQWHKTNYxPuSitNY4TZ6agHgmXVSYZoCrwubRq9m9mQFa9bELQzG2fS3AOf6oMKfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z6kNLLIJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05A15606A32F
	for <linux-staging@lists.linux.dev>; Tue, 15 Dec 2026 13:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05A15606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z6kNLLIJ
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b4d26094beso7830497b3.1
        for <linux-staging@lists.linux.dev>; Tue, 15 Dec 2026 05:56:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797342962; cv=none;
        d=google.com; s=arc-20260327;
        b=h08r7irsJHcOKZKJDSbVgudaSzoy3iIGtd3lBvXnkcfGkLNnXx5ZS+WTXSWHz7wJHo
         M6Xv5CKzyaDpcrs5nQ9318sM3+xTAfBGw6Q+MGCD2n05E7VsV2npKcyDZQFzUTvRmHs5
         toMx6Hr7OB7Iu2nBf+Ls+edq8TSwVrbcHpmNKWYIKWMSADieKtRpGGXPHr/N2xAXvUXC
         VFqns2P3QtHfp2cTSFqFkDgreXUWCyHtW+WktD+mvM3WvO3lwpFfVUWA8xMDJ5ficL+z
         kD10CZIXeZPm+kfwWlmisvj4OJM7e8Rk6LrWFTsV1x6IZ/3xwHgJ6aecEhnj6HkZbXWF
         jMeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Luhy9tfMFtfFgLZ2vHP3OCw+YC86Gu1ry7GVZmQ8WNQ=;
        fh=zvB3fN5mFh4GlP2uXjv6blvBDHjFd2L7lFxOLgaT96g=;
        b=Acw/f+TnGXJ3YwzCAto3Vx8/2c3n4SOknZUWFtetBVm9ZQ9RM2H1+eh25DEpwSv5fV
         OohOvHzxI1w106qrtXqU1am0o8bdRQv/VMWEENkDjHDkUSizBT4CL5lktz9qKCQoMZcO
         K62Xfp5JYWn/WjsXJC+mi1KmzZJ+murt7/scut4xkeONooY6mul4G3dwtPInNrO6h7yZ
         TuE6vXMdWj7V+Xo54RsNjNMzFWSBPcn8t9gugFDbuB0uupp2OvywGURa+IpntoKQ4P2f
         jkW/kyXwIQ4yU1CxwgmRVEM3iXOV5tXg6WnWmK0nuMXGdJRRDXcaaaNAAfANU+/Q54//
         C7PA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797342962; x=1797947762; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Luhy9tfMFtfFgLZ2vHP3OCw+YC86Gu1ry7GVZmQ8WNQ=;
        b=z6kNLLIJQCCuw3sbylf4eGyVQTvUtGKW6PS6+kHDS3EMCoyaLuv3OJ1zBokeL6odOU
         8frdVY16wiou/I3PvIr2s3vijbes7szX0Raf3qrHfqdQUkFD1g3XPXJ0juubP9GqnCw3
         ztoe8i7lCxck10qS4y31USQgbdBsJxkjnJ1jemWoj+bJrSnZ6rctHZVqEB6rlE22eFCi
         Yrft1r1KwWmthzJvn5P/v8EhPIW3sTTykMYjH7qJw+6rAuLFgTI/MBWRB3e6J5WdIlvk
         otbZjkEBgU+kTuF+XS/gYDVCv7SYmphfiSIPwrfM8A5J4vrcnNqkLso57lsXaeEFd8QY
         YpyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342962; x=1797947762;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Luhy9tfMFtfFgLZ2vHP3OCw+YC86Gu1ry7GVZmQ8WNQ=;
        b=SLt/IF8KP6te4Zkpt7ACvD/S7f1kAt3DRiqnDiky7yYEkSZEoeKImiX/FNX5nAkyg/
         PHkp+IL/JBCRMzWwgDFvBkguyPS7AlGHU1FhSPmTt85+XSZ9RcX2fWwlRZo5q6bGGGe5
         BltIzPoINgSn0Z9jZGgS8WAr6ZAT+DKMqQinkXGdZ1XhSLwI1CjZ/p7Q9Gy+C3t7CUic
         wG8CLTbfxFOyGIqnU5atFXtCKT+DOcdQ2acgBBe7JSTIHUOm5i+TZveGsvw/bXtpw14S
         3ES4QSS8WJAv3Wyml16u77yKHoeMU1JmnZDPSHPmLtZw3FkdaQFLEKG5WTXf/V5XT5Ad
         sclQ==
X-Forwarded-Encrypted: i=1; AL+hErGl/SGKadGCUH6p5c8/jOQiX1sWWfEdPPgpUEgQatj4ELZFaMTfpNX0433ilTQYYe8/qHS40cMexcv8U+Sz@lists.linux.dev
X-Gm-Message-State: AB4q+uGoc3+UBNq4T9IspPmUfiJTbRu3qKUhhq/cu+XkHiKdHWO0FbG7
	Z58a/9npvnbcvk/UA8iqFDWcfsuTaz3dYzXAvMU+0me6Bf4xko5e9oEyxAM4wWJOw8QIq2QCd/j
	B59DR2URnOUHxzzl8zkzA4gG84WE6ulA=
X-Gm-Gg: AZFdTZdly91sNhbXC7ePVZaOAXo6VWung/D6I38lp/td+6HN7uyXy/Va2djCdXQ7Ufm
	VLu/UDgxtHgmT8yz8klP8dqvzOE70soPSOhRLvH+3iCUqV8J5iUek3VFgNedW/6q0D+SbUaEx/B
	BPbufbCS+5Az68Lkqfeqr1Y0gJPiQPVqUPxWospFsnwUsedx6XKUCDAhC7gxpe0hAYpu2t7eW0J
	EAbX5zXZWZTud6YTwArwy6jIg6YVCE9jz3S3jTKZwcgBwrKwVfd4OLIGeY6S73fHxgQ/RH02U2y
	1CyYA3qbXyOs3HPWLugAYxFwFFnebs4AFVmHm7I4dski+tqmghk/wf22QITQjndeb/ArhRT0Q2s
	dI22vua7G2ona81O/vSbM8xoNPu+HXF3dfOrFzP5Vdn0MPta/SZs5h8Briw==
X-Received: by 2002:a05:690c:78f:b0:8b3:416:b198 with SMTP id
 00721157ae682-8b7a543a947mr11877347b3.21.1797342961859; Tue, 15 Dec 2026
 05:56:01 -0800 (PST)
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261212120144.6836-1-work.ashmitkumar@gmail.com>
 <20261215130347.3369-1-work.ashmitkumar@gmail.com> <ayFARL0flO3H7UMH@ashevche-desk.local>
In-Reply-To: <ayFARL0flO3H7UMH@ashevche-desk.local>
From: Ashmit Kumar <work.ashmitkumar@gmail.com>
Date: Tue, 15 Dec 2026 19:25:49 +0530
X-Gm-Features: Aa3M54rRqxrZONtNXzx7ctPoQea7bZIWtyTCsOGJ4ClY49KNdEBREwBBfLC5AMk
Message-ID: <CAPDQrT8aM_coLxodM71pACwcqthjAcnXS+5dQLPyMx-r8iWYag@mail.gmail.com>
Subject: Re: [PATCH v3 0/2] staging: iio: addac: adt7316-spi: Fix DMA-unsafe
 SPI transfers
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Jonathan Cameron <jic23@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	=?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Michael Hennerich <Michael.Hennerich@analog.com>, Andy Shevchenko <andy@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Dan Carpenter <error27@gmail.com>, 
	Mark Brown <broonie@kernel.org>, linux@analog.com, linux-iio@vger.kernel.org, 
	linux-staging@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Andy,

Im sorry about that, I didn't mean to ignore your comment. I rushed v3
instead of replying to your question on v2 first, and I'll stop using
AI to draft responses.

I checked include/linux/iio/imu/adis.h (where tx has
__aligned(IIO_DMA_MINALIGN) and rx right after it does not) and saw
that rx_buf doesn't need its own alignment here either, since tx_buf
already separates the DMA area from spi and lock, and everything is
serialized by st->lock.

I'll drop __aligned(IIO_DMA_MINALIGN) from rx_buf in v4 (unless we go
with the regmap conversion you asked about in the other mail).

regards,
Ashmit

On Tue, Dec 15, 2026 at 6:57=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
>
> On Tue, Dec 15, 2026 at 01:03:44PM +0000, Ashmit Kumar wrote:
> > This 2-patch v3 series fixes DMA-unsafe stack-allocated SPI buffers in
> > adt7316-spi.c and removes the remaining spi_write_then_read() call in
> > favor of a per-device DMA-safe buffer.
> >
> > Changes in v3:
> > - Split the change into two logically isolated patches:
> >   1. Fix DMA-unsafe stack buffers in spi_write() using a per-device
> >      struct adt7316_spi_state with devm_kzalloc(), IIO_DMA_MINALIGN,
> >      and a per-device mutex (keeping Suggested-by: Andy Shevchenko on
> >      this patch).
> >   2. Replace the remaining spi_write_then_read() call with
> >      spi_sync_transfer() and explain why rx_buf is cacheline-aligned.
> > - Drop the unrelated #include <linux/interrupt.h> reordering.
> > - Add the missing blank line after st->spi =3D spi_dev in probe.
>
> You ignored at least one of my comments. There is nothing in the above
> changelog about that. What's going on?
>
> P.S. I suggest you to limit use of AI.
>
> --
> With Best Regards,
> Andy Shevchenko
>
>
