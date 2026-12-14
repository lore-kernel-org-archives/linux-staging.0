Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275729;
	b=t5bPVfHgB9nMHAjBlzSj/FsTQPP9iPYhRS1iH1MXl03O3iIF3Yf2UduhGH8hUbD9QjGu
	 EnLVcyWwpPZ0iYE+2YvcFvYKDi+PJI0DBMT5LnBWcij9X6KcrAMI4hUqcOR5viDlAo607
	 HPb9/9q1d4G0gluW+G5v67ukvlcXvQcpEzTNroJOA4ViVendHnrwJvGv7AItF9UD95g8E
	 zfKTDtk9fNrx+56M13Vaisr+yjIn7yFpiBPdHeHFCQ5RvpMeAWBSGelRh192JdqKbr9iS
	 aOfxtDZbwac4ytEX+89PFLHVt0LsLeLByBGGDsMu15bfEPdGZ8PmQZXDP+W1wV50ZFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275729;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=RU/7uEoVPFMxRfDZ/jSaHiRGGLzSe8vQMMTTyWr6p9I=;
	b=Ufc1XHaPrFnSoiqhVCFf59BYw9PkajaoSZkZfBsU04WnbpfVC4oRvdq18z52J8qF8kd/
	 CCF6lowcI4ILshYSIrVhVGY6E0psLaywP07ocSGVRX6paqG8MSk3OQCFSftmVuAS4eQrk
	 b0lFhKrQkN3emsP7pWi4wZpiKV6F1NL0QU9Et5ABjTS/Q3aDASut6e8otCNrNmPcXrKkf
	 PtPZpnjRJZew/yg5IYX3IG9H+C7GuHZft14cuEaQa1GGugONfksWvrWos6DIbZIxja7aL
	 Qh8A8yPBPXSWGbhIsu1Q5vv/QG6yzDWqczP9km2qg7T3GWkVxMdmpEdPfDmfdce8fcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="PJrO0/Qt";
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF14C606A32D
	for <linux-staging@lists.linux.dev>; Mon, 14 Dec 2026 19:15:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF14C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PJrO0/Qt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797275729; x=1828811729;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=rh5vKuDVgEuF1k4Pv9EH8dXzCjL6YEve3zg/0/XkedY=;
  b=PJrO0/QtM6GPxE3VIjV0eW1fVgG4uJScDBISEdqOxs11YwvaXz799L0g
   0qsWD2gL8oCcz201ATGRAcRqC51PyIvGTdzGXoKIXjVXlz19AhswZCI8e
   6CvFCHG8c61PdwEW6tMSIqkzUYzmBb09OJ62cxwDvloQGGOqMMHmRxo7w
   G1DudE1ANRuVwslM+1gisru/mn467B7NdZTPw2CQsaAh48os5BiDZcIoi
   eIkg458ipphW04by+mmdx7SjGzHMBn9vS7Z+4sxFT4NymX7zQTWMcpWXr
   TWRhYodfrR26mLIY158SuOVmfBxJzHnLJowbr8aVTWoxnvs9KqONYEVbv
   A==;
X-CSE-ConnectionGUID: fI66DRcvQMOs9WbgLbyJmA==
X-CSE-MsgGUID: WJ5iSGQmRdSHwrKwdIBJKQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="134469"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="134469"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 11:15:28 -0800
X-CSE-ConnectionGUID: 5RDuVQi2SAOWFkDwlFPgJg==
X-CSE-MsgGUID: 0adEBxhyRAO/ggwYhMbyJg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="8248706"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.206])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 11:15:26 -0800
Date: Mon, 14 Dec 2026 21:15:23 +0200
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
Subject: Re: [PATCH v4 8/8] staging: iio: impedance-analyzer: ad5933: use
 masks for settling cycles
Message-ID: <ayBAS9Rj6qJfRpqe@ashevche-desk.local>
References: <20261214145256.196744-1-punnaysharma805@gmail.com>
 <20261214145256.196744-9-punnaysharma805@gmail.com>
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
In-Reply-To: <20261214145256.196744-9-punnaysharma805@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 14, 2026 at 08:22:56PM +0530, Punnay Sharma wrote:
> ad5933_store() builds the settling cycles register value in three
> branches, with a shift by 9 and plain numbers like 511 and 1023.
> 
> Add masks for the two fields and AD5933_SETTLING_CYCLES_MAX for 511,
> with the register layout from the datasheet in a comment above them.
> Pick the multiplier with one fls() call instead of the three branches,
> and build the value with FIELD_PREP(). No functional change.

...

> +#include <linux/bitfield.h>
> +#include <linux/bitops.h>

>  #include <linux/bits.h>

Now this one can be dropped, it's guaranteed by bitops.h.

>  #include <linux/cleanup.h>
>  #include <linux/clk.h>

...

> +/*
> + * AD5933_REG_SETTLING_CYCLES Bits
> + * D15 to D11: don't care
> + * D10 to D9:  multiplier minus one: 00 x1 (default), 01 x2, 10 reserved, 11 x4
> + * D8 to D0:   number of settling time cycles
> + */
> +#define AD5933_SETTLING_CYCLES_MSK	GENMASK(8, 0)
> +#define AD5933_SETTLING_MUL_MSK		GENMASK(10, 9)
> +#define AD5933_SETTLING_CYCLES_MAX	511

I would suggest to move 511 to the comment, and use here the (BIT(9) - 1)
form that gives a hint why this limit has exactly this value — bit field
limit in HW.

...

>  	case AD5933_OUT_SETTLING_CYCLES:
> -		val = clamp(val, 0, 0x7FC);
> -
> -		/* 2x, 4x handling, see datasheet */
> -		if (val > 1023) {
> -			cycles = round_down(val, 4);
> -			val = (val >> 2) | (3 << 9);
> -		} else if (val > 511) {
> -			cycles = round_down(val, 2);
> -			val = (val >> 1) | BIT(9);
> -		} else {
> -			cycles = val;
> -		}
> +		val = clamp(val, 0, AD5933_SETTLING_CYCLES_MAX * 4);

I think the 2047 which is actually

AD5933_SETTLING_MUL_MSK	| AD5933_SETTLING_CYCLES_MSK

is okay, which gives me a thought that all this magic is only due to
the reserved value of 0b10 in multiplier part.

> +		/* Use the smallest multiplier that fits the count field */
> +		shift = fls(val / (AD5933_SETTLING_CYCLES_MAX + 1));
> +		cycles = round_down(val, BIT(shift));

So, it means that the whole magic can be simplified.

> +		val = FIELD_PREP(AD5933_SETTLING_MUL_MSK, BIT(shift) - 1) |
> +		      FIELD_PREP(AD5933_SETTLING_CYCLES_MSK, val >> shift);

		/* Get the order of the value in terms of multiplier */
		mul = FIELD_GET(AD5933_SETTLING_MUL_MSK, val) + 1;
		/* Round it up to the closest power-of-two as required by HW */
		mul = roundup_pow_of_two(mul);
		/* Rebuild value using calculated multiplier */
		val = FIELD_PREP(AD5933_SETTLING_MUL_MSK, mul) |
		      FIELD_PREP(AD5933_SETTLING_CYCLES_MSK, val / mul);

Of course there are variants to get rid of division, but I don't think that
optimisation worth it, this is not a hot-path AFAIU and generated code most
likely will be worse with all that micro-optimisation in place.

-- 
With Best Regards,
Andy Shevchenko


