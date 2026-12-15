Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797343002;
	b=0pZpjT9nSHcPs0Ig3WeSCVBdhbHVpgkBW0liZoJgewclWTAmbEQHMTO++14kERRkcwgw
	 ABHBCJ0ziNUOoi96yN3IDMxX29aZjVHyvqHksnlx911abL7CosB2OIo0PHM0HOqrp08gm
	 Cz447gIXkP0yW2G9CB+Dx5uTyONUDFr3di3xxqmqMx5T6PrgsfWepLB2klZTNaBGNsO/b
	 7K1NTu92bVDNIzA2rwoVQkPU61qMor66Mw18c/toHo4o/R+U2SbIQ71MGCc7N5ZwT7ShX
	 YA8kaixSqCuSxzkMNAtW8yq26xup5Usp1rmB3LXy0AI54Y1E0Iw2p9y6ksQKIrz28SA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uSKJENHnMAC2wpDpssC+QEwVWJWAIy0tpygCT+IccYs=;
	b=SSqLzf3MagW2ZW5xWQzngVvcWkC57k//NusMK4w8l5v8YZXL7kCuWjtJDQitejUUsZJm
	 7ZXsisdQTMsgTAj4D+LZFChH5vuliKikgCXCUmltk+CHeSPppyejO+5IKCB3uMcc8A73v
	 h7aN6nMpF811qLWTfiqfpWLiuI2OApQyWxNrJUd4CSBFsEZBZfDj0J1BHeTny1xxzbLIm
	 kKuszKCqqgq7ZxzQMI4adjNI8AkkDd1BqKWPVCaU81aznFHgF4lf1eeBRbfIuNK5GzsoI
	 7FU591T4f8uh53s7/scCNU4du7A8JY4u95Rwlz3n5oi4h8XdZntXiYC5dSMmeZxxkiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YSa9uVQI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52946606A321
	for <linux-staging@lists.linux.dev>; Tue, 15 Dec 2026 13:56:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52946606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YSa9uVQI
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b4d26094beso7836247b3.1
        for <linux-staging@lists.linux.dev>; Tue, 15 Dec 2026 05:56:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797343001; cv=none;
        d=google.com; s=arc-20260327;
        b=HA/nOBgzSCAJJXU5jXCvRKuQBVjmVpxYGze77Y0rQUQJ7ErrkQgVEmiM6n5TZgonyf
         0lueckrsaMW7pM2E1FWt58MIqpu8NTh7eiwNBdouAfGxw30FyKbcfuTiJWL1MN4+DGXc
         eLm/UBXzbk6G6hddpN5I+DV2qKG10i56rouB+nOlGer6aW/m7LxgYGLYlv/P6U3AXDpH
         1AXB+EZGfmtP59DfMbT3CbIHrvHz8WhK6gJNB9Dt4jW7FEWhHWcnZNfeNShbPLvy/2+c
         FSCDF69/5KJtZeQiispre0uiZhd56x8eOHfrq72IvRstUc0Up4ye5r3xFtWC0vWkAX2c
         0tEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uSKJENHnMAC2wpDpssC+QEwVWJWAIy0tpygCT+IccYs=;
        fh=STytnfiUjPRijSeINvfbx2EKhDNY+6W6v+K9EV7+d5A=;
        b=Ewkj3ZSaI5KSz4+bzkdek743ogLTwVH1thYYWO5OrNY1uYByQdL6OJFMvazQ96LR+u
         vPWWEmefXH9Fz5Ru3J7k6Ri/0vYCqQtOms6Xuasi0RU+OEXQ/CeeBBXc02b4QaGmoBDe
         Nv73KdBTAeyblIpXCsdFILkI2DgoaRtiDvlWNcbPss+kGUZkDsDB2KE1oXR31RcvgDMO
         19HLkDisgytp8CBcxQQLl7LU5Bt3U7qwaOvYxR7nlgNy1151mwLmCMklN2b753zQAwC7
         2tRVGFCt4H2zGsHDMIsjxDaD0xtlmQ1DPyIYd9DyIRKIK7KK7hIe4y1TEjvvsFT/7i/b
         3OPw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343001; x=1797947801; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uSKJENHnMAC2wpDpssC+QEwVWJWAIy0tpygCT+IccYs=;
        b=YSa9uVQIJdEFyGNKg6+3ylhNfL8ONEuB2MVLuKmVJTTWFKIsKrgjhL2EuZK1RSXFK0
         FrYYXnS1Xj7v/NHObbSbm2yLD4qo+oLRlzeywBU5JXGISwuisZdPpi3dFHF0uKn7cJTc
         bWrzQGSwDXPQodw/2dGEQoWwj6tdyY+/nCDxxE08JvpCe9O4X+o95h86IULXq4Q8kMGE
         BCQcEetLcmv1XBjOmJ8mDcRExO0feyFHjur9YB9J0tYwVCQLGCngtjAHiioEU35bNII3
         SxXaxEMHCKKO8DP9ghQTgqJsThShMf47beyG1aVDNqBhoOZ2SEzYBNvqLjNwuqQVBnJN
         v6cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343001; x=1797947801;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uSKJENHnMAC2wpDpssC+QEwVWJWAIy0tpygCT+IccYs=;
        b=rXjTT5JKUSv3b9B/thCbk+xQioOQO+wLgcdOVtNsvVQV5RctBghoJXKk5dZUHjnhYz
         jenBvWqSONRT79XeUHyp7J8pWBmhmAf+G1L46NvPp/CnIF910HDK5j+VRsYvbT0n05zT
         grWFKWAyh7xOABU4BwLlfYWntCTxpPllIOYL1O6Amd0SZ1f1Pug7qLCLevhG8w6PhYgv
         y69wQKpHeP6epmn8oSrrIbXguasDjEUW+1HOR/msSsifII/cuE0lhzuaVU0nOCPjp0Zb
         qtteWVRJrY0gh7F/Gi6KzsmQvDo0P+n5N1jJdhH+XKxnwVPUcSjx/VoNJ2MVn5DUw5k4
         7/HA==
X-Forwarded-Encrypted: i=1; AL+hErHnYdY9MvWXQTghyCMGnCAChQpXjUX9PFvvKwlLRc+kBt0zBf8S57CKQk7wj/qhUO64xDIFhS6NNd7auOM2@lists.linux.dev
X-Gm-Message-State: AB4q+uGeXdSUWKwRHifKJMyFKEuXj2hfra1BvDDSqnod2OXzsaUOyNZt
	SMhhIP6IRhtdyINtc7NpyCBCDpo0stGtD1ei/jCAaqjWRkue8psxFKTkBj7wOkR1ivQ7GWxwOmV
	NHgcna+nauu8a5zzlFEOOHnpOK513fpg=
X-Gm-Gg: AZFdTZd03oveYpQBaCbulnmGANgNRemF7Z++MpTXb2BySd1kji4Cs/6vyM+AvhipY6e
	dyZluHZ3qil/3jS3XeV6qobDUqljFrM2swiGtF8XnzvuvU7rb5pd3Jvfac4VyXftpcgE6eMXLAT
	Qi8qbdFdWYqaE1ddyGAemdN3eVdPTeO468BPgsIsBayxjIVIEFA/i0WQ4j6raalO7dFUEE7oJ6K
	LujiIga6085x5oWTot7eQYu5kNWrGNXPVR3xHSaGgTNFMInGUIfdH6OLG2fzBL1c7M4XL7WwUS2
	PIQLmpf2w0jTLCHywlN8R6IHJKyvCu97amVewqp9UmbqNItW3/fyz06kTCDHAMGk49WcVgZuA1x
	p8ZXvOL14W/T69a3evrXITIY/VsmU7cET1N4X6FPQ1GJfMbnCp9jy4vTXJQ==
X-Received: by 2002:a05:690c:447:b0:8b4:e51a:c4f7 with SMTP id
 00721157ae682-8b7a5552495mr9251847b3.60.1797343001062; Tue, 15 Dec 2026
 05:56:41 -0800 (PST)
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
 <20261215130347.3369-1-work.ashmitkumar@gmail.com> <ayFCjVtUqUwAv2_a@ashevche-desk.local>
In-Reply-To: <ayFCjVtUqUwAv2_a@ashevche-desk.local>
From: Ashmit Kumar <work.ashmitkumar@gmail.com>
Date: Tue, 15 Dec 2026 19:26:29 +0530
X-Gm-Features: Aa3M54qLSCbEY8Dd1nKgWgHgvEWw7S97RMVb4CwapoK2rxlcmHxA6b47vnyAx8s
Message-ID: <CAPDQrT_EOyO1YrhV__qQs8Ht0dQBJO+UASe=GRFQeuxNrWX7cA@mail.gmail.com>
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

I checked adt7316-i2c.c, adt7316-spi.c, and all chip->bus callers in
adt7316.c:

- adt7316.c only uses single-byte bus.read and bus.write (multi_read
  and multi_write are never called).
- I2C uses standard 8-bit reg / 8-bit val SMBus transfers, so
  regmap_init_i2c() fits cleanly.
- SPI doesn't fit standard regmap_init_spi() directly because writes
  prefix 0x90 ([0x90, reg, val]) and reads do a separate [0x90, reg]
  write before [0x91] + read (plus the 3x probe writes to switch from
  I2C to SPI mode). So SPI would need a custom regmap_bus with
  reg_read/reg_write callbacks and a DMA-safe buffer, though regmap's
  own lock would still replace the mutex and struct adt7316_bus.

Would you prefer I fix the stack-DMA bug first in v4 and then send
regmap conversion as a follow-up, or replace this series with a regmap
conversion?

regards,
Ashmit

On Tue, Dec 15, 2026 at 7:07=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
>
> On Tue, Dec 15, 2026 at 01:03:44PM +0000, Ashmit Kumar wrote:
> > This 2-patch v3 series fixes DMA-unsafe stack-allocated SPI buffers in
> > adt7316-spi.c and removes the remaining spi_write_then_read() call in
> > favor of a per-device DMA-safe buffer.
>
> Can the driver be converted to use regmap APIs (SPI and I2C)?
>
> --
> With Best Regards,
> Andy Shevchenko
>
>
