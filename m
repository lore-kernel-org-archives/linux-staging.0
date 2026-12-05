Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796503929;
	b=m9lmqRLz6XnIMqjruJlXKUyUyRxlhq62nG+HHyB93K1ci7IPdpW+7ArYkzyr2EQPhAD0
	 yFs3e4Hl5O4KGfySCQQ1dF4vjkdCSAyjxaLc56ap1unvvHydp2bJ9BWVrMb6t7l/o1Psj
	 YRbm5152QpwKsglfOprFz4MYg6HTuNdra1x40TInU1O4VnWMF0puqsMhw2bdco4k7S8wE
	 TvaOb8S1rRjRmTmgWOuSvemITO0TG9/8/bTNW4kyPiUYmLM7quCTBvxv28De8xcbDQoQE
	 rFK0l54uOeMBNLvp16EeTAF0G+cqu4M9EOKW0sApDQhbrcWny0ShwllCBvqoSKPlsxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796503929;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=Qwlj3F5l1tBwTGBMygOZj2pCMGxPt2FD9/SUlv2PUHw=;
	b=WwIIjHYjuKM86WYATQ0qHyacEpWWbUkZ2GYdESPCn3qdAjfX8KgVAt+UGwmsLLm9AsfA
	 sMXhHTWqjbnOr/rW4ssUomIO3rVTYhHAFpfMIo/3K5o73pEutSNgkPp7vdLtp7X2qvnm1
	 xU/ioLlICwZOL5p/PYnSc1S8q0EX3xkwuiVKji4QuIlCWV8FT4pKbyTzark0mXs5xk1JV
	 8IWH4jlbF+BB4KxENr4tTJWrkNLEUJ6HLtsS7iVhVjbY1FrP2M4ESF/SVcqEfv+Byz5gx
	 0ILNldxLvFmOmpA//08um4jHb20Uh+KlA6lf2btdsE8CPb+XvK3A7YdPnjb2Wu8Co8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Snfxwlx0;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0233606A31F
	for <linux-staging@lists.linux.dev>; Sat,  5 Dec 2026 20:52:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0233606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Snfxwlx0
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-385c497bf94so5082066eec.1
        for <linux-staging@lists.linux.dev>; Sat, 05 Dec 2026 12:52:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796503928; x=1797108728; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qwlj3F5l1tBwTGBMygOZj2pCMGxPt2FD9/SUlv2PUHw=;
        b=Snfxwlx0gYiKfsw+q3J4fEzGQ73AD4lliazbsYaqML+4PERU7BZ7PHY8zQO7iv+WgZ
         5yrSG0oMuR84Oy9withuzGhmDkp27DOnHdwZIJ9+3ucThI7DgMnd1HqHCG0sOFzq17tR
         ARdKwpYUtaNlxTm1vhrRxG30zYGWHzSZCke2kv9NiHd00iY5UvMpP53CordC150x8nn7
         E9LgkQECxYUTqksyXTluV1jIkIWtFvR+D2Z1VdLaxi5/ziZvplxcfCInVZBMKHGEgnFI
         n/oBNQxY1vZG3gyYdt5mjt1tRzy6OdLDBeTa0VQXZMWz5Z8u2cSjX/Exkf5Pu8Xo0khj
         ynZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796503928; x=1797108728;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Qwlj3F5l1tBwTGBMygOZj2pCMGxPt2FD9/SUlv2PUHw=;
        b=nHjVShoyjZmql2HMPew0QkTPxidJTv36wV/TVgwRvQgDgmGsm9ZZdA/41b3f4S7d0t
         nsZsZ7uwvUQzOIIro7xTulCXVPfgw0K9CJwxXyIUJ37rTRwiueFJIKfoNpQoakXeIstO
         +txScOGmBD+NUdaqdk5dCUZy9MgFavAdTf6T5A8HWq2GFD87J4xJlRgf3K3g1kP2T0Nm
         uSy7l+P+D7Nj2hKp94i/FEHO1MDJ3ehSw0FewsxG1IrYA8wkvMz26d9hEdTP/Q2JM6Za
         /5Mq6dqfI/T3RbxcaPJ1hL/6bNb/RkZAptXvrOyh7LJ7EZc49aZeaFUARzzABAqxXuor
         DUxQ==
X-Forwarded-Encrypted: i=1; AL+hErH4HVYUBKWRVzUnJcwNd7KOlqPvU02Rp7ekbHVndDJ9z2guarnzrqipvkTX/pEtWUW89V+BhGjpgiOmmscV@lists.linux.dev
X-Gm-Message-State: AB4q+uGzOmj2hyyKvtTcdOa+8Sj1BtvMs0h0Ld9ZVO35Mo2foTNhWc4f
	DjHC9Rj5HVMaigsB6AH/l7y5wCgoR+YA5KjX6vEHQvNtlQlI5A0usogP
X-Gm-Gg: AZFdTZcDW/Z/ysTIFZRS3hUUKTUoTAe6Lslsydrj+rfYMPWXRTZokbL5bmgF+WONtfU
	Sc7RzVdO9P9M0dsu48f4mSvK+7vwFuusNC7ZKljJc+EPGv3EoT8uKyScGlVY+029zV3onDWgmTU
	TjeZyI2OW0p+wcz/dJuB3c2g4Sz0WiNlw5iJCamM+qTGdJR/5a8Oa1/pLbArrgb9Vbj5TzqUaJ8
	fvILpZTcA43M/JHhspo93hxLpuO7Du4nunt8iV+3hd/BCSQ3KGdF2qyUZUQBaeyANex6SKWkmPu
	iO/bRX4XvVkKL21JPFJp+RX+veFSfLPCBFyOxekRFN9PbJuJZV/Z6uCq8SvuYNJfnMwRIxFmZDF
	b9HtIUjMOltSAFGlv14jcwMDLmvXuolreRs/a64t/8UuLtTgWzVeB6T3iATgTFXJMDWY1VX8G5O
	SqHQ5LVzxTBTd5SG25B90/0bU+T6NEEUEtNXKACddgqAXxx4P9YAGca45Vdi57wp5+BbqsX7NXG
	LuVekQAh9LExGGTLSh5bmetqDJ/uR/wu4A/fM+32yKQvW7xLrged53bfe6eO8n5H21fM3KjAmMM
	kulN1AMYWi/8vu1ZSY9xmdq/yJ31U4+lhcKf/4LFwN8DtrPVaSCOWzc4ykRl6N596HjEQmbwuBU
	Iw2eVc/0ofMBOhrb+yCtZBrb7g3K+pO+gU7wff8bT2IXQzUA=
X-Received: by 2002:a05:7301:9e48:b0:386:98bf:c6c1 with SMTP id 5a478bee46e88-387521d242dmr8955974eec.26.1796503927690;
        Sat, 05 Dec 2026 12:52:07 -0800 (PST)
Received: from carmenere ([2804:1b3:a941:fda6:4666:a58c:a46d:64ab])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bc9fsm21562880eec.6.2026.12.05.12.52.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 12:52:07 -0800 (PST)
Date: Sat, 5 Dec 2026 17:52:04 -0300
From: Ellian Costa <elliancarlos@gmail.com>
To: =?utf-8?Q?Rare=C8=99-Mihai?= Vladu <vladurares@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	linux-staging@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] staging: octeon: replace printk_ratelimited() with
 net_ratelimit() helpers
Message-ID: <axR5FWdwwFdFggmi@carmenere>
References: <20261204160722.3749740-1-vladurares@gmail.com>
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261204160722.3749740-1-vladurares@gmail.com>

On Fri, Dec 04, 2026 at 04:07:22PM +0000, Rareș-Mihai Vladu wrote:
> Note that net_ratelimit() uses one shared ratelimit state for
> networking, instead of a separate state for each call site.

This means RX messages could use up the limit and hide a TX error
(and vice versa). Is that intended?
