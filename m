Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617210;
	b=EpW9onXZTjlvzbQW/I5NOVRlYowvJgq0mjfZv7Oi7vBqm+GBo5hes4d1GBnMipBUy86/
	 joxeN5OPaNywe1ZxCISgxAOpaCZlycu9gmfS2AslB7ojqO/hKiXHU1NQN8YS5BAQ5GsUj
	 05Aa6vr5ILERD7QnHmtE0esALsm8YADVF1N4QVsDnaycTHwFxqngsscXm65mVtlqectVK
	 fRcWK0H88M0N9DU4iZoyabDh1AOO4lYTIIXUeGPeBdmQDbA1+6fVCSXcbEUlcrDBcOXr7
	 7SvJS+toNUzbQ4UEESqXTwFYVxGGGOxIEcnDk/FbBpcx/t2WhQhSTK66ABXnD3t31lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617210;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=YRnH/7OCVfOX9EyA//AYyIXaf64OdfKUBZCs0Yemwm8=;
	b=lWKj3D/dPYYqVcpuzUx4BDovrzt0us5k4/OQ8AOaspoIP97wbXERwq47W7eXnLndv+x2
	 n5QWirhFWptMQrAiCj0sEhhLW0R8oBfETyJ10U91Yw9vzONccXo4g4jgqgOrFTCGBy3l4
	 Q2zEWn2F6cvV1sSXwHNK3JUe5qsRYU4AE08imrnepsy7AqYc91lT1DyXZI1Hk0aMm5ONA
	 TjFpWTUYhOJH3NuYySaGwb/D7qh9Jzc7BjyGATi4CYIVOFvvCtywyUdO0fy1FZMJbVufl
	 XbI6U7OTY/8xPbDdFsck4OATl//KMHm5C2eFnG8nhCHpTcLKlMOkrcK/g2Fl4RRJF4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f2NMDNY0;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80F83606A332
	for <linux-staging@lists.linux.dev>; Mon,  7 Dec 2026 04:20:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80F83606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f2NMDNY0
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso162534c88.1
        for <linux-staging@lists.linux.dev>; Sun, 06 Dec 2026 20:20:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796617210; x=1797222010; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YRnH/7OCVfOX9EyA//AYyIXaf64OdfKUBZCs0Yemwm8=;
        b=f2NMDNY0FlPVMG3kUNwMxSJ/B5nvQZYFgVT45UAif4hHzLxZnY4DYXXqXcEfKKRpfC
         cdG7O1Ugrx1SH3X2NQc92VieXeoAcSXLIqXRz7XwS/RTeyXw2xE/DgoZu5BiI7C+EodO
         LhnYH42U0dbGV8lnRw38MS8lPO0xyP9uqYd6g9txmRy9k5z/O1sdKq8uxH43VZMzHYPf
         AybhI1A2HDjgY9lbQMSbYdy5dq+sqauSc4EwGFMzW2hebNMwlNA7Tia+pry1MXUtAkWK
         nVAgapY6b+1H+ge5lO6YyfPjUVXwv0rqNQOI/v2wrL/RbcKzdWbjfPMpSTAiiCnFxLQK
         vYCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796617210; x=1797222010;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YRnH/7OCVfOX9EyA//AYyIXaf64OdfKUBZCs0Yemwm8=;
        b=b8g9tG3g2H42wyxFQ+Po8w5oGaCVpO+MNHRoFrW7B0cZObLcB18zEQTNQ9xxNgOaQe
         2sSNJjWOiBLS9vOebdk2yULtcoWhTXuaht2LZu5Sh+Wea85xIl+ucZ9S7EHgKQ1jZbOo
         mU4X8KMVAfzZ4JLZ/kj7ZwG9NZQc2+IP3gDxzGZj/SAtz/XN5hNOqCsU2iWFX9B5XxM5
         sEOX5FQiBOGrWW48+mB595A5EwEvicQ7G5VN46KLVqfsaPkDXNykMnN2p99W/LLaT3OU
         KRil2uBVDGaNuggShL2SUB48vIYQxhK8Fc+RoZVPSVCuzHVOW6nHahnK8FEJUPYFJ0Tj
         0d2g==
X-Forwarded-Encrypted: i=1; AL+hErHp3tbTwVkK1gspq0fGppUe5sKwSVZQ+D1F3VjWarS3M9G/0HglQEp9CpqsVCtcJZK4d+liNN0rrvQU3eT+@lists.linux.dev
X-Gm-Message-State: APuU4Z9AIq83T2+wW0WzFhDBGk6yqWJjjFpSDGETyDhAGhm8vaBk6+n+
	vNPGfVqFjp3xExyerPg3oKfNAKGZOFsZdrEGQn92qEVKDzjnZnMJpNVS
X-Gm-Gg: AZFdTZcfW7TzX9ZAbEelN7x39yzK9/cQlc8g9S26m0mDiXsx3C0Kay6fF0cjzMjywhI
	rp/8fwiK/iA2s+KfDMkU2TlVLBdq/bqOcIkXO9j9tnSSA9U3dMel0um3XHQoMIzT8oHOHdmu04Q
	HELYW2PGnPAZy9QtDBcbWA06JsQKBj79j9O/SjKuxlTyStoNiKZcsbX9sKGLPpISGY51pTQJGTA
	7GU0+KX3gSdlNKlWXlRgo7xJq1i27F+0/I1SlVcKjyW6mWVbldG2un18MrmAtSeXNzvfcLd5vyC
	BlgT+vuC9v3eBVmNBRASOAhyrC/klbhlmOM/xl11Zeb6fQ/f+4KoQa9zQtTNHtsFR6enUsbktWh
	Y2y4nv2u6v+t7nJyoH5i0psxRNXKliREN+mb+QWD7x0uE7yzXBeNEFcAMgtaA/+BtYr552R3FsT
	cknEYriiFaDdSUMGBv6izLZDM9l3/jHNRZ8yvwDqVoY5Hmd0NxOkxyT152Ap1WYWBlZjlKaxd5H
	iZ27fQDkyfRj73FCN5GN/abo95N/WX9cXK9r5jg1B0zlzw3ezXzkBXlffU7JZU6Tfdsqv04wM+S
	mwvmWUK8Xxd1jMLhhBEsiRiVkBUB2hSqAxWuHbWuKWdfrjKV0NfSbmlEUHGFmb835huOGO5Lfft
	saw8IoMb8pHk5mn8lghHUn0EMzgV2hvkZSowqu+auujkeras=
X-Received: by 2002:a05:7022:ea8d:b0:1b5:b312:1a59 with SMTP id a92af1059eb24-1b5d7102095mr9725508c88.30.1796617209475;
        Sun, 06 Dec 2026 20:20:09 -0800 (PST)
Received: from carmenere ([2804:1b3:a942:433b:579a:3158:e545:ed2b])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6323d8esm35355556c88.0.2026.12.06.20.20.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:20:09 -0800 (PST)
Date: Mon, 7 Dec 2026 01:20:06 -0300
From: Ellian Costa <elliancarlos@gmail.com>
To: Antonio Arias <antonio.arias@gmail.com>
Cc: Sudip Mukherjee <sudipm.mukherjee@gmail.com>, 
	Teddy Wang <teddy.wang@siliconmotion.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	linux-fbdev@vger.kernel.org, linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: sm750fb: remove unused v_cursor field
Message-ID: <axYwBFxwKKtHABwJ@carmenere>
References: <20261206211226.40162-1-antonio.arias@gmail.com>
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
In-Reply-To: <20261206211226.40162-1-antonio.arias@gmail.com>

On Sun, Dec 06, 2026 at 09:11:59PM +0000, Antonio Arias wrote:
> Compile-tested only; no SM750 hardware available.
> 
> I am working on my first contribution, I appreciate any feedback, thanks!

I git grepped the whole tree for v_cursor before the patch and its only
occurrence was the declaration, so the field was never read or written.
This also matches a0410d5bd11b ("staging: sm750fb: remove unused struct
fields"), which removed similar fields from the same struct.

Reviewed-by: Ellian Costa <elliancarlos@gmail.com>
