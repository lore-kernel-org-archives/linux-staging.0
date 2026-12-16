Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410942;
	b=tja6CzD+BKWz0xobPjHQ+vn6IuQ7WKsn4xTv8AJBal3Mkh3VZ8clQUvVUBQFvc7qA+bg
	 6AfcOebbj+C0+XJpWmldWRc0cVUOJsejYXGbHnejHPtPkbGdoSqa61zKJSmI8O9a1mwkG
	 mXdI8chqnCGQ9Dbf37Zy/wiW/4hgxHHqKteJlr349jjTzr2lPgfrauzkb+2DpgFUyWftT
	 06kzGLTywUC03JwNVE+Gz+1Vz4iwlSVEfsOMWyEzn6661PoI4tVxYcrZJ/UjNAQhJpDYt
	 16oshQTUFqoxTn/GO4Uo8f3GoF4XvAM4bG3CSI14w47v9TNDH0Eo/3g3Wb6alxqNyxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410942;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=TAJP8yRkNtje7DTV5IqzmR/UFvW+Fv/Ei0vmEaf2kQg=;
	b=dnVbakyMYJyy296xiNpSLqAYU6Vx7XeGoTU3lpNtbo1jMgwfSRqtOqmN87EpilXtewbV
	 ixTlcwyWRbceLcWl9SLtydLsfzMMYcu0jNkUHLhKkrUSIIHiGUyg67Dqh3YK8KxfhXJ8o
	 JDrIueImfPTRsGgwpc6deOl98LVGx5MaFlrH4sfUeq54buUQMsLJ0QIUqKT1h95NxxTyy
	 2qGZgDRzfvtegFQ0dW0Piiweaw4h3PmWigFALU39btzVdHH561Oqbee4ClOUgYiuOb/3E
	 l6pSr0UA92Kp07XSGGO4AlngEIiDNvXtSqLBNFE6VH2Q97LTdCHTXfHAUNN1Yxy7JPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NotFJwH+;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A215C606A320
	for <linux-staging@lists.linux.dev>; Wed, 16 Dec 2026 08:49:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A215C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NotFJwH+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797410942; x=1828946942;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=TAJP8yRkNtje7DTV5IqzmR/UFvW+Fv/Ei0vmEaf2kQg=;
  b=NotFJwH+FDvfE6e+QVVx8+Tc507xlMsAS32246zZYeLw0H95DNRbvowR
   WgeoU+S1HSACNg5hBZtOC7qbvQgGQs+eMZF0+5JdTaLmlDISuC4piwCyP
   26EE6pAQKxRAk6bbOoDn2iIH2okS6oaTc03cbjQ+xpBhrdRrGQlF5/1NX
   EbVujUrIZUNsrsHGJugroWLuMQfjwAbmp195kBzuxX0Zr0m9p7rHYlnsb
   WtatsE7tfcFWRMRuksggi+ZOcF0poGl2bOxsRvsqz4dTSa+EgWFZE8c4e
   PwKOaaZfT6AhT23Gvpm5U4/Qbza+Fe2Zu59d1IG1BxSrfBKJ3rMPQ3yqq
   Q==;
X-CSE-ConnectionGUID: GVpcJI2dQu2KPhefxtn7XQ==
X-CSE-MsgGUID: djkyLwHdR8u1oeUo6geemQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6619450"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6619450"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 00:48:54 -0800
X-CSE-ConnectionGUID: 5xx335zKQ3OFHrmYxD3QMQ==
X-CSE-MsgGUID: pqGamtCNSyaQ7j7M1VQlmA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17045445"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.4])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 00:48:52 -0800
Date: Wed, 16 Dec 2026 10:48:49 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Dan Carpenter <error27@gmail.com>
Cc: Guanxin Li <202635561@mail.sdu.edu.cn>, dawei.feng@seu.edu.cn,
	hansg@kernel.org, mchehab@kernel.org, sakari.ailus@linux.intel.com,
	andy@kernel.org, gregkh@linuxfoundation.org,
	linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-staging@lists.linux.dev
Subject: Re: [PATCH v2] media: atomisp: Fix scaler descriptor leaks on setup
 failure
Message-ID: <ayJQcemfnN-cDYDu@ashevche-desk.local>
References: <20261216055001.353549-1-202635561@mail.sdu.edu.cn>
 <ayIzHX2j3tzhE4tZ@stanley.mountain>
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
In-Reply-To: <ayIzHX2j3tzhE4tZ@stanley.mountain>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 16, 2026 at 09:43:41AM +0300, Dan Carpenter wrote:
> On Wed, Dec 16, 2026 at 01:50:01PM +0800, Guanxin Li wrote:
> > The single-output scaler descriptor is local to the video and capture
> > loaders. A failed allocation in the constructor leaves earlier arrays
> > allocated. After construction, both loaders can return on a scaler
> > allocation or binary lookup failure before destroying the descriptor.
> > 
> > Destroy a partially built descriptor in the constructor. In each loader,
> > route failures after construction to a common ERR label to destroy the
> > descriptor and clean up, and clear the capture scaler count if its
> > binary array could not be allocated.

> It really is always better to use normal kernel unwind ladders.
> https://staticthinking.wordpress.com/2022/04/28/free-the-last-thing-style/
> 
> The name "ERR" is bad and vague and doesn't say what the goto does.

Li, if you go this direction then I prefer to have a prerequisite or followup
to change it in the entire file.

-- 
With Best Regards,
Andy Shevchenko


