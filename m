Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273517;
	b=2fG7wR0D+0AaMnIVI6+JeZSlbdfHTqPinK9/BBWYDAGtLlDis5rdAyEMNlwadbsZ7K3+
	 wJlCN4IQ6f9zsZQoz7+9WOMHYlPDBd628ej3avJcX5H73iAI9sd//+qN/6exfI0nUWBC2
	 RK/G+ig9NUzUJ1kGEIKQoPk9VHYuN1Cu1fZt48H7G9nZOZClVzcqga5LThHOLgCQE9PFj
	 1qi3xe12wD0YRYEW9yYWy/LnVyPG51lHQaknKGE39nNpDx/8x6b2rLfSHngDPNg4+rcSp
	 6gFdLwOv85ibgaH1wdHw98v29K7CXmwAj8WxoxVLvlP64LW3wILJMZhizF7jAT4G0AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273517;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=QmriwzmgzNY+hQyKn1iQwlDIOLgnFMRVG3h0vVj2Lio=;
	b=d2pq2y08W0zs4+2qtjSkHOArMycI9APF6tr9Osjv0wtI/JEKGV26QUube6MBwhtTrUEe
	 HhueBcjJVkFkuc7sjmvZQ685Ey0BD0lhXkg/1vXh+rhxa0RsMndMkIsYJtabcgRexGeOV
	 T7TPAW+byc3i6/IdgEevrfTouW5f1BPD7wdH4L4YUV1Fy/nDXu7ZZqAhTYYbvOPP6BdBd
	 swWmK1hyJ3g+8yR9imK06m8Zk3Rhy4QJCQxvNzMOkI+/++Kp1ZTVHdenU9h2c1Goqz1hp
	 7mFuBT8IbRxOcnIkwyndAbAXUHc24Fuaev+4pDM2rUx88AeBwcv+PrNb3vb7m1kysoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LNnrp9xs;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B8FB606A31F
	for <linux-staging@lists.linux.dev>; Mon, 14 Dec 2026 18:38:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B8FB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LNnrp9xs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797273516; x=1828809516;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=QmriwzmgzNY+hQyKn1iQwlDIOLgnFMRVG3h0vVj2Lio=;
  b=LNnrp9xsBOVsrF5WWzn+/n0ao/BmokiiQvx+rC26mWfWG6+faQU10XEk
   YMpEKkOmfAkaiJBIlVnTPcYtpQSwj1tC8T/H5YG7jgqqJz3QJKonwZGm1
   7ZapLQLGI4TTZyq6/mtyAVgM8ENaLqjencPydOiz9B0vNO135jg9yJyH0
   JPCZj7F7FnAsYif8uD/9EDLWTyFWXZ8jmmcUFsWWgDnDDqEtErs8+2QE5
   97WgMtWFZOLY7WCwMSbvhEQmROhjXKWUtaCJtPd7aaB0hl/r6vJDhy/iK
   nFIFbgnIyEyYz0R8y5gJQe8CdwBYNHvWkYQEp1ARk8ksr8aJiHKIBBy4z
   Q==;
X-CSE-ConnectionGUID: o14iqQpSQvS+Xz6/o+sgJQ==
X-CSE-MsgGUID: FJZ5dOPSTA+sKnkXy2g24A==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6333585"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6333585"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 10:38:25 -0800
X-CSE-ConnectionGUID: nflVRA9DSSKh6eCDiDxMGA==
X-CSE-MsgGUID: x3lMI5u4T/mi6DLeEuyrQg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16743407"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.206])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 10:38:23 -0800
Date: Mon, 14 Dec 2026 20:38:20 +0200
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
Subject: Re: [PATCH v4 3/8] staging: iio: impedance-analyzer: ad5933: fix
 settling cycles readback
Message-ID: <ayA3nEYZBJBQ5KHE@ashevche-desk.local>
References: <20261214145256.196744-1-punnaysharma805@gmail.com>
 <20261214145256.196744-4-punnaysharma805@gmail.com>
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
In-Reply-To: <20261214145256.196744-4-punnaysharma805@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 14, 2026 at 08:22:51PM +0530, Punnay Sharma wrote:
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
> +		} else {
> +			st->settling_cycles = val;

It's better to treat this along with the above pattern as I said before.

			st->settling_cycles = round_down(val, 1);
			val = (val >> 0) | (0 << 9);

This will justify the change in the last patch better.

> +		}

-- 
With Best Regards,
Andy Shevchenko


