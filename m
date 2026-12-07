Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646365;
	b=IFChpBCl2IaVdLaN8HRgqCdJQ3VToNwMDkZEKxNqlbrG1Fgmt3ILVD8gIpdgL+qWx1SB
	 2LCKANckLjPaBMJExtpfXWdvW9pbNNG/cpfrtsGm5RQooS9+uXniEvpTidLaGfpe2bdRb
	 dvAXUGvXvH7jIKOyJ12gIF3S163AGi1B+PLcXWduI7g91IROpdW/kH1i1IOEqdTB5PkdG
	 66nUzP1jPfL2r7vk/XlHQW5QcYAtWKjKhTf2ZtUMSzimsvs0i4PxnftVriLnvBJGhxDth
	 L9fR4RSYxVfDr1JZ4TRpI/4a0vvJPsgGfLJfmpGHfW41ucVYrOKte05+lS3g9bnzRAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646365;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=25YKhiNTEXQ+eqqSwIK+uQMOl+EY+WqCu6zSTqQxZhI=;
	b=dch/dPh2TIf3b0/Jmeku8FrJIP5+IRNFRLUYqKHiClUrakqXSbH3koL+4XfEpoy+trEb
	 3lJuBmWXWF7Jjnt4gh5bRSnF/nQh6ZhTYVlOwO08kok8PL9Hs+frXmMTyCVkvn3I/j7Pg
	 FPLARdMvhegDYt+YxdTyWK7DwrnvmA3z3uQNoq19IOmwftPcppbZqQESr2q1QOFUMBi6j
	 +1nVVKkhKU4UHk2xcVnPKS8+Sd4ZEZ1ggVqFVgSmyrMpRBS0+zmp+MjYf4C8OnaXOEgHC
	 c40fVmTxqEiebPgm6i3c0IrtMtXdiIDadZ8gdX+zgDap1EYwkxq5uhwoQ6K5uXmmt3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vBenCvGp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4BFC606A31D;
	Mon,  7 Dec 2026 12:26:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vBenCvGp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2C451F0093B;
	Mon,  7 Dec 2026 12:26:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796646365;
	bh=25YKhiNTEXQ+eqqSwIK+uQMOl+EY+WqCu6zSTqQxZhI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=vBenCvGpYNuY9mG9jwFnlWpPzJ+rz1EZqXeiP/PPmsBJ5FCkia+CifrW7xmUKhZ+r
	 OpIU/nxZ0xqzofb8cFQcM6FUffVs/D+Erx8TyJ52yG6NLb79G8sngBWMdiNR/VSfVy
	 VA9YqxFq+ckKkmtvro5fCIJGHXXMfwHNtOTMozJo=
Date: Mon, 7 Dec 2026 21:26:03 +0900
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Victor-Marian Albu <albu.victor.m@gmail.com>
Cc: Dan Carpenter <dan.carpenter@linaro.org>, linux-kernel@vger.kernel.org,
	linux-staging@lists.linux.dev, parthiban.veerasooran@microchip.com,
	christian.gromm@microchip.com
Subject: Re: [PATCH v2] staging: most: dim2: add missing Return: documentation
Message-ID: <2026120720-lend-circus-22be@gregkh>
References: <20261104205108.1041666-1-albu.victor.m@gmail.com>
 <20261105202110.1081296-1-albu.victor.m@gmail.com>
 <2026112048-dimmer-ravine-ae33@gregkh>
 <CAE5KA-PZzGXhkqwx27LdEFxHv0gHN83p0k4gC1NW0TQqNRyTHg@mail.gmail.com>
 <CAE5KA-MjuP6T8UWMhhmPP6yg=YCQrtGXz3zdb3V1aCOHGWYmjQ@mail.gmail.com>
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
In-Reply-To: <CAE5KA-MjuP6T8UWMhhmPP6yg=YCQrtGXz3zdb3V1aCOHGWYmjQ@mail.gmail.com>


A: http://en.wikipedia.org/wiki/Top_post
Q: Were do I find info about this thing called top-posting?
A: Because it messes up the order in which people normally read text.
Q: Why is top-posting such a bad thing?
A: Top-posting.
Q: What is the most annoying thing in e-mail?

A: No.
Q: Should I include quotations after my reply?

http://daringfireball.net/2007/07/on_top

On Mon, Dec 07, 2026 at 12:00:02PM +0200, Victor-Marian Albu wrote:
> Ping on this patch, [PATCH v2] staging: most: dim2: add missing
> Return: documentation:
> https://lore.kernel.org/linux-staging/20261104205108.1041666-1-albu.victor.m@gmail.com/
> 
> Is there anything you'd like changed, or should I drop it?

Didn't Dan have comments on this?  Why not address those?

thanks,

greg k-h
