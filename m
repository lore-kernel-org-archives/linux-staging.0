Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797495009;
	b=sClJC+6FR6jYH1fwKQVjQShpJQLyruLcm8wXexGUT6MYPA9v5BJHaKjAExUh4CC/h4c1
	 EPUN0QNVkHm4AE/X2B0p7OfvBM0/8CQHEpqFLbyan/hla/VHBsTDwxGtDjU85g7mo9L6B
	 KI5dJ8QXD9tqsvf/aYe571woEo1R71CsL7yKCoJpWGGKHBFENBo88L0+8BKwj8mW/Q0Sg
	 YHZxDNhMhE86YWx5JepY/uzFGnxpk1pfYInUh49w8dwgnypoAFzDCGNBrTbyiIW5PwNNu
	 pqY22as1vojmKPj/wMK2w+JM1bZrQyhl18zrNJY2OEcs/92n3IzWUPbzhnpWyyzs+gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495009;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Re2dgkzHEB4juOKhGenml9rvRltjoGwmP1qmD0vyVdM=;
	b=rksd6bZMoqobxFe+30okTrUy+CbK1UWKZoRWHZGWxWe+KApDGn7PubXgsc9V3eh1EcyY
	 v5IiMlFkhOpa0ueV49E53aPTLJqOipoH+mycdOGc6J+uj6KUxuA1a/TlWj7ZJwpThaiwV
	 4cbt4Qfg+4FCwPchtCpRyxSC9L9gzgZ8wJgJdofV0VU1F2iK0LsRV4OL3i+lY/DDWhxWB
	 ijZ0i1d55h111DwdMYZa7+6CAxVkqL5Xr4UzUre9k396Ia0L55Qcw66n5UIC4KH9AT1ho
	 heqcI/CLGTHmxDitpAII0Sylrrh9g96I9QENrwDsgjzB/LLkG2jmFh9tvqli4msmyWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Xt6eCF2W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F240606A31D;
	Thu, 17 Dec 2026 08:10:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Xt6eCF2W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 764881F00936;
	Thu, 17 Dec 2026 08:10:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797495009;
	bh=Re2dgkzHEB4juOKhGenml9rvRltjoGwmP1qmD0vyVdM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Xt6eCF2W6WH0Z2khSWDWOlqyKrtKMjTEpl0nWLDo9XkQt8vrMDzpj9qAUZhYnhT6T
	 vtWRmz0MG6CYK2AMqc3IjRujW3/3ONBgw3bonNUni3c6x7LGw/qeynA1XdTrilLp8w
	 xmwwh4LsXt4BTvO2vRdlN404GqVp1pmIthfVaxb4=
Date: Thu, 17 Dec 2026 09:01:21 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: =?utf-8?Q?Rare=C8=99-Mihai?= Vladu <vladurares@gmail.com>
Cc: linux-staging@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] staging: octeon: replace printk_ratelimited() with
 net_ratelimit() helpers
Message-ID: <2026121707-clique-improper-6755@gregkh>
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
> The rx, tx and rgmii code use printk_ratelimited() without a log
> level, so these messages are printed at the default level.
> 
> In tx and rgmii a net_device is available, so use netdev_err() and
> netdev_info() guarded by net_ratelimit(). This also prints the
> interface name, so the "%s: " prefix with dev->name is dropped. In rx
> there is no net_device at these points, so use net_warn_ratelimited().
> 
> Note that net_ratelimit() uses one shared ratelimit state for
> networking, instead of a separate state for each call site.
> 
> linux/ratelimit.h is no longer used in these files, so remove it.
> 
> Found by grepping the driver for printk_ratelimited(). Compile tested
> with COMPILE_TEST on x86_64, with W=1 and sparse.

needs to be tested with real hardware please.
