Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.62
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796380415;
	b=G5YRiGYCh6YsLb0PW4mH7YZeg9stzvi1Myk0huX8WxYqetI0HQvYx6wNatZzU+WnfSF0
	 OCQENxyr4mhjNIoERt0yg6jkbcDlS4TbWh5fiXhZCBv3Txk67pP9yusbmRoqIupV238jl
	 w2mqfqadBkuFs4uKPKMR28s+SK1ZHguABMj8FPSRUdI/ShR1UIlp5cQC7cMcPlSta5Iim
	 1TgAxf5pJllc8Xv9XfVVugJmHdBToQ8iFaJ6T8xV8EZkSuR7/k44I5UOQj3jwQwRcpBKw
	 vLklRne1dT+JaajFrolEuVCuwxQcOMszFyjM74PD/9SUfFqKJ+tlWu8iqeaUmMrq7+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380415;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=tulN0sXUKYj5sfz/EpKYJpjFmPNc6xkNWiIOSrZcMIc=;
	b=z/q64A9N6CCwLZXxHYj18QEhmPgcKkdF6wR5zgrfFHVnblW7AfSOhQYcsHK9yBJV6NlW
	 FzMY6EKHJdaVWkLalTS+Vck8i6PUbFZqLCjPM017kYkkha4dB/c2ZibWDCy9y+9KjmiDj
	 BL6RqFCOwXvFBVTW/lP5SNR91rfhwwds/M3wBklcjHmEKy2bq64aF3A0Ci3+E7cvsYpPz
	 RmKjd2kEZ47uJkHzsOaJ0euUk4ZVc86MMZLCpoGZs777mbhL9GXd82Q5jKrBhg4/Ks3sZ
	 aWawMAvsqGfseNO/3wF3U793q9JDDd6EJYiNz0DGxMwJg+Dbt/f45KvfDdt0Tx54GJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Ze2Po6In;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.62
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011062.outbound.protection.outlook.com [52.101.70.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B7A2606A332;
	Fri,  4 Dec 2026 10:33:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B7A2606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Ze2Po6In
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mNwjakJReDRWyWQxLjbEn6MQfImxYztZHfyiuVcNbJPZ1Sg0/xOwuia9iXvkXcvE8CLxlDCr/HXn0NGLICTfhzkKUe9dVj8rmT2GP9P0f8EWPFhPZGIBGh6WS263SMn0bdNlpJE4wLGETbcJY6wGrjMuXYzyT9maNBXga2QrDQagBXLMAzmPOgwBvpT2fw5f1FqcFcpmdiN5nqrN2BgYfKT0maULzzo4i3eyNSxzox9jkJmOo6REkwPWkBuIjB/MiGeh/Dv/KAomDtjQ/Ggn3CJjgA0p9qs7YZ9eU5PAt+ExfRb8yaIG3cKhktwGX5BaixaqDW8pXkzuSCeA33Riyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tulN0sXUKYj5sfz/EpKYJpjFmPNc6xkNWiIOSrZcMIc=;
 b=LYjsPgd1P9UVW/5z7YGdCy0e5BjerW7vgjg7UBkJyqMRSpgeX51iLNpVclaMXjHFeUGPuL31yZQpxlAH8NIyWhJh7Hi0DogXKmYjWdT5E1z0vkqBjQ82snMhU+PLJyX4l9mxlmjnwi19Md3q/9K5PYFXv5coZUcGEQJVzndvfDeJQOeBlN4BZq2l4Ja0F4PE0D3lMRt4+YXfb5fAo1FmGG2DweWNv+B02YpDy3JBHjtGEWy5E0DZaH83c8U8FLLtmMvjgLUXR+iT9o7eFZDeKYah9KFnRT3ziNDXVMXr9qDv+tlW9Lna11eDox8W2AFo26urXvtxAbGf4DM9TPaVKQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tulN0sXUKYj5sfz/EpKYJpjFmPNc6xkNWiIOSrZcMIc=;
 b=Ze2Po6InaY9RgVf1Gsvz3Nw6fmx9HSUK3boEsX8F2vb0NZLdmyY/Z1LpzonfaIqau3EvIpvUokY7NpRhCPozqbnnhfXp36kdEMRbrscPcm0gv2WJEDDE2+g1oM8PrkgCJzwl79MYlm/xrJav54OSYqg7VRtboDSK9aM98D66PBWFwm/KRIw7hLj2Q+w6+PGuEUSo8vb0u2mClwyQd2lXVDcpFjvACieB9LrE9JSohkXy4noFoUQo4DLf/oi6+EhnYFxANZAKwdXvjg1TWrPr0tt3CVBPNtZlXdm4ex/TVH/Va5EtJTaArwCrn8IOhGqdUWXEC1K8BsxKwN/SHCWeIg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by PA1PR04MB11311.eurprd04.prod.outlook.com (2603:10a6:102:4f3::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 10:33:32 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 10:33:32 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
To: Jiaqi Shi <shijiaqi_develop@163.com>
Cc: Peng Fan <peng.fan@oss.nxp.com>,
	linux-media@vger.kernel.org,
	imx@lists.linux.dev,
	linux-staging@lists.linux.dev,
	slongerbeam@gmail.com,
	p.zabel@pengutronix.de,
	mchehab@kernel.org,
	gregkh@linuxfoundation.org,
	Frank.Li@nxp.com,
	kernel@pengutronix.de,
	festevam@gmail.com
Subject: Re: [PATCH v9 0/3] media: imx: staging cleanup
Date: Fri,  4 Dec 2026 18:30:07 +0800
Message-ID: <20261204103009.481083-1-peng.fan@oss.nxp.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261202171827.867089-1-shijiaqi_develop@163.com>
References:
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR06CA0018.apcprd06.prod.outlook.com
 (2603:1096:4:186::8) To AM8PR04MB7874.eurprd04.prod.outlook.com
 (2603:10a6:20b:24d::9)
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
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|PA1PR04MB11311:EE_
X-MS-Office365-Filtering-Correlation-Id: 68740736-25ee-4ffc-2072-08df51f20af6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|7416014|376014|23010399003|1800799024|366016|11063799006|261009223027099003|18002099003|22082099003|56012099006|10067099003|261022105027099003|261028144727099003|261021123027099003|261026121527099003|261021121427099003|261102123227099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	X6wBS6p9RWUpgTxRR572A5fVxa75LAHQGxxK8q8jAaBE7YE3HTQIR8qloMz0uIS9SV05SJG07P4gg/EEjg9slFKtodgEqp7vQNZADSB0o2bc2FHGPtv6jFh+TDeh73E+o1CoZ6VMuiDMF9MXWOaDm/LZ9t/xcklRaO9iZgDGR5ToHaYx7XbEc3827yNQ+tkcfvuE5yB0KmkranAFdAUB7vRhHBCnismPx+6sseyxFo5iTcSlzr+2COABwuXiWbGI2Q65OO8uE8SyGUB+GoQMgt4zkrylrGRgQarTfx/zMwlEXZOICQ1fp/Ywga9sMYMG6M15Cjt13m7qRg5BhxCNdPTpqoHMhrqYgFMPnKjkh4+GIKLW3rua157mxhaan+imCbQJebCzXiXGRFCOOGX3rHWogznvV64IVedCvqEunD5lznRzmYgjrhNbLvGrX5OqHDowKeIv7mv1fbjQaOujKzKqwGqGm2Vab4kUazVdGHE0d+3h6ndKKTG75qVD5choSsqyQWePEXB55xJy4IZgRUUmn2VOqA2pEZP/eLlNz2B6KgDVxcohcuhSbY3QTetZdLTz9zt/xxj1wPP0f4PMW6b5kCcpv/zhOZZCJU4fHX/0GDeLRD1bi4NOKZl51OH1PojdC3cZKJRbmkTyC2wvzS4uOgrYlVVfpj4Rrb8laD4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM8PR04MB7874.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(7416014)(376014)(23010399003)(1800799024)(366016)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261022105027099003)(261028144727099003)(261021123027099003)(261026121527099003)(261021121427099003)(261102123227099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Wj4LBaP8VjyuolMyoPOjcvkhKyM/JqSLIyYKWwhCZ65ksf4kogO6Dxx1YcPb?=
 =?us-ascii?Q?24Qv5k5CGWCzFz+I10bBGeCSb2Z2elkTFcwalWOVxODTzW6C1lFYPFhaCNar?=
 =?us-ascii?Q?ZosRFxf2wIt4mcVUm/Xz6e5g4AQDkbn/bC47KTEZGM6Dkxz6dWvbITsr99yk?=
 =?us-ascii?Q?6W2o9vOnH3P0exbckz5Cz3qGjGDIj4jDtPxat4jWo71ydsACWnxV7nSGQKfF?=
 =?us-ascii?Q?c7t2vz1YffDxT6XLYbtNeUH3QKPGmpkKpo+XR207eF5BbB0kfgBJfvgLd1g3?=
 =?us-ascii?Q?SndbxXAT9DMKpfn/pwBzDjpRvsVpSkFWQtJzMoEGQXEg+Onz9Tw/Z2JNg0kt?=
 =?us-ascii?Q?AyoSFwaT0IsP2gQnuohXNLSY5bVhMSZnQQisyd0JGsnN+JiDYc7CikB2n35O?=
 =?us-ascii?Q?A6HeCIG9wJuSguhSimleDVrH2HxZtVz4oZsQY0qG+nDbpmSS2nUFAlk3Ej1T?=
 =?us-ascii?Q?2PNGIEYjNQHyrT82cnAHQnJ9lK3GE/yyTYDVPeaN7DnIoKs4Fj1E8tQiSIYB?=
 =?us-ascii?Q?XHcH1oHs1Ktuz2GWON7cn9YDn4Mz8ajJa/38Eb2aZMNBbnktaPr2bv6g3KwW?=
 =?us-ascii?Q?z1nWGgBxdbgJlp+D23tCFsxE2AuVuLwzYLJAOwwwu9Y/IVAPxcz+EukTIRgK?=
 =?us-ascii?Q?L9r6oUUnA23a2MuUSEHdYSPuWRxB/xLSHyo+Ddmgn5FQqJ7XUSl6eLD2G0qe?=
 =?us-ascii?Q?k5TgCqb6HbSPAFLVtZx+RJXL5ToI/VhoD+e4Ycn2jER/S+yy4MF0BX+M0FyA?=
 =?us-ascii?Q?/KuXlWisaQOY5JFEs+0yXRk0kz1uEYbk8Hrz4zH3V4vpqvwMwV6UdE/6Q5NK?=
 =?us-ascii?Q?YsVRsEBdmspxojp9/0f1Cij7008SsXh+t4QkZYs5CpQm0NoixnZj5mCgQJky?=
 =?us-ascii?Q?fYz/kU1mTpRTm21NPy8LlkmzTlvbqiB3ZhtrIDDqOLbVxlaLfSq1PJBGftwQ?=
 =?us-ascii?Q?mD7GNIFxHfOBZmb9lFoSHxzJvUVp3ziMWYpEdkIyvkTzm4ftRLeCld1aS9B8?=
 =?us-ascii?Q?Vqy5Qx3xF/Qk/48ewHdvOkUXtcRDdJbRbQTfmkZKwPT8pj1IWklwm68URI/y?=
 =?us-ascii?Q?3JurrHYwueou8cO+bnvAGl29IU+ufcjBLqgY565FFeRNlXYr2bQxX0BmOrxX?=
 =?us-ascii?Q?NR72ay4F8rlBDwu3t4ow5O3Xbr80JyDKjpWP6jzV9mddwPpWBa10ocYP14lV?=
 =?us-ascii?Q?4VNMh25Ztmq7+bXZteSRbDWuHveLU/O/cbp6xXyps91bK+w44g5rJpkJvGSD?=
 =?us-ascii?Q?c3BlfbMDoYRJ0pCYSfvhjZskK48/hRbC7OMFrwosmuK5CIcROqZV49Dj2/rJ?=
 =?us-ascii?Q?U5nEu6EkmJKV82+9vF51GivWe9fSQaLBc8llYgb0fCWrkkRGx4vY9ZsddNcD?=
 =?us-ascii?Q?kovMPmJD5wM3mXQkEADeqsf4yqmD9/YSgqw0gvfYJ+ip9du0ClGNv+jCg8Jq?=
 =?us-ascii?Q?+3sKAwNzmlO/+ylfxO5gVCXH2I/H+9+445gJfkD1OKmWX0oJh7nPVK2tkTYZ?=
 =?us-ascii?Q?vygCYYtB/IFd2/iiJ2pCRGybghX2GmRYU4KxVQTbzJG3W6q1u8Xwa11ejhLg?=
 =?us-ascii?Q?6+Y/w0zc21NOPfZHDC2957DZsTOuNWcO5WhhHA83pMV0bkQNA+YM5W9RaDOY?=
 =?us-ascii?Q?rQEBWvr8jYHN9rvnx1aFr8mXVnbxWwZY9vJMMJg4tqudHkxVnIi5RmK8P+cY?=
 =?us-ascii?Q?cSBrchycEHQw0sT0BC4SUzKSmjNdSFgA97IXH8kStR5M5vrzROSrGqf5lWlQ?=
 =?us-ascii?Q?A6rGU098p3+/CZHTZKVpxOxt7eBbGjC9KtHc6pWw2FmVE1Z8Uh/b?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 68740736-25ee-4ffc-2072-08df51f20af6
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:33:32.0748
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: f66dm1QlWHylSEpUN0MjZ03XTPGcXUAp30usE/ckeoZ9NFOIZ7adkAm/SVP9PlydJP91SqNKHR3az2uejJTXwA/0n6/Wu03LkpifBhITZatdOo3us2G/SfVcsOXjBHMC
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR04MB11311

On Thu,  3 Dec 2026 01:18:24 +0800 Jiaqi Shi <shijiaqi_develop@163.com> wrote:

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

Sigh! Contribution is welcomed. But this is not small change, just build
test is not enough..

-Peng

>  delete mode 100644 Documentation/userspace-api/media/drivers/imx-uapi.rst
>  delete mode 100644 drivers/staging/media/imx/TODO
>  delete mode 100644 drivers/staging/media/imx/imx-media-fim.c
>  delete mode 100644 include/linux/imx-media.h
>  delete mode 100644 include/media/imx.h
> 
> -- 
> 2.53.0

Sent using hkml (https://github.com/sjp38/hackermail)
