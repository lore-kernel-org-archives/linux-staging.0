Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911210;
	b=uYvaBo53uIgtO/6qOJHWl52cx0lEPhQkTHJjRPiCYt/75RcNI6XwvgUicdVCj7cK8eIV
	 Quy/0W4vK2Bzc3WPtzXrdwryGQWWwvgPkPmjHC2/pDcYVTB51FTX4EUJruriQaJMgVQ5E
	 CDOxwMhb2q23f42OQH9i82cHGnmFRTwgtiaPzPNWIsZSPgc0uRkm2IQebaqjb+8jb55Fs
	 /pY7Zqo7O//+SoS/Bt9QDqjeyBXLHv+5UcrazivsAP2KdraALe6MUXceMRFlXis/KH5Ic
	 T4gc0n7zXeLlTsDYS7u2iGrwsHspgevSqpUER6gPVWFkpwLJF/uwVhM7Wx9vL2yDJ1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911210;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=lK4dD7WhGEUuGmV+7nYcq1BeP1qvig41ibdlPZKxAfQ=;
	b=2uswrW9zl1MdeXrqUwxdw+VYLhLqMGoHK3N52dD+ScPZvwiFGtrhuJUE9zDt0qsj4TU2
	 iPGjE26MDyvMVJwesiTa07O8WnVVcgcfp7E3vScpo51OtZpnCQzqHteWlUyK/AQV430iA
	 7H+Sdn+pMAzYDriiQr5PdIQs7fx0fYGRVNWoqxI5KnX3ZVkVFPSqY7dR15G1/vO15YK55
	 Xi9xEJ1TWUd7NsaILP+khxhcFqHoegZubk2ziAJ7aCXqaIF4YL1P9M8jEPHQJjmw94GyS
	 jL4iGN94qPMEpD3fUooB2S65De8MPi4dVAKiVQFkxkraExPiq7SM7ki79hQXsDYWBXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Z6RDwv6v;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C2D8606A33B
	for <linux-staging@lists.linux.dev>; Thu, 10 Dec 2026 14:00:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C2D8606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Z6RDwv6v
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796911210; x=1828447210;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=lK4dD7WhGEUuGmV+7nYcq1BeP1qvig41ibdlPZKxAfQ=;
  b=Z6RDwv6vfQZlJKw5MQaB9LgO7iUbd8CiucOvkbO0jYxiudqLetO04yet
   1vUnWi8OXzpSx0vjCu5+a26hdqpQ1YbrRdb11ekFJFJ1f3Ov8+kYwXya/
   0IZbEsqtzeKbt8txoLM9mLTD+Wl77Y65udtWgbn/MTkN+IoMa4gafvKhD
   aITgtqXfVZ4ddElhH5Ds1F4otyNx7RtzMaYWG/xw7kOH430UD2EoxE69p
   m7mQSifPDF3J3U+Qw7kLDEXTTLQh1bWyje5Dyj1HY2FPT5q+fmFDP6yDQ
   NZ5vkq9CV88Q12hRcKtk+MZUYJPEbX7BiF6Y5rBB/dziUTAK+YybUVuEr
   Q==;
X-CSE-ConnectionGUID: bU2R1KgSRP2G4Fm4aJ2Y2Q==
X-CSE-MsgGUID: zCJ40oIUTz2X2h84AXaGpA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5782612"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5782612"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 05:59:38 -0800
X-CSE-ConnectionGUID: LgebnM01Tu+eoSmt6SD65A==
X-CSE-MsgGUID: wyz0z9KgTv2ZYbnUhhFxBg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15613788"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 05:59:36 -0800
Date: Thu, 10 Dec 2026 15:59:31 +0200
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
Message-ID: <axqwQxU5njA2K0my@ashevche-desk.local>
References: <20261209122901.168754-1-punnaysharma805@gmail.com>
 <20261209122901.168754-4-punnaysharma805@gmail.com>
 <axqv_LJt1mjvQnqw@ashevche-desk.local>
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
In-Reply-To: <axqv_LJt1mjvQnqw@ashevche-desk.local>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 10, 2026 at 03:58:25PM +0200, Andy Shevchenko wrote:
> On Wed, Dec 09, 2026 at 05:58:58PM +0530, Punnay Sharma wrote:

...

> >  	case AD5933_OUT_SETTLING_CYCLES:
> >  		val = clamp(val, (u16)0, (u16)0x7FC);

Oh, and this has to drop castings. Yet another change...

-- 
With Best Regards,
Andy Shevchenko


