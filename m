Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249391;
	b=v6gl0DaZn22Vl/BrjLg/HyKpKqvML0po1lVommbXu2WhCf5hQiAA7M4tjk1jmkrPWgeP
	 AWzWGtGnbUdV0es62zQgdPDetIhu3cVvmHSk4GlZWiE9PDUEZW+XySyiSjgXRe57WyAAH
	 pa7TAgmZrZOy+Bl992hkIq7JgkdHIaVWgbuJJLG8dBW4ZjwwNF9IZTZArU9blKAUrpZ3e
	 VXZ//26bQqkhw4hjGc0Ycv4L2FZgDA9vKM6rKTseYnxJ326LJx24jjzhaudAsUfwgdR3O
	 rR/hRLvlVpf8Eitd8pZnufYJTInKEa41aIgEVpPKNBvqPWTmeYE8BqCyDhYopPyazHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249391;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=CaMtrOzsGAxbs1cI6hjAtadOMa7GFkXilDQflHwMe6k=;
	b=EM59lqqC63FQ39qRjyrkdA+2cuMgsIusmH/DGAHOcF1srGFTs00kXD9qNNtQMDyEs637
	 nq22jg/Y1btHfaQg/DzIXmqhDoOexuOZFmD5h8BhE3zto9HWSbRPwYVZ81OU5kvQYXbgW
	 qMqL+zOxG8tX+F8ZosUs0jnC8lkDEcDOUacAgbtdUdsPix/dp1kPS1Vk4MvokRb6H4qKw
	 SWYojLUt2Vp1xBRW4MKaJG47bKzocvyDTZEoHN2AD2uZZPmyLK8YaeMYPSmdzoRuIEbyo
	 SpYgrrizO+EnZBqVi4RJwS8yqwevX0iVN2n84+FNntOkjf7hjwaEOfmYnJuXhhdFpyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=E1uOqtqT;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38F4D606A32C
	for <linux-staging@lists.linux.dev>; Mon, 14 Dec 2026 11:56:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38F4D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=E1uOqtqT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797249391; x=1828785391;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=CaMtrOzsGAxbs1cI6hjAtadOMa7GFkXilDQflHwMe6k=;
  b=E1uOqtqTrclI3Z5XHd/lRPowRL6Wmg8Tfn9Zlh8PkcG3A/FjtJosidNq
   KC2mBdTOALatDjLlWVa7SUleeD9NDba0LJCqWJqI6qJjCm8YhCNxaU+mb
   6sm6AVZX5UJqqDgDuGH/F2/Q1cEMfS49z23Lzg3kMorGtta/B3QW1fc9H
   aY7rfgdj91Uuju9vEi9mKbUkUkm4sU9K/RtH32v2vFPUldB1gNLFp1BTb
   doPm1g9NDmsaHeWrKcmT/mwgsbcb+OVhko/zZrjPudRubXqRZQHYv0JBi
   c6QiLf333TYwvM63ohJGNWmSFLus6WKwImVbosTw+t4gkdC9xD1rq9dhi
   g==;
X-CSE-ConnectionGUID: OCTRmN8tR7mkqSkjksksjg==
X-CSE-MsgGUID: xKvK1Cm+Tmq7UIu7UX6hhw==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6285543"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6285543"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 03:50:09 -0800
X-CSE-ConnectionGUID: u84tg5O0QP+AHmcxxC4Ejg==
X-CSE-MsgGUID: 56Otq/9CQTOyBvaYntCbcA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="17220969"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.206])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 03:50:06 -0800
Date: Mon, 14 Dec 2026 13:50:04 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Punnay Sharma <punnaysharma805@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-iio@vger.kernel.org, linux-staging@lists.linux.dev,
	linux@analog.com, Marcelo Schmitt <marcelo.schmitt1@gmail.com>
Subject: Re: [PATCH v3 6/6] staging: iio: impedance-analyzer: ad5933: use
 masks for settling cycles
Message-ID: <ax_X7EP1jDMtvI5S@ashevche-desk.local>
References: <20261209122901.168754-1-punnaysharma805@gmail.com>
 <20261209122901.168754-7-punnaysharma805@gmail.com>
 <axqyf9R0H-YKdk3L@ashevche-desk.local>
 <CANw-i3n7hwaz-f=XEND_SzP0PATX2qQkKRRKEcpxJJ8c_wY0ww@mail.gmail.com>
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
In-Reply-To: <CANw-i3n7hwaz-f=XEND_SzP0PATX2qQkKRRKEcpxJJ8c_wY0ww@mail.gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 14, 2026 at 12:48:53PM +0530, Punnay Sharma wrote:
> On Thu, Dec 10, 2026 at 04:09:03PM +0200, Andy Shevchenko wrote:
> > div = BIT(val / 511) gives you divider exactly what is written above.
> >
> > If I'm not mistaken, all collapsed to simply
> >
> >         cycles = round_down(val, div);
> >         val = FIELD_PREP(AD5933_SETTLING_MUL_MSK, div - 1) |
> >               FIELD_PREP(AD5933_SETTLING_CYCLES_MSK, val >> div);
> 
> I checked this against v3 for every input and it doesn't match yet.
> val >> div shifts by 1, 2 or 4 instead of 0, 1 or 2.

This is easy to fix, it's missed ilog2() call.

> And val / 511 rounds down, so 511 gets x2 and 1022 gets x4, where v3 uses x1 and x2.
> From 1533 up, div is 8 or 16, which doesn't fit the 2-bit field.

So, just add one somewhere?

> Rounding up fixes it. This matches v3 for all inputs:
> 
>         shift = order_base_2(DIV_ROUND_UP(val, AD5933_SETTLING_CYCLES_MAX));
>         cycles = round_down(val, BIT(shift));
>         val = FIELD_PREP(AD5933_SETTLING_MUL_MSK, BIT(shift) - 1) |
>               FIELD_PREP(AD5933_SETTLING_CYCLES_MSK, val >> shift);
> 
> Do you think this is OK?

Almost, try to avoid using specialized wrappers like order_base_2.
It's designed for memory management. What we use are the primitives
like fls*()/ilog2(). Also see above.

-- 
With Best Regards,
Andy Shevchenko


