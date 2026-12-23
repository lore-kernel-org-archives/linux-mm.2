Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 58A9F606A336
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 06:14:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=rPFRku2f
Received: by kanga.kvack.org (Postfix)
	id 7555D6B05B6; Wed, 23 Dec 2026 01:14:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 72C4C6B05B7; Wed, 23 Dec 2026 01:14:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 61BA36B05B8; Wed, 23 Dec 2026 01:14:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 23D306B05B6
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 01:14:35 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id E4AA314063B
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 06:14:32 +0000 (UTC)
X-FDA: 85574233584.28.E5D5272
Received: from DM5PR21CU001.outbound.protection.outlook.com (mail-centralusazolkn19011037.outbound.protection.outlook.com [52.103.13.37])
	by imf03.hostedemail.com (Postfix) with ESMTP id 03CE32000E
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 06:14:29 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=outlook.com header.s=selector1 header.b=rPFRku2f;
	dmarc=pass (policy=none) header.from=outlook.com;
	spf=pass (imf03.hostedemail.com: domain of x-professor@outlook.com designates 52.103.13.37 as permitted sender) smtp.mailfrom=x-professor@outlook.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798006470;
	b=blORT4n6Jj9VdnkkXrkFNuMGKTxrk0CA62Cig/O4Bl8FLHUtPNbkJkrFr5XFCsFPs0rv9N
	vqlLNYsSX/EfO1Z2I0048dAD7Aaoc6SHKsE679su16M9EPl6PFI8cRXNSdANFe8iUPiygO
	ExWvqE9xZ5Zey1yOJRidVWdAN66nyBM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798006470;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gv//4GF8UNiOgagJ7qfuogw4gddEniNi9T3WPWHfN8g=;
	b=OeGrDT2ZaSk6Z+fM9awKxyvMpxp8jE9ciROfrc0v0UKKceKEZOHPQ6kFcTKRT/4b7r4Tm/
	7PfjjC7OpfLT+YLAoh4vLlb/AfmhOm+rd9xT+F5e1t9G0z7B+uomVj91YSvaFsZWJR+pZK
	pffSTSoQ6mrM+AQEj+JT6832+CQkJIM=
ARC-Authentication-Results: i=2;
	imf03.hostedemail.com;
	dkim=pass header.d=outlook.com header.s=selector1 header.b=rPFRku2f;
	dmarc=pass (policy=none) header.from=outlook.com;
	spf=pass (imf03.hostedemail.com: domain of x-professor@outlook.com designates 52.103.13.37 as permitted sender) smtp.mailfrom=x-professor@outlook.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Higry/4m3c051yTEDjvf6FcC6QMXgV8FRFQ7H2ZrZg8dvcDh8ljCgkrrepsSeYvtj0je9MQYjFrQnEg8n7NWniPk53svPK2FPYIjmdIrn7vOHbBtuscFRAkd0bh7ubNik3GUG2PRW/bSYDn+Y2HCTTqo3yelD6gffegYBxJYb+SRd8hSjlm+i0CQUnwYpkw6+4dpCdrc2RzWJIiwGNWi5+irahb/Rib2f2dmTsO0LPo3QpveMHmk8ZSxl0vdvBsthGeIf6PYixDcimpQbnpVRQu5AUBKdipDq1VxYu6vieNwoNcbEnlc66wZgRoLdmYQGNru17gCyH1NzbglcFbzLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=gv//4GF8UNiOgagJ7qfuogw4gddEniNi9T3WPWHfN8g=;
 b=xxfC5LIsnuMc1xwlnL4HBnWRsgssb62FPx0wNZHwqiFMOEiN5DEhyEmpVTNz8fX+soYrkS5QKtKgwM8M4zerpKhkZH4UOm0m90HdPV6IAPclQUR2pZLHN4k0Mj8/xdqQjzn2iQrl2xfDmXTD7yzZsClsgRkbeRZmm1KlVEJavvRM+vYnDmi31bUcGbnqsPXrpP/8zbnSDX0EQgVHkxj6cqx2hBJ3GWiHXerUAKuoSfRNOStOO9jKoFd6PdElXFEdJpUSdA5s0t1gVP/HsFkDOzNYoGp6KmekeL1LNxpDu+sr7jm7j2x4B/9PTEugTKhGsWBFYp8Q4sWzr2IaoggInA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gv//4GF8UNiOgagJ7qfuogw4gddEniNi9T3WPWHfN8g=;
 b=rPFRku2f6In2TJnfRdrH4V4tkhYQqB3vcyC0D77kTI89oaa0TKJZk1Xyr2GfkHEzQMzMjFcTShpvcws+h+m5mF0KFQF0H+5r+6UZ3tNkb55vl9KkPap2dhjpUtq1UarXAX8kcWkhjB8zqO1dyaZx6Q1el4r/oYrZ3xW5rc1gwIVLLzstUBP/oxy9gLX1iXWJI5nmDWUHGQmPJiojYDrJpj3+3SN6veh+3daIBWuHYQ7NyapWDAtrBwOEq2E4/ZXbu16URoSIuUaZ11CdSxANROse6jeIP1d8EAxEmRRkK+9NhOGGQ+++OBWWWHJKAnqOMdq19JbZed3aft6Vtql/Bg==
Received: from BN6PR05MB3281.namprd05.prod.outlook.com (2603:10b6:405:40::35)
 by IA3PR05MB999242.namprd05.prod.outlook.com (2603:10b6:208:62b::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 06:14:26 +0000
Received: from BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42]) by BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42%5]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 06:14:26 +0000
From: Yingjie Wang <x-professor@outlook.com>
To: Willem de Bruijn <willemb@google.com>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>
CC: David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman
	<horms@kernel.org>, Binbin Deng <18983559317@163.com>, Johannes Weiner
	<hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, Roman Gushchin
	<roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, Muchun
 Song <muchun.song@linux.dev>, Tejun Heo <tj@kernel.org>,
	=?iso-8859-1?Q?Michal_Koutn=FD?= <mkoutny@suse.com>,
	"cgroups@vger.kernel.org" <cgroups@vger.kernel.org>, "linux-mm@kvack.org"
	<linux-mm@kvack.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "sashiko-reviews@lists.linux.dev"
	<sashiko-reviews@lists.linux.dev>
Subject: Re: [PATCH net-next v2 0/3] net: multicast: account memberships and
 device records to memcg
Thread-Topic: [PATCH net-next v2 0/3] net: multicast: account memberships and
 device records to memcg
Thread-Index: AQHdhJFHTm35neMjqEORaxXjFutd1Ldk8IiAgAVQCwA=
Date: Wed, 23 Dec 2026 06:14:26 +0000
Message-ID: <20261223061424.2761505-1-x-professor@outlook.com>
References: <20261205081856.2229881-1-x-professor@outlook.com>
 <willemb.ed32736a645@google.com>
In-Reply-To: <willemb.ed32736a645@google.com>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN6PR05MB3281:EE_|IA3PR05MB999242:EE_
x-ms-office365-filtering-correlation-id: 3a4321c0-1be0-4308-f470-08df60bbfed9
x-ms-exchange-slblob-mailprops:
 obhAqMD0nT+6TxoHw5fNkboUl/ASnSn2do+REnm+6SjWe5I3IueSbpya6chGw4MyDX+sqAy1ZS6LSlv/uey6UoTHgtupszbxG08pmX+IUHO0pRtQ9H4RCEEbBjaBltqqcf2blL1Gl5D4xFs34XSuW65Pbm1xk2WQJe3XO2c6rZNNiCkm2a0ELkxCnaQYJL716G7P5NVunKVj01NfCN0BlJ5TXKGMx3knTKBoLkVHPVyMjH7HY73mwLYwGGB4ihHX5fj3N+Ys3n+ld5IeDQimbcmCc0Caq/L8RmNJsSrcHdYBmL0WCuLnyODaXvk0wPneHQdJVNgt1SdWDwmtTRz2LW6KAs0Z+dnTljiko5D6Buz25UfeRlki/FqZTfBuruTI89N1iUhJ1UTKHkReSblDV8urDBrK3EY3Ixx9bWszKiGxDytkVJvr3jQumnrx02y1GsJMJUTaDu+BuzPp2gd6CVkYu9DPglFzVqa6SOciIenC1iwvrVfoTn/swMQq2ZABuCfnFz3sEoBUT1cyugLsW6cqd9OBXSAWFozG8k2Ea1HcEKgOudXB32KoPTAxBWV/54jVYZnWY9F4/x0DS9xVEt0m3OKA68HNUSv4j0uSHV0gEJnZ0uNYdT4tdgmVm9vq23AxEtyCd+w8J+cV+uRHj+6F4/NXOqFHMkf/7sSRFpXbKXAVp1t6sZhHQcd+iBW0TmWnSc7LJCZk4xCS5m0NLyk3HMSo/ItM9I3gUWE/2kHQQ8R/HReHkLDEyR40eFZubZ+p01gGIytfNwucM7udcjR3P9Gl9Tqtd2uyxrq5jJ7IWCBEu5uAgx0WLQQbb9nd
x-microsoft-antispam:
 BCL:0;ARA:14566002|41001999006|38102599003|8060799015|24021099003|21061999006|11091999009|19110799012|25010399006|24121999003|10092599007|4140399003|31061999003|15080799012|12121999013|8062599012|51005399006|22091999003|1602099012|40105399003|102099032|4302099013|440099028|10035399007|3412199025;
x-microsoft-antispam-message-info:
 =?iso-8859-1?Q?egF+oPRU2p9Tk7dnbni5If6q9rm6RdxIa+xdIgQZ6pnQrvzVAXw2kZo/VA?=
 =?iso-8859-1?Q?D+10jEYCMun38BlUOqjGdH5Zf/8sYg6DZwIPJj/Wx3yinyZUrQWjfLdrrm?=
 =?iso-8859-1?Q?cDXZgNT7zYhJulCMoCAmobtLcxrsEaBQhKMvjv4cTIHmEWLi0oiBu9Uc4f?=
 =?iso-8859-1?Q?YsCymHsfpbZNSnyoXi6GCKR5WEEcf0fUBqn4BRvEDbF6DYGF1L0fakyQP1?=
 =?iso-8859-1?Q?6zm5Y+lHeHH8Q2/l1LV7tERKLroTgd/FTh/YAeeGFz7LODG2Zstu9StABg?=
 =?iso-8859-1?Q?8O2zr9DqRO0jrHDE5IFHM3CIkUUunfLaDbiJHAe8TBY+1LquvcnxgNzBdZ?=
 =?iso-8859-1?Q?gF6ZpaN5D4Ti+xXl6pG4FqEA/OsOQohObbLuic8heCFC+1QIinri7TjAzy?=
 =?iso-8859-1?Q?uk5Q9iSAWTjAkbT9lP9z6yQrooYaksIMmI1AWiuOFtkikmz7/r4+UNspIn?=
 =?iso-8859-1?Q?sWgOyikX8Etz+VAQ4oYVKECfoH8Oy0rLgx+oQEmkLrcL1LotxjMclQ0JHC?=
 =?iso-8859-1?Q?0sAlk8EU05Oonisrmygtt8+D660t26nCPEq0cgxawOjyin/WyO6rBfx/B6?=
 =?iso-8859-1?Q?oOPsFxD+csOAkdnlZFjPLHN9EKcbQDTKiTgIQXoDyjcLaTTTaRcdiaX9c8?=
 =?iso-8859-1?Q?MNMRl+W+nj4AkKj3qTBQYAUkjHJ5hjHgQKsgEn19YmhguZI9Jm9jgOA75V?=
 =?iso-8859-1?Q?NgSLG98wwTgt2wW1gpjbH5aXf9K9ik5FNx+ualHOajrU3gKMAJQHYwHV7j?=
 =?iso-8859-1?Q?Eoncj5uYrgNb7LOVB6Na9wxZUbSHFeXx8WT1G3Sxs4w7T6oM8etnnSJgmK?=
 =?iso-8859-1?Q?2mWio6bjj+jl6hr/DdSJ3ZraIT/wSMWC1wfN83ag/nAdUU9Tpk3Nyaw7Av?=
 =?iso-8859-1?Q?vKY1lPu/vj+I5+voMz0AsnnOU9PnicTBV8dgGJublCMkOJfX5kr56AesWB?=
 =?iso-8859-1?Q?pnUdV2R9LEhBJ+IdsreUrg5cvaYIXtcjtmRICCo8Wcgf3EBHxv2O2RFfyS?=
 =?iso-8859-1?Q?wlWAL6kwMXbh5/16PKiA/k1/RvdlPh6x7xI5WX0O+42R7037qbXmvkwunp?=
 =?iso-8859-1?Q?qiV+4m6DKyfsnO8z/CjyK/GPvPZD46Y0EE5pp1xJczlSXjs+kitvwnmnZy?=
 =?iso-8859-1?Q?f+xe97ZWl9GuQeJFMCTds7VSj1/uctgp14HrTu9oyMPSYO/HeIxu0B91+c?=
 =?iso-8859-1?Q?VQW9DhjP1KatCKLIEkvOHaIhCPM0xPhJ/unpL0VSFxUk7QvtIHE9IfKiq4?=
 =?iso-8859-1?Q?FHUVwAhvoxA8Lg3gK5lrUhedws9jFdW/VRM2TiC/A=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?ZlkQH6r/PVNCWLZK1i8NSWGOYIp1razf+meL0p99YJSJVgVv3yHR0W1u/j?=
 =?iso-8859-1?Q?g6nTOGnwcVqC/ZxtN+wFWkUihDR0JhbEz6MhMbEQTb/XP6HaWV5pQj50jD?=
 =?iso-8859-1?Q?DTCsJTUfd12ZRPR5z+0XdrCbS2NJVd92DauKwUErJsa695vltmm9OR0EjE?=
 =?iso-8859-1?Q?AvRxjHc2ZoRsxcGZ+Iq58PgojORcZH1L1na7tnvo3DcuDG7YQV/6ySUKFO?=
 =?iso-8859-1?Q?9hIoF86lVt2ZaK+VadpXlPtTmJ/zdHvbQH8AvsUkJ+4JOQhOkk9EFYDdRo?=
 =?iso-8859-1?Q?VjWRIAKsk2pRRqk2Pj7VbHUbYgBZ9F/kjxnvGzZo47Y+jGA9PjiseOcWR4?=
 =?iso-8859-1?Q?ebwdBulk2ZPBpSyWdiY73PmghZtDAScdj+5uaIWgzXVejKqJyNDB0U/Ws+?=
 =?iso-8859-1?Q?uSJwEvXBWIFV0/65KGVrv4FFZhrNHpU+0caGjNxwTAcKiZ/fG8nZAdApQv?=
 =?iso-8859-1?Q?ar7pWPyycX4XoqYWjm3lK0sWgv5sc0oT2nl5xjq2zjJYuwJ4yyPNVMgF6P?=
 =?iso-8859-1?Q?f6x4Ws8ocTZPtux4cMDmwflVl0qmbnTEsGnC6sNajJ1zFfmrycQuERO87a?=
 =?iso-8859-1?Q?lVB4zJAU9pMkgKmWB399ZyN/2z2oSsi/G5Y2dJfm60rWM0c3ZlftAK/BSa?=
 =?iso-8859-1?Q?Ol4R8ams8/PqDvmdgLB9xrKNVK6AQJwuugOkuQ23FTy/GXjCqhuSPRvPoI?=
 =?iso-8859-1?Q?J31LB75KVwc5IeW89OtEvht6mvLozNANRyd8xkSsCKP4gpx5ijl89WxdHh?=
 =?iso-8859-1?Q?F69gePwxZafDZHcI4bCE5JZ1eYaHHoCYRVdehy6A3m38h/if+tYVE7UCIZ?=
 =?iso-8859-1?Q?alj5McbZ8YWzyUqCsewoiSHWdJBTYW5phnazX+OiOj2dvvtoi+ZnJnwcmd?=
 =?iso-8859-1?Q?Jj7N5mA1oeVZt1wII/WSRgeVzIr8K5hRZldZxoKZAyNQzpfeDLJ9Er/hPD?=
 =?iso-8859-1?Q?0+Wi+yoBEROjrnKcy9l+1hr0f2Twf3Hdzka2sCWrqmAKhJ3SQk9SgYlzBH?=
 =?iso-8859-1?Q?fSkdtcA/pwvNhuSNtqRQv0TUGns4/Od/gqk9X25EM+nRHo4leaYfZcNhz+?=
 =?iso-8859-1?Q?2XxAW4vVHypQpgF9ZbrFdTJD2VdVExUbGFkFc99avz0Mq2W24JzBARSrg1?=
 =?iso-8859-1?Q?/RQPjX2qXag0vdA0GQzDpALkHeYYAJSW8QsPGeIHn7EHQdn+u/QW+Hy7LA?=
 =?iso-8859-1?Q?GmlhmFWRCcuXvBx3UX4EY7vSGoSQ8kn1xcPrLZmC2IjkpHuchE5hPZh2Ag?=
 =?iso-8859-1?Q?XXUbaNBrDOK6e+eWckeuOFgSWToain0voJZ1wMz6NH/EmoGOqnDk5++2iX?=
 =?iso-8859-1?Q?+huad+mWkbmYKGHPpKhwDIw2vzkp6ax/QTiE4o0spWWDGBugLBot8eZVLd?=
 =?iso-8859-1?Q?qZSeWiQM0HnP5NBt1DB+CDA782epIEWx2SFcvRUFXLnXTM7daSH//BdNV1?=
 =?iso-8859-1?Q?orzHp6OMezWLj0Bz?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BN6PR05MB3281.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 3a4321c0-1be0-4308-f470-08df60bbfed9
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 06:14:26.0338
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR05MB999242
X-Stat-Signature: esoemjpcugy3mxhp85wb3baxtfj7kryk
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,TVD_PH_BODY_ACCOUNTS_PRE autolearn=no autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 03CE32000E
X-HE-Tag: 1798006469-546039
X-HE-Meta: U2FsdGVkX1/Jxpk9jIQGSUsj5k6x2MArSyVLQWD86s/Or6UPn1OATb00vfjz/L/gxmA1XPoYeB/H8jjfIQTrAYQ1VZoSBgDR7QXBqGQZUoaM/+TE7dIDIWrFeEkKlCW8lvTl+1iRr273w9GtKm39ER2UjW+qh6ebuW427BhTzaUdEpD2Hb0fq8K+RhIo33SxODZo88mQXTtN3zYEYxhL6VhsnVSBgfx+TBIN1nGB/MF+GcYW4Ht0XeQ06GnRWVLBtwRU12K8VFnEBua6wNk5wM1lCGlELp78afnVfqqvlVgWzRg7H1SSvXnGm6yDknxz2GuMEtjL8VtLMPa2ZjdGcmRb7pE4Zy4t41InsWf6ZV04oLk9Jcrj3VwnjW0B+jC2M1n7GLls1q2Myxs9LMsyPRSu4G9ArMUeoOVQmV/XQpvhKKu2BbWjn6r55btndI5xPwsKcJ/TvGB5bBah++AY4NeVJFXB4xfglTtxYIs+Q5MnfIKAbKsQIqyT52L4ZhSBwCdVzfmRrcQZBXaazTEr2qxYdROPzCql5horHPCw0Cz1F8sra5qZG3j3HFSrHbmo3fp6mL2V5JVXXGO810GcFMVi6Z0rr9cXurT4hBPE4BAhkvT6lvT4SQOlZCTivLbu4e2VMCdXpKewKv/0veGTHAk3NrrQA5ZxhjPy/co1EN3YVE59+id2npZkg4dMSw3Ayv/HRCjz3qTSanlBP+BjgaZGTJdcllxKx/2TF1fYyRYjU0jIa+wBFnhUD8AcfkCKJNikwk8lOIlKCTxwGmExplvJxg4+uFYFOacdAGfNEsbsNg3A3HMMtBGFxxfHo6IGTzH+GIQeDtPAy5mz6QX4bulEzBBSmXeVTDvLYNwFiLrbIxoFg4TlHl/M6G8JyazwvIRhK7D2GPlQrD1O/ksVrDWwUUJT8dBZiZ5RZPQsOQgrn9x5kqu7Z3DzuyiPoAe8fhuTH5Yal1ZIfVED1FO
 3604szl5
 fVt1P8He4+OGThtFvRH7ihGdPr1nWVLRxDx2P9ZBHO4pWzmQdm+1DFNMvgUSiTTarylfvJfpYA1021iqojrbuwsEYgJsdKHbcWBNQuBzh4i7nzubBr7TxwD0k3lsGbnElYlNo+3s8SQCZYn6p4z3lhTnuPXvn1mXAe01e3h6OEv68UhaigKVKoPE0S3qlACkgjMKScPyS4sDHg0r+q9F7mAYYn3NDpl3S3YHaKvad22141TBqq+Nl1zEAC3I4T7axvYB0mS7crk59DSHOkXeTXTEIqHBWaCj7OfhMOEmtO11rhCg+2e1C8IrwNF98SPGoCaoN+Akf3sOpIZ8weMIfGdXEf/6HHfdPIt/4y93VYlgJzSwE7up4gUM/bf2MhobNrNWai1hV8eibOEUHKHZKmo8EREgN3ZWVL1rNsYGPuz7KFzv3hihh5ofa2P/SCJOURkxnJM9Gdgf3V5qZCwo7SqnoN5ReU+FfoRH4hKtGCgkP+Z3ZqbQWDDjBlQknqWg9WmF4lN6vI8X6wsm5jmDidUhJAl/+F0MKEX9wiSexGzDZy0x6J7BCeOsf8fBN7UBLSyQdDvXGSDk5AGIdOsQxoNf69vsb+4wNyTCnz/WtJgCFY86IZz+Tl3Yj7rBWDdHMrHbaTGrprstNFg320Mao9PQPqhn+ZYJGlgXprVBiSMeV4/zQdp31h7mlWzysa1F2eOoZrS8wcrE8upy7q9A+MYzutAW1ma03zlaEoa3NddTPnOViUeY/zCkj/+gdpOCVDTdLJsxnnPopZcGOQai18TKMcAna7PtP9H1lEx7N1ZWdv/GsiFkbPOqX0BcguiHTlJ15
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 19, 2026 at 04:06:37PM -0500, Willem de Bruijn wrote:=0A=
> The high sashiko findings on 3/3 look legitimate=0A=
>=0A=
> - blocking GFP_KERNEL_ACCOUNT pre-allocation loop under RTNL in=0A=
>   ip_mc_add_src() before checking existing sources, and=0A=
=0A=
Agreed.  v4 will only allocate entries for sources that the group does=0A=
not have yet.  It will also try GFP_NOWAIT | __GFP_ACCOUNT first and=0A=
use GFP_KERNEL_ACCOUNT only if that fails, so that a task over=0A=
memory.high is throttled when it returns to user space, instead of=0A=
repeatedly under RTNL.  When switching between two lists of 20,000=0A=
sources with memory.high at usage, "ip link set lo up" waited up to 8 s=0A=
for RTNL with v3, and 2 s with my current v4.=0A=
=0A=
A task that is at memory.max as well can still be throttled under RTNL.=0A=
That takes thousands of new sources in one call, so igmp_max_msf raised=0A=
far above its default of 10, which the owner of a netns can do.=0A=
=0A=
For IPv6, ip6_mc_msfilter() will allocate before it takes mc_lock, as=0A=
suggested in the sashiko.dev review [1].=0A=
=0A=
> - uncharged device-down tombstones in ip/ipv6_mc_down() bypassing=0A=
>   memcg, the issue this series aims to close=0A=
=0A=
Agreed.  v4 will charge a record made by ip_mc_down(), ip_mc_unmap()=0A=
and their IPv6 counterparts to the memory cgroup of the group that it=0A=
copies, with GFP_NOWAIT | __GFP_ACCOUNT.  When that fails, no record is=0A=
made, and the sources of an INCLUDE group stay on the group, so there=0A=
is nothing to restore on the next up.=0A=
=0A=
> On the medium finding, then v2 reply and v3 commit message explain the=0A=
> GFP_NOWAIT tradeoff for do_exit() and leave/close, but patch 3/3 also=0A=
> downgrades setsockopt source-filter paths and kernel callers=0A=
> (VXLAN/TIPC/auto-join) and drops over half of leave reports under=0A=
> reclaimable page cache at memory.max.=0A=
=0A=
Agreed, that was too broad.  In v4, a leave or a source filter change=0A=
from setsockopt, and a leave by VXLAN or address auto-join, can reclaim=0A=
page cache for these records, with GFP_KERNEL_ACCOUNT | __GFP_NORETRY.=0A=
In a cgroup kept at memory.max by page cache, all of 100,000 single=0A=
leaves then got their record; with v3, 39 did not.=0A=
=0A=
Two cases stay GFP_NOWAIT | __GFP_ACCOUNT:=0A=
=0A=
- Closing a socket.  This is where v3 lost over half of the records,=0A=
  with 8,000 memberships on one socket, and v4 does not change that.=0A=
  One close drops all of them, possibly in do_exit(), and IPv4 holds=0A=
  RTNL meanwhile.  TIPC and the IPVS sync daemon have no explicit=0A=
  leave, they only leave by closing their socket.=0A=
=0A=
- IPv4 deleted source records, which are made under pmc->lock.=0A=
=0A=
The commit message will list both.  This also answers the netdev AI=0A=
review of v3 3/3 [2]; the flags in its Low comment on the IPv6=0A=
sf_setstate() call are changed too.  I will post v4 after net-next=0A=
reopens.=0A=
=0A=
[1] https://lore.kernel.org/all/sashiko-outbox-268748@kernel.org/=0A=
[2] https://lore.kernel.org/all/179742527785.3136.18180087019779336233@kern=
el.org/=0A=
=0A=
Thanks,=0A=
Yingjie=0A=

