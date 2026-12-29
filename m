Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798540622;
	b=0iDleX7WgNzL0X2e1aJGzuSi3Lny84nIxR+KLap1WfSmXxvNV/nf2JKumYNpSfHeYoCb
	 fuxY5wA29zt1OBVnO250aaYXf1ez3I5/rKs/+kN0J5pE2Z8pm8WixxWw/xa5iNrIJWMFP
	 WRuwbCRKICLs2krY8lqCcJETNM52z5apKDsW3smSj8hgKNOjM3CynivZgoIawRgdRCRs1
	 wEG0raWZo7r2T7pG5VIbMddS7E/sU8ZE9r6FD3w0k/7ZOh8uIShLxLmGxxhhJBUtyyNs4
	 Jyzd8Ce8GN3P2HiiTIh+GysO54ZTz7z0P/f0LhQFfUKhgAKPiHkxD6xiPyhISbf4Nrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798540622;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=VBPkaM6/ITspruEcCdV4LwHWhF9KZMz442lrtbnmekI=;
	b=DQtFnUUrdERcKWTWYTyfD2mMeDcDCRx4tKBydO5tm4roFgF/GHiDqqNgsLQ+DABfeAlu
	 6WzR85N8GW1bpd8x72ZzBqVQM1KuF8ivnuh9nlosm5w68512hlAK/SQ3V821k9DydOkAs
	 Sb8j/tw4vw44ItfhGiG/tB1G1wuYItraDAr5oQx1rhUBkWTdAKsIQAA7NgQkFaL7qidab
	 F10VPsRB0yEUKypEajCYslrce+0YAApuG6WZ0g72Ilvecc0I6fnUN0ofLrcgzsgWabANm
	 xMAGgq1uQDfMwTwJ+r1O1lSSiJF+uLLYOHqVFaWSOOZpjITbxnADugdfyyk+wtb5yHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NRxo57xG;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C75C5606A330
	for <linux-staging@lists.linux.dev>; Tue, 29 Dec 2026 10:37:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C75C5606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NRxo57xG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798540622; x=1830076622;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=VBPkaM6/ITspruEcCdV4LwHWhF9KZMz442lrtbnmekI=;
  b=NRxo57xG7YHOOe4fVTMQQFZG9NXisBI9/7GATilT8X4xsOPVylxDhJgQ
   rKsiX5aq9ibU9GheWhYLPvyPM+dUZETiatwEIapJmKCflxVBToAy+IzeO
   q3mw3nzK8H8lJnm3z6QRdyFYBzU8aDiNZu6ZIxZNSc4K6vKILLLybpqEf
   5J0XCvivJsTjc1eHwV3XibySoWNjSe/hxk9ImIwxYztCVeBm/hpejZ2in
   7Kq5FKhkfPKhyvWK57awZ9N0B0APvM9qfkmHE2qevBVHzfCvKzIkJkRce
   lPz/vopMy7KnciuqHEo4cUPSWbvwdJb0xi6Bq4Sl1X1Ov00GapW7CYDnx
   Q==;
X-CSE-ConnectionGUID: f6wBx5UgTm+Yn+rMgSIuCQ==
X-CSE-MsgGUID: WzcnU0tkQmSe+iSsHSRA6A==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7479110"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7479110"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 02:37:01 -0800
X-CSE-ConnectionGUID: xts8L4yuSJWrEv3QqLdDug==
X-CSE-MsgGUID: cbjLGL33Q1iAGdHIV91FMw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="20736594"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.230])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 02:36:59 -0800
Date: Tue, 29 Dec 2026 12:36:57 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: yashdodia.work@gmail.com
Cc: andy@kernel.org, gregkh@linuxfoundation.org,
	linux-fbdev@vger.kernel.org, linux-staging@lists.linux.dev,
	dri-devel@lists.freedesktop.org
Subject: Re: [PATCH RESEND] staging: fbtft: zero-init init sequence sentinel
Message-ID: <azONSat6n3o-mita@ashevche-desk.local>
References: <20261229-staging-fbtft-init-sentinel-v1-1-eecafa1a58ab@gmail.com>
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
In-Reply-To: <20261229-staging-fbtft-init-sentinel-v1-1-eecafa1a58ab@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 29, 2026 at 03:48:30PM +0530, Yash Dodia via B4 Relay wrote:
> 
> fbtft_init_display_from_property() allocates count + 1 elements so
> that the pre-increment reads at the end of the init sequence stay in
> bounds. Only count elements are filled from the device property, so
> the extra sentinel element is uninitialized when it is read into val
> after the last command or delay entry.
> 
> Use kzalloc_objs() instead of kmalloc_objs() so the sentinel reads as
> zero, which is neither a command nor a delay marker, and the loops
> terminate on the index check without consuming uninitialized memory.

> Build tested with CONFIG_FB_TFT=m on x86_64 defconfig; no hardware test.

This should go after the '---' line below.

> Fixes: 4bcd9eae7310 ("fbtft: Fix the initialization from property algorithm")
> Signed-off-by: Yash Dodia <yashdodia.work@gmail.com>
> ---
> Resend with no code change. Previous mail was mangled by Gmail.
> Sending via b4 relay as Andy suggested.

...

> -	values = kmalloc_objs(*values, count + 1);
> +	values = kzalloc_objs(*values, count + 1);

Nice, but have you read the code?

>  	if (!values)
>  		return -ENOMEM;

...

NAK. Please, try to understand what code does before modifying it.

-- 
With Best Regards,
Andy Shevchenko


