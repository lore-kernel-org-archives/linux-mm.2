Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 26CAE606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 14:45:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=cBmAzR0k
Received: by kanga.kvack.org (Postfix)
	id 388996B05B2; Sun, 13 Dec 2026 09:45:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 35EA46B05B4; Sun, 13 Dec 2026 09:45:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 24DE16B05B5; Sun, 13 Dec 2026 09:45:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 91E386B05B2
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 09:45:37 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 8835AA0E69
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 14:45:35 +0000 (UTC)
X-FDA: 85539233430.10.DD40404
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazolkn19013075.outbound.protection.outlook.com [52.103.7.75])
	by imf10.hostedemail.com (Postfix) with ESMTP id 9CF7DC0018
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 14:45:32 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=outlook.com header.s=selector1 header.b=cBmAzR0k;
	dmarc=pass (policy=none) header.from=outlook.com;
	spf=pass (imf10.hostedemail.com: domain of x-professor@outlook.com designates 52.103.7.75 as permitted sender) smtp.mailfrom=x-professor@outlook.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797173132;
	b=aJXQxhq4wtI/1NzcH5qpP+OiRn1V9SAYEaVCWEEH4OS0V8ZRRHO9A4GnCHguA7CsvoGYZa
	SEj7UTC8TZj7q0pislkoixM0IhzD8JArS0COS95YAQa9Esx4ZkeVL5QljceDqA5gqqiejd
	8WxKmcMBrYL0lMS0GhZPZGjVN6hB7zg=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797173132;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yh/Mhgj64g0nqsFhGQ8cDDnGEHXfdqBNrE9BnkBzov0=;
	b=CqEOoJzmm9dfgN+CFoHbiOGlcSDMyaQtvT9LpEbJHB7ia5cqyf3UvuhLXMi1DToH09oubX
	OmztN43KNiwQs/B4I6Q1Y1LwOsNNhajNxoSO95WYu5IRgWX7sUQokdG2n0uajHLB3T0K4W
	1VgPtKPZbLVJcTyv0diinUgeQiUJwjU=
ARC-Authentication-Results: i=2;
	imf10.hostedemail.com;
	dkim=pass header.d=outlook.com header.s=selector1 header.b=cBmAzR0k;
	dmarc=pass (policy=none) header.from=outlook.com;
	spf=pass (imf10.hostedemail.com: domain of x-professor@outlook.com designates 52.103.7.75 as permitted sender) smtp.mailfrom=x-professor@outlook.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BfymnHeLwP5bjroaKECbcInYbaa0pm6OGoLgQ/BqykBJJk8L2HtHLbIFlDlp1+7jcrbb3C+aLVdE3lqYusx7ZIqdTUZb7Bl+XRG233f7KOtHdZcC3WBEoc4lp80al8EW7hWGdg228zRSqYP6oct4T9LS5I8n4XWAKFyNnEf7wuRk+bRbWCVqv0ULdQ9++7rIoQKEEUEvXVRxekNJp5RsNXefXYkxT5sbTct8M0253qL1JSrhBNLC2ssMMVpc3hzlWedzxMzoZ16OlJ7omEAySjrirXcETCm10KZMq/V40ResZXjGcInO3W2yK9BxwfYdNyMc4RhkQcJG2WPxDT+Bew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=yh/Mhgj64g0nqsFhGQ8cDDnGEHXfdqBNrE9BnkBzov0=;
 b=QeUp7UyhWJR5B9g4n6a/8jn8Y29qax2EBoiaD5HgvYV6t0qhNd6ISi700K8CGwRKxBZQTXrJRhdOZpDBys1Ro0j3KwhOY2YJ9RKrelkcT1f9r+lObfmEjNFyDJnpV1ouO2eOeLMJFUmwoiu3jYutAI4nSxI85Njh/lIFSnQ+GDnSleKnEVWvy0yLoQNW2uxefbyGEiQAMoD5NCLD/HEHkhfha7eS6GQHCtz8FyRESGr1+iU7drKskLIFgkz196qTs4X1F6BHijatuoLlclPa7qchY/84zAa6BBtoGeJOCoRJ8gRAZgyfWh5Xa6ogW5O8AO2y3ehdiTfJX3gJ0/yA6Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yh/Mhgj64g0nqsFhGQ8cDDnGEHXfdqBNrE9BnkBzov0=;
 b=cBmAzR0kw2BKMnTJvPVliSl8A3BUXhX6vKXtWDeHOwh0x9btWyrXoRLoSHfQoRzI1kcclhZwB1ErnYnhnO+pAq50t/MzoH5v9b1APuisanXEBRE2t1MMS9a8csA3Ewc1qyKk5xom4dmAJEkmUTzpKYyl/Pmtyk/NXGhCOeNTDRV8zzmiL5aXRJNOJHWXYc3l65Hapm+jGlzE1RrVZvTJW5r9UOsVb4WGEAT18UeU5mU3tAIg2zpMHwV0DGVmCyJg/riJqWR2XvGrvLYLFD0SUmhV0ZLxQ55E9lzQ9TZHHQniegZV4geIgshAWAZVCqZjummqfOJHMWCCb+g4KZ/V/w==
Received: from DM5PR05MB3292.namprd05.prod.outlook.com (2603:10b6:4:42::34) by
 PH7PR05MB9251.namprd05.prod.outlook.com (2603:10b6:510:1f0::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Sun, 13 Dec
 2026 14:45:27 +0000
Received: from DM5PR05MB3292.namprd05.prod.outlook.com
 ([fe80::6b3b:3284:92d5:791]) by DM5PR05MB3292.namprd05.prod.outlook.com
 ([fe80::6b3b:3284:92d5:791%5]) with mapi id 15.21.0688.011; Sun, 13 Dec 2026
 14:45:27 +0000
From: Yingjie Wang <x-professor@outlook.com>
To: "netdev@vger.kernel.org" <netdev@vger.kernel.org>
CC: David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn
	<willemb@google.com>, Simon Horman <horms@kernel.org>, Johannes Weiner
	<hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, Roman Gushchin
	<roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, Muchun
 Song <muchun.song@linux.dev>, "cgroups@vger.kernel.org"
	<cgroups@vger.kernel.org>, "linux-mm@kvack.org" <linux-mm@kvack.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: [PATCH net-next v3 1/3] net: multicast: keep source filter state when
 adding a source fails
Thread-Topic: [PATCH net-next v3 1/3] net: multicast: keep source filter state
 when adding a source fails
Thread-Index: AQHdixCX2sJEptpf1kenk4YYbvLUxw==
Date: Sun, 13 Dec 2026 14:45:27 +0000
Message-ID: <20261213144523.2577371-2-x-professor@outlook.com>
References: <20261213144523.2577371-1-x-professor@outlook.com>
In-Reply-To: <20261213144523.2577371-1-x-professor@outlook.com>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM5PR05MB3292:EE_|PH7PR05MB9251:EE_
x-ms-office365-filtering-correlation-id: addc70df-e322-4bc5-88a5-08df5927ba45
x-microsoft-antispam:
 BCL:0;ARA:14566002|8062599012|31061999003|8060799015|19110799012|38102599003|25010399006|4140399003|51005399006|24021099003|15080799012|10092599007|24121999003|22091999003|41001999006|40105399003|30101999006|26121999007|102099032|440099028|3412199025;
x-microsoft-antispam-message-info:
 =?iso-8859-1?Q?jDcxlvJNGZ8b3p3ZmWGewKHFCN0Wh3J40DuW+6gkRHyu3MxBZV0yLlzl7t?=
 =?iso-8859-1?Q?ULtReA/cLUzvJtCwZA1b8oubkL5lmldndu6RfMhraDSshyL63f1LfWniUl?=
 =?iso-8859-1?Q?yDUfgE2Tlo/Z2MHsPzzFQyu56FFHV2EYTwMMK8TaKe12HKB9MVpPXTr7z6?=
 =?iso-8859-1?Q?hObQECxeukPxjoqEVgFCbguYCss1hGZ5KKprwM/lvMhbA2Q0i6fAHEb0LF?=
 =?iso-8859-1?Q?moCAox4Ce51TdvGJtyWu8DTZGpF5Kexuux6yiwww4Uo1OIoeJJRChyCQZE?=
 =?iso-8859-1?Q?rJyVYec//sPBbdcq+mca5BViOqj0cHAWJMat24aed5jUNlaOYYSW5jou8A?=
 =?iso-8859-1?Q?mb+3hdSp1Dw8jWgkeO6j2ufWpvltOv/hyZ3Y9G/SYaZ54xYTUz/zlDidnW?=
 =?iso-8859-1?Q?vkQBIGn/GReTrI11U1SBu3up/AM4yuePPf51DMCkX4f/0qzum5ZvHe4EDu?=
 =?iso-8859-1?Q?5CBmpubI/fkpiO7QN3C12TWHVOQRXjU+dY5k0awjLnfvJSVA27XMWW3tfC?=
 =?iso-8859-1?Q?V9sxi3sJCavNqf2sfoHzykYqFB4NoM4XE7ii1HoKi5OE06NAaGU68isJ7R?=
 =?iso-8859-1?Q?jLOxe9tnHOIFy7hBNRk0Oepz8dToqjJi3xnNaNjSju1G67mB4r4PAjlWRP?=
 =?iso-8859-1?Q?cqPUVh35FzYtrbQ/A2KrbVKMfZad3El5wyehP3kDfjRHS+/VGXnW1Q2ig/?=
 =?iso-8859-1?Q?x6Wyrt3zi/jfhnkcd8OvZMiPAdljAiF1o4hwRXbuWMW/GpPbbbp68IOHkZ?=
 =?iso-8859-1?Q?JO07y8zKZEyFCjmjQ6ogby/AWaGstH96KkVH4ciExVtXvK4dH+QtYMQtRM?=
 =?iso-8859-1?Q?blZPwI+FxdvbO46Nmz0laAozCvEn6sIcF8txG3uvXnibbDzbIRPz38+hDJ?=
 =?iso-8859-1?Q?W7822CpZJdcTx5qhKYnmXduoFDHHf2OKGusVYln2hJ9MS9ucLnlJXvqEQC?=
 =?iso-8859-1?Q?cj9TbNB3SiNWMYJA3pmVrYaSxZjEBw2SNNypHkjYuLdsVoFCTRyF2D8fv7?=
 =?iso-8859-1?Q?bq2Rtx6eV+h2ggiGRhyoBjaPrOzZvE1t/H84MVFwsE/HkmWCCoLjA4BJ0+?=
 =?iso-8859-1?Q?kXiR9Ht6opOaRVzsfg+x81VbMFTUO0Sh3JyInkOSNCTDQbKnpaAnwAvyBY?=
 =?iso-8859-1?Q?TJt+kB31PdeDKYTe+ElEeX4D+Y0GiPDDmkYddUoqqco+Z/J6Jpj3ALPA6y?=
 =?iso-8859-1?Q?d+iPEumswDznDA=3D=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?Gj+BPkt9zn1l+g7UwFva7ZihSIN7kJ1woGdoPWzrXNn94tQbsg62WSxEjO?=
 =?iso-8859-1?Q?0zFCreZUMAxuKjkhoQBNWs8mBNd/n+VxtFi4rz2isTaeInJ0Ppc3EahV2P?=
 =?iso-8859-1?Q?4zzVzIVVe2LfGTEY4RXoTkwOPV0uyVSVIdaYS7WzghcVLHaa4LRYU/aM+j?=
 =?iso-8859-1?Q?uz4uQDjIf+pD7ONZPlU8u1lMAeRGqWYQU3iEqpItPLUqScjk2JKBHiVGsn?=
 =?iso-8859-1?Q?5sr80uQYr4SV9TRJWiUx2QAF+56FjgfWi6F7P3sd9spxnqXqWrJR7Y/kF+?=
 =?iso-8859-1?Q?cY6vGLFQPRfrY/gPMBKLw/O7ZOgj5U2pTeFg4Ckse+iHyGSN/0n+nzTo4Q?=
 =?iso-8859-1?Q?NVbwy721Lswt/s4CsxoKqeAhryE8j0sSio9IjOIjcYIhzAb0beHCD8C+dQ?=
 =?iso-8859-1?Q?aKbDIZuMEPnMNrWujAIQn1MdUYknW50HeMTVyU/ttnKb1QNo7MFKv+Fwx0?=
 =?iso-8859-1?Q?ofp1QjDcPsSKM1h6tttpZSb3u40Esx9EyDaom9OH5yZneEiWuFl72szqy7?=
 =?iso-8859-1?Q?GdTvS72YE/r2GnEIkDe8H5OBoUR9JO1G1T649RcXrUgq9nTwj0AgabkLIM?=
 =?iso-8859-1?Q?QvSiUVgN/x73llL3zXW1jM69kNAQEpWS7sG5a6A5cy4XyfQijasUPhFqOO?=
 =?iso-8859-1?Q?vyDbMALnurdeN+vKUOVUBnG1/jSjiLU9v+PhzeVsufY35NXXvhRH72Dsu+?=
 =?iso-8859-1?Q?KPMrwtOkGEeeeDsjzY257ZYTfwl+veLSgbh5Cwph1fVVCDTud9U979QkH+?=
 =?iso-8859-1?Q?O5tnRwmHtBtPcNI9WPt74M08tImSl/49/ooGEwUx/JwkWgnOkyE7sjgMTv?=
 =?iso-8859-1?Q?DNnzARqBv+zXsgrZf5NdHePqkkpTQZ2fHGF+YYafBq/vewk5LYAXrxrFAQ?=
 =?iso-8859-1?Q?tXoYwvZiXcHNxpE44/NpKz9w8dstcuAiOeWqtwPcrobX5Gawg20QBkUysD?=
 =?iso-8859-1?Q?YtX5/DBzFg3MCD2pfgt4tdOfogK1L6VcQA3V0AaAgK1B+aRUDqK1ixCSzg?=
 =?iso-8859-1?Q?g1HfrEMtzOWGplnJoZes7Umsls/a2h1DCv2+9NLS5ouDoEW4gRzLkiGIMg?=
 =?iso-8859-1?Q?an9uVVpRptYKZrwRPyEuxmlUfOntraNStA/f3TubQFFGPHJg/KcQYlQdhN?=
 =?iso-8859-1?Q?aoHNrF6LKKS0v29NrUtpETEgdHaYFH9L5+DMXhfOqYdj5gWANlQjb89YcM?=
 =?iso-8859-1?Q?p2A+DEGoQxI1KNMOkDCU7RK5tyDMeJxHEmIl7qQ3fSJxdGXEPiJiJrUVgj?=
 =?iso-8859-1?Q?tsKhZ24racPin3bVEQXaxf8sKipX+gj7uErMivIrHf+9/vdcAAl4dqnGiR?=
 =?iso-8859-1?Q?kCh9XXdqI0W3gw3n2tipbCJLod/FWcJXyO+WPwFi6Luy7xhBbpF8WKt1ts?=
 =?iso-8859-1?Q?g6vH49fihWcNfGsmOVirKrJABE3crIkrGlBw2V4tc/c5csXg5PYcc=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM5PR05MB3292.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: addc70df-e322-4bc5-88a5-08df5927ba45
X-MS-Exchange-CrossTenant-originalarrivaltime: 13 Dec 2026 14:45:27.3330
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR05MB9251
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: cm3fy5wcwbofur1rksddb7snh3uj5bpc
X-Rspamd-Queue-Id: 9CF7DC0018
X-HE-Tag: 1797173132-150858
X-HE-Meta: U2FsdGVkX1+hS8Kun1oyseYSjA7GJfNfWt8kRjf1YA3S24O+kWOa6YCYFXKfDNyEpQtRi9/CM+LX8bd+EFBfxog2O/O+zPxCQqpYzfz4HhzVr3QpV9IgImin0oEeDVvabBLhmDMXGCztMVgr74oFhRjlSG83GhcC0tPzlynIka3d+jo13OQxzGTxWAGQq7e4sXkmJmuBsYefNW8Wh0XjrlYiBjDpjxVQ7b5xhySyeFtABWIfUt5kwH8DZCVFNebjp/4McMQiYdW5mW2+nQL1PypwP0QRHk7jf8p5ZBsrYwhWBdLSxJZ4CaF7k/eZ6BBm6u3BrDdY+i2W/x+E6VU+NMxAtX2/29JAseWPQ7gwi/g4/NVLGeMWhGBLjYuh1bwmomEUnuVkqUSKd19ADTaoOQ4bJcOLCgSSitv+VCWwV+3kqhQNjEx28kgIibloONVJsBCVZVH9Lx00rMAPJwQF/BJXXFC8n2VdiC9TW8Amb6iaByWfZn8VKcCagRP1nW0xehjSeT1INQJcUgx0Wu/Ak5oCF2Hqy9Rv7hxMTQKc+WjuUKsdBlIEG15t2tv7c18/lDrpnHrYhAOni7dHDRMzW1Z9m20eqjcLAvhe3Sgfs2HNKJke0SnuD3iLoqId1SKF6mz6IHXpSpCHBalJ9nsMMNa7FegsdiRskvo3vnIl/WKmgxY+z6lh/Fuu+NUMabQlGQBIfqapqw04J6TH/ioGtx6tesP0UWj6xcebiw7muTqY3KfEfHmNRzD1HPeQhK4rViqlSAt0cIAXfGlcBokE2a2UxczGGVOrZcFH4BiR7NCiDvltdarEwv6d3ZA8PpCRqnD3evgjy3MbnTkMP2ErpOh5i/uAaUDWKDt8qXGMvowBfVG0Q+JyY/RhlnEcAkgAdtonJXYxKnDR6UWbBNUDCY21tgeWYmqmU6iaDpqG1/MZEwqjP+ffZSK4tNZDtNdQQfaAolhrcs7bQ+C7ofX
 RT2c2F+X
 KgzE7SNXk0maUSQVLK8IgL9duFVN40N/ZzFNadrKsHBYfnCkZs1SiDUpNjWAXdDVxxrumqV+vaaSUZud6y+nNiOFuBEt9Eo/2udSUfL33PSpl0svJUsUQvsn/JudrtydHCMVssyqicFxz+brK3PLQIEhzZg/1e/jiD3PepPlo8wxBDdTj0r3UIbl2kynDSBIX4BfQHTcSDsqVyzXY/ENHL9DqZHXOMjSRYuaX4JSFg2HDY+LvuL9xtPoq+2kP/YWkoJ8ZoBwHUWgxyV4mQSsoTmeryFOPen0F835QR8gRXarksRJctx+KVgMjms4Al47K3Ba04Otn52VTfRhLceNLqbqablc1J9QPfLE4q9sskI9AvEQhvzn7w6+D+ZMMTyYJAy/7+g/8YpyODM1L4p2hqZPvwROveeG3iE2js/SGhhjznpPaStFE/zSK5yZiAH2Dlj3bs4h7oO1pObS1yqWNeGaz2Tj6snmPGsg9+vNSvBq1lbwInrIxCNNoSdTGyU0sRneEeaJ5tFpIDuVPVhfs3dLKR9oAqmKiLxMwBzoCJBjsTUe1wvu9LavM9Q/eedKRJ4ajIIu7+Y7Jjk1qkE+sGg3Pc/HAkTM30xceL1C76+0KEzGYNcCpCD8fT14HqJPa2SQQbCTgr2ICtuGMxzy92ymgyVIG80MQ3YlQqKHlIfVmb4HAI1PRlRxiFyjBxReTwMGuXOK1w+Z0OtbUdOrihNO4a1jM4B/WQTHNK5lfwUrrBYgAsngdFAUNKp2rsRRilprGrrRS1TmJEIaXfDSYWC01OZSbmzB23J4GHqk1LYkb8SlhT9cyl9ZbdA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a source is added to a membership that has no source filter yet,=0A=
ip_mc_source() and ip6_mc_source() first move the socket's reference on=0A=
the device group to the requested filter mode, then allocate the socket=0A=
source list, and only then add the source to the device.  The mode=0A=
switch is not undone when the allocation fails, and errors from adding=0A=
the source to the device are ignored.=0A=
=0A=
The source list comes from sock_kmalloc(), which fails once the=0A=
socket's optmem_max budget is used up.  An unprivileged IPv6 socket can=0A=
use it up with about 2,300 memberships.  MCAST_JOIN_SOURCE_GROUP on an=0A=
any-source membership of that socket then returns ENOBUFS but leaves=0A=
the filter in INCLUDE mode with no sources, so the socket stops=0A=
receiving the group: in a QEMU guest it received 4 of 4 datagrams=0A=
before the call and 0 of 4 after it.  If adding the source to the=0A=
device fails, the call succeeds, but the device filter does not have=0A=
the source.  MCAST_JOIN_SOURCE_GROUP and IP_ADD_SOURCE_MEMBERSHIP also=0A=
keep a membership they created when the source cannot be added.  The=0A=
next patches charge these allocations to the memory cgroup, which makes=0A=
such failures more likely.=0A=
=0A=
Allocate the source list before changing any state.  Add the source to=0A=
the device and, for a membership without a filter, take the reference on=0A=
the new mode in the same ip_mc_add_src() or ip6_mc_add_src() call; both=0A=
undo their own changes on failure.  Drop the reference on the old mode=0A=
only after that succeeds.  Return errors from the device update, except=0A=
-ESRCH, which means that the device has no record of the group.  That=0A=
happens for example after the MTU of the device went below the IPv4 or=0A=
IPv6 minimum and back, which recreates its in_device or inet6_dev=0A=
without the groups of existing memberships; such calls have always=0A=
updated only the socket filter.  Drop a membership created by the same=0A=
setsockopt() call if the source cannot be added.=0A=
=0A=
Removing a source that was never added is already handled by=0A=
commit 2f14be6c9b9e ("ipv4/ipv6: preserve multicast filters after a=0A=
failed source leave").=0A=
=0A=
The device side of this was found with slab fault injection while=0A=
testing the next patches.=0A=
=0A=
Signed-off-by: Yingjie Wang <x-professor@outlook.com>=0A=
---=0A=
With this change, the MCAST_JOIN_SOURCE_GROUP case above still fails=0A=
with ENOBUFS, but the filter stays in EXCLUDE mode and the group is=0A=
still received (4/4 before and after).  Injected allocation failures for=0A=
IPv4 and IPv6 return ENOBUFS and leave the filter and the membership=0A=
unchanged.  Blocking a source after the MTU change above still succeeds=0A=
and updates only the socket filter.  The IGMPv3 and MLDv2 records sent=0A=
when an any-source membership becomes INCLUDE {S} are the same as=0A=
before.=0A=
=0A=
 net/ipv4/igmp.c          | 33 +++++++++++++++++++--------------=0A=
 net/ipv4/ip_sockglue.c   | 33 +++++++++++++++++++--------------=0A=
 net/ipv6/ipv6_sockglue.c | 11 ++++++++++-=0A=
 net/ipv6/mcast.c         | 30 ++++++++++++++++++------------=0A=
 4 files changed, 66 insertions(+), 41 deletions(-)=0A=
=0A=
diff --git a/net/ipv4/igmp.c b/net/ipv4/igmp.c=0A=
index 1af7d6dc5271..3c414524d53a 100644=0A=
--- a/net/ipv4/igmp.c=0A=
+++ b/net/ipv4/igmp.c=0A=
@@ -2534,17 +2534,9 @@ int ip_mc_source(int add, int omode, struct sock *sk=
, struct=0A=
 		goto done;	/* err =3D -EADDRNOTAVAIL */=0A=
 =0A=
 	/* if a source filter was set, must be the same mode as before */=0A=
-	if (pmc->sflist) {=0A=
-		if (pmc->sfmode !=3D omode) {=0A=
-			err =3D -EINVAL;=0A=
-			goto done;=0A=
-		}=0A=
-	} else if (pmc->sfmode !=3D omode) {=0A=
-		/* allow mode switches for empty-set filters */=0A=
-		ip_mc_add_src(in_dev, &mreqs->imr_multiaddr, omode, 0, NULL, 0);=0A=
-		ip_mc_del_src(in_dev, &mreqs->imr_multiaddr, pmc->sfmode, 0,=0A=
-			NULL, 0);=0A=
-		pmc->sfmode =3D omode;=0A=
+	if (psl && pmc->sfmode !=3D omode) {=0A=
+		err =3D -EINVAL;=0A=
+		goto done;=0A=
 	}=0A=
 =0A=
 	if (!add) {=0A=
@@ -2629,9 +2621,22 @@ int ip_mc_source(int add, int omode, struct sock *sk=
, struct=0A=
 	}=0A=
 	newpsl->sl_addr[i - 1] =3D mreqs->imr_sourceaddr;=0A=
 =0A=
-	/* update the interface list */=0A=
-	ip_mc_add_src(in_dev, &mreqs->imr_multiaddr, omode, 1,=0A=
-		&mreqs->imr_sourceaddr, 1);=0A=
+	/* update the interface list; an empty filter takes the new mode=0A=
+	 * together with its first source=0A=
+	 */=0A=
+	err =3D ip_mc_add_src(in_dev, &mreqs->imr_multiaddr, omode, 1,=0A=
+			    &mreqs->imr_sourceaddr, pmc->sfmode =3D=3D omode);=0A=
+	/* -ESRCH: no device entry for the group, update the socket only */=0A=
+	if (err && err !=3D -ESRCH) {=0A=
+		sock_kfree_s(sk, newpsl,=0A=
+			     struct_size(newpsl, sl_addr, newpsl->sl_max));=0A=
+		goto done;=0A=
+	}=0A=
+	if (pmc->sfmode !=3D omode) {=0A=
+		ip_mc_del_src(in_dev, &mreqs->imr_multiaddr, pmc->sfmode, 0,=0A=
+			      NULL, 0);=0A=
+		pmc->sfmode =3D omode;=0A=
+	}=0A=
 =0A=
 	if (psl) {=0A=
 		/* decrease mem now to avoid the memleak warning */=0A=
diff --git a/net/ipv4/ip_sockglue.c b/net/ipv4/ip_sockglue.c=0A=
index 90d0b5bee68b..c5ff545612e2 100644=0A=
--- a/net/ipv4/ip_sockglue.c=0A=
+++ b/net/ipv4/ip_sockglue.c=0A=
@@ -723,7 +723,9 @@ static int do_mcast_group_source(struct sock *sk, int o=
ptname,=0A=
 {=0A=
 	struct group_source_req greqs;=0A=
 	struct ip_mreq_source mreqs;=0A=
+	struct ip_mreqn joined =3D {};=0A=
 	struct sockaddr_in *psin;=0A=
+	bool drop_group =3D false;=0A=
 	int omode, add, err;=0A=
 =0A=
 	err =3D copy_group_source_from_sockptr(&greqs, optval, optlen);=0A=
@@ -747,23 +749,24 @@ static int do_mcast_group_source(struct sock *sk, int=
 optname,=0A=
 		omode =3D MCAST_EXCLUDE;=0A=
 		add =3D 0;=0A=
 	} else if (optname =3D=3D MCAST_JOIN_SOURCE_GROUP) {=0A=
-		struct ip_mreqn mreq;=0A=
-=0A=
 		psin =3D (struct sockaddr_in *)&greqs.gsr_group;=0A=
-		mreq.imr_multiaddr =3D psin->sin_addr;=0A=
-		mreq.imr_address.s_addr =3D 0;=0A=
-		mreq.imr_ifindex =3D greqs.gsr_interface;=0A=
-		err =3D ip_mc_join_group_ssm(sk, &mreq, MCAST_INCLUDE);=0A=
+		joined.imr_multiaddr =3D psin->sin_addr;=0A=
+		joined.imr_ifindex =3D greqs.gsr_interface;=0A=
+		err =3D ip_mc_join_group_ssm(sk, &joined, MCAST_INCLUDE);=0A=
 		if (err && err !=3D -EADDRINUSE)=0A=
 			return err;=0A=
-		greqs.gsr_interface =3D mreq.imr_ifindex;=0A=
+		drop_group =3D !err;=0A=
+		greqs.gsr_interface =3D joined.imr_ifindex;=0A=
 		omode =3D MCAST_INCLUDE;=0A=
 		add =3D 1;=0A=
 	} else /* MCAST_LEAVE_SOURCE_GROUP */ {=0A=
 		omode =3D MCAST_INCLUDE;=0A=
 		add =3D 0;=0A=
 	}=0A=
-	return ip_mc_source(add, omode, sk, &mreqs, greqs.gsr_interface);=0A=
+	err =3D ip_mc_source(add, omode, sk, &mreqs, greqs.gsr_interface);=0A=
+	if (err && drop_group)=0A=
+		ip_mc_leave_group(sk, &joined);=0A=
+	return err;=0A=
 }=0A=
 =0A=
 static int ip_set_mcast_msfilter(struct sock *sk, sockptr_t optval, int op=
tlen)=0A=
@@ -1286,7 +1289,9 @@ int do_ip_setsockopt(struct sock *sk, int level, int =
optname,=0A=
 	case IP_ADD_SOURCE_MEMBERSHIP:=0A=
 	case IP_DROP_SOURCE_MEMBERSHIP:=0A=
 	{=0A=
+		struct ip_mreqn joined =3D {};=0A=
 		struct ip_mreq_source mreqs;=0A=
+		bool drop_group =3D false;=0A=
 		int omode, add;=0A=
 =0A=
 		if (optlen !=3D sizeof(struct ip_mreq_source))=0A=
@@ -1302,14 +1307,12 @@ int do_ip_setsockopt(struct sock *sk, int level, in=
t optname,=0A=
 			omode =3D MCAST_EXCLUDE;=0A=
 			add =3D 0;=0A=
 		} else if (optname =3D=3D IP_ADD_SOURCE_MEMBERSHIP) {=0A=
-			struct ip_mreqn mreq;=0A=
-=0A=
-			mreq.imr_multiaddr.s_addr =3D mreqs.imr_multiaddr;=0A=
-			mreq.imr_address.s_addr =3D mreqs.imr_interface;=0A=
-			mreq.imr_ifindex =3D 0;=0A=
-			err =3D ip_mc_join_group_ssm(sk, &mreq, MCAST_INCLUDE);=0A=
+			joined.imr_multiaddr.s_addr =3D mreqs.imr_multiaddr;=0A=
+			joined.imr_address.s_addr =3D mreqs.imr_interface;=0A=
+			err =3D ip_mc_join_group_ssm(sk, &joined, MCAST_INCLUDE);=0A=
 			if (err && err !=3D -EADDRINUSE)=0A=
 				break;=0A=
+			drop_group =3D !err;=0A=
 			omode =3D MCAST_INCLUDE;=0A=
 			add =3D 1;=0A=
 		} else /* IP_DROP_SOURCE_MEMBERSHIP */ {=0A=
@@ -1317,6 +1320,8 @@ int do_ip_setsockopt(struct sock *sk, int level, int =
optname,=0A=
 			add =3D 0;=0A=
 		}=0A=
 		err =3D ip_mc_source(add, omode, sk, &mreqs, 0);=0A=
+		if (err && drop_group)=0A=
+			ip_mc_leave_group(sk, &joined);=0A=
 		break;=0A=
 	}=0A=
 	case MCAST_JOIN_GROUP:=0A=
diff --git a/net/ipv6/ipv6_sockglue.c b/net/ipv6/ipv6_sockglue.c=0A=
index 48dcd2487907..bde66915acbf 100644=0A=
--- a/net/ipv6/ipv6_sockglue.c=0A=
+++ b/net/ipv6/ipv6_sockglue.c=0A=
@@ -145,6 +145,7 @@ static int do_ipv6_mcast_group_source(struct sock *sk, =
int optname,=0A=
 		sockptr_t optval, int optlen)=0A=
 {=0A=
 	struct group_source_req greqs;=0A=
+	bool drop_group =3D false;=0A=
 	int omode, add;=0A=
 	int ret;=0A=
 =0A=
@@ -173,13 +174,21 @@ static int do_ipv6_mcast_group_source(struct sock *sk=
, int optname,=0A=
 		/* prior join w/ different source is ok */=0A=
 		if (retv && retv !=3D -EADDRINUSE)=0A=
 			return retv;=0A=
+		drop_group =3D !retv;=0A=
 		omode =3D MCAST_INCLUDE;=0A=
 		add =3D 1;=0A=
 	} else /* MCAST_LEAVE_SOURCE_GROUP */ {=0A=
 		omode =3D MCAST_INCLUDE;=0A=
 		add =3D 0;=0A=
 	}=0A=
-	return ip6_mc_source(add, omode, sk, &greqs);=0A=
+	ret =3D ip6_mc_source(add, omode, sk, &greqs);=0A=
+	if (ret && drop_group) {=0A=
+		struct sockaddr_in6 *psin6;=0A=
+=0A=
+		psin6 =3D (struct sockaddr_in6 *)&greqs.gsr_group;=0A=
+		ipv6_sock_mc_drop(sk, greqs.gsr_interface, &psin6->sin6_addr);=0A=
+	}=0A=
+	return ret;=0A=
 }=0A=
 =0A=
 static int ipv6_set_mcast_msfilter(struct sock *sk, sockptr_t optval,=0A=
diff --git a/net/ipv6/mcast.c b/net/ipv6/mcast.c=0A=
index 03138d1d850d..da456f006f85 100644=0A=
--- a/net/ipv6/mcast.c=0A=
+++ b/net/ipv6/mcast.c=0A=
@@ -400,16 +400,9 @@ int ip6_mc_source(int add, int omode, struct sock *sk,=
=0A=
 		goto done;	/* err =3D -EADDRNOTAVAIL */=0A=
 =0A=
 	/* if a source filter was set, must be the same mode as before */=0A=
-	if (rcu_access_pointer(pmc->sflist)) {=0A=
-		if (pmc->sfmode !=3D omode) {=0A=
-			err =3D -EINVAL;=0A=
-			goto done;=0A=
-		}=0A=
-	} else if (pmc->sfmode !=3D omode) {=0A=
-		/* allow mode switches for empty-set filters */=0A=
-		ip6_mc_add_src(idev, group, omode, 0, NULL, 0);=0A=
-		ip6_mc_del_src(idev, group, pmc->sfmode, 0, NULL, 0);=0A=
-		pmc->sfmode =3D omode;=0A=
+	if (psl && pmc->sfmode !=3D omode) {=0A=
+		err =3D -EINVAL;=0A=
+		goto done;=0A=
 	}=0A=
 =0A=
 	if (!add) {=0A=
@@ -485,8 +478,21 @@ int ip6_mc_source(int add, int omode, struct sock *sk,=
=0A=
 	}=0A=
 	newpsl->sl_addr[i - 1] =3D *source;=0A=
 =0A=
-	/* update the interface list */=0A=
-	ip6_mc_add_src(idev, group, omode, 1, source, 1);=0A=
+	/* update the interface list; an empty filter takes the new mode=0A=
+	 * together with its first source=0A=
+	 */=0A=
+	err =3D ip6_mc_add_src(idev, group, omode, 1, source,=0A=
+			     pmc->sfmode =3D=3D omode);=0A=
+	/* -ESRCH: no device entry for the group, update the socket only */=0A=
+	if (err && err !=3D -ESRCH) {=0A=
+		sock_kfree_s(sk, newpsl,=0A=
+			     struct_size(newpsl, sl_addr, newpsl->sl_max));=0A=
+		goto done;=0A=
+	}=0A=
+	if (pmc->sfmode !=3D omode) {=0A=
+		ip6_mc_del_src(idev, group, pmc->sfmode, 0, NULL, 0);=0A=
+		pmc->sfmode =3D omode;=0A=
+	}=0A=
 =0A=
 	if (psl)=0A=
 		atomic_sub(struct_size(psl, sl_addr, psl->sl_max),=0A=
-- =0A=
2.43.0=0A=
=0A=

