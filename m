Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341929;
	b=foo58vUyC5s+Ohf48aBqzP0s+WUDVxt+8ZCmWQXOq9jCjM59J1yvpQF+gjCGVHx2PN9F
	 VHp1ayJvlVqdBT9EYlOdR8ixPvdAdysEUK6ImpiXYD8jDLaIjTeW9UAbBsf3Mv2jxyEw1
	 /lL6KrHnHCbWoWsz0nDEPSBW+GYeAcTssdbJvbiJL0eG4CvkKsmwRKexi8GQdjyOxE8HP
	 vDX/fk1HJK8JQSZNl2xBi8PK1y3eh/eSJZGvNBwnj1YRFnVcFzDUBi22iivYkw2R7Ml/T
	 HOOtZUZtRA/j9m53EieXuak3aYLcrDIakBQdmJ4wzfyz0rkEiBxxbmTP4npyk92iAYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341929;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=QVr1UEfi0LsKM1nhwlDgemXhJfRbGEAQhgqWZ8BjYuM=;
	b=CY6OJt4YPfbxfX4bkoyN52jCOW90GOdvjx9wsJe2kKTFBfX4y4Ab3Qib3UkKa8ac9GRW
	 k30Lj/BLGolDgy/XOFfeu27pPJZJTN3CEb8f9Wwi1O7oahkAxwKeDJE0Y3SRYxGRnu4Hh
	 iCpFfGB+EYQZCDyAo+WJwcCo3gweE6SRFnVDsmlwrsinrv2JSQd3zVAHDGkeZi+Hnhjqp
	 Jh/ir6x3BGPUBTeNVvlTM5Rw+u6A/h2VZ/FL0ZJvTiz0d7Q5SbDTKxCrf1US6ypmLc9E8
	 CCsoNoVqsg39ZxHfx84cPx3efwo+GXW60GBS2e6u0TNxDrJD7SN0fbESwnW4dOLtrLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PDsK4PnP;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F180C606A31D
	for <linux-staging@lists.linux.dev>; Tue, 15 Dec 2026 13:38:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F180C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PDsK4PnP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797341929; x=1828877929;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=QVr1UEfi0LsKM1nhwlDgemXhJfRbGEAQhgqWZ8BjYuM=;
  b=PDsK4PnPSwNcoT+r0y3B3pMGt/AtWxXmlLIaPKVR7UEBYAISPNE7Y3wK
   k0ehszeCmJG6WEmAfytqdz7cRS6Kg9h6025Idm6xLkH8mj8HEngAaIVYG
   Wwf4rvjUMMNrFmiXWpczA0qMoub+9Y0CAeKXyhUnL2ST1Wdmk0wjDVkRb
   oEKPTWRu7TiC7SQb5C4CY3xtx+IGW4H5GLKru7UZgB8Zw+glznUDzVvqF
   bWgdSg4AZYbslcKfeRC5NTCvNEsS+iqlw4qle3tJHQIGU4k6ZgNGq6z3D
   ivZtH5605KG+3aMu+sihLazswrsoAZ/Z9ns2d8dKKEvua53h+j45LAoNc
   Q==;
X-CSE-ConnectionGUID: Z9m+yZ1XSiOjfJfUuzlOMw==
X-CSE-MsgGUID: GzSeRLtXQy+VKLyZSTKlxQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6326215"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6326215"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 05:38:49 -0800
X-CSE-ConnectionGUID: EXp67ICNT8C2wmPj8Ip1gQ==
X-CSE-MsgGUID: iINPhjxvRfyH+p8ewzLjUw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="16848874"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.244.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 05:38:46 -0800
Date: Tue, 15 Dec 2026 15:38:44 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Ashutosh Yadav <yadavxashutosh@gmail.com>
Cc: Andy Shevchenko <andy@kernel.org>, Hans de Goede <hansg@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Matt Wardle <matt@mattwardle.net>, linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org, linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: media: atomisp: put trailing statements on next
 line
Message-ID: <ayFC5I2SSex-Tl9p@ashevche-desk.local>
References: <20261215124644.41395-1-yadavxashutosh@gmail.com>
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
In-Reply-To: <20261215124644.41395-1-yadavxashutosh@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 15, 2026 at 06:16:37PM +0530, Ashutosh Yadav wrote:
> Move trailing return statements after if conditions onto their own
> indented lines to comply with kernel coding style.

Is it the only issue of a kind?

Also, read linux-media@ mailing list archives to see what's more important for
this driver.

-- 
With Best Regards,
Andy Shevchenko


