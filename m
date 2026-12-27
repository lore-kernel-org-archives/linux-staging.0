Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798382629;
	b=Gssy+GwOoFTOPOg2cd0u0VtgiJ+dk+hoOIyKRaElINhV89Ur4rXS/nCKXeGWuo+wSTC1
	 /LT5NG0ZGhhMrJmZCtY5HcvGYKa96deZgCqgU6Di1pEFNvJWM26utgXC+N5fUoyEye/X0
	 1lxtrob03iePVm2nCJuB79gHbkMogclB7qZT7TN8dZM3/wS70/X8DWaqUzn0VY0q9YBz7
	 Pt6kzbu+tE4gn49tduoDpX+y4vrzA2yblLXMAM9T61DEqxivQgwQVT9aFOcrsFfYalJfS
	 Cogvsioregvf2eYQ/6VPg8ioAnhVTrbwdCAV0FcIXWOgZDoKl7Su0rrocWZZPMmINIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798382629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=8fonR4DjBotsZa72YPmt//EpayvXPE1Ui79tvoKo7cA=;
	b=OxAL4EWXs1fnZz2BlJhG3QB1KC1arxxiT4QW3H4/i6k3K36UXOXce595bQoxeZldY7Bx
	 AZLWlX2q6ft8meOz15oPfVhKmLh0qSMWF+8YESyj/NBD2NFFcH+2vW9Gba53Wdrc+MAU0
	 F8BCqutGkDm8CN5D4HL9aY1CSZWv3UXpGHItFTUu0leGEAC2lIcmSS5pT3aPvQackdmR3
	 asynmgeA9UUcLelOO4Hm0pwJ0n5db9UNR6JrRsm9UFTPYpWk6DGELvYRSQroFtgpYjsWD
	 YIQNvK3IuUUWhdZbck+FKsRCix2pQIdCSP8ImHxIzZAFAu3x7L1euCYUw6UCott+8HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bqGAuWbv;
	arc=none smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8705E606A336
	for <linux-staging@lists.linux.dev>; Sun, 27 Dec 2026 14:43:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8705E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bqGAuWbv
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c5c9ca2d73so2792689e87.2
        for <linux-staging@lists.linux.dev>; Sun, 27 Dec 2026 06:43:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798382627; x=1798987427; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8fonR4DjBotsZa72YPmt//EpayvXPE1Ui79tvoKo7cA=;
        b=bqGAuWbvsfZCSPUAb8BRyvn2jrdxnfZbSRz7krfwRjqrez8mw1ypEky3ZVZ0+ej+BE
         D9qLBVu2mERJCpIP7Gqaw9nqSzXnpNlSkCbsKRbG8QGglQEegS9AVdSowf0lGNRlK7Vo
         sQC4Fe5u2YxwHvh9o3wPQyMCUI/dLQXKhyTrn2Xa+pjdFe/SWbtRBCBINikOi6bzDNC/
         uS7jymEg+j/5dMfIGGRAzKMK0zz4+CyY6u4vCpNiq9hPd7YVxCZPwBB3skT7xPvUary+
         X1FuYGRI3ST/U8fRnp0RMzwzBhRvcE163ekqNT8TZ7CFrqHYcMnL+aVLI7eUsAut9G3g
         1Otw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798382627; x=1798987427;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8fonR4DjBotsZa72YPmt//EpayvXPE1Ui79tvoKo7cA=;
        b=i6bTZw8MRTZre0beCI3fXrNt+inVMeCZJRel51q4d7bGDz48Gg1VjWFdDGcIHZyIMK
         HUqsMdE7wlGjs+tLdlxELED8o856bgGKFENa/o9xuCPLP5ydB/CwjrU/zu1z7stwE8qM
         QNmJNc+Q/+DTPu55/OgnXl+E+U7kctduKjlqBSTSYVRuHPQwnM9tkarGlwkVG5E4cfZu
         4hy8+lZqXDbRxZ47XEWX3sj0AkzdKd3iPoVRn29QHd5V/gviwC8l6yLUBFCGijf5Ns3z
         vMpUlalPe716wKc4BaahaQfRol9tr9w6SV60mQsdUTKzWMINhxk4MYIui/Lw+X3o2JLb
         AdIg==
X-Forwarded-Encrypted: i=1; AL+hErFMW49HSFc76f2jV3Hmj1FyLNPNNu22BCnyh6XFd56PEL8LjIZr39fR5UuFwbLtlew9yKYH/2smpNHiAeRQ@lists.linux.dev
X-Gm-Message-State: AB4q+uGRNv/ck+jXYqPegB91TDYnFBQOCLt5tTjGeEA5DpiyJcdYJyk9
	IoCC5QQ3vMhKMaclIA4sAxIoBtHLJIa9i7cuB3nYNP8UZ+1582h+yn0i94UGUbOp7R6FjA==
X-Gm-Gg: AZFdTZdUOohI65U1bDlO/pRa0yHnm9giAZ5NklVcieWfqXkWtrvXW1bkGq2wc+2OmC8
	12MQ2XaTHqSUmb2FRpn3BqNTu9HHz23UzGcyV5h1Mc9DnF5HSwMvzIqEUOjqNiz+PxTvMIbiqDE
	ob8w5O/L7tI4S3etUxWILlH77utP8/x79dtA6h0TB3Nqdrr2S1LOsH5JwhfG7QLXcPiaNdXZ8Qs
	xCbX8IolPf9BoSvkmadfNdEXJmnGZw9eKXgf1cUZw//+lSYprHQTQChXeQuEr5xi9bul+gHqbrP
	ILNAEBrRg/kRgDRogzFlE1ObisfouEYPFhOSCeXHQBHqRyD20qdvtx/mFQMJcJgque7OA8Wcfem
	gYtaNk8vD8AE1YCqkEVTnUSLQR3gION19C6KnIJPE5pzxC5W5r27o8SU1kPlaCnEHqDA7jbPggF
	BrY9ZKQ6J97f9SAlzZ/CHhTQ5PoShNYuXEJ0kGRb7jssSY4vPWCphXyaVzV7ZmEQ+Eodlt3IzzP
	BlbcdOPn0VD4xLDk4FnD6K3woZ3B1OTc3eFNKuRC1vBDoqeMadM9cWwmUnqfl2rHWPONCJYbIaA
	2L7Wl/AmHIUsNUzBDkozo3O7hXsDWldDAhcki1m0GuSvrA19feR7BqtruVW3XNIXnkNjeHzR/Ug
	lLYmipiLxcSaGPBupSsJD6oDG88RcStMBoTcXnBRmzg==
X-Received: by 2002:a05:6512:1251:b0:5c3:b41c:dbdc with SMTP id 2adb3069b0e04-5c5a3cfd759mr4184123e87.17.1798382626324;
        Sun, 27 Dec 2026 06:43:46 -0800 (PST)
Received: from [192.168.1.119] (189-117-107-89.kamensktel.ru. [89.107.117.189])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5f8815ae7sm445925e87.15.2026.12.27.06.43.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 06:43:45 -0800 (PST)
Message-ID: <6c1c5e8b-14de-400b-926c-0efdc539ad56@gmail.com>
Date: Sun, 27 Dec 2026 19:43:42 +0500
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] staging: greybus: uart: convert tty_minors IDR to XArray
From: Nikita Rusakov <nrusakov079@gmail.com>
To: David Lin <dtwlin@gmail.com>, Johan Hovold <johan@kernel.org>,
 Alex Elder <elder@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: greybus-dev@lists.linaro.org, linux-staging@lists.linux.dev
References: <3ad46f6b-d1ee-4d90-b361-cf775cad6861@gmail.com>
Content-Language: ru
In-Reply-To: <3ad46f6b-d1ee-4d90-b361-cf775cad6861@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please ignore/drop this patch. I just noticed in the lore.kernel.org
archives that the exact same conversion was already rejected on
2026-12-04. Sorry for the noise!

Best regards,
Nikita

27.12.2026 19:38, Nikita Rusakov пишет:
> IDR is deprecated in favor of XArray. Convert the tty_minors table from
> DEFINE_IDR() to DEFINE_XARRAY_ALLOC() and replace idr_find(),
> idr_alloc(), idr_remove(), and idr_destroy() with xa_load(), xa_alloc(),
> xa_erase(), and xa_destroy().
> 
> Keep table_lock around the lookup/allocation/erasure paths to preserve
> existing synchronization with gb_tty->disconnected and tty_port_get().
> 
> Use XA_LIMIT(0, GB_NUM_MINORS - 1) to match the previous exclusive upper
> bound of idr_alloc(), and map -EBUSY from xa_alloc() back to -ENOSPC so
> gb_uart_probe() continues to log "no more free minor numbers" and
> return -ENODEV when all minors are in use.
> 
> Signed-off-by: Nikita Rusakov <nrusakov079@gmail.com>
> ---
>  drivers/staging/greybus/uart.c | 21 ++++++++++++---------
>  1 file changed, 12 insertions(+), 9 deletions(-)
> 
> diff --git a/drivers/staging/greybus/uart.c b/drivers/staging/greybus/uart.c
> index b7fa4bef2e..e5b1247115 100644
> --- a/drivers/staging/greybus/uart.c
> +++ b/drivers/staging/greybus/uart.c
> @@ -22,7 +22,7 @@
>  #include <linux/serial.h>
>  #include <linux/tty_driver.h>
>  #include <linux/tty_flip.h>
> -#include <linux/idr.h>
> +#include <linux/xarray.h>
>  #include <linux/fs.h>
>  #include <linux/kdev_t.h>
>  #include <linux/kfifo.h>
> @@ -66,7 +66,7 @@ struct gb_tty {
>  };
>  
>  static struct tty_driver *gb_tty_driver;
> -static DEFINE_IDR(tty_minors);
> +static DEFINE_XARRAY_ALLOC(tty_minors);
>  static DEFINE_MUTEX(table_lock);
>  
>  static int gb_uart_receive_data_handler(struct gb_operation *op)
> @@ -341,7 +341,7 @@ static struct gb_tty *get_gb_by_minor(unsigned int minor)
>  	struct gb_tty *gb_tty;
>  
>  	mutex_lock(&table_lock);
> -	gb_tty = idr_find(&tty_minors, minor);
> +	gb_tty = xa_load(&tty_minors, minor);
>  	if (gb_tty) {
>  		mutex_lock(&gb_tty->mutex);
>  		if (gb_tty->disconnected) {
> @@ -358,13 +358,16 @@ static struct gb_tty *get_gb_by_minor(unsigned int minor)
>  
>  static int alloc_minor(struct gb_tty *gb_tty)
>  {
> -	int minor;
> +	u32 minor;
> +	int ret;
>  
>  	mutex_lock(&table_lock);
> -	minor = idr_alloc(&tty_minors, gb_tty, 0, GB_NUM_MINORS, GFP_KERNEL);
> +	ret = xa_alloc(&tty_minors, &minor, gb_tty,
> +		       XA_LIMIT(0, GB_NUM_MINORS - 1), GFP_KERNEL);
>  	mutex_unlock(&table_lock);
> -	if (minor >= 0)
> -		gb_tty->minor = minor;
> +	if (ret < 0)
> +		return ret == -EBUSY ? -ENOSPC : ret;
> +	gb_tty->minor = minor;
>  	return minor;
>  }
>  
> @@ -374,7 +377,7 @@ static void release_minor(struct gb_tty *gb_tty)
>  
>  	gb_tty->minor = 0;	/* Maybe should use an invalid value instead */
>  	mutex_lock(&table_lock);
> -	idr_remove(&tty_minors, minor);
> +	xa_erase(&tty_minors, minor);
>  	mutex_unlock(&table_lock);
>  }
>  
> @@ -990,7 +993,7 @@ static void gb_tty_exit(void)
>  {
>  	tty_unregister_driver(gb_tty_driver);
>  	tty_driver_kref_put(gb_tty_driver);
> -	idr_destroy(&tty_minors);
> +	xa_destroy(&tty_minors);
>  }
>  
>  static const struct gbphy_device_id gb_uart_id_table[] = {

