Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798477274;
	b=q6l168LtP4IRo48WzgrRHGjetHVWmXWdFDBYW/zeYrbbdtmd4rmiRnayYzyy9+L+KZ4e
	 9a0L8a01pApe+E0TRySQeN7Nb/Pzhr2SvCAYb7YMjmLtmdpeUrSncCwkzx9OXa8+HKkut
	 Y27Mt5rKH3IMy2D8x9M9IOUIG+h8RnPhJVsDJhjpvFr6/0sz4lsYN5gCTR3j8QzMkYdU+
	 FuOgSfB2LINJCCGEB0tGg/zM3v31E6H9la+OIDSfWuSTmj5sZpjcMxi/bcAVYFyc5rAVt
	 H2FcIIA7hUadM2F8ieAXg9TxxEYoZR73XIwf+tQ9zudFJKB77QbfgHIzjTtqOjtW9Yg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798477274;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:From:X-Google-Nh-Sender:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=TwZJYwpgSl3NqrbUsrdjRUdiobII+r5WPp+2tiA/Ni8=;
	b=LMOFDmQya+wxcmig871qB+796JKTAuiWdgGdRwYAgf1BMiBRlFI6v/qHK6BJVq0AfgI4
	 yJTi2Ew/raoolWqGEhqe1MZ8XCOTwJenPILBh0MumczVVP+vwcojhlr7pXV14a1Ludr1Z
	 xGP+B2eiE2SOPTPOEjyjOVPyC4ZRAnzia99lkMuguaAGjzDlSqfciyhYPN9rxB/IP0500
	 1Rpc9FNawEeRSro3hrJcqaAO6c6M2rbuT8KuqsknagPXHPrq0BH/H4fIvdUL5tIBag4iK
	 jB+txZCpqm2/uhU88iIjbip33OYPoCGJJD1qVQ7RycUH4HCNpFfTqE+E1cm6PPLJGNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="h/Ekn1fu";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A1C6606A31F
	for <linux-staging@lists.linux.dev>; Mon, 28 Dec 2026 17:01:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A1C6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h/Ekn1fu
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-930c0f9c1b1so757273285a.1
        for <linux-staging@lists.linux.dev>; Mon, 28 Dec 2026 09:01:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798477273; cv=none;
        d=google.com; s=arc-20260327;
        b=MbHTuWsd0dEWQr7d0g6DpmidY9mNqUT9UFLT2cFT0HNNSv53DobRwVg7Y11K1Am9dq
         feALO20Mcqbs7nkX0IobaEzlrUcHzHBSqT2kDpmx+z433FiHXPIiAByIZcntJOtNv78C
         I2tWNSKY3BNsgVjzWDZNH9kdnJUJi4X/VOBXLX9vPWXBQrkEq0ZYTXL9hlWWaxLlzKes
         rvl27BlVjdRRsEBoCIBJAh9B8u1hiXR48hzPhRElqxz9xF8XwffvCWBHDgMSKTXrP7Sm
         bt0uO0icsAR4TFNbBdMHnLv5K1HF7bjZWdCt1jKEb4ByhWWBofY9EShx/Tqj008UmE1z
         /oag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=TwZJYwpgSl3NqrbUsrdjRUdiobII+r5WPp+2tiA/Ni8=;
        fh=0G/QnugQKlwr5Appko+/qJOXba97KJEvUgCi0lj6Yo8=;
        b=la1Q7xHXvhX8RmXz/VTT7MCi4Uxvpb22ByyYnli8C5MD26o7Jd9mmFcrmkJTsaGRDx
         FuXRc58PoNCS3/RiPDp9x6NWF6j7w/vZXNcrRoPhqQI36EXXvdVjKvem3+c+7eBvzDIV
         3jHuL5djTL7NWThIP+pLv+n0KwwTKeX3lXF3TUbo7st21GxGH5Kkgm3pD9MOIg5em73E
         OY10h/SMwFmxNuYCpDDUex+BmGAliK7EZUm87qpX7hfyzQ/GcHQM3bkoNkGeqdvMIV8m
         IVeIbjMJeFIXpJ2CAeYs6Gh1yoEhND8BWOTa7Oim7BjYyVnI576Tzna091kWa593tni+
         uqww==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798477273; x=1799082073; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TwZJYwpgSl3NqrbUsrdjRUdiobII+r5WPp+2tiA/Ni8=;
        b=h/Ekn1fuVMwwPBiyUouQLT9gvizuHa9sYOH/j92QJML6SdbfkVxGbUoO3taL75gsgH
         vrZrcqyUW7ANEu48p6njjQYvvYmPyf1NaApC9Uukxz4mhSu7dwbkkw63LITGZRSrItHf
         NrJrfAtgSidTQALnPfk06pRN9uRtDZ8E80ZFxaU/E4QjjQBUTz3VhQOqUpGTFbrBBvx9
         VhmRQ186bUsdVhV0w8OkZ4JTA8UQr/b7iU5AjEznT7ggJJTJJsiyXmGlUTavoswmxYlo
         EdsPX3QCI3p1Gv/2kmwvVd+2OlfuKmofqNnLsW6KX7voWucuUSsalkW0aOIb4pA0Jc9e
         O2oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798477273; x=1799082073;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TwZJYwpgSl3NqrbUsrdjRUdiobII+r5WPp+2tiA/Ni8=;
        b=yrtOY9WhqP5KuSE452v3p9DOxcJ/XxJ7ghWPIA5YNzAqh5W84pZPQxs8G4lBgXKQMQ
         sZCqoq95Gd1fvWJrnuKPRjVvFHk5U+B1L25xgGh8bVBp2YPB2f+cfttdJ87VTjgnpkbb
         GkIyKs/voaKXn3IbbfLX0xowSrEifapw6J8fh8xgtW35IdWMr31N+mDzAD9Fwc3tFhuk
         JwMD9C1tqr1U6MqN0WpyFIXzdJ3qIPw75YmGgYERz4g+q3RlgRgaRDjBSN2Yz/SfsdsC
         W+V/mPoLoQK8wS7uOkcAOU96Js9uXBO8qE26f5skXTj19F4ghkeod7sIq22y9a91uby3
         9kzA==
X-Forwarded-Encrypted: i=1; AL+hErG2MVd2FrxXuGmxP3VTYkV1RlQBJ20Z7vvEIEdMh0DeyvzyffSujadW5Ioc361aC3Kl+KkTJPD01RQ763QJ@lists.linux.dev
X-Gm-Message-State: AB4q+uEoS6U1X4VqFw7f4vMqPcIjl7mlZVSsiJ3KO02hkul//+T0Dz76
	dNljRe70+wszqAeQv9udS7tzXE8ZfwdgL8H9l5Da9yNjI6lIYL385W+8ypU7rjgdowAK8KI0zU0
	mhQZGrwOs/U0c7UwM9C1H4emZyvX/ENraQh/2YOG7NQ==
X-Gm-Gg: AZFdTZcvYxtbloO+uKqDAXHFp57H3POmeMGT9ihqvBoA8eOTesJCxSfmiA2Lp4LI1oz
	THQLuROaqmLEt13bAmJ1ae8YHyRFmqBgEBiMK4zMOUu5wv23/GyROjMCej03L3EPB4s385Mdts4
	efvw9L/mMXzOD7MoWOoJ3qccKz9hn2pAU9ygFs7eikAbe+BgfDJQtxmgg+j2g6lBUaTRZ8h927S
	NBCR+2NJkfDB94D5wZraN6gqVdh9MrU3XpViU8d2dadbayDJVLVkQcEDhEv92sDsJkORRb/RlWZ
	mOz4oVxt/MgqGDLg/PGA2dur/0viyC8y74UZo1Q7Zt7sZjHzIJl11Osf4kkCjq7r2qEWL/ubaPH
	66UkdcbxOCUSSS03/HX1OHEW+RgYfRNvNPyD3joyf3l98axZ1vErN1TWiUg==
X-Received: by 2002:a05:620a:2802:b0:949:b8b0:1b11 with SMTP id
 af79cd13be357-9562af7f052mr3849194885a.44.1798477273111; Mon, 28 Dec 2026
 09:01:13 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 12:01:12 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 11:57:05 -0500
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 08:50:19 -0500
From: liu1298662399@gmail.com
X-Google-Nh-Sender: AW_J_Uo3e__zWsIk48eb31CFm77VWNNuKVu2O-CwhzEUTrMTMAZQgrdXg1vMLDlh6Y3ti6xplEzpGVoMM-i7rf0bnfbQwHVRvqPYHdOEUcCXPIue_GkvL3K3ebGOMwivwWSNJdmzBFYIh4aeRHkWdRaJMqOyAab6jDU3rCoK1gFZ63qK1tdxxrhxI264jnMBsihQi7KURvXWpPxOQ9KhIx4XTkAkl65I5gfTAGxEqC8dI1CK-q18KdvhCK-MItDpSPEYkw
Date: Mon, 28 Dec 2026 12:01:12 -0500
X-Gm-Features: Aa3M54owVjI9OU2UQZoAYtfADCgbOyddSkVouM7FUEMB3OQ_xclEAPq19Ru_O10
Message-ID: <nh-e48c101b-64a9-4c00-8db7-4697b4a5e73f@google.com>
Subject: [PATCH 6.1.y] staging: rtl8723bs: fix buffer over-read in rtw_update_protection
To: stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org, linux-staging@lists.linux.dev, me@cipherat.com, 
	luka.gejak@linux.dev
Content-Type: text/plain; charset="UTF-8"

From: Salman Alghamdi <me@cipherat.com>

[ Upstream commit 514ab98364595007d4557ecc85d7e5f012c504d3 ]

rtw_update_protection() is called with a pointer offset into the
ies buffer but the full ie_length is passed, causing a potential
buffer over-read.

Fixes: e945c43df60b ("Staging: rtl8723bs: Delete dead code from
update_current_network()")
Fixes: d3fcee1b78a5 ("staging: rtl8723bs: fix camel case in struct
wlan_bssid_ex")
Reported-by: Luka Gejak <luka.gejak@linux.dev>
Closes: https://lore.kernel.org/linux-staging/DI2H39EAAFBZ.3KI5NWN02AQ2S@linux.dev
Cc: stable@vger.kernel.org
Signed-off-by: Salman Alghamdi <me@cipherat.com>
Reviewed-by: Luka Gejak <luka.gejak@linux.dev>
Link: https://patch.msgid.link/20260508222649.23989-1-me@cipherat.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

[ 6.1 backport: update_current_network() still has the old nested block
  removed by e945c43df60b upstream; correct both 6.1 callers in place. ]
Assisted-by: Codex:GPT-6
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/staging/rtl8723bs/core/rtw_mlme.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/staging/rtl8723bs/core/rtw_mlme.c
b/drivers/staging/rtl8723bs/core/rtw_mlme.c
index 8a83d1fedeac..9b7c33ada902 100644
--- a/drivers/staging/rtl8723bs/core/rtw_mlme.c
+++ b/drivers/staging/rtl8723bs/core/rtw_mlme.c
@@ -508,8 +508,11 @@ static void update_current_network(struct adapter
*adapter, struct wlan_bssid_ex
 		/* if (pmlmepriv->cur_network.network.ie_length<= pnetwork->ie_length) */
 		{
 			update_network(&(pmlmepriv->cur_network.network), pnetwork, adapter, true);
+			if (pmlmepriv->cur_network.network.ie_length < sizeof(struct
ndis_802_11_fix_ie))
+				return;
+
 			rtw_update_protection(adapter,
(pmlmepriv->cur_network.network.ies) + sizeof(struct
ndis_802_11_fix_ie),
-									pmlmepriv->cur_network.network.ie_length);
+									pmlmepriv->cur_network.network.ie_length - sizeof(struct
ndis_802_11_fix_ie));
 		}
 	}
 }
@@ -1138,8 +1141,11 @@ static void rtw_joinbss_update_network(struct
adapter *padapter, struct wlan_net
 			break;
 	}

+	if (cur_network->network.ie_length < sizeof(struct ndis_802_11_fix_ie))
+		return;
+
 	rtw_update_protection(padapter, (cur_network->network.ies) +
sizeof(struct ndis_802_11_fix_ie),
-									(cur_network->network.ie_length));
+									(cur_network->network.ie_length - sizeof(struct ndis_802_11_fix_ie)));

 	rtw_update_ht_cap(padapter, cur_network->network.ies,
cur_network->network.ie_length, (u8)
cur_network->network.configuration.ds_config);
 }
-- 
2.34.1
