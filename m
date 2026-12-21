Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797844497;
	b=gr0wod4Sb3atswSsqLTg1RCu+p8uJC58JrUZQ1etaX1z/rY4+4fqVNvwzT90KPIVQr4T
	 S1NSkemofyk3VDba7hL+M1cfmmG2H3AgnYYMIXxV39Zm8SybILRlyHe5UNA6flinUnRvT
	 97t6iNTzC5N9bSxSLWn3SF1Z6VEw43I6dY/qfn8jWywvhXPhNvAYFT0m00Y4uasvqwqju
	 S0t1fvsSHSeYRzh3DwwzDGiyjssdWnLngk+SuDxvK4lL8w3z5rDqiiRIEk845SpL974Eo
	 GE3ZiR2STR5ZJVoBDiq4euhyEXAraIyqvTdsvT09XZRVcdn0idLiJ1LzZitRJQF6NEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=8NoYAwhnzq4xL7srH3UR6S+hgINz7zSzAvYWiYnG6E0=;
	b=X9xQlcc53Iqe86vKbh16bc3Kt3+qAnBw718sGZFVT8sOgGgjNbKzW2Z1yhGATWD7Rsfi
	 txgBMPDmJcbFRYRBEcCkT5puJTNFGF+T5n/TUv6c6G869P5EnMwH/sIYoVhRZolijVtDk
	 C85CtBqzOnjZDSfTefBuYXJipEcIrsuBsENjXoCydVRnM+oJDV+isQaD3J8na7rT/dgD1
	 pxkOA8i9K2OYJSSfSox1OShsNYIAkZKD1t9Pifz9eyerMRgqlhbJ/bzEqwUrKSlnybQ91
	 G8ovs2cZ0Q0oW7PCKjWZjnXtpYo3uE5aJsCo8Kaz9ubL7wBLX0glrB3LmHxgzR7PA6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bnq86E5g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EC08606A338
	for <linux-staging@lists.linux.dev>; Mon, 21 Dec 2026 09:14:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EC08606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bnq86E5g
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94c91e29ebaso557358985a.0
        for <linux-staging@lists.linux.dev>; Mon, 21 Dec 2026 01:14:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797844496; cv=none;
        d=google.com; s=arc-20260327;
        b=LuLH7laYLjRX33WR4edgxlu9U+YjQhwo+JQRWzslNhcIuTwRdNukMaXrCFtflNFD6r
         suCzuc4MAmyAagpbvCLVkHOD43FDx6/1Y60nhjt+fa52QJFmXvcR7eF+/PZfk7VgOzZs
         5WYYFr7qWVsE0Bc6f89owe1rA2hC/qa3HnS6CT3d8VSadkjtoWQVhgPgBWJZ9Yob10VK
         dE3pJqPLMuN7FmLuoYmjghDM7c/L/IW3Wj2K01IdLz+PghWLlqyidK3WxMuMyIAuVF0N
         hRlE3jdE28sGucNX8wepzSFYXtPbbV5X43YgTZyTXKV2rzbViwdAlx7hfg9LyOO0euI9
         8S7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=8NoYAwhnzq4xL7srH3UR6S+hgINz7zSzAvYWiYnG6E0=;
        fh=XI7QlTesPyhQDcUNBdE00sc11PAQv76X0NWKSdZqxv8=;
        b=bcGAtjRzne3MI7EZSqm4Sbhmke4yEHh1qWuy7MjLI27Wx5+Zo1Zp5y/NBVzvSXB65H
         y6DEe9IMNHAo1M7yv8VukNpjtM2NN2WyTaDLd+l6K4GzDwDQWysypatk9tjR9YOhfuUF
         XzcRmuKbaCZX4+Wegy/u+foUgnobtgikG/Ca38F63+o7aVH9DJX28HhBjqNth1rjVvNb
         B62dAF2U5DU8Nk6alqZsmqeUyzbbbLfspr5pgexZDb+Xe/GpkZNwJHzYhRTlutyEVv5b
         4ZYyxWSvvxpHsw+1KazjEAxqRkf0g0f0S+zX1mYneQPp+HFXMRrBujxaICdvnl65Y8e+
         6V1g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797844496; x=1798449296; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8NoYAwhnzq4xL7srH3UR6S+hgINz7zSzAvYWiYnG6E0=;
        b=bnq86E5gj/Gl7XRSfe+jlIM0wABwbWqyrkUJvI+gJx2fcTvJotH7td2+pevNb7rlsX
         gLEiOb4/MMAbuQvr5nJpQs+H2emGdLr1vSDBfL6s1UGLke/5Urciynp1LxNJ/KxMnI5J
         WftrLxRYNduIiF1qQQWpFF5rEjVw+9i1LY0eBIOL7+ja89pUgI75b98NWQIDWuVwPy9Q
         pYWlEa0Ja5QlPigaiUe5u+T6m63Tj4VJnbQ5wt6OsiCUqKAWpwFIL7RtrDPItxuK2YnB
         +RcAyzlTvayTdD2pxHPnuNDB3pAz4US+OBht2YHM07v12W58CkS2b2XJRDJKuBdVa1OV
         Bz4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844496; x=1798449296;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8NoYAwhnzq4xL7srH3UR6S+hgINz7zSzAvYWiYnG6E0=;
        b=RueLmG04jtvFG+kxYzaR+yIShudC46PMs1sbYmQTTCDb+KVUXFk8TDVujHalRdusRy
         B4ckqiZDjEN42WYCah94JRjltxVej7Ua6tW13DeKBTSB6GdGCCdSiyAboNpe3ngPArC5
         cL/AjzZYTxquikdoDaBGZX37aw2eZPnUWqMe0fvy3HUOacFD7TKZnT0DlyjEFgG8tmBD
         d649cW8VYcd2wmBcNwGJiZH4cMR26HLTirDGn4sD4d6PPuAUhWDnbzswsOIT/I/pAuEN
         n4/OrnqecqDVXW6ULJFpsTPxdz3k+PHOvaPCPsfTI6polCUhCm2T1LbUJk6rzuMMAzmC
         nZ2g==
X-Forwarded-Encrypted: i=1; AL+hErFHWDkk5M+RuvB0ALSxRdzm2Z79iILwLkIrxeIZYRu9LC7vrAgQGMotf3nIX6JPAlAbuGF/ho68+JvGbmIM@lists.linux.dev
X-Gm-Message-State: AB4q+uGx3u3+N9aQFJn28NlXyf9vYgsY4KxLjLhwzVFBRRcbL5t3ZSjn
	n6x9mP8xyvKAkjkYUDux6nNcPwB8IkWmPBIyLx5hluuXOFNLtl6UPUC237Ru35EXxQEDTx9Mqhj
	YyFRBjvquRWXfhlrn9XHAOmKZIEAjMrc=
X-Gm-Gg: AZFdTZdf2xIcEPULaaK6lutCHM1aAMA/IML/zhgSp9n7P1FUI/4D/M/n+2+6BReksuy
	jS3Sz1gbsc7F5qkD7HoCenqYvFrO+svlQYtjt9JIAHzDXMHY5wF5e90/ShidfaUjOd5w2JKWQs9
	ks8XWItCr6syAaLGXZkZihZa3VUKEjvXDQMBAXE/PKba8PpMnvXkHiwwG2yrzTZ0Syvd1oHnj6K
	lTpjmwkFV0ij3PToETUXUEGfb+/Nuj3NOTuH0xmJkeZ/F8BrAQuh1sY72F/iB6eiTS2g2bXMt6L
	RmERf9Ws4Bb4o4UutowyuJSPhrJUkD65N856c5cW2y0Cn2IDyXxoPSW/ObnK5qWsEaKXa6s61B1
	I3ngPhPPXr+SGRvAYGg8zaWD+ppo28ulsJzw3E8tdHwQK4n5NN+zIaPPdpn6w/MEBLADzmumLSC
	POQw9lI/XFVzT9Ag==
X-Received: by 2002:a05:620a:294c:b0:949:733e:dde5 with SMTP id
 af79cd13be357-9520c012b1fmr1078019085a.66.1797844496020; Mon, 21 Dec 2026
 01:14:56 -0800 (PST)
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261217-kernel-fix-atomisp-u-digit-fitting-v1-1-1d015f77614e@gmail.com>
 <2026121713-congenial-lustily-ee3f@gregkh>
In-Reply-To: <2026121713-congenial-lustily-ee3f@gregkh>
From: "Jessica H." <thedirtypanda001@gmail.com>
Date: Mon, 21 Dec 2026 10:14:44 +0100
X-Gm-Features: Aa3M54pfOjaHGz5SpK6e1rxDsB555W0k_24Gg-ABhqedLQXRR1mYA6y5qcw38M4
Message-ID: <CACm3iL2WLwagvr8upgBZbe0FphyQB-y6306ANiD8zg8tN2HNkw@mail.gmail.com>
Subject: Re: [PATCH] staging: media: atomisp: rename uDIGIT_FITTING() to u_digit_fitting()
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Hans de Goede <hansg@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, Andy Shevchenko <andy@kernel.org>, 
	linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-staging@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Thu, 17 Dec 2026 at 15:30, Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> Why is "u_" still needed?

Good point! I'll rename it to digit_fitting() in v2. Thanks!
