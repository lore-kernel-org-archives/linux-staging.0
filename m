Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225221;
	b=YvSvDcL8L/eh+wPW35oUpibm4SExmSx6mRhl0Oj3s61BIA0H3zOoGUH+q+15Zn4335xx
	 ohPloYKROWDp6aicLUzMlrcmina1cHaHgoIUBJHMl5MJMOa6DVIorhRLsYzBqRMYc/op6
	 afPeh2i/1u2eShkZK11lqwqHlQJDDiZLb/WU0E4Nh3jU/a1ut1mOfXu3B/8M/iPcyDIgJ
	 gJxtniFhhknl7OHfdAMRMWeuqpEpXOE3LwiPvZC2LHrK655oT5d2sYyRpDkejSU2ZDppx
	 PZJ+YCtFI2H0S2nuHohp5XpJ3nGKodZESdgSfJCbleoT7FFyUGHfjMxlLH7KsvnpazQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=7QjjZ/HsAzX2StKLbSZeRnaXg8Nf2KLcJ8KTBkN4qB8=;
	b=Z3tUPNSNe/wYcGVAxT511kD3ki7K86r20hR0zHR5pcWtl+m97d8c0BXSEdSVMFyZD4Fn
	 EwnvR0YrbrnRY7vRiboUl8A0b86oX8dtAfhA3PykYfqr7wCtBTtJAR5meEg4r3jsGt362
	 EKBobU+RlZQAP75RjGOS1vuDWvO6HFIJWTSDta3+M6HayFjMwQx/EC5v0fTY9T8XfYoJN
	 PG79+5iWs1HdmBh5fuNKiuU/uLK+c7pf/KQFkbUkuoKzenJVVuS6S/A9Zk9WeumwRCEUD
	 3oYeqXin2YOCAeL8TzUEhhYHBT2DEMjpVA3UqUmCJyzDjToKO5WQOyd0B4YZfAJ+CFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jEkBA1I4;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD4B2606A32A
	for <linux-staging@lists.linux.dev>; Wed,  2 Dec 2026 15:27:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD4B2606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jEkBA1I4
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a358881793so7069762f8f.0
        for <linux-staging@lists.linux.dev>; Wed, 02 Dec 2026 07:27:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796225219; x=1796830019; darn=lists.linux.dev;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7QjjZ/HsAzX2StKLbSZeRnaXg8Nf2KLcJ8KTBkN4qB8=;
        b=jEkBA1I4AXuKXtgu84/RPNkXzjPuaVll2EDN6kPbUtCNeygPrEdqdrQJMapNhYx9Ud
         /wy0HhRbBAMek0Ub0pOvdUTq9mvz8+00jpTft3aQplJsHX3q7uZ4ee2e/rJ7ymABRI8N
         2+nd/jnkdaNF8EQjvEyFMxEW1K/f6DtjRDMLtpk5GtLIOVzkZUzDdilQvG4eq6MXTMd5
         W3nfBBfwXvZKj87PEXjmrB4xcLlOKhggaoBs+jmD3iyuhakxxrC6zVv3Ldm5G6kYwjEL
         8WFOUY01KU0sNVNyOHeY3pNFRlITBWGWTW7XPk10XC/Q8XnSL3y8kltV4ZTCI0qQoC0F
         pKgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796225219; x=1796830019;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7QjjZ/HsAzX2StKLbSZeRnaXg8Nf2KLcJ8KTBkN4qB8=;
        b=TFXxqKFZE9xlPPBMOzHi7Re/7ssCh6tJvEZwPTlJJVxk86is+6IS/Sy4OX6j3P1crI
         7gez6GOSW3GC+YWfTn1bifNebBC8ywE9e5saAYr+/dYUBLQytL5/dA6M5hbRnuQ1wrj5
         TDgqcuytC+QbrpWwIFgPSaqLjB06MBKmsGPza92N13ypRJUK0+M5cysCBYLrFpZ+AYWY
         xjT5gVNRrzEWfJQAMG4G/2PDetM8wlQOVbPUhH0hCQR9Kteo2hMuVVAdN78WuiKWi9p8
         OiTlSdQDKrXe3ZbtTnM/wh8hbk8SqjITRNI+sngtqnFXjxddW5Vkn/+kKr76m1T2axJU
         Kc+w==
X-Forwarded-Encrypted: i=1; AL+hErFxAF4ILHyi6cCTo9U+UcqDsbp/HjyqSFqLm4ZOd/e/LlY/bN8g1CecoPTaZYZwON1ami55nEY+5+sOGZMF@lists.linux.dev
X-Gm-Message-State: APuU4Z9122ABvG5RKUnepnPWh4Q3Y1KdeZL0J2PIA0SeoJxagw4lFIH0
	3eLn12oc7+9JdbZQeniFFS53M/FJmlFXOdL5JeE16pcWvjXn4mjqi9EA
X-Gm-Gg: AZFdTZeqFuV54LOkQy+6mv0GfnZ7vP37V67+OIvcC3nF7e9AojItNdtHh2uSopwjzXK
	PEvYRYi0/RbdWYI73XlKlbYhXQxmRu5oodQKPAJFJDUII80K06QPRUZgGh/VFPQQOX4ZtSfuG1u
	efm8KOfw/D+LTlkObW9EzSHb/mAO+9EyLCi+Zn0OyUXuYx9xtkAMQIIgt1E+2VAo/rZPikH4+MR
	xjOS8Gvo/qJQa5l+Sl9r2FtYO2kcm7y/LRFN7cDOWtjnRuft4z6DWn2onqfETSsr92ir8xu+3dr
	mytd80jiUc0kvgh/MGhsGhEU727AR22wnTW4qyTpQv7QCoFXqb4SZWv8/UDj37thgQF1K/sMKfP
	K5ZrpR4A1c0eO8b1EnjGQj42HU/4CdAH35EFUmJVvuyvShdYvG7XZOeQ7rIT3+2KoXV6hzEtD1Q
	UcmpVaGO8BbfQBd43rLd8Txl6j1cnTWNYIz1vGjpd84FCUlchKl4SvCplwD7RMq77Pq1eoQjdTl
	3yRZit9YegGibIKyuu4+mz8F6jBqTQe76l29LqEdIbi/JocYBcixVXurYIlq5fQZBdIIejNeSg9
	9cX7xQNUKk+WhUZaZoA9wwdnlbkkzxYm4uDSaKscITxPDjggitjZFhGlUYkAOtuVVl4COCLlPSU
	VVm/x8fZEVZUaZQaG38WlLdKzbAGzws4AozHid9A1widELuHVfqv+5R+btP0Spbg0ZG1jz16Y44
	p3eqNc7vdwXuf5DXqz0sOYXOwPWlE2zJxtrGsIoKAgUwjfYsUJPAoNxWDpdbp/XsLHTdCCi0CRh
	FumgjybAN+8JA84vvKDeyjipfpacOkolWp+flgetl/omgffdqg9uTBXmR6iGwBV
X-Received: by 2002:a5d:5e85:0:b0:492:b5d9:f627 with SMTP id ffacd0b85a97d-4abb6eed70bmr71067351f8f.46.1796225218914;
        Wed, 02 Dec 2026 07:26:58 -0800 (PST)
Received: from jernej-laptop.localnet (77-38-48-93.dynamic.telemach.net. [77.38.48.93])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf61e8sm80646752f8f.11.2026.12.02.07.26.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:26:58 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Maxime Ripard <mripard@kernel.org>, Paul Kocialkowski <paulk@sys-base.io>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>,
 Hans Verkuil <hverkuil@kernel.org>, linux-media@vger.kernel.org,
 linux-staging@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org,
 Emmanuel Gil Peyrot <linkmauve@linkmauve.fr>,
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
 Dmitry Osipenko <dmitry.osipenko@collabora.com>,
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, stable@vger.kernel.org
Subject:
 Re: [PATCH 0/5] media: staging: cedrus: bound and check the bit reader setup
Date: Wed, 02 Dec 2026 16:26:57 +0100
Message-ID: <FAd1yRacTxWZWCQiF0QQjg@gmail.com>
In-Reply-To:
 <CAEy9hNXVgYK6gWCzrK5eh-_SX8Q-UyHkVn7RLEncGqUszBzJAA@mail.gmail.com>
References:
 <20261201-b4-cedrus-bitreader-v1-0-678ded51faf1@gmail.com>
 <KlrStotqSi2pajqlEaiobw@gmail.com>
 <CAEy9hNXVgYK6gWCzrK5eh-_SX8Q-UyHkVn7RLEncGqUszBzJAA@mail.gmail.com>
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Dne torek, 1. december 2026 ob 18:38:02 Srednjeevropski standardni =C4=8Das=
 je Arun Iyengar napisal(a):
> Hi Jernej,
>=20
> On Tue, Dec 1, 2026, Jernej =C5=A0krabec wrote:
> > Which part of stop sending patch series you didn't understand?
> >
> > Nothing of this will land in v7.4.
>=20
> I am looking through my e-mails (me, the actual person, not any LLM)
> and I am not seeing any such message in my inbox. If I missed this or
> I accidentally deleted this e-mail, my apologies - it was not
> intentional.
>=20
> If you would like this to be dropped, I can re-send later. There were
> also a few other things I was working on vetting; if you'd prefer I
> hold off on those too, no issues there.
>=20

https://lore.kernel.org/linux-sunxi/dc39a5fb6768ad667c79f004f3ff505ee12fa76=
0.camel@d-silva.org/T/#m679af3737f6ad2ce3ae21ba3f18ed3f349f0f888

Jernej

> Thank you,
> Arun
>=20




