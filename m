Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796241455;
	b=uhlu8RgOWynTF9PpXFJtdF/P0u9XV8FwyaApAFIal923qCu/H5/ZUkFidre6DrGWRth+
	 iYRCSayBRDYWlUYImlZrGh09XvqhjibqUkLce8EV46Ed2WmLwCwXsBfv5rluT6akyZi5G
	 ULlE21P2PyXfcc4uEgTl44kJwA8inY6xnMtsnCtgXxiqea2vGGVcBMwkq9cgk9KYuRcta
	 VbNbkLW2zXmN5yIM6srCQnSwQQh8Oz5+bzViJZXnFkdMUJ4YEuyQGm4UBMwXe703jR4n3
	 j2WViYf3V1jCHXEwgIKArCQsCy61YIcuFecwUJFsgsrv99/lAaP7WYhYV/zoisiWdUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796241455;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=pkuEMXCr//dkdfdd+OUCoRv0mRCBPhiWC0rW1AmHN/w=;
	b=NJMfLO8O1GPfPiYLFWxq/qcY0nx/fnljB/bee/+o4paUCkH/4GzKO8i3Oi5d0MAoYi7S
	 IQgXv9aOM3txpTmlQ6wwR8oRU95TlJRSJ98RbEbZWv7vz252eAr1loidKRrFzuN3m2Cly
	 95IaXCWiUIo8bxaG7mtw9xWWurJg2Jc5O8lnHEoDUhWHx+a3/OQzpcS1lzm2OAo2Z/7Sn
	 6kD80CJmZuTplgBu+l2AXFELXGLUf/22wDpJCqhAnnWCn17JGFziwELBQKJON/38Zv5yN
	 2g/L9AO/q93GLYABv3ALbx+znWpLYsDm59HktTIVbrBhIXoxvV7RY4FEm4XaIoZlKgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Nbq2ZFw2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.10
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013010.outbound.protection.outlook.com [52.101.72.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B4E1606A322;
	Wed,  2 Dec 2026 19:57:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B4E1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Nbq2ZFw2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JA2hg42aWnJuV1FDd6zBgkqbcaDcerikFd9YKXSXJvk73OMnHamhfdHJxhkgu2QNlCz9F4qZ9G0JvmIX9ZI4ywZfCZC/mW2VV/8zU+NuuofRIod7BrlB8palOIHaTRXYpYXK7WtpkUSo2+xHEmtJ8hi6fVbUcB2YIqdn8RlZOJDIZS0whKj5P6IkHhq7QCHWiWLTJM3hdWhN0lUwtH1S1hvyBj4Xu3jgSW0NRgzu1gRtCUmhbfPagCCqV5qEh91tb+yMKe5mDH5ZSQfGn4+rrnrWQq+nUIjAgw3gj1cFvTEm34Kq8VcwJbiJX269jLwU+GyvJS9L/HnwV5TYEr8wMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pkuEMXCr//dkdfdd+OUCoRv0mRCBPhiWC0rW1AmHN/w=;
 b=rCaIZgX/aWYYs6sk97A3w++446O8zuAqOl3qxgmy0TWRpecXdrkuCPMT4XOmMdQ1Z4lW3UffsBAZsSD3WObv86JYJHxs5oh6n+i9wow5zmAWxfce1ml0gEmXhIozyagmhGouHlE7jzXmeT2GMo/ueelljPSVCibE4E2ioE4mhodqJV5Q1qBTnijriSq6R7K8mRyuGt8P4oHcKj01G1XyCkbfpiu75bLC1i3Qmw3DLXNlUCpSIQaHBy3XSU2Rq/kWlJ66PCgsWa5oYFrk3XjtOP+oW4hqTZOCAllKmGPCOmedpbtmw0rk6A798Ac7wehMUO6lKMqDBbyHTDAgm54YcQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pkuEMXCr//dkdfdd+OUCoRv0mRCBPhiWC0rW1AmHN/w=;
 b=Nbq2ZFw2GZednkG4NYA8+0JafELsgngyKxX2mwABriSSWZpJoMlVd4m9obMRXlNGGBhww4/eugv3lBnwMuyFi4KU00Tw0/ztb/ScKWLlys2IRqSeQNoEz6DkoL9dHf/axJsUFmCxrwQPTgJEWzleVeUZMFUZSabIdq3rJbWRIFocQpkCGc2y8JpURV4au70xnoqtKrOR+t9fAm13YiKwCMWG9GtOnXfgnVwVjnW2KUHjGMzC5lsNIc15zec3tDb9o3n8/nPgucYQXrz0fwxEBEDuymA9H+zCdbcmycbsazTl3mFeEIEYYe+bFkR1jf/EpNdK9eYs/JlytvMAMAtfLA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by OSKPR04MB11367.eurprd04.prod.outlook.com (2603:10a6:e10:9d::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 19:57:31 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 19:57:31 +0000
Date: Wed, 2 Dec 2026 13:57:20 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Jiaqi Shi <shijiaqi_develop@163.com>
Cc: linux-media@vger.kernel.org, imx@lists.linux.dev,
	linux-staging@lists.linux.dev, slongerbeam@gmail.com,
	p.zabel@pengutronix.de, mchehab@kernel.org,
	gregkh@linuxfoundation.org, Frank.Li@nxp.com, kernel@pengutronix.de,
	festevam@gmail.com
Subject: Re: [PATCH v9 0/3] media: imx: staging cleanup
Message-ID: <axB4IN9AfrGH2ivr@SMW015318>
References: <20261202171827.867089-1-shijiaqi_develop@163.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202171827.867089-1-shijiaqi_develop@163.com>
X-ClientProxiedBy: PH8PR15CA0014.namprd15.prod.outlook.com
 (2603:10b6:510:2d2::17) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Mailing-List: linux-staging@lists.linux.dev
List-Id: <linux-staging.lists.linux.dev>
List-Post: <mailto:linux-staging@lists.linux.dev>
List-Help: <mailto:linux-staging+help@lists.linux.dev>
List-Subscribe: <mailto:linux-staging+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-staging+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-staging+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|OSKPR04MB11367:EE_
X-MS-Office365-Filtering-Correlation-Id: 690851d0-e787-4355-25a5-08df50ae7fc5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|19092799006|376014|7416014|10067099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	uwKb8Zoa3hHsr5GWjzdmaBhApnFb1ZOciG1LqEtRxusl3M7sML9JOG76S4m33sa9ZERDyZdqOA250P8/eyOvF2aLKXrwo0e6Mg+qOhQkcDHVPaPm0DacAnZUdYliL2NE6tzITOQAc1AoJpu7IMD9Mhy8UsRLZvHyX1KvqmVA0G85+D/UAbc+pixH7kMSiF+0ViIFBbomA+I6rC2WUVXtobHLJqbE+RmiooXVNPzS7mhvoUQyB9AMmuW2G2/ly/fJcdyOHPWNAA8ncVX1RkYbY6DUx64x87U+n9iJzJR8I8o6QMcO/wOD1ufjomDMbTQXGwfqy7U+VgKE005tSrZ4l1R16fChZvcbbd+ppCrlVtAopHQWKYvAH8MunXxC3H8h7jloylMPapZxQkxUOIBUPsyqaEWr96TNydpiwa8P4asteyAPuUnxD4074mNOXGkql/bX8RoI4C0JdPUagLtNRdhdcAxiAxOHGK5Uiv79cJpF1Bzt9i/M8HKUVZgAy5ZsIXLFVCGbQuydCccHzsionF3Vb1K+aNhrb1uF9C3NIdXI93H23F/f77hSUMUSqiNvqQqr8O7k7BhwbUuoGAfdLEtqdmR+IgSUr0bFkB93bqZqXmxEtKk/0bYUkEGZQDZkNKHQmnZWf4ba1OTx7C0cuURte1Ul5NqpRFcz7h6LZMo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(19092799006)(376014)(7416014)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?PZPbhQ9FKfzzhzI3Aw6GO4BVomuTemeR4TPfYrhynu73KulFJjOqKxgqNqQX?=
 =?us-ascii?Q?+c5mI0zR6jioetJbv4emS7GUAxS57+MsEvJeG8QlMMMe3Dg6loU8jli14b/K?=
 =?us-ascii?Q?nraOnC6Spx18Q/y99SpZCmbzGIlTpaJEFe+YuqaBUgrPYayjbkXTk99YQ60H?=
 =?us-ascii?Q?4q7YVtJdB5atojFHbTE+Ou0RNdgykdFBUcaReVqT4vvUI6Xq9YlVamgMgp6Z?=
 =?us-ascii?Q?LQ34ra47bEgcPGbN4RtqCZN0Mi2ckUQ/iwSDde+QmQNEb9BOmmJdQ/FFZeau?=
 =?us-ascii?Q?1QcNRjp3WXICVjmD/zWGDeDTIAwY6RDdzW3PQ41x+Lb2M/9KP8DWDlaWQi95?=
 =?us-ascii?Q?jh6ggMshfztUAHXyXH12yQIdsMKAAb/O4LOOKNZUBSeebwGL7qIXuuvzULa+?=
 =?us-ascii?Q?phBoedBfGvk+OOQGI2wey8Dt6IjKI7BCjp4QXVT53yio5XOyxEV3J+o+p6V5?=
 =?us-ascii?Q?r/NCJvXFd7b7blPGcSZAqpjbE0uS0Z4flOxOykmt8nKcy/J5bOlxEpzid+eN?=
 =?us-ascii?Q?DcWPNWXx+Fyr8P4BTiXhlPD9kIDrq79icUOsip0whc98fF0/GmGmiNFa861g?=
 =?us-ascii?Q?eR0XPkiLbjXCZu7eVtwa5IF11FgKJ3MTp6xl6m+/+LWYTtbXKMyWrQNCeYlG?=
 =?us-ascii?Q?Mn2Gem0A6wgAhqAFJqetjOA5OHVmOVYq9x2M0Xe534SoIdmaZo8kFZmVAv+C?=
 =?us-ascii?Q?In6whRmrgw/qR7FvwXgF+qeAcjb/rQ9242lR996u/tUf/OfUmlJcef/S68F6?=
 =?us-ascii?Q?CuU516XzeyqAL0N4q/fmY70KF2z4liec2pUm1exhjKLs4Z0Dxua/Wry4g33L?=
 =?us-ascii?Q?39x0xnqN9mXD1392q3TimjO6NxWzek0bfTy3hsFkWyy1gkXtGEgMFGDZDxc/?=
 =?us-ascii?Q?f7x7lFvwt98xROj3zxikq07NsBl+FRhICha3MLshFSPS0CI3VJZD53jOTltr?=
 =?us-ascii?Q?eObjbnsf2inxsVp5VuP1ZzoZeuMxhbM+uufbqM/BccQncjmumpEvI+WnhVsK?=
 =?us-ascii?Q?thH2S+s3v7g13TaHX6JFFRPPAjkmJDBGTzCjJzrlkYCNZNVqD1IzVQiGGCae?=
 =?us-ascii?Q?6DDZsKEE83IKnYrSizPu8M0HLphzXs7bSCHwjf9CiXklvgXEeXr3W6aXqrhV?=
 =?us-ascii?Q?3+wP9v28r0vna58c7lywZckM4IwIbIR1STFPihsr4Jk+dq9akq2fSsCNlcKi?=
 =?us-ascii?Q?cKz/3PVmsLPM/fHQu9NgdOPNKFS6HN7+9dEClSTo9vrWoG1bWxxzVaS4Dqig?=
 =?us-ascii?Q?DD7dvhFvTBhN4zAJKwjcgv24/h9ILnOtfyIZxxvNtZmTyt8Xiuw2/HrzBsAh?=
 =?us-ascii?Q?A2VzduvUpoxFbRqmbf948rpTDV2gZ/4hGKAF1lIy5GWA4qutEvCaMbUuBCQN?=
 =?us-ascii?Q?UP2tx13weoBl92IsuQJ5mTa3cfxR4EgKFjkhu6fg7teIZshCccWs3yth5vno?=
 =?us-ascii?Q?Mnd9W4ZKpMS9Xi7MDgXj4I3Psb98w5g8PIG9iZQbDjZVl4zhR3R6hlJCMkBM?=
 =?us-ascii?Q?lupB7/n7W4TrhzU/ZYF178+HbZRvn8qud53XYrJYul70p9F0OkdQ42fCHYrZ?=
 =?us-ascii?Q?7y2A85jjlQGCc4rMogGoU4xiWAsMzQSAXWpM6pWdUwqjlmP/Ae5Rfz9ujgSp?=
 =?us-ascii?Q?NH6ygEv0r7s4sC0asHIzA0DBl1HaZu3xAMFve3JlXSiUc9NFKauZY72f4gaN?=
 =?us-ascii?Q?PNs7J3DgndOVEiKUK93W/eVLolDLR4iSx+OQl41+kRfJ1evcKQqND6encf7q?=
 =?us-ascii?Q?d76+g+GiAYFOi4U70DNyCj1yqVkUQYXCP6S9dOJIZhbhTfwe1lMd?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 690851d0-e787-4355-25a5-08df50ae7fc5
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 19:57:31.0352
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: O0J7m5CbLoz2c+yNp2zHZEmXw+y/my54GCi6nvBrCnuxAbqKimhwE4BFtpo0Kw591o928NZM5kC3ZL3L6msFahh0Xu/zAnR5/aMlDrsFuzMdWIuTqSmr3F4Of21nEiFN
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSKPR04MB11367

On Thu, Dec 03, 2026 at 01:18:24AM +0800, Jiaqi Shi wrote:
> Changes in v9:
> - Split the previous cleanup into three smaller patches as requested by
>   Frank: control inheritance removal, format handling rework, and FIM
>   removal.
> - imx_media_capture_device_remove() removal is a consequence of dropping
>   the per-video-device control handler, not a separate bug fix; the
>   original error paths had no leak.
>
> The result is identical to v8 apart from the commit split.
>
> Validation:
> - builds on media-committers next; applies cleanly with git am
> - checkpatch.pl --strict is clean
> - i.MX register-level and hardware DMA paths remain untested
>
> Jiaqi Shi (3):
>   media: imx: remove subdev control inheritance to capture video nodes
>   media: imx: drop legacy capture format handling and validate formats
>   media: imx: remove frame interval monitor
>

Basic look good, I need some time to find a board to run a test for it.

I hope more peoples can join review.

Frank

>  Documentation/admin-guide/media/imx.rst       |  31 +-
>  .../userspace-api/media/drivers/imx-uapi.rst  | 125 -----
>  .../userspace-api/media/drivers/index.rst     |   1 -
>  MAINTAINERS                                   |   2 -
>  drivers/staging/media/imx/Makefile            |   2 +-
>  drivers/staging/media/imx/TODO                |  13 -
>  drivers/staging/media/imx/imx-ic-prp.c        |   1 -
>  drivers/staging/media/imx/imx-ic-prpencvf.c   |  11 +-
>  drivers/staging/media/imx/imx-media-capture.c | 418 ++++++-----------
>  drivers/staging/media/imx/imx-media-csi.c     |  84 +---
>  .../staging/media/imx/imx-media-dev-common.c  | 113 +----
>  drivers/staging/media/imx/imx-media-dev.c     |   1 -
>  drivers/staging/media/imx/imx-media-fim.c     | 430 ------------------
>  drivers/staging/media/imx/imx-media-utils.c   |   9 +-
>  drivers/staging/media/imx/imx-media-vdic.c    |   1 -
>  drivers/staging/media/imx/imx-media.h         |  21 +-
>  include/linux/imx-media.h                     |  25 -
>  include/media/imx.h                           |  11 -
>  18 files changed, 182 insertions(+), 1117 deletions(-)
>  delete mode 100644 Documentation/userspace-api/media/drivers/imx-uapi.rst
>  delete mode 100644 drivers/staging/media/imx/TODO
>  delete mode 100644 drivers/staging/media/imx/imx-media-fim.c
>  delete mode 100644 include/linux/imx-media.h
>  delete mode 100644 include/media/imx.h
>
> --
> 2.53.0
>
>
