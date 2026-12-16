Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797434618;
	b=ues61w4DMQR+FWRGdtk0nZ8R12dErDIIuZkfutsdgl21ndzuJOheB6aWp+z5mX6nvKk6
	 jU4RYyPpmu2E0XLkvMw15ko9HmQLUcQOClK9JpPu/z43OK0vu/29CUbvLfn/n+uA8Emln
	 0f5ch2DKnyENnQbGwllfo0m9sPHCXWlIrY8e/Kjf63zL7kS6YSR+p8BruF3NpfUsw3669
	 yI9Sg+pDEl0+4DQu0wiliztIWhRImyz9c/1q04rjveNvPHzCLrJQkpyZwwpXdVFHSrokd
	 FUtDCyaN+R80zB4UtPk97k0vl/5yNSG40JlN/MqO9tSBZKyEoZg2eakkwlyRzq5W6JQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9it2eXhl2uCANJLfzmmi8C7HEPNRxpqQDvMkRq8o9tE=;
	b=WBg1enx6n37awSygbRAH9fob3EvB8YQYkXLEdUTgVULnItK9bMn3uufKt6NcGrnA7QgB
	 1MKwRE5RvdL02p7eno53yVvDX8OZRAXx83HGNZjgkX4MJGrg4NQq/wPtLjiM/yvIz080Y
	 owAn2YEqihuuPSfXeitlckWmdlfb4F/YDTHU0QqXg8igtDwADxZCpTuyHQ7H/q4ps0zFU
	 42rrfU6hEG+ye5gOOnGbjAfXr+7mhbFsjNBh8NwMFDZPXnmwt2SOuQYhmzLM7fpNjlLrZ
	 ZiLrZ2aaEL5t54B9RTopAgVOf0+umlTQu2JY8XDjbpmq4pO88tVYczMG3utMp9C98Mw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OOoYDj2Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AED5606A322
	for <linux-staging@lists.linux.dev>; Wed, 16 Dec 2026 15:23:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AED5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OOoYDj2Y
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-67db763cec7so1839515d50.1
        for <linux-staging@lists.linux.dev>; Wed, 16 Dec 2026 07:23:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797434617; cv=none;
        d=google.com; s=arc-20260327;
        b=igL8hRptpdap9xHKuJhK8y6+j2z/2YvcHMy6TTHYarA7+1wuZa/iT6qNZneToQ49w5
         yhey7YZLUK1K+UvAxo85a/BCzAWmwV+KX6g8mdsxmpDSPdqPoWYY2BE+i/DnbZ9l4wTO
         rmbeweenqeHRhXVcbdJCl2b6ijs6BPHosEEYVpjev2vEIRZPMExVsDUKdPaoQI5d4KbR
         z6csaj+f8yhz1MhFS+PnjiiHb1TkAiEoznUjn25+PoyOtKLiLteVBWWmfXZnZxpnlH+k
         K2yJ/Mm6F7FZDhUJcRbvQONrUoMqoFp8ViJpdI1BqIUrS/zHvOnokri1CQQKzjL0Xhmm
         AMsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9it2eXhl2uCANJLfzmmi8C7HEPNRxpqQDvMkRq8o9tE=;
        fh=Ftyfr2dDYcoNnoVfIpyIZIbWqpdDQ0x6xV0BLYZl96o=;
        b=XMZZUDdQQKqXVG7fzhGtYCWyuga3wZGkAcmPo2ziczavxvcvu3+Syg8v0uhmacpLQU
         qd9v5mnQjPlEOmmOUi+QHQz/tKv6tjWdqnIwiRqimqGKA1w7EnFOix7vsYl1ryVefXYL
         iI0F+CcSwf543mtaQW9EFhuWX+QulhbZNPvAgquYRkilHfTiuXds2o/4ZJwhqJBZpXhR
         AGRruQbdDQBSdS+8/vPmW5RSCiSDCt8+xsfrFT36/r6r2sbnJrWgJLZmaha3ROIcfGF3
         pYFKyn6ncP3ZtCcrO2QewuPcXOiVQ+s0PxbftGmuGU0nERoyXy5xyyoDUWMyfi8mdVhF
         EBmQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797434617; x=1798039417; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9it2eXhl2uCANJLfzmmi8C7HEPNRxpqQDvMkRq8o9tE=;
        b=OOoYDj2YOZq89x8+fHyUPGPRrlWG6JDd4JMzSjjFNbMK8qFkz3t4ukfI4kTWvMfslM
         rnPXS/50MUvo/wvIgmT0JQPgiUWcc2F9ubITa2CmkkCQ/HvF5oXZ9wuXGtT6YM7yNC5Y
         S5IG/Hsc+xpf8Zfj9cAafvwxNQu3xvxlDgli0oKa6tj8vCv0Y3L2jfrsmoSmnSL2p66g
         6ut1RnmfOZAvYCzJTezbwEbafnMl9U3rGEwaSD4NJZ7u6aGJU5KNjYncFe+VIbvP2q24
         CrHXdsinnB+LQrjVwZXnoFQywSHXSL/G6gro5BUrA2B3ge/EY58guZ8soam6w9u9ZbLY
         YgaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797434617; x=1798039417;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9it2eXhl2uCANJLfzmmi8C7HEPNRxpqQDvMkRq8o9tE=;
        b=zjF0eyqeXdWSFhMEnoPtpuwzV6DHFQJHu71U+tz1Iks//0eXaIIg8USdc7pfN4MdgD
         YsT7SzqRDRRmNfMcsh5ip5L9g7dMB4b/iLB0T8kWGVGe0HLOQpQupdmS8cbToeR8UII6
         uhT0KyI4ScWHF5LrucvQoDnKSSxSDfJiDGmVpVAxF0x0hqOYMekU+Wc4SIid94Ww/mWD
         rh18gh0mRnxaqpOZrbnxMHgOi9ZA2s/Bh0AekAw7g7q9U3XBgQKR8Gc9kZRUMH3dK8WN
         AEF50I56WZWtGFQwxtqNTPgPU1aJKXDvUWBBld40pqpMZMxWRVImHLYZYuwYny7NcVta
         mfHg==
X-Forwarded-Encrypted: i=1; AL+hErFyX+QiNuSYN1HqHqS2/F9UAlAnA+sjNfxZ344qdDdmrdfNTpvOJ9heJ9URrZhEwC5bWkS2pUyZ5EaltjLU@lists.linux.dev
X-Gm-Message-State: AB4q+uHHHkgFO1Bg3hNJMvw+6KD/m1WJfSVbInVnmioVv+19zZzAyVKl
	uOZPAO6MAvq0Kxq6HHlpjk1152kXUI/NxVJwEr2FXqM7hmSzb/+F2M5j/qJJd3pD1EH29+bZ1W0
	XFbLHu63xHaQ4C+IQFXtrHjQxKoTunMU=
X-Gm-Gg: AZFdTZf2eMqQifZOrVVjkK3YDIPcHtAnXj+o7/r4z4znrYPlYNHzF3AMj4p/Hi8awUE
	fmB+mwweTFOhhLAi8SSltQSqagtxBNbsZZaGsB/3B/sHK3XmngK2MkGnOpPPUpS5JlQ6cy6GSbv
	LeVz6sb6Gc4gx/8CWMnjOM8IokEn/YTS9D9e+wN7msckqBYAEI8DamJqrmQ2rpMbUZSTMYJAViB
	L44z4cCbZ4aHE82MWy79q+ozUm04hqipsrcR9Xxz5fLIV/hfz/4SCqRP5kG5Lpok2oXVuM+7Ubj
	IQT8RIhpcxIKvgBdepx34jPj7OOyk2VTRBKVzZQtQW6dk/giR6G6nMWA45u3Vf8bB9gHlYBRbfI
	hoJP9mElqWHHPfU6SYeqPZwk5XRAtp1GI6oLGT4e2c32CCDhK38dD6HoXy7YTsssyk5ka55la2S
	ToPJWnQ2bDYrJAPFRmeDQJRxc+bazZ0NkK6XJ+qj7E8gqbJm4zS1uldZ7GSBCU3Kt0jdpggjO5R
	/mcYFBnBDxzufCC6qlfvaoy7vw0PMqfgCwPvxLrbOh9+3/ojnETE2JeZSposH9ZUZCJEyn+YIIS
	kFXlQx4=
X-Received: by 2002:a53:db04:0:b0:67c:2488:b2de with SMTP id
 956f58d0204a3-680a3df25a8mr1077563d50.3.1797434617464; Wed, 16 Dec 2026
 07:23:37 -0800 (PST)
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261216132522.10586-1-anandajiths2006@gmail.com>
In-Reply-To: <20261216132522.10586-1-anandajiths2006@gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Wed, 16 Dec 2026 17:23:00 +0200
X-Gm-Features: Aa3M54rrMpyHU2WHRTCdfHRLsooXD8JuZE4bU5bu7w65dntitl6N5rjCMu0BCY4
Message-ID: <CAHp75VeBvXj-k10RMCJfWrHZJjW2hZC9oezHp6TrqMMca_SSqw@mail.gmail.com>
Subject: Re: [PATCH] media: atomisp: Remove unused version header
To: AnandajithS <anandajiths2006@gmail.com>
Cc: hansg@kernel.org, mchehab@kernel.org, sakari.ailus@linux.intel.com, 
	andy@kernel.org, gregkh@linuxfoundation.org, linux-media@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-staging@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 3:26=E2=80=AFPM AnandajithS <anandajiths2006@gmail.=
com> wrote:
>
> Remove the unused version.h header and its include from hive_types.h

MIssing period at the end of the line.

Otherwise pretty good finding!
Reviewed-by: Andy Shevchenko <andy@kernel.org>

--=20
With Best Regards,
Andy Shevchenko
