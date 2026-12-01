Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 79645606A697
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 13:56:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=windriver.com header.i=@windriver.com header.a=rsa-sha256 header.s=PPS06212021 header.b=rdkk6PnE
Received: by kanga.kvack.org (Postfix)
	id 9C1226B05B9; Tue,  1 Dec 2026 08:56:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 997B36B05BA; Tue,  1 Dec 2026 08:56:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 839A16B05BB; Tue,  1 Dec 2026 08:56:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 47E1A6B05B9
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 08:56:44 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id D4DD9A8DED
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:56:43 +0000 (UTC)
X-FDA: 85495564686.23.572DD3A
Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
	by imf23.hostedemail.com (Postfix) with ESMTP id 44EAD140002
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:56:40 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=windriver.com header.s=PPS06212021 header.b=rdkk6PnE;
	spf=pass (imf23.hostedemail.com: domain of "prvs=6795d41918=ionut.nechita@windriver.com" designates 205.220.166.238 as permitted sender) smtp.mailfrom="prvs=6795d41918=ionut.nechita@windriver.com";
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=windriver.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796133400;
	b=GTMsuDBr5joJla3Pc4zodN9mwxLfFlX7Okta/iI8r/61Seg4zQ4yBMJmhJDbMwZnnayjAy
	dYpmqvJ77Y5mejZl2DoyCLWSrqWCjMJpTrZXRXNp+CeDOEquZELtoIVE+fnaInoRcsQ5W+
	UmfSjOaD44ZWCGntHVwvM0CZU6hw50o=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796133400;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IeIRd3Aj4pyU1/KD8gN4cPfOiGkBfkFCh+hvJCI6v4M=;
	b=B3UQuaQRoWhnB8RJNUKJ9hCgpEztbGfzhNaXTgKQdzrIhMOgN0u19OLvuv6NyUWgt8Iyuj
	tqqevi1V3E+tKXf6AdqO3UdfiPDE16SkOVeBXuPGVkMMzQ9LlGoEE4FrNlk68dwsyw9lve
	DAz3fWJ0MVuW2J58z99gDmpu9xwzcJw=
ARC-Authentication-Results: i=2;
	imf23.hostedemail.com;
	dkim=pass header.d=windriver.com header.s=PPS06212021 header.b=rdkk6PnE;
	spf=pass (imf23.hostedemail.com: domain of "prvs=6795d41918=ionut.nechita@windriver.com" designates 205.220.166.238 as permitted sender) smtp.mailfrom="prvs=6795d41918=ionut.nechita@windriver.com";
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=windriver.com
Received: from pps.filterd (m0250810.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D2J2R2357487;
	Tue, 1 Dec 2026 05:56:13 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	PPS06212021; bh=IeIRd3Aj4pyU1/KD8gN4cPfOiGkBfkFCh+hvJCI6v4M=; b=
	rdkk6PnEGERyoSmZuY9IBEqGrjdPxzVYIHAM2hA8jTIamXB2NiNjaxUv73hT2ZcZ
	HfVkz038NjJTXU49lzn7Lq6QGtKJLWhmijoKlmdsf6iqQy24B37UxIUWVVciECgx
	9XtgtDoil7gODMGMHEeZdczQMXrAvL6/VSeViwGv8cuMNvuQrk73K0mvhkmnhUX5
	Hf0qxX5l3bsoocsFmlBnnp4+di1czpKHCvTJXF4LbkmiRhvG+qExTK7pUwR7OgXI
	E46X5aA3PW32tMTw3NQ4iuBRCOvRY6OxhfXqnQS/tMIA1rivKrSRuRckwv7XuQ2W
	vsJbEl3ZXJ1mTQGF5/sBKA==
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11021105.outbound.protection.outlook.com [52.101.57.105])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4j7u454nbg-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 05:56:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fZ/2TCMwdZdRrs2UiKIwk2cMe19uhr9dqqdtiOtDt65mZiws2aXKypKeLvSQ3x8eCi6ckF5ZsPxajQ9mMaVlXxW6azMUDrHnKonlOZca3SHIeo1YNX4MBRiV1YacJsUzlIkWWSMGIY6yZuRXn+oG1RyereFUYS4uDLmU8teUfI2/ot5su5UukFL2seTQefyQU+fii6zj9T7Dj1FUHfTqJb4WMgKp0q7pEefRqolN3bQ/cH+3DGmQGtN6f74P1Y1Eurhhd8C1MWfIbRPCY8FF+fuZ07lWPeeVsCzaMGqhILNwmsoL3am+ZgUCPyKDQmRrLkAfVAt6N6v45/D2MLFZhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IeIRd3Aj4pyU1/KD8gN4cPfOiGkBfkFCh+hvJCI6v4M=;
 b=NBTea7x5ToeU3kiZ0/YrhtM18E0z8RD54QUHMfFrHyEB6Kx3DUVeKNYmGRZrjQh9/lM+2pnD0gonIC8x3HnwKBEI2tEjeTz3eD6N1zv0XeNNwvPHODP74UeVdtjQwr3BhmX2zA3Jdr3X3uTtPg2HAwzu8ZDs5om+DNNQkvr0QDeWBDA8LYL8ykiAjvP38LCSm2xPwNQitibO/rVull9f5Uw3AZ1xw26fT0m9px60CW3pUPxA0rcm9Hx6mB/XKfb3nQFZ6AV+6JXNfj0MnR0zGapS1fdecdE8MX1sWoglt6rcpbwyJszpXSR+DHOAAs7+2/eEQ8zJvl66A4SdtmcufA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Received: from SJ2PR11MB7546.namprd11.prod.outlook.com (2603:10b6:a03:4cc::8)
 by DS4PR11MB081265.namprd11.prod.outlook.com (2603:10b6:8:507::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 13:56:10 +0000
Received: from SJ2PR11MB7546.namprd11.prod.outlook.com
 ([fe80::ca9b:dcf:8881:bced]) by SJ2PR11MB7546.namprd11.prod.outlook.com
 ([fe80::ca9b:dcf:8881:bced%4]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 13:56:10 +0000
From: Ionut Nechita <ionut.nechita@windriver.com>
To: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org
Cc: Ionut Nechita <ionut.nechita@windriver.com>,
        Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
        Johannes Weiner <hannes@cmpxchg.org>,
        Suren Baghdasaryan <surenb@google.com>,
        Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
        David Hildenbrand <david@kernel.org>,
        "Liam R . Howlett" <liam@infradead.org>,
        Mike Rapoport <rppt@kernel.org>,
        Huang Ying <ying.huang@linux.alibaba.com>,
        Marcelo Tosatti <mtosatti@redhat.com>,
        Frederic Weisbecker <frederic@kernel.org>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>, linux-rt-devel@lists.linux.dev,
        linux-kernel@vger.kernel.org, ionut_n2001@yahoo.com,
        sunlightlinux@gmail.com
Subject: [RFC PATCH v2 1/1] mm/vmstat: decay pcp->high of isolated CPUs from vmstat_shepherd
Date: Tue,  1 Dec 2026 15:55:40 +0200
Message-ID: <20261201135542.44452-2-ionut.nechita@windriver.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201135542.44452-1-ionut.nechita@windriver.com>
References: <20261201135542.44452-1-ionut.nechita@windriver.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: VI1P190CA0040.EURP190.PROD.OUTLOOK.COM
 (2603:10a6:800:1bb::17) To SJ2PR11MB7546.namprd11.prod.outlook.com
 (2603:10b6:a03:4cc::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR11MB7546:EE_|DS4PR11MB081265:EE_
X-MS-Office365-Filtering-Correlation-Id: 8d3d3b06-7a2a-431e-0b91-08df4fb2daa4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|52116014|7416014|376014|1800799024|10070799003|366016|23010399003|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261026121527099003|261021123027099003|261021121427099003|261026140227099003|261022105027099003|261022075727099003|261009223027099003|5023799004|11063799006|18002099003;
X-Microsoft-Antispam-Message-Info:
	Xe8Ml39xZttQaE/sZcMGVaim5dA/qEVoZjIK5eJk/24HbERC7A0sh0ep54C1AjBVvDfUe9fL3WZTSssv9dvjbcqJOdhfil/Hpk6nVA7BCXObZ5j4C192k1p2XrqCxCfcl5WBQc+6ZEJ25llraq6HMTUGMvzDcTUt2udOqm0hnDPfXB7JbF/vSzHcU5puQJr3uBB63jeZLHQRkmBs4qeDwzhgJUVdzig5v+3WO36ZSW6U7COD5Z4CiiwtI2tj7HqYW182ajPjObhXUK/XKjlDWYcNdF1mk1AIdNHzaAdbJlqBNE8/1aEXmWwkypUmQ9HbbHsRs9qIKwklSxgfU4r98BUbJMnlNzdwt6/ZX5jnnPzVYS9kaE71WM/cQzuXlLYvdCvnTUs+VN90eXFrv0XHLYKp2FGCxYsWykFtAK0ey24d1Lh+nC33vodlaPXTuGxROQoZIbt/E7kDKOQnO+s5FjpD9uXMLx3Qd7eHAHnd4zMw5pR6t6h0sCzsEERRxE8uJCCI6W/JDWEwh3ic5NwmDmcyz5HeGIW408OX0Nm53wJwzu4+Ue2ZC2SiQlUlnWQ8+Lw6ibOaOusuAICMS9eNfFenrAxmt+atHV8uADd/vO2x6dbFie76NjPkepRZyO2IHfyXO1cEmDF82N1uArmdvfBLL1NXM5CrjUVXp+t/JuQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB7546.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(52116014)(7416014)(376014)(1800799024)(10070799003)(366016)(23010399003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261026140227099003)(261022105027099003)(261022075727099003)(261009223027099003)(5023799004)(11063799006)(18002099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ez3gaHz8+Bt1SqpyHf4pwEQ+2ZjDbWuD3toJpjDCTt3xipHgCxmpU0d8AgF5?=
 =?us-ascii?Q?xeRFi4S+rE+lWeMDAne9xOVrqrtQhDOI2jMNp/RotXmzETvIYIA3WJOcRuUv?=
 =?us-ascii?Q?t9FTgpKEd+CcV/H3b/9rbDY6ys9YVwuvV2fZOv1n79jZ5yJFqI5gdENx5YJn?=
 =?us-ascii?Q?8+WW4K9ckcTKSGvZbLnDBRkyp6NK1+Ua92oLkBtc/u1D5ippWaDItMjP0aGd?=
 =?us-ascii?Q?ui9wtuyNX8heeo8OQQ4DESuvGUulSrq07rGBCRlwDzei+jrUth86sg3GGyFo?=
 =?us-ascii?Q?FrTR+6X/gGB1ZY6r72DlTFeYoKpMaygrjhQZH6YL6nzvf5O9A3oRU6sSXVmr?=
 =?us-ascii?Q?I8+E16mqv8WwdvS1fOBBnRbjy1VZ0fJRBGZsj+UOvATQ4etiozOv7yPIceVL?=
 =?us-ascii?Q?hH+2EruwnKTmh5DkdWefsrY2M7finxfhiYqyiXJLHfo0b3Tl2Qh2OK2sLZbQ?=
 =?us-ascii?Q?NKtFfGewluSqi/GX0x9HaaxBfDUoXhk4Dya9B0R6nIrcL+iqFiBM0a0fLA/b?=
 =?us-ascii?Q?jPy66ARca7a65pcEDNaDcssNyZcMAriHDVHmn/7OAjhVJdJLe23e9WwFjH5z?=
 =?us-ascii?Q?cH9InH1YA/4vbR20SxrGFOolefa2n/8uPsidHbcxhETZupZArxmrJZnu1/pD?=
 =?us-ascii?Q?cjD46RZqLnzAIQhHmQdUULpjR4ZbYXMSnZDJXIn12iM4VmLuKqYkJNPBRDtK?=
 =?us-ascii?Q?pW0iiHAbcLXmyY5S8bDE2rcYugSyO0SUjxETswNrav3pWW7ZoEb/IfqTBPmN?=
 =?us-ascii?Q?WoJF+wkZsTKl5SPparsdPUHKnovHHuiUrAGmyJhTg7OLU1dTzID3aWYgCaRj?=
 =?us-ascii?Q?QyQcCFhpcJGCuXwgWes1rpjp3VyhIe7ENpcO3wAuFUEABh5xvDfW0Xf+/Dp9?=
 =?us-ascii?Q?miEabZbJ2ODQneuNdV6VawticZZIviotCuQTjCiOq+Kckqe4A+8tNHmc2zPw?=
 =?us-ascii?Q?2MHWl2WFAFk5Ap3pYOGOR4x9J4Z2SLuQ1eoESY1vkBwQ0tydMq0ypIQXBnr1?=
 =?us-ascii?Q?nF6uTYG2PQhnsBc/+VAUOGYg/UG9V5TP+Ma4Hh8kXOX3uYcfCqrNDWr6pJBT?=
 =?us-ascii?Q?BUstpUNXuK3UptVQtZr2YNOIISYmOhovkylSrHi1NOJjpSzy+IzXoGDSbrkg?=
 =?us-ascii?Q?lBnAqGwxbZ2HL+QhZsjDu5nvXeD/a6W6DsDsEjQe87I+vJSdGrVWY2Rwgvd4?=
 =?us-ascii?Q?pcUo0D1pjSMD+TwXWUQewi6cuL8YRdaNwwGNM6kntKdoGKMfxsgSOVUwO2JD?=
 =?us-ascii?Q?VBDkqlF7kYVLiDRPHcsYBljFD1z2EORpF+68nHvcXowd+etztw0ghd7RbUsy?=
 =?us-ascii?Q?ctEpck4lrEW+qL1bUa+rOji8Q6ZHWyowkflTZBMOL4HUw1+m7I5wKtlhCMnL?=
 =?us-ascii?Q?uauquWgQAgjqhsC8a/oBYKKv/pjS6h3obvIjTxOluc+0ZTblj2cvKzH8Z6E5?=
 =?us-ascii?Q?8qY4bClNR52qNBYC8o/bR080CKuz0Vvai3xYxMnwTiWbXXS+NHovxRHMRs8b?=
 =?us-ascii?Q?McjJAFRlu7x29s6lLuoeaIBlFj+OMbnOxSv+v9zs6VPEpy2BQtsXehF/6WIv?=
 =?us-ascii?Q?hSBe8EL1UwpVe3F1N1owshc6PhzCH+5GdOvrNcnj0ukNay8T90ylrwfP2L6r?=
 =?us-ascii?Q?0vp/VvwlYeeunOtJditOrfkyDkb5p/8P71MUq/hVR+SrJI+pfwcFK49PbfbY?=
 =?us-ascii?Q?GXr3sN0ijNlFZgaFcFP1kf37UrKdCbG6wnpOYaVBuddvP2i3hfRmklk1Kw4i?=
 =?us-ascii?Q?AoRdp7Ozgu56d2YXBPKmbv58/DdbWjCENbUIACiB9dgLW11BZYqhWvlzUWeO?=
X-MS-Exchange-AntiSpam-MessageData-1: FkG2cQlNyWaFO+jWV3Xnu6RGFm4BUNE/K/Q=
X-Exchange-RoutingPolicyChecked:
	BmUxUAFZYRu9po/3wJfFzKXSz5ot8ahYCxPapq+m4cpB94/Wu5Rt3DZeHTIKxYgovh8feaYOjTo9o6fAZla/jCSVxQgWAsKUlUfAIub8BqxcAnicqEV2WcXe/8TiHk1y6fsMDLJW1cPepUjpxHanWwP5SIYQG28tJt1lJkQBWF7eaIJm89h23REi3s/PBKua4aeTiZI4TxAO7Dp9F6XagsXpuAGWR2kKdVQHExbnfePm0zFSyNo6bHQUC4RAkLYsKF63XAf0w7skGirg6tTkd7TdqYYWjaWB1L4ZSixl6JVzYn60jWIFh8+p4JdV2NCueiAm+0BUWlVRkqi/zVVQ6w==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8d3d3b06-7a2a-431e-0b91-08df4fb2daa4
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB7546.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 13:56:10.3518
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7/sukNbTVxeHu2MRyLKznv5YHhvXxC9ncP41fhJC9Uzfjhxt3KpaHu0W0W4m+At/i8ykvCE6NkdJxd+zjvTPPSevnTpEPNMKc9okua+e86g=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR11MB081265
X-Proofpoint-GUID: EeLoGi-HBSWDZE_xSdadHWozbxEbLkVY
X-Proofpoint-ORIG-GUID: EeLoGi-HBSWDZE_xSdadHWozbxEbLkVY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1NSBTYWx0ZWRfX+saidSNjzfcf
 craw7kLOpT+JI9S0q2vFJKmUJcv7+AGXAUTywHKFkUdQIz8NdYBriLoOVnr84WjMVON4Khxq33u
 yNB3H0T69/BW4v3kkc4y0H6tXlGSYHd1EDq+BGWYJmjX72hl2JLF
X-Authority-Analysis: v=2.4 cv=NqBE4MdJ c=1 sm=1 tr=0 ts=6b0ed1fd cx=c_pps
 a=QniOnCxoPMGPekFym24INA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=HK-ge7EqtdluswH-FwHe:22 a=t7CeM3EgAAAA:8
 a=VpqvZfpt2FykHnkRYCEA:9 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1NSBTYWx0ZWRfX6i3qsWy5b0ZM
 VvTr2iYusp3igALaAUg6lMeaG7qgJS/wz7SIsNZyxSdNahnucF2YDVGqZAXI9/dCQmNH8gN7+5Y
 1kO2FsqBA5DKPRnTQt+RV1FO0ch5RudEDgIv/tSuJ+hoydhXfRB7DVbASJbo8LrjdrzB6yPZJX3
 82mdMmg6vPqNDQzJbkROYOVRMOkBckEDKfIPFS/nH8q0Ef4d+tl2IoloMwiZDN8GLOabiXI8ict
 iCiQOf3u42byz8ovQbTvQki9DGQwBrpTECT+NL5t1KXMtkLPkhQeMiMTryceszCZqV89Dmtw/C5
 SoQgpS4EXWkwUNLw7vlpmMuoM37GsLC0Ka7zTES56tYMaaWwfj9xfotwQ82puIILkpaGVnRZOu8
 Q9piLomrURr+MGrOGI7LVBILSQuDMCLgoev5aQY5jsSnuxNvci7BVyeJ+G66ISGh01kkw8nXiFO
 qGeKBIQmREJeHf621TQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010055
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 44EAD140002
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 8ry1geh6dw54ndicnea19db7uxrdouny
X-HE-Tag: 1796133400-781389
X-HE-Meta: U2FsdGVkX1+fiCLLmV2nu1ISy6aGUYIfxmznB5CSuNYsiBQG+t19M+z8oKkd70LcfCLbLfn2URKoUpoP4RtAnmyI8C0pAedH+fNT0ANFCZmpqBoH7OjT3mf997IChQPTAwMpKulvT48KrdgOfvZN3zL/Bp2f8406TqXGwGgAdhVpYYRlgC13Ww3Ma7AcKrWkfvD9bQRvNCqp2prG7CtLwbHsNkNzqzVmOUPKT0Bm5KXqCxvdh/PngupkWOWNl65ZR00uVxypf9pyTXJDc79HEgBnj0aJ8KzFy9gIMQRurpXVU/rQ3yXiOZZMgW9HyKhBCYozwoVSt9yZKsduyKhMYwBWQ1UJaSi1pW0s66INCEMYC5q8cEA6+YcFNX3lCj+GxaTr8kp9YSuTZ2gue1OPkF975Vs2cF9OCw4qKkxoxwiPY3vhLlXCD3uAApaHJzmhC19DJ+rZvdJglxOH30AMr61XfxwYgGo0IKVSgM8fJAfI7kYXPd0AeQbn1Z1QCKnxL7s8KxZCds+GgJXChUk6eZ9xL8/mvTrGADB9nvME4bJGSB82u8cq6nxP9/FW6uBgLmCUarBAoUXi1XGbpLnogxNdDmRi8q2YQuNmzEvwgxXxYZ+U/KzxgxnFiizvl5YpKZa0eKp3aPG60ct06jKRXSt0WDiofjegjdM9dy3ZjyBANagkF4dXwcyGstFvz9DB4/SnczXVAGHbF3kYgw5gNrjXCA2gzG2xtftxcc2REF8+3op8h8tiwEGVltd79ARJtd15J29PitpLA3jzwNhl20JNbzfhKis1LykTMNYQ2TpHWpB5oCEzx5C5NU0SHItSwUYZRWZbwyYJ+F3HZ53lEbPv9GI/x9xKRk/JqoICPGpae1law3FaPrxIJ4k9Gm0+OFiG6dx0xTFWAFDetX/9g6SEx5QmlYAiNsVnOi8k7CBAzejhefKXS8gp8ZThlD1XT/WsL2IdUXJvvILGiDn
 +kqk5A5Y
 2H4NLJy3Up/xDbIPvCapm3+LxGbryDmiLo8aNOsP5Cb4Ia5sIXHRhO/Jx2ZcZutlihAkPE0i8BJH6wPEohzAeh675iJxJeq9TTdAcl3Nkbie4OqlI2hCwCLdX4TQ7Fkvh5Nexc2qYxtRIOEiMVQ0Q0hdNkqXGblIgxRHFmM7YiOP5375ZcKb4WGOlLvnuFcB/oUIV6Ms8Zl7OJRfkQDjL9vNEy9hxplnfgbjZaNlKcyUk9F5eCV8oz6RMXGXQO8f5tU3ZDro1w4r+bSe0vU0DbXFHZz27GNKSuQYLyCzkP62Mhqmp2uFOIkOS4UR1ApOHsZ0Uff/yHiygYR3z5YcWC1a6l3DVT1NRd0TF6Wre+h8/xGkwHSYVOzWQJeD7ZlWosJGA2CP/TDm4OR/SmfiQ+DfsXuO+VtxKDCAFDK0SiQULm6iwCNOxWTDd8+jPymW1KIqRNX48Qw4A/9Kmm8WyIqvgkbevk77o9MDlzfjb/HvdLt/ZyJnIknT+vufajvQisiQ2ng7K3To36/9UAsXykgtKAvXeJ5cHgLiFVndaqoehOVMo6E4UKsa2AzVxy9shW1hpFnNF1R1Q7HJhq9o29JMCyanD5i5i1Vkdeiz3dXX3vz6Z5M6Knj/vmWF6Xy9rT8q06LrBgu6DGKh7LnuJDEwKEnKA/ws8/H/LTd5mwYc7dqvvrRJUA2onMbkrotmkI74BEcY9L++qeTbxgI1fa04Wz6bPTrKS1EwTft2v+YEXYkDdvM/MBkH47dJsQkQWKKKv+FWB/CwsT90/GRR177MwzXzXee4Vxuj8TJAwcwXYyK3v7Bj7icxnst/lsL/szlAO
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit be5e015d107d ("vmstat: skip periodic vmstat update for
isolated CPUs"), vmstat_shepherd() never queues vmstat_update() on CPUs
for which cpu_is_isolated() is true, and quiet_vmstat() only folds the
counters with refresh_cpu_vm_stats(false). In current mainline these
are the CPUs isolated from the scheduler domains (isolcpus=domain or an
isolated cpuset partition); in older kernels such as 6.12 and 6.18,
cpu_is_isolated() also covers nohz_full CPUs (HK_TYPE_TICK).

Commit 51a755c56dc0 ("mm: tune PCP high automatically") later made
pcp->high grow on demand, up to roughly 1/8 of the zone's managed
memory spread over the node's CPUs, and relies on decay_pcp_high(),
called from refresh_cpu_vm_stats(true), to shrink it again and to give
back the pages cached above it. That path never runs on isolated CPUs.

As a result, once a workload on an isolated CPU has allocated and freed
enough to push pcp->high up, both pcp->high and the pages on the pcp
lists stay there for good, even after the workload is gone. Those pages
are neither counted in MemFree/MemAvailable nor attributed in
/proc/allocinfo, so the memory looks lost.

On a single-node, 64-CPU Sapphire Rapids system (256 GB) running a
6.18-rt kernel with the workload CPUs isolated (isolcpus=domain,nohz,
nohz_full=1-31,33-63) and a containerized telco workload, about 28 GiB
ended up on the pcp lists of the isolated CPUs (pcp->count close to
pcp->high_max on most of them) after 8 days of uptime. Lowering
vm.percpu_pagelist_high_fraction lowered pcp->high but left idle
isolated CPUs holding 300-450 MiB each; only drain_all_pages() gave the
memory back (MemFree went from 126.5 to 154.5 GiB).

The same is reproduced on v7.4-rc4 (PREEMPT_RT, 4 vCPUs under KVM,
isolcpus=domain,managed_irq,1-3 nohz_full=1-3): after allocating and
freeing 512 MiB 20 times on CPU 2, its pcp lists held 15180 pages
(59 MiB) and still held all of them 30 seconds later.

Do the decay remotely: for isolated CPUs, let vmstat_shepherd(), which
runs on a housekeeping CPU, call decay_pcp_high() on their pagesets.
decay_pcp_high() now takes pcp->lock while it adjusts pcp->high, as the
pageset may belong to a remote CPU, and evaluates the excess to drain
again under the lock before each batch: the remote CPU may allocate from
or drain its lists while the lock is dropped between batches, and
draining the amount computed before would take its lists below
pcp->high.
Remote pcp access under pcp->lock is already done by drain_pages_zone().

To keep the interference on isolated CPUs minimal, the remote pcp->lock
is only taken when pcp->high is above high_min or pcp->count is above
pcp->high, which is only the case after auto-tuning raised pcp->high.
No IPI is sent. With this patch, CPU 2 above was back at about
high_min (475 pages) within 30 seconds, decaying at the same 1/8 per
second rate as a housekeeping CPU.

Fixes: 51a755c56dc0 ("mm: tune PCP high automatically")
Signed-off-by: Ionut Nechita <ionut.nechita@windriver.com>
---
 mm/page_alloc.c | 64 ++++++++++++++++++++++++++++++++++++++++++-------
 mm/page_alloc.h |  1 +
 mm/vmstat.c     | 14 +++++++----
 3 files changed, 66 insertions(+), 13 deletions(-)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index aa1ed59..4ed3758 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -2583,11 +2583,18 @@ static int rmqueue_bulk(struct zone *zone, unsigned int order,
  */
 bool decay_pcp_high(struct zone *zone, struct per_cpu_pages *pcp)
 {
-	int high_min, to_drain, to_drain_batched, batch;
+	int high_min, to_drain, batch;
 	bool todo = false;
 
+	/* pageset_update() changes these without taking pcp->lock */
 	high_min = READ_ONCE(pcp->high_min);
 	batch = READ_ONCE(pcp->batch);
+
+	/*
+	 * pcp->lock is taken because the pageset may belong to a remote CPU,
+	 * see decay_pcp_high_cpu().
+	 */
+	pcp_spin_lock_nopin(pcp);
 	/*
 	 * Decrease pcp->high periodically to try to free possible
 	 * idle PCP pages.  And, avoid to free too many pages to
@@ -2600,20 +2607,59 @@ bool decay_pcp_high(struct zone *zone, struct per_cpu_pages *pcp)
 			todo = true;
 	}
 
-	to_drain = pcp->count - pcp->high;
-	while (to_drain > 0) {
-		to_drain_batched = min(to_drain, batch);
-		pcp_spin_lock_nopin(pcp);
-		free_pcppages_bulk(zone, to_drain_batched, pcp, 0);
-		pcp_spin_unlock_nopin(pcp);
+	/*
+	 * Drain the excess in batches, dropping pcp->lock between them to
+	 * bound the time it is held.  The excess is evaluated again under the
+	 * lock before each batch: the CPU owning the pageset may have
+	 * allocated from or drained its lists in the meantime, and draining a
+	 * stale amount would take the lists below pcp->high.
+	 */
+	while ((to_drain = pcp->count - pcp->high) > 0) {
+		free_pcppages_bulk(zone, min(to_drain, batch), pcp, 0);
 		todo = true;
-
-		to_drain -= to_drain_batched;
+		if (pcp->count <= pcp->high)
+			break;
+		pcp_spin_unlock_nopin(pcp);
+		pcp_spin_lock_nopin(pcp);
 	}
+	pcp_spin_unlock_nopin(pcp);
 
 	return todo;
 }
 
+/*
+ * Isolated CPUs are skipped by vmstat_shepherd() and therefore never run
+ * vmstat_update(), which is the only caller of decay_pcp_high() for the
+ * local pagesets.  Once PCP auto-tuning has raised pcp->high on such a CPU,
+ * neither pcp->high nor the pages cached above high_min are ever given back,
+ * and they are not accounted as free memory either.
+ *
+ * Decay the pagesets of @cpu remotely instead.  This is called from the
+ * housekeeping CPU running vmstat_shepherd() and only takes the remote
+ * pcp->lock when there is something to do, so an isolated CPU whose
+ * pagesets are at or below high_min sees no interference.
+ */
+void decay_pcp_high_cpu(unsigned int cpu)
+{
+	struct zone *zone;
+
+	for_each_populated_zone(zone) {
+		struct per_cpu_pages *pcp = per_cpu_ptr(zone->per_cpu_pageset, cpu);
+
+		/*
+		 * Lockless peek to avoid taking the remote pcp->lock when
+		 * there is nothing to decay; a stale value only delays the
+		 * decay until the next vmstat_shepherd() run.
+		 */
+		if (data_race(pcp->high <= pcp->high_min &&
+			      pcp->count <= pcp->high))
+			continue;
+
+		decay_pcp_high(zone, pcp);
+		cond_resched();
+	}
+}
+
 #ifdef CONFIG_NUMA
 /*
  * Called from the vmstat counter updater to drain pagesets of this
diff --git a/mm/page_alloc.h b/mm/page_alloc.h
index 917653a..d7f05c2 100644
--- a/mm/page_alloc.h
+++ b/mm/page_alloc.h
@@ -326,6 +326,7 @@ static inline int gfp_migratetype(const gfp_t gfp_flags)
 #undef GFP_MOVABLE_SHIFT
 
 bool decay_pcp_high(struct zone *zone, struct per_cpu_pages *pcp);
+void decay_pcp_high_cpu(unsigned int cpu);
 void drain_zone_pages(struct zone *zone, struct per_cpu_pages *pcp);
 void drain_all_pages(struct zone *zone);
 
diff --git a/mm/vmstat.c b/mm/vmstat.c
index c6beac6..e3257d8 100644
--- a/mm/vmstat.c
+++ b/mm/vmstat.c
@@ -2148,6 +2148,7 @@ static void vmstat_shepherd(struct work_struct *w)
 	/* Check processors whose vmstat worker threads have been disabled */
 	for_each_online_cpu(cpu) {
 		struct delayed_work *dw = &per_cpu(vmstat_work, cpu);
+		bool isolated = false;
 
 		/*
 		 * In kernel users of vmstat counters either require the precise value and
@@ -2161,13 +2162,18 @@ static void vmstat_shepherd(struct work_struct *w)
 		 * for all isolated CPUs to avoid interference with the isolated workload.
 		 */
 		scoped_guard(rcu) {
-			if (cpu_is_isolated(cpu))
-				continue;
-
-			if (!work_busy(&dw->work) && need_update(cpu))
+			isolated = cpu_is_isolated(cpu);
+			if (!isolated && !work_busy(&dw->work) && need_update(cpu))
 				queue_delayed_work_on(cpu, mm_percpu_wq, dw, 0);
 		}
 
+		/*
+		 * Isolated CPUs never run vmstat_update(), so the pcp->high
+		 * decay it performs has to be done remotely from here.
+		 */
+		if (isolated)
+			decay_pcp_high_cpu(cpu);
+
 		cond_resched();
 	}
 	cpus_read_unlock();
-- 
2.56.1


