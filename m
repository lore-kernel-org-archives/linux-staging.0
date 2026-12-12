Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797076957;
	b=FT32xdgqOT9T8WJ3naK8AnNGKqWLr+bBK/W1pQIn4qYokFvkjbvn5QSKFMQeBkXDkYNJ
	 6Tia7U+5F0vMxMa+aUWRKfYDWuJkl7JjIZAXegdHZ+Rk6aSmlqGqx2+yNSTaVDFrtCAjc
	 3yJpktSNxB/ByGIpwTV9ZHWNBnzZIluopFr4Uaa7kDXIrj/qfkSoaCSKFfLuNU1r50A71
	 tFeVbIociywowlvCDUldm9eJlfLvYglmr7ST/nQH0ykl2tRGXGNq7oTRh5PxjarrOVV9h
	 kpaJhueBO2Vsd6BA3yWomcozAR0JcvTT6b1Iw6fm57LVYKKxqQkzPxTuDJI24+0jDBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797076957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=YeKYZdNiwzb0wbO0CKQcOlQ5rp39/eRO4VhMeQQYFWA=;
	b=JcwsyNjV2ypWimS8NUYHHbYUvt4F8ElhCGYS6pag5sEXwmvGt70CxWLaCeVgBTpx298q
	 Qzz5HotaC7ktBvfWe50lmHvstKetg3/7QJ1jk9MnAgBihP/kefFdxPy6FnhDvHTHlEbhH
	 5y2fCpeweLmMA5B8NGtXtRYglMbFtgXNBc3rjDnF99TFdgS/8qR5VoNUCEVYmAZRbZa95
	 hv1EmY1nMiq6iuaUSmxrplU9fWM181ZQECnz1m6302eAzUzdnjN9zJKkEbwyCnlMRqagv
	 japSLOjoqXpH4lh2BzKQcYTBXGQuZ1dWTA/24o0CR+xairXHZpmCzPu6cI8g1veEPBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KkBsyzAv;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7D02606A325
	for <linux-staging@lists.linux.dev>; Sat, 12 Dec 2026 12:02:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7D02606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KkBsyzAv
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so14446215e9.1
        for <linux-staging@lists.linux.dev>; Sat, 12 Dec 2026 04:02:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797076955; x=1797681755; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YeKYZdNiwzb0wbO0CKQcOlQ5rp39/eRO4VhMeQQYFWA=;
        b=KkBsyzAv9s1vppgJS0tacY4kZeLCAbMWDxfgArCVJ23H6Qyf8429B4rrEJ6tC1FY7n
         trJhS7ysyWi09sgFomINtBgAiD55yw56RJly+jWr5P4wtrlsCv2M5mstFDHraNIdry35
         h6S/q6M2n2AG4J9sYsyxgQ8tJ7npq7WKbI6A0BBbeiKX02Qm0zglZIG9x9I/WoAlmDo5
         yoaRweiYn/KVqoPzBD+4Ulci7cgNGvl5BDQ0mkhLAdyK5p7ExcENGKVkux4b/EKrg3Gp
         N8YmdLF3+TK7px31HvmZD3pzCkh40YmLKpudBPSPwQUUu6gtUAGJuPIRQlMOpSKQAyXf
         zkeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797076955; x=1797681755;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YeKYZdNiwzb0wbO0CKQcOlQ5rp39/eRO4VhMeQQYFWA=;
        b=baHMYP8wRVaAYZu2to/9BxVtBp/ZZ6sUFPB770RvNW7WG1BcGJLeUJ/aU0pSdnY2WJ
         s3QS5lAfjFI7NiqBNIhhQFJDnoOo+dFMIykIVeAHafnZN47yK/RRrlLiBy22ZDHzSfBR
         hUtMRGtXzmIlr2BIyLtq3yt5rgx4hy32vnIqz+uWGkahWqTl5fbdu5ofGZCe2d59Zt0N
         HWkGkLgKfBZFJJTIWjFQlO67QjtLEQOY1XVGIRiJ9xZyXMshMgpu/z4m0QcJ7uWXJ3Cs
         h7SxIze7zaywQKZCiRpxhcx37+lvIpNwOxHjTFnw7GeU6wBK2hv47iIr0QdeJ6gcYqT9
         NXIw==
X-Forwarded-Encrypted: i=1; AL+hErFO2RFkClWdaVmrE0XlMHpLRSHsJSNSmMoA1hKYKanAAb0zEycU0I+maDXc5uz4PqlN6tTnoZzjNaEzDbJe@lists.linux.dev
X-Gm-Message-State: APuU4Z+twrFrWJAKuwt0QNPPGMqN/rId5OO/h9cMBRPkwKqSkBVImtTe
	knN49XtvifAQecqzb46D+ZR87PnlrTnYtiaVbZeYcEaVqOAu1pTLxrb0
X-Gm-Gg: AZFdTZedjYusuF5OmVAP+FGir0ZCxMOlBNm/8SGEBBYygNT+c5oMJgKNGJygN5pfeFr
	xCpKToEF8vDL8N7MulgsFu4C5bUusUdgyvBnc5fako3AUQCve/t4J9garZuChk8+kr+DEcyzHCH
	ovvdL+bx7UQB7lXfOdefKdhqgVgWw+JlyE8fLaUHicvYUQiSSZpVGIVnqLFm2WHMK4ZnBSPU29l
	hmkFMcbmKoy3gYaqjSCQkjAH2M0T0bdKBm3NnGA/+POfX3CNhpdLeFE8vIj7iChibvxZ74zTjSp
	a3XVMy2Xf8giY8DQiJfC9FONpb9nUo4R9jOE8Px9TKIXES4whmAeOtMgt97N9tjslXfu6fSBIju
	wenv7FS/AkfpBPiRZ1Dc0dC4PuP8Ek6u5gNZOJIKORbCWz39yAz5OAZSpdqJJJTgmZzZdUBqQn2
	3m6UV0J2e1t0Gcmg0Z7FNUVCSnvDT+Zwn6sfQGUsz8jjbtgaLMZykeDC/FsOsfi0iefDdlITnPg
	kBhREsC7cqYxbPob2nNsHe3mgBKlH2s0hMooW94t896m5q7NT2fVKNy6ihklinKcTwFxMMD8ym6
	pvYha7jCQxAznr3XqRCmp4HTsLs53Hr6U8A+wua6Z5jCajOQALEbfXtY92+8Vhdp/BH9j5OlNo7
	HHurcBjv3yDGoLvKPtc+FwiY1WHXci9t16l2XtzTjW7ma0PrDMLkvpt5J9L6Z8JvU7r0hBQ7AYl
	4pMnP4x34NsICn8m8=
X-Received: by 2002:a05:600d:11a:b0:4bc:2595:1cb5 with SMTP id 5b1f17b1804b1-4bc31980624mr36933555e9.13.1797076955159;
        Sat, 12 Dec 2026 04:02:35 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b75afsm11269767f8f.53.2026.12.12.04.02.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:02:34 -0800 (PST)
Date: Sat, 12 Dec 2026 15:02:31 +0300
From: Dan Carpenter <error27@gmail.com>
To: Zongqi Liu <13343032355@163.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Andy Shevchenko <andy@kernel.org>, linux-staging@lists.linux.dev,
	linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] staging: fbtft: fix unaligned access in
 define_fbtft_write_reg
Message-ID: <ax031yRS_s7ieMPw@stanley.mountain>
References: <20261211164659.491269-1-13343032355@163.com>
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211164659.491269-1-13343032355@163.com>

On Sat, Dec 12, 2026 at 12:46:59AM +0800, Zongqi Liu wrote:
> When 'startbyte' is enabled, the buffer pointer is advanced by one byte
> (buf = par->buf + 1). For 16-bit data types (e.g., u16), this results in
> an unaligned memory access when dereferencing the pointer.
> 
> On architectures with strict alignment requirements (such as ARM),
> this causes an alignment fault and a kernel panic.
> 
> Use put_unaligned() to safely write the data regardless of the pointer's
> alignment. The pointer arithmetic itself is left unchanged.
> 
> Signed-off-by: Zongqi Liu <13343032355@163.com>
> ---
> Changes in v1:
>   - Use put_unaligned() instead of direct pointer dereference for
>     potentially unaligned addresses.

I'm so confused by this patch.  It doesn't do anything except break the
build.

regards,
dan carpenter

