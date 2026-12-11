Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9E229606A329
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 08:10:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=selector2 header.b=aKDBqka4
Received: by kanga.kvack.org (Postfix)
	id 658006B0687; Fri, 11 Dec 2026 03:10:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 608516B0689; Fri, 11 Dec 2026 03:10:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4F6C76B068A; Fri, 11 Dec 2026 03:10:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id D82DA6B0687
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:10:01 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id D8423A09CC
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 08:09:59 +0000 (UTC)
X-FDA: 85530978918.30.F1AA421
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11021099.outbound.protection.outlook.com [40.107.130.99])
	by imf04.hostedemail.com (Postfix) with ESMTP id B78D240008
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 08:09:56 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=virtuozzo.com header.s=selector2 header.b=aKDBqka4;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf04.hostedemail.com: domain of khorenko@virtuozzo.com designates 40.107.130.99 as permitted sender) smtp.mailfrom=khorenko@virtuozzo.com;
	dmarc=pass (policy=quarantine) header.from=virtuozzo.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796976597;
	b=6b7mmAJiDpjo9fH8FcSmqF7lSwAC0w8wBaaK9dYqs946M8eH3ABAOki6r/tP88tazS8Y7V
	0C4uzu2eyQUnUMuDbf1sDgVjmv/LAHbVYoAmj4o3F3gKrVn14kJKFzLan4tO/I8cbLk+mG
	dpkdEEkO95CaUgjST73XfjqSIOMM9J0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796976597;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=H1fnRqk4Pg2kZBUo9Ol9xz7LZ+37n0lHwYrbg3Ei9RM=;
	b=FLM4XExWQ+1aw8OfXXSazC6+60gX3wsXEro93d7+sIAjEBELTqbNuoO6Iz7bHnYe5cbhX8
	BA/gJCyUDjcBi4K+4ty7aQDYKmCKkWjXouwI+stDcUI0VoulnO9tREYs+mgyOpcGp/Oohp
	1rY+epKuP56EmT8AlIcsnvwStAPgRmE=
ARC-Authentication-Results: i=2;
	imf04.hostedemail.com;
	dkim=pass header.d=virtuozzo.com header.s=selector2 header.b=aKDBqka4;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf04.hostedemail.com: domain of khorenko@virtuozzo.com designates 40.107.130.99 as permitted sender) smtp.mailfrom=khorenko@virtuozzo.com;
	dmarc=pass (policy=quarantine) header.from=virtuozzo.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mAbCvCsd2d9rcofz+qi7OGMxJ3Ri+wOjIEhd/72BaeQ2SbSMYFw42utNHh5FNP8NFXItBu0UYyQjBpaXKopkE67cq5Ya1Ugs5Z4MeLbktUQIC+GgAF8KnyTdBlELaAvpwMZzFkhruJsa4eaHX6nu0GqL2o5y3Z4wjb0tJDQjaIRvChNhSH5kCBvT6qid9i9lJi8WqY6Q6J0dqFvBbQD1czjpa+PS4pVGCn1aFY5jlcFR9XPU8jEBafgp+alPxkq4COMCol/jgLcVR5ZdcDE0BtgaKRg/fffdmOh+oi4+ESS4J7lr7lNPBnL3tMCOY7VBgEAb2d48XSHQDaypQ9bAvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=H1fnRqk4Pg2kZBUo9Ol9xz7LZ+37n0lHwYrbg3Ei9RM=;
 b=u6vRNO3w/pDhIFnupHMohOVyFZ7/dA8MtQAsJK5LGpzAkDO2VNNlCCGizEm50a70eoaxw8WNzwTFwiJRqkIAdvp7UfU+FUR1WTpbFolGOQ8LJndaEKgAn/z6LIfvSAkI49VI3cIYDPahk7k1cRevcizzYdNyT+RbnRHS/wZjivHTso+h9/7RIEwVxn004q9+3h40A8DYIC8r04Pmphd+vgtajPHNyb+hFdz0ppcJXqOw5kELXwcCiBlzjCDgAXrVj++xEijrX/bwkyxQbSb8Q9E0k18KVoUgqp8gtO9wEzEJYjtVuVop5ViM5G+J0kLOChmQWENEMymLcpexq+mMiQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=virtuozzo.com; dmarc=pass action=none
 header.from=virtuozzo.com; dkim=pass header.d=virtuozzo.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=virtuozzo.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=H1fnRqk4Pg2kZBUo9Ol9xz7LZ+37n0lHwYrbg3Ei9RM=;
 b=aKDBqka4Nsn5oKzPmSbtHACVMTvM+zwK5orYKVmgbwNn2as4pDmgLyLbgYBArXz1L4URuUQ9m0vh0wjVBaaKZUFRKrGC/hkwRgSx3WEbhisII7Nvy5ilc91U14X79SDdVVF8xXvkX4T/S1rwc2C8fdKO78S/d16nX2r/JK8NX9uGt62ghyowL+kWyw1yejPTNN28nle+o9eUa+IxWKAFYI6hpy5W+Y/jZa2athtL71noksOEgrR4qtMieMB+0V8iavUYrPsreTFGgmrBvmP9WdoK+bErBJcmVsy+ptURxD8UgACFF5qfMYFugK7gjnRWpIrilgkr8lBNWvRz8m4QPQ==
Received: from AS2PR08MB9075.eurprd08.prod.outlook.com (2603:10a6:20b:5ff::9)
 by DBBPR08MB10794.eurprd08.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 08:09:52 +0000
Received: from AS2PR08MB9075.eurprd08.prod.outlook.com
 ([fe80::3f57:9ced:7a37:1bd8]) by AS2PR08MB9075.eurprd08.prod.outlook.com
 ([fe80::3f57:9ced:7a37:1bd8%5]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 08:09:52 +0000
Message-ID: <c63035a4-e099-4155-b248-644b0be4e092@virtuozzo.com>
Date: Fri, 11 Dec 2026 09:09:49 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] mm/shrinker: keep the per-memcg shrinker units in
 an xarray
To: Muchun Song <muchun.song@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Dave Chinner <david@fromorbit.com>, Qi Zheng <qi.zheng@linux.dev>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Shakeel Butt <shakeel.butt@linux.dev>, Harry Yoo <harry@kernel.org>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, cgroups@vger.kernel.org
References: <20261103-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v2-0-cf9b836859c5@virtuozzo.com>
 <20261103-b4-prep-vstor-144717-per-memcg-shrinker-units-on-demand-xarray-v2-1-cf9b836859c5@virtuozzo.com>
 <299DF8E1-3DA7-460B-A6BF-0A227919B88A@linux.dev>
Content-Language: en-US, ru, sr
From: Konstantin Khorenko <khorenko@virtuozzo.com>
In-Reply-To: <299DF8E1-3DA7-460B-A6BF-0A227919B88A@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VI1PR0902CA0025.eurprd09.prod.outlook.com
 (2603:10a6:802:1::14) To AS2PR08MB9075.eurprd08.prod.outlook.com
 (2603:10a6:20b:5ff::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS2PR08MB9075:EE_|DBBPR08MB10794:EE_
X-MS-PublicTrafficType: Email
client-request-id: 3af9b7d8-a40c-4008-9e43-2bbdbd0fd9b0
request-id: 227022ea-a96f-4ea4-f6f2-08df575e221f
X-MS-Office365-Filtering-Correlation-Id: 227022ea-a96f-4ea4-f6f2-08df575e221f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|4143699003|56012099006|5023799004|22082099003|18002099003|10067099003|261021123027099003|261102123227099003|261026121527099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	Xm/z9JHIX+p6UgqLripMBuU2JdNxDq635pBjVB85ykn7BbEaNzvmSRh0pjgrMHRHOndUHuvnSvLWtvB2JRvThdEQHlUaHbrdjjC3QYcd4zEIXlUGQE7QMx7eJfOH/dAFwR1Vwa6YuOdOksXcklWECfhr3QdkhUMxVtm17euiBZXe49vU2+h4rVH8IhmlR9mj95HBrYVPpBVAcfO4Znek+NovqN2QdNiHR3MV/V6ip0aiDdHPnIJillh2sjSGpc2dQEjdXzlGXKdBkPVPd15K4OOTZmpWaZ5mEV2m6LEjqq9k0rer/4/QJbPf6OwQ1sx1y+9k1ePi8GG3siA7TBandZ5quQ1QflkiG/b5W16keFBrUilE2jKenar0rZDTbYOeOx1uNGkBPzpu+PRgt7w4XGLit9UuowVuTohnkgT+pD/u8cM7M4ndfcS6gVAx25ZmulZ/VlH4Qn/aYp/idHhEj3XPQlovdBBXmwRbWFDAS/bdsutEplmyjiyz3Z3Q3L6mQeJ1Qugpj20t306X5YH8p/zTNUa3Hy9PeXqKPHQPRH38cPnMH2PwA3QvTPu3KvCyNaRSpQAIXwRN4+cQPy3WTIIyGolowTSpGm+VstDpUgVcvQ9sQrgkdtQPWLv5fkGJiY8g+juuCceGHJZrei+sgCxYyyU4YIGktH4gIw3jhs8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(4143699003)(56012099006)(5023799004)(22082099003)(18002099003)(10067099003)(261021123027099003)(261102123227099003)(261026121527099003)(261021121427099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZjNkK0I0cngydW12dG9QOGFOeUNLMk51TmR1c3h2N3NsY0NqZW5sVUR0cFEz?=
 =?utf-8?B?eUtvUTIvbVF0N29mSWg2WjhyUDBNeWdSTWYxL0pQSkVScjc1WldHS1RzUEFk?=
 =?utf-8?B?czJtcHYxZXpxVytmd084QWprekZ2NWg4YS9RTGxtaTNMcnROZVRLUTRIV3J5?=
 =?utf-8?B?SnpwYnJKS2NxY05uUmR5bTZhMHFIZHlOZHVNQ09ER1YxTlVkaXNhRmlEVVpl?=
 =?utf-8?B?UVMvYVJhMXBwcHVYRitINXdxWUZ0cDhXQ3VvOXJic25Od2VSSXdTNW1XMlBx?=
 =?utf-8?B?QlcwZldGU3o5M1NjK21QM1dKOGFVTXVtVEFVb1VYQUsxdWVFL2JKcmR2Y0JC?=
 =?utf-8?B?cGRsOEFYZmgvOExxUmFER2x5RjBwdG1RMjM3cEx1UkYvK3RSeTdYZkpiVk9N?=
 =?utf-8?B?bmV3bmlZNUc1Ni9qZXM2VjUwOHVaemgyTGJnbjFqWitxMGxuN0R2SVVpTzBD?=
 =?utf-8?B?MkRGMUVjK2d5ZXl1SGQ3Nm44TjhWaEoycVdYVTU3OUw5eFFHc2N1NEZZdnV2?=
 =?utf-8?B?bEpmUXZJdUNzZk5ySkMxU2dlTVJVQ1gycW9xb2pEclJQeW5mWk9VeDR1T0NZ?=
 =?utf-8?B?czBHWFdCVW9LRVhFK3R4VTN5ckg1cEhzWXBqVWtFTjRvNEFqOHlQSSt1Q2ZF?=
 =?utf-8?B?OGxaWFYyNkRRUmtjdnhwZCs2OTl1MGlBQWRmOWtXa2ptL1lxOEpJVUVEMTA2?=
 =?utf-8?B?eFo5M2ZxZHBWVHpDck4rUUdQL1FDY0Yrd3RXV3ZYQ0Era01VeE8yQlZOWEkx?=
 =?utf-8?B?T2FrVStCbHgwc1hpcGtiTER1Zk8rR1czVmgzNU1kdW1EZlg0ZFFPSC9oaG4w?=
 =?utf-8?B?Z096Z2RibkkrRVVUKzVaRjJuelM5TnVGc1BaejVYMUNjOTJHWXNOeWRiYVhP?=
 =?utf-8?B?a0ozbTFOdWdBUDBsSlRvelVqT2l5aURWQnE2WmdVdEd6ZGVsQWkzYzlvNmVZ?=
 =?utf-8?B?M2IvSTgwK0RtM3FISVFuZ1hOMTFETzNvMXRjTFJPR3VjQ1pzNHdyaGdlT1p3?=
 =?utf-8?B?clNILzMwN01lT2UwdVI3MG8xTk5Lc1hzL1F6TWRSVUFhNWhzOVdFTXFkNVQz?=
 =?utf-8?B?RWoxVERGOUJmQklWY3VSZmpIOTg4NlZ5Vkdac2VQU1pGRnZKcUxMR05LNjhp?=
 =?utf-8?B?SUhZQmhieWJjNkVYaS96aFR6RVJnK1BRMEtMek9kYjBJMURySTJaRGlPdDRh?=
 =?utf-8?B?V1JzVWMySlZWMmc3L2ZiY0hNOHNGMFVBeWxSbTg2OWxEWXQ0Z05qTXRMWDl6?=
 =?utf-8?B?TFo3MnV5a3BVOThGVTVjVHZkc3lOVEVxdGU1UThxUDVBdXJVbXkrakM5WGIv?=
 =?utf-8?B?TVZocTJOdCtGbEhtTDNkTEZxRUJDL2ludGt5OTBFdFo1OGQ5WExFWW5wNVQ3?=
 =?utf-8?B?WkY3bkEwZVpjd2dwZzNLVm1qQ1lmaEFuNjVuWlhia0FEMDE0RWw2ekw3dis2?=
 =?utf-8?B?SDZCdEF3SWExM2ZaTUhtMGM0Wi9IektXMTZGMUhzR3RISlZUK0Zra1VwQmlh?=
 =?utf-8?B?YVVEaTNpeGk4SHRjWTJIMGczVnA4UmlrOXdrcFUvREFtRG5vRzQvWkNiTWc0?=
 =?utf-8?B?d09EcThJeWVGVzdOblkxYnFPVVdvOXlxMkl4Nmh2TTlqbnBsZ2ZuVVpieTFJ?=
 =?utf-8?B?eVVTU3hqY3dXa2krb0haeWN5c0xtMWhaUGRjRi9oR1FScURvdE1FZHphTktD?=
 =?utf-8?B?cmhtMzBxWTVrbjZzNG81TnVkaGo2UlYrUHRBbUJ3dEJrYnpOTWYyNzM0QldD?=
 =?utf-8?B?L3JqaWU0eU44Z0FXa3hPTjdXSmZETFZjcHBCZ3huUnZSMjk5bEp3eUdNV2VX?=
 =?utf-8?B?YW00OHhzN0tBb0V3TU1GSk5Lc3NnVzQvZGNjVHZpa2cwcERzOTBoWGs2SWpl?=
 =?utf-8?B?REp2WW9ZREcveFVVWEtsenZHN1RkcTFUMWx5ckREajcyQmU3cmE2SUF1OVhW?=
 =?utf-8?B?VUl2dTVJaVlMVXk3QTVFN3d3ODlTek9IRmlYYjhER3ZsdUYvMlNyN3VmZ2xv?=
 =?utf-8?B?dGgyWitSNmRLbkIwUHJqQ29RTUpQNWhFa0NFM0daM2lQWk1Ia2ZtNFhFWlFa?=
 =?utf-8?B?b05QMnVkSjRVeXNZWktEeW1Od0MwRnM0djZHeUduUWh5QmtLVi9Tc2FyNGpY?=
 =?utf-8?B?M0M0NEZDZXZmd1c3aE55MzZPNWcwdktIdTJCLy9EM0VySUY5NW1NcE40NmZj?=
 =?utf-8?B?RnZwWXZRdjRjbnRZNndEeEk5VmhJdDE5YlROS1A1VDd6QTlhZW05cCsvdWdT?=
 =?utf-8?B?VGJWcjV3cHMzM1kvaTJHQlQ5RldURDQyRXhMeUJwV3NwaStQbDhuYmhzaVhr?=
 =?utf-8?B?VG9LenY3NlQ1UENVYnpTc092NGkrdTU4TCsyRzNuTGN6a25obnR3dz09?=
X-OriginatorOrg: virtuozzo.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 227022ea-a96f-4ea4-f6f2-08df575e221f
X-MS-Exchange-CrossTenant-AuthSource: AS2PR08MB9075.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 08:09:52.2663
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0bc7f26d-0264-416e-a6fc-8352af79c58f
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3c6F7L7zmMNscN16DCazzOt2rg1IL8pDzkiIIb2Rfb462Hx6CQ+RcoJr2CzoOWaOdtudatQ+YLul3kGXhpfgyw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR08MB10794
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: B78D240008
X-Rspam-User:
X-Stat-Signature: s7tu7ziscgm7sdzdun1t7bts335uusn3
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796976596-252703
X-HE-Meta: U2FsdGVkX1+WqaBILL4XG1Sjiv2Ec9UE2hSAtL0OBFCTb2hMAtBlmTslme58atZcTPcrfHmcqiEBwQLyZP7RwQBxzf9BuGtUIlemxmiTzANB7qFu75B54fnDIilJ5j7rVc+12ZvBFSorp+tnC3pH7M3EJJm5p/1aGGEXlhFPcObtlHRkLHLE578k4pIpiBhY9oqvmKMQ10anVSxsO3dnrEeFsJX+ZCHrVXZWVw3Q2mpk/wNPWuEXbgLDiECiyCWFcy41mkJjhxBPMnkohLR7VvVIcWfDwJ277WP1RPQVUSpVZ5PSCH/kupkvhISJkr9h2uj3FYtzy22EKmfE8M8aL25DlptSfXYrdFliYOYk/O3jIa0Wi0aiQtW6To37lhbUQ+RIyNBBqwrDZ6e2yslrlwpi8oWeR17VtvNsEixJPMsoaOyR43WFfWx4TZ7hoga2zXntRlcwSoIJPW4cMUAvGbR3pZ4I9rOYKLA9YCZKxtwzyg92d4PID/0peD/xi7weW/wTFm00me/NefyYLZetQHnS51gZoLTrVQLpoM2K8s4FLhpaYiFT+XTEaRxxpGuiSsg16vDJ7k4H9VFK3ya2Pjhi0Ogt1psnrCxrWxc6xbduG66O54CaysWrbzhhYhhPsTmUmnj5R58PJJgDv7oURagPWN6PUyuLEGhPfRygw0Q++2ySXT47nEP8FqyGXBWAmRU672wKOnfBnHTaRT1UfuZw83zTMuTtx8toVnm+QTpDwJQRk/qhRSIviSyrtyHhPFpeAqoy50WxKcYS2gIAciQjTLij7CRTiw7BgfYiavXcjMt0t+mJdKfCYMGAP5EUmbRx9nRKuETFLD+rFeyUceZvkuNBf09oBli0AVwka8XJf3aEJxBYNk9/VkUUZHocbmTRXGsJ8v03J9siwyTlLLTFbj8VCEC9OpXF+/LI/uCxSkJARGDBwa5H30kwnUpQicfDzZHDL6umov9yGb2
 FjBgrCNY
 hJ+O1WtsD7qcN40cxRVi9z1sDn/tr/MLZXmrc8iL2JA1jFCrVWWmW1KTIQBnDlPhqKF7za1hMPdhg3D4hB64yxSPu6S0HI+DUs7STM6ZxfbTWS0lALW/Xp6iHn8GPK190d976+E1Ynz+M1zXXhuDh5g5C6Hjn5TBXV17sGOYu0zeUsmcc1Gocy9AybwtbWqMxhxgI8Oc2BQ+dg0Z1NlsBe4EGVl+KQHp4yUpYwARVn/LqeZ2+Fkb60kNHSpdNTTF2XenaRcYSaBUqsDi+Mbv92fBO9RlVZiY2/TuRWWkCyc0hocsgF2HjIm59K5JMF2ZZNbVS0THUl9nxuuqcs4Lj2cYbUFAving8Xi2SCSUiG4PZhFapaDmiMW6qzIsIhm4Vch+4yiWWkDuKx9XZz6L4wss48xzUBsRWknmoPk75CaLJ+1wD4rQXRwKvuj+q6SpE1eCK6Rr7LLL3y6OsUQQDgXMRis06TAnz711oMRk0uUc+5ny8zwYQ9d5tZnC8G6tIsvv5voyIEdZDp76+9F57Ku81gpCkEG2u7xZIBS5A8V9nSvzUKnIWdBsszqFpjxV1f3uSo59UeGaNuUmmQQhcnx0dPbePqj9hHGwtOURzWKZm9aK5QS6C4mnKSXQ/oZN4LbHM0+4I0CxXfY5Fb/CQB0+CK7JZqoB2HcTqqCrwgrN4OpgPoGDWk7QQHwcY0se3nbbkpy7qO6kbCdo7bw0IGfAYfkMTPDNDI5Rg/GltA8HiYsE2f3rGe9O9WEhvDaB0QnH8hlyMTeyLxzBGt6EBToRCZab1sYNTyYohL44kRrudl7pBgTHKMpXHww==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 03:45, Muchun Song wrote:
> 
> 
>> On Nov 3, 2026, at 07:13, Konstantin Khorenko <khorenko@virtuozzo.com> wrote:
>>
>> Every memory cgroup keeps, per NUMA node, an array of pointers to its
>> shrinker_info_units, sized for shrinker_nr_max ids. shrinker_nr_max is
>> the highest memcg-aware shrinker id ever handed out; every superblock
>> takes one, and it never comes down.
>>
>> Keep the units in an xarray per memcg and node instead. Every memcg
>> then holds just the units it has, not an array sized for the host,
>> and growing shrinker_nr_max touches nothing that already exists.
>>
>> The units are still allocated for every memcg up front.
>>
>> Signed-off-by: Konstantin Khorenko <khorenko@virtuozzo.com>
> 
> Hello, do you have time to respin a new version?

Hello Muchun,

Please forgive me for the delay.

Will do today!

--
Cheers,
Konstantin

