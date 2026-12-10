Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911106;
	b=pPBTFX9DQzD6v74I63O4ZVtFdsvFLNYc5bxwBClGIHvB0GY6SkpkaPxQdw/tjxwd+JzJ
	 Dhx3k0d85EE7pUqVZop3Yqny+nlwT9XIsMS4bvdDvBSgyUu26IXM1bwhNMOMt60WUHavV
	 VsaIyu1o90O+Rw5Yx8HI6edksOFN4ZYXyE5YAp9k/QC/erMVMD4+1Kn1Sx/e0GcoGIPaJ
	 hqX+jLWChBYJULc5IYUwCtdu2KKQoMD8NP9yP5rC/kTnkDfPFAQblX9CVVfIj9vXN9LQD
	 vnErPonsveX8LuJCGJCZUDKD2ST2qWBVEjxc717AnniJuejXMOzm6DrknN2vqGjB4oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911106;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=00I6XsH7ZlQWgvdbacXqEqZD+42oA42SVpPCdRDTt60=;
	b=rJOg4wuJCX49CNxs9rjeAEfCUj4CC7qFu4kUhXy7Pg8JvC6uiiXQzTQOaL7CzremwYjd
	 0dnerqHjEtTx6qtt/VMx+WbtksIHAPisgnK+o4580hnM/V8Ni1M3G43JjEEKAtJmTmgk3
	 CpQINlKqccrH0Ty+lhB7mCXCouZrWtCE7prT/DyZ2PVD6dtnqSP18NhZTS9bX5slapP9n
	 pu7QNPGKU0oqxIvWDaKu20sc5+qw7BYnSzMtLiHOOfELXzq2b8nGY5Pku06mkFiNipWZT
	 6PUwcUuyD789tSs5OgGAzw+78CElmJmQ2FqsX4hwQ8iU1hzmgGPtjfIOwnCtV6mUENg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XXPbf02K;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D014606A32F
	for <linux-staging@lists.linux.dev>; Thu, 10 Dec 2026 13:58:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D014606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XXPbf02K
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796911106; x=1828447106;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=00I6XsH7ZlQWgvdbacXqEqZD+42oA42SVpPCdRDTt60=;
  b=XXPbf02KP0s69hfEfVw1wzPentfb6MwlkhKj4oBWwHJKt3ITBvDXTJyi
   YMTOvq93rQmyRW/3D8enFPQ29ooGNhRBCeTzGz4+QEIvqhxPkRwWBcqqk
   HvSDFf+O+EO3azBYF+d+rdxDNyXhb2yRYgmXGGAQJGqxc7TFLxlxGfl/2
   o7UX60h0aaD2i1K5+JS9KnbCmv7hT+iJI4u4QrF3AtyTQnlU5489bNC1Q
   0qonSqRi8i0henAvBEzntk++6wof/VMhSMbms88VYDOp13EdrT7Tx2A5s
   r83fhbapWE2HeWwkqCRccX+CMhEEicprACjACPOxcM6sFxH3dFnyQF/hn
   g==;
X-CSE-ConnectionGUID: XvssadRgSIm+hEGrXerszA==
X-CSE-MsgGUID: oWUqj0Z/TmSNEw9MECwraw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5801502"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5801502"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 05:58:25 -0800
X-CSE-ConnectionGUID: JpkJ9Dd7SGGv5mDOZVJ+OQ==
X-CSE-MsgGUID: TwB1BgdATKC2khNUqmFkNg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="17233011"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 05:58:22 -0800
Date: Thu, 10 Dec 2026 15:58:20 +0200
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
Subject: Re: [PATCH v3 3/6] staging: iio: impedance-analyzer: ad5933: fix
 settling cycles readback
Message-ID: <axqv_LJt1mjvQnqw@ashevche-desk.local>
References: <20261209122901.168754-1-punnaysharma805@gmail.com>
 <20261209122901.168754-4-punnaysharma805@gmail.com>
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
In-Reply-To: <20261209122901.168754-4-punnaysharma805@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 09, 2026 at 05:58:58PM +0530, Punnay Sharma wrote:
> Read back of settling cycles does not take into account the rounding
> that occurs due to the register value having an integer multiplier.
> Store the adjusted value so that readback reflects the actual hardware
> state.

...

>  	case AD5933_OUT_SETTLING_CYCLES:
>  		val = clamp(val, (u16)0, (u16)0x7FC);
> -		st->settling_cycles = val;
>  
>  		/* 2x, 4x handling, see datasheet */
> -		if (val > 1022)
> +		if (val > 1022) {
> +			st->settling_cycles = round_down(val, 4);
>  			val = (val >> 2) | (3 << 9);
> -		else if (val > 511)
> +		} else if (val > 511) {
> +			st->settling_cycles = round_down(val, 2);
>  			val = (val >> 1) | BIT(9);

Not for this patch, but I would rewrite the calculations using plain decimals,
or using definitions and multipliers like 2 and 4.

			val = (val / 4) | ((4 - 1) << 9);

			val = (val / 2) | ((2 - 1) << 9);

See the pattern now?

> +		} else {
> +			st->settling_cycles = val;
> +		}

-- 
With Best Regards,
Andy Shevchenko


