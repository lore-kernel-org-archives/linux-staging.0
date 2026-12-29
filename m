Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798539826;
	b=ExgW/yg97RPZgQTw3/P9bma8Wio2wNjR2rcz3ChgHx5fHQi/lBXPLy/byVHTvbuFpLzf
	 LxusHJwh5dMpoUTJ0lPR74Nl66i9T5rFtsmTHh+2xjbJULaZxyuhfdcKmZ8leguYhlqwk
	 HZpYV8oUghSWcqE4VlGJse03YfFRu/vUiIH10PwSIf1hXErdjUMlzh8J2zfqk6i9KsF7S
	 JTocQju98mp56do6YTFGWbhhaCCMO0UMQWlyzILo30ue6npUomnuUyE52GXnYoF1FogHX
	 9HkoojKnbTlEQt5O2N9DgLRjwdjZE6MqTnwq2y2XnnWVqsMQWdsBi8SwaEUyeN/DyyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798539826;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=SXkoS2AUjPrHW36yVa0Gf1iVXb6+vIVRnjaf26Pct3E=;
	b=4hROTwJVRn4CLxY2SmXbObsMzr8WYp1Sc8Ej4gSSk9DSx8ghvLXQF9EPw3Lbql5R1bjJ
	 s+5siK6h19OIQd73jrWSkmnauzBvpKH2awSIfho8IW2kT4x9ar9i/CbpiBej03nWoEg1I
	 dwNhO4BgudESpu8p2yZqT4/jl2YU2KvI78H9Mb+CTXz17IGlJOyumhq0+D4i6vxhJC1OC
	 yOtZyf6RpSvkxvGDlngkN3Wtbr0fdMn7jgmZNoQoxGf/Dg4Av78QT/bP7LxH135Y0TqDm
	 m8kbg3QgpjovGoZs4Jpe6Er+6iBJMGwQ9Ld4jrtrrIo8hsR1colz2tDM1qMISgxfwHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nPYOs+1r;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D306A606A330
	for <linux-staging@lists.linux.dev>; Tue, 29 Dec 2026 10:23:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D306A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nPYOs+1r
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798539826; x=1830075826;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=SXkoS2AUjPrHW36yVa0Gf1iVXb6+vIVRnjaf26Pct3E=;
  b=nPYOs+1rChDip0/daP5c4chu1Z2Dai5Y7RQXH13q4S5KCZ7XNJbf8zoW
   nRHvWpt42oogV9P7GOBQ568y6OkjKpY6aXSkDP/dbi8xE9EQGw/Saw1g1
   RkO0cfz2GjxIFTWn2718uTSJ6q4gvclFAPCPcV5bEXHUdmUbHGZNoe5HS
   kB9+RjIpob7udKVkr7oS7YQpKd9nAkUgUGoekYWQZpH+I96wxUKiQ/lyT
   pfTBsk7yRFsPjkrBLB4YDDMQ8VcZD65Brtw1GFcdkYwWWXMDRuKNA6Kqg
   /8rdG5u+H/xkMRgSqbVsaNpM6VpsB2+u+8UWui7VzMeTG1iauU/uau/7/
   A==;
X-CSE-ConnectionGUID: nGW4G8ZDR0S6Txjxhx1pcw==
X-CSE-MsgGUID: MkvnxdcbS2mAKBeNxOaMwQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7430793"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7430793"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 02:23:46 -0800
X-CSE-ConnectionGUID: UuuclP2UTRuk62o2X2h+ig==
X-CSE-MsgGUID: CdK9Z565SsC5kwyUuhrLQQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="17092596"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.230])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 02:23:43 -0800
Date: Tue, 29 Dec 2026 12:23:41 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Nikita Rusakov <nrusakov079@gmail.com>
Cc: Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: fbtft: drop unused argument from
 FBTFT_SPI_DRIVER()
Message-ID: <azOKLU4mbMNXglNx@ashevche-desk.local>
References: <d2356544-c1b9-43ba-8d0f-8fd0304ffe40@gmail.com>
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
In-Reply-To: <d2356544-c1b9-43ba-8d0f-8fd0304ffe40@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 27, 2026 at 07:02:06PM +0500, Nikita Rusakov wrote:
> The _compatible argument of the FBTFT_SPI_DRIVER() macro is never
> referenced in its body, because the OF device ID table is defined
> separately by FBTFT_DT_TABLE() in both callers.
> 
> Remove the unused parameter from the macro definition and its two
> call sites (FBTFT_REGISTER_DRIVER() and FBTFT_REGISTER_SPI_DRIVER())
> to simplify the interface and resolve the checkpatch.pl warning about
> an unused macro argument.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>

-- 
With Best Regards,
Andy Shevchenko


