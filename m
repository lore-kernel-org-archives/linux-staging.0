Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517835;
	b=aauD0D5TzdvOCS5Aa7JxENcfnGUu/z2vGS3AHUGYqc1KqcJuuxvXo191yGFJ55o29FUr
	 YvVP3nZ4ompOUXKfKB2QbJgJjYsvz5G/QlV+4aOI0jXQwNVhsFR6PtjdjNtUZjqHJmmOF
	 7zsFr9pANSWbWa5RiZq0K9NbcF+6cVdi+uqolMakVdi6qy2IMGrnbIeAs9XKtHMHMlNZv
	 dBiBVNEk2CqnkPwuphO1ebFJSuWzcXcdorbpgpVSc3A+1Mp9wfmuuiqAOqwYvMr4qWAPO
	 L2DRIjJQo7iFebgY9Pji9Nacyy9sxVFWMe6SkU+VVYr18VcljjX3xO/toM5TD5TC22g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517835;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=uqf9H0E0qkdoBm63Kv2KSQbwZ5p6fC3Zck0gOSXjZjk=;
	b=Lst6UlPQPdDQBxf+aKc5dH1e2cTo+WlWU5H6Xot7HxxYtJy7PMcQq1Y7bw7Of1dGFtPx
	 uFKizTso0KhW+mBC3XYW0cAecUlitewv81cGjNp+VvOAfwNdugY2l0XkZhvYYWozK7AWR
	 3k45ax4kNPrNNOcR6iH5xSVAoXy24eo5I1iEybhf25pgLMirg+byY92DOY0jpuh+Wfgur
	 ahwgcd0m2V7rZZye03szxdZVpxlEEb/gmdrA6ZpPwpQOFwdO9TD2e/GA8Zws4pKjgnhzY
	 L78ep96zTt+Lc4Qfa1u89eLVqGUDMCUkW4XL7c6wkG8ULAMN4Vl0u+9t1PEO75bMEJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="HfMYdK/D";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9361D606A31D;
	Thu, 17 Dec 2026 14:30:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HfMYdK/D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6A7C1F00936;
	Thu, 17 Dec 2026 14:30:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797517835;
	bh=uqf9H0E0qkdoBm63Kv2KSQbwZ5p6fC3Zck0gOSXjZjk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HfMYdK/DaQcuEass1Hc/1vLCwcZSlMhiJfOtJ1BTke63o87M6sIO9M+jKq63KCMmW
	 AkFkRGH/gyff/TyyGDbMi+oLlryyFNXKJfxo2hKgVvikUNiP3xI9G1d+e9NB13y8BB
	 QAEDr0ktvDk09PHlzIm7ZQABRbdaomNYbys5oBQw=
Date: Thu, 17 Dec 2026 15:30:25 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: thedirtypanda001@gmail.com
Cc: Hans de Goede <hansg@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Andy Shevchenko <andy@kernel.org>, linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: media: atomisp: rename uDIGIT_FITTING() to
 u_digit_fitting()
Message-ID: <2026121713-congenial-lustily-ee3f@gregkh>
References: <20261217-kernel-fix-atomisp-u-digit-fitting-v1-1-1d015f77614e@gmail.com>
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261217-kernel-fix-atomisp-u-digit-fitting-v1-1-1d015f77614e@gmail.com>

On Thu, Dec 17, 2026 at 03:25:11PM +0100, Jessica Höck via B4 Relay wrote:
> From: Jessica Höck <thedirtypanda001@gmail.com>
> 
> Rename uDIGIT_FITTING() to u_digit_fitting() across the atomisp driver
> to follow the kernel coding style and avoid CamelCase warnings
> reported by checkpatch.pl.

Why is "u_" still needed?

