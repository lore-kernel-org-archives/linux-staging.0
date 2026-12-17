Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797483290;
	b=rmsewy0DKWarXvgLaCULXpj2fFqrDjS/jH6INubAvFJ+VZtVO7GAvBfnHD96CXg8sd/d
	 6+7NgZYeb1GKgl8g2qQkbheI2zHCCeKqJJ97tZsNw4cdvGs7a3JAxXeiDjSdwE22cv/N+
	 etpLnQPSTVDjSzeBLaIYgPik3tT5lwmXFbz9vPYoIRitUNXYVsTkF5EJr90xifUZguvcl
	 nwRdF9RvFse4VsWTo+TBHb9ruaW0JVU0cEgEU7TFuOaFmBNB0Cins1Jci8Our7er5bzF/
	 QqaSnx7XsVzGBF/bQltOllRS8gdBzyUsTUuuFXJMqWOcUaCi08WdycQlBFDBU/EeHdQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797483290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=D3P36QCF7IsvtiUGlQpf742StMwh9IgY5IVrRCzodCw=;
	b=B1PGBclvrsNfVbChULR+ITDzTI/25rF1ROlpWMkOMXCPLhO0bTTU9K/YqHt3lmObyynn
	 oMaaPSThNGx48VFC3XdjkUaIbutprwiJTXK20LOdfUSKlRst22DyoomSoNgT1mOpd3R0K
	 nFkfoDuNy6rlChZNMyVYUXtjezMar4JXJPIy09CU1JXHJS1I9dAdPgc2/2NSwgPXhs5af
	 9z8Vrkmm7/AWrqrdzyrsyCBZ/Ll27pTOWjf+wVVaCva4j9lYLesy6ybS2IDuocBdrjNYC
	 xcU7VHtP4nEXu8kfQ+dGKhBWaGDCgDbV4jJTk5AVk+GHBKytRSgMnv9Wg/YdM2YLgnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fT0/5QJp";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4035D606A31D
	for <linux-staging@lists.linux.dev>; Thu, 17 Dec 2026 04:54:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4035D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fT0/5QJp
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-68081eb31cfso254655d50.0
        for <linux-staging@lists.linux.dev>; Wed, 16 Dec 2026 20:54:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797483289; cv=none;
        d=google.com; s=arc-20260327;
        b=Gu5WrZSezeBkflbIJUnMRMU1/N8FxIRzunAbrd4smgJgfs3ONSMGzsCK/gr8nKwW7m
         XpxTbQtJQAKRZds2D9SZ8bSGS6sVqje4QTG2glA3u89KiOlQNPTWsgbiK3phbn/mDSTV
         6mR2/HdZH3kLtgdNiz5WuB8ePHiH56f+b8yL8qLEDE61gcMvc0wsuhkCV6hVHslcgPlu
         DdD7HJE29gO3+jleVO47tW5kWyc6aRki+XyRyW4qu16XvT/KTUaEIr1eqcdFyDidpwp8
         c2Py5IePU0zvNC2pB4tGVFFZSsrpk6tYdPxBteyDYqPcGsn6FkWp4FsGJW37h6dsmNPq
         UJPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=D3P36QCF7IsvtiUGlQpf742StMwh9IgY5IVrRCzodCw=;
        fh=nmMcI+pxmih2lH6uUz3OPyT1pY1NLKefqPJ/nm/PNX0=;
        b=BuTrfCV4Xw9XwiMVDR3iiVg2rKMc3jyubKYLILAtWSHHrrQeTtsqWJKDjCc/u+vOia
         rQFAifQ5CQsp8qOIYNbmR7h07CJHPBhod96DymJ7J9aXTFXVPQrz531KJd7Bxn0RJL8U
         opQtY2qeXa3WdlD1GG2NSr7HxQ6WWx7+tBKt3qTOkLiauFMdLnaKC+YTiLXi0MupQjII
         sc8SPLf4dlRKgGPlh3hslPmiiSp94QMioNNwmtHTnMkt24znwdo8QsZA6kcRoatbdC43
         i1PaUX5sKYO/2y7YmDTo7kUB9mixM5Mvnj8Ms/0mih3jW7z4E3uqd3hXvjeTdtf6lSEZ
         hRGw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797483289; x=1798088089; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D3P36QCF7IsvtiUGlQpf742StMwh9IgY5IVrRCzodCw=;
        b=fT0/5QJp1LWnh81lJz37KSEEOe9MS5rngfLk7bK/OjDyQWyme92hfbnjGJ1+ROiGSn
         7B0v8gyIwbXSqHvfOvfD0pd9jk+KVYDFGFxWAFvxCnSgFeOoaWBU14dqnlwqS1LQGXZE
         AKPy0vPDoDzuByBCNB2hN5xLvjbBSEuDT9GVDEzCwJN1h7hjNZo4Uq5YEPAGYVgI5rZD
         TGb6p7pzXUcqKSfi+jkDKIW9SzD30ugm7DRVD7ikgE/CspiuGSro7KE/xm170DWmnAV4
         JrmZ/bQcYU1hJwR7BPWMulfxgQbOUn4G1tpsVQhBJG6Mea4werJM0DQsmXrNyabSoDH7
         r8Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797483289; x=1798088089;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=D3P36QCF7IsvtiUGlQpf742StMwh9IgY5IVrRCzodCw=;
        b=E3XOhjflJWMSdiNCA9sGvIua2ByVQfR58x+Yx2t1Mrck9kY9z0blU1a428SRmw4NJ0
         xWfEQbWUg9iJtwaW1ROvHlHgh5isIdBvHI3804dqpNMIk75j/7p9yN17znHljIQz3/l9
         1qa5EiykuuwCDI6kX6yYu0HvqwXKvNJTlpAxXuIEL7VnfC9S5jMTy72FMsb6E8yxJGTk
         WEvTcgEyRuZcx6T3RwZ/nzjZGdg7yTXM4RNa8lKRqGMBq40Wvd2w0I4s4KaWzitUB5az
         VnydnifMPHbGFQvCM5yF8D7KsWYEh+OhkKLVw48J4Vf+UoJVpC3SRtZ/LyRARbgEZmiC
         xyRA==
X-Forwarded-Encrypted: i=1; AL+hErGnAbq9vF2sT5llCXgZitD8ikTetOAyyZDXwI0ziKxCbqKOTuHVAbZ9wVt92iQ0gbEpjercxy8LJHwMfFWN@lists.linux.dev
X-Gm-Message-State: AB4q+uETofdXqk1EIwNy55Ca7UQeFQGuq/I/xWSNqR7gpo/7m2/R59Og
	Mc736AmVzdoINXC9SAmc6a5NAnnLxBSPdPVxYmkZMcCEcB/WkWWbtTiVM2EQj0Adnu7g8kAA152
	lRXS5yIE6L74JkkyMahrgnOwRViHIrQU=
X-Gm-Gg: AZFdTZfYyFX1bf2gcRmKSRsJtomBAYIFeNUggvBJJGBQ9ra9GfMfK899Gpr39n7V2b7
	ymLD51QzSGsutOv18gx3fzN/q8cwmhBGPPeUqOaS88iKZL42JyWOsc/PTcDcvInIfplmFA/redX
	b+9T4jXCJDI4KKIoOnpoken41ZCIiy9uAfYc8kgbl37kpSsBCbUgP1K1/VZ2tOOLPtnNIqpAS6p
	jP4BgeyWb/3+gYBLxxoTxsh+LGBiCvbibZnLNdw1POdtd3++NNdLwhtAZBdUHjBvIiz9IFHDeIk
	aOzldOGPWfUbO4n0Zhq5XMMzC+Hr63LbSPTlNKn/R8nhzlDYPGCILas9nPvPxspuJm/s6wqvCAk
	0nVDq5ide3hF3ydmluNoncymb52mcQeUs/ObpI5a+/GhamynlDiWoR8/fngNxQgn54ti2eoIKMb
	9rnvVU8rE9kHQ2nfPNw4dCAs+gIfFvQVCM0EhZR6lZid7RKUxKagQwT4P6UnxGbgx5VKrjJA==
X-Received: by 2002:a05:690e:d53:b0:680:6002:1846 with SMTP id
 956f58d0204a3-680bd37aecdmr187385d50.14.1797483289422; Wed, 16 Dec 2026
 20:54:49 -0800 (PST)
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
 <20261214145256.196744-8-punnaysharma805@gmail.com> <ayA35ClxKHON8i82@ashevche-desk.local>
In-Reply-To: <ayA35ClxKHON8i82@ashevche-desk.local>
From: Punnay Sharma <punnaysharma805@gmail.com>
Date: Thu, 17 Dec 2026 10:24:37 +0530
X-Gm-Features: Aa3M54qLoIksakxpUJp1LZqsNvpVQvaUWWWjXkwu0D06H97KYEV0qb1_6D99Yrc
Message-ID: <CANw-i3k7bPwE1dYvC66aVx6harvNBy8o8jQw82rf4EuHFsVn6A@mail.gmail.com>
Subject: Re: [PATCH v4 7/8] staging: iio: impedance-analyzer: ad5933: use x2
 for 1023 settling cycles
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Jonathan Cameron <jic23@kernel.org>, Michael Hennerich <Michael.Hennerich@analog.com>, 
	=?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	David Lechner <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-iio@vger.kernel.org, 
	linux-staging@lists.linux.dev, linux@analog.com, 
	Marcelo Schmitt <marcelo.schmitt1@gmail.com>
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 14, 2026 at 08:39:32PM +0200, Andy Shevchenko wrote:
> > val = clamp(val, 0, 0x7FC);
>
> What about this? Shouldn't this be also modified for the consistency to a
> higher value, id est 2047?

Yeah, right, makes sense. I'll bump it to 2047 in this patch in v5, so
x1, x2 and x4 cover 0-511, 512-1023 and 1024-2047. 2045 to 2047 still
end up as 2044 cycles anyway, so nothing else changes.
