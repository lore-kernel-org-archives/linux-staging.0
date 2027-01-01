Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790613;
	b=1TYG/UAdxH3cnzruoBijfo7XI+r29ch+fJn0BxLXJeexFWM7tTs6gCqJi1+0y04v/ji7
	 YL8OzSrtSmJ3FBbQDI4mfRTKUun17WSAD3Nru49WVvSckPvbknohZj/Vspeih5VtPB62w
	 4JE9cOXrv2SVDrXTXmGO3WIrpb8XEc4F6WWQEAetyUQwprSviU0VYWnhxlfIS3KO3/jKZ
	 5ExSKQujyHZvtXFbJLJdLLIencxA8/gZ7xa1c3EK6UuUNT6fuW+t+QlvZTCXFziRlaZUx
	 XzIHyDfCLy+ThXp1Lxa8UY+DhGAsrQbMAe97tGV/Oke+hC+fRWn46XNvV5IGJdbWehQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=OlsvV7ZuFNpS798xF6C8RQVq3v7K9Xqflvf714MpxsQ=;
	b=Euzsd8KU8lBNyABEwPitsKGdL8c3WwRA+oYnaqanh2Ci8f8VbOLlsKCVe/ktgbNjoEjz
	 XbdBL1L8vyAyMVcngaU0SI3RZPd4stxoR/agAJAy/U55QUh7Q31jxsYPOTT8cDkc2W/iW
	 giGWw7uoMI6gGE1lyKOWESY9pvJL4ChAqqBM80pZmZK1rZgIkApIz2+z+07T9MUWNvypf
	 hTZyIPaSCfN54mmhe+dJBypTZhgGr7mn1H6HBbr534fJl0rPWVlAo9lUOy7scF8xHLlBK
	 6DiojZpzhQuyhrgH4a2WaKMZuHmPQ2lB2c7FJ7G7eTDzZY+F/kGfgGCatZiycYCYSdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x7ksjm8+;
	arc=none smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AAA1606A31F
	for <linux-staging@lists.linux.dev>; Fri,  1 Jan 2027 08:03:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AAA1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x7ksjm8+
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3c3a4fd24eeso63343911fa.0
        for <linux-staging@lists.linux.dev>; Fri, 01 Jan 2027 00:03:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790611; x=1799395411; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OlsvV7ZuFNpS798xF6C8RQVq3v7K9Xqflvf714MpxsQ=;
        b=x7ksjm8+IkxnP3KUlSKn3Axnv8CoaTNk7NP0p0Okztcbq4x1RpF9RTq690nyY/7Cx6
         D8aWjpZb9/JXrjX+3cD7bPRqp+w6xmz0ZIyo3uApv0WM3GhVp4A1c5b6VrRFJ3IFGOdd
         oGelJdC++KcZKeZ1u7/fGH02C0yWZRHU05TmCeFekFpsSfsvzj+q+Zhr5d0CrChgaihx
         9qi4+D9ewYiqRedCaOeDxO/nd2EPlk9i+Z30fgaHjiSCErqgEQGKHD6UnWrlpx6s9WXd
         JzQnXY8OzSRFYw2XPhrw4C+bAvJQb9dNrXNRiaKy5BX10b8SeyxVEw8KgZxJMaZ9NIx7
         0XbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790611; x=1799395411;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OlsvV7ZuFNpS798xF6C8RQVq3v7K9Xqflvf714MpxsQ=;
        b=ESlyqK+yDUD6Dp4kJUpEFhvKMOS+Lcv4ChQmdblm59cD7p6oDbUmqN5LGyW+2xM23T
         joUJbV5aHq1U2RXOdi/AwdJjpzOS2yj4jJ4NOrf4scbtz5gj3a6M4wFHqpMosmBjJJ5X
         JY7XxTnjRpLt9WeDD5E/u6VYOx4TBbn0NvI+8n64EPPDcalt10jXysxLMSINhf9xwyoe
         mJRjSWxWXZzAjbda7yrwWa5TID3jrD4xU6t2n9eo4JYs6qI2kmOe1iuJmwon3b9JpruG
         FWRUKxcKXDqbnU8iMEPIqPPGE7zSMoT4h6yv0lKR0fZvFhWor3Flq2Gzpp87lhX8XGdQ
         MHSw==
X-Forwarded-Encrypted: i=1; AL+hErEC9pCPmwk4Vhl5h0tIxZEUp75Z5y05B+mZiXsvqId3tKxdoDnV7q9TouE+vXQ+CfymsqqwZH4we37WNP00@lists.linux.dev
X-Gm-Message-State: AB4q+uHPiCFaOAl82Alxry6xK9ntVt0Y7a69jEnOyd9XwgJFqlWVwopR
	JFSKju3shNFBHH5iN5b9jnElLQ/UtNqx07605IKxExoW8D2z7ME+bThk
X-Gm-Gg: AZFdTZeJLiUGqCckjnvThd6rc9/zMQ3yvONEJ5AlZnzqmhj95vqglBFsZmlvDKU2cXP
	wt0XXoHIp38l9Z3DMrMOXreeLgKAyHM8tmGuUaDVK/90l8M6h+lRHr/xgeXJDzGZxNHwC6Dhuvy
	h0aM1YH6bMMSK+ZcIbazoBYVZJp0EPAfIk1VxrcmTaxxeEB7lg1KmO9vO18xe5/sYGZc2fDSakw
	NPcto8oQ1MIOwDBz0iJ+BK4EUiAi84yhTCb/rZYZyVWcy6N28ceWkiFZ8I1dJBCm13JVPherdEt
	THLd5fINqm3ISaXPJLq+jexkqp/jrwht6gjHSRB4QLmoHjex66Zwoqf/hj6u+PMtviHRpN1/yBP
	cUJ0FopKNdd57zMC6UY9ruY5zPUVt7k2ympz7mloFP4HNz/I8xUTytOvJqLf6vM5O5O6Q7N62TM
	8y78MY1bio8JBTVZPyOyr7SihmFFRlseC77zvQYK1pSr74zEicfk1ZpWm3Y/h3oJfr17/bliL9O
	K6dG6Siw/sNpj2CytRIXOnjAqgpU9Jg2PIPNLmz8QTdVBfim8jiUJPJW6G3UDtcdLCzvPNhknOb
	jiH9E0ZdkPjloQtLbLv8J5weDCIAVrM+Oc/YazMTuYssGYI9FnU=
X-Received: by 2002:a05:6512:3c8f:b0:5c5:50a0:1a13 with SMTP id 2adb3069b0e04-5c5a3cf7ffdmr6923064e87.19.1798790611243;
        Fri, 01 Jan 2027 00:03:31 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2027.01.01.00.03.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:03:30 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org,
	linux-staging@lists.linux.dev,
	me@cipherat.com,
	luka.gejak@linux.dev
Subject: [PATCH 6.1.y v2] staging: rtl8723bs: fix buffer over-read in rtw_update_protection
Date: Fri,  1 Jan 2027 11:45:58 +0400
Message-Id: <20270101074558.606-1-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Salman Alghamdi <me@cipherat.com>

[ Upstream commit 514ab98364595007d4557ecc85d7e5f012c504d3 ]

rtw_update_protection() is called with a pointer offset into the
ies buffer but the full ie_length is passed, causing a potential
buffer over-read.

Fixes: e945c43df60b ("Staging: rtl8723bs: Delete dead code from update_current_network()")
Fixes: d3fcee1b78a5 ("staging: rtl8723bs: fix camel case in struct wlan_bssid_ex")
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
v2:
  Resend through git send-email after v1 arrived with wrapped
  patch lines. The diff and commit-message body are unchanged.
v1: https://lore.kernel.org/r/nh-e48c101b-64a9-4c00-8db7-4697b4a5e73f@google.com

 drivers/staging/rtl8723bs/core/rtw_mlme.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/staging/rtl8723bs/core/rtw_mlme.c b/drivers/staging/rtl8723bs/core/rtw_mlme.c
index 8a83d1fedeac..9b7c33ada902 100644
--- a/drivers/staging/rtl8723bs/core/rtw_mlme.c
+++ b/drivers/staging/rtl8723bs/core/rtw_mlme.c
@@ -508,8 +508,11 @@ static void update_current_network(struct adapter *adapter, struct wlan_bssid_ex
 		/* if (pmlmepriv->cur_network.network.ie_length<= pnetwork->ie_length) */
 		{
 			update_network(&(pmlmepriv->cur_network.network), pnetwork, adapter, true);
+			if (pmlmepriv->cur_network.network.ie_length < sizeof(struct ndis_802_11_fix_ie))
+				return;
+
 			rtw_update_protection(adapter, (pmlmepriv->cur_network.network.ies) + sizeof(struct ndis_802_11_fix_ie),
-									pmlmepriv->cur_network.network.ie_length);
+									pmlmepriv->cur_network.network.ie_length - sizeof(struct ndis_802_11_fix_ie));
 		}
 	}
 }
@@ -1138,8 +1141,11 @@ static void rtw_joinbss_update_network(struct adapter *padapter, struct wlan_net
 			break;
 	}
 
+	if (cur_network->network.ie_length < sizeof(struct ndis_802_11_fix_ie))
+		return;
+
 	rtw_update_protection(padapter, (cur_network->network.ies) + sizeof(struct ndis_802_11_fix_ie),
-									(cur_network->network.ie_length));
+									(cur_network->network.ie_length - sizeof(struct ndis_802_11_fix_ie)));
 
 	rtw_update_ht_cap(padapter, cur_network->network.ies, cur_network->network.ie_length, (u8) cur_network->network.configuration.ds_config);
 }
-- 
2.34.1


