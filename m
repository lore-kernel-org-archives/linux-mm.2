Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6C56D606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 18:42:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=eRZsGde+
Received: by kanga.kvack.org (Postfix)
	id 7BFDE6B05B3; Sat, 12 Dec 2026 13:42:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 722E46B05B4; Sat, 12 Dec 2026 13:42:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5C3086B05B5; Sat, 12 Dec 2026 13:42:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id F1CF26B05B3
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 13:42:43 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id F0E8FA0C34
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 18:42:42 +0000 (UTC)
X-FDA: 85536202164.27.F9F326F
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010033.outbound.protection.outlook.com [52.101.61.33])
	by imf07.hostedemail.com (Postfix) with ESMTP id 14DD240010
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 18:42:39 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=eRZsGde+;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf07.hostedemail.com: domain of ziy@nvidia.com designates 52.101.61.33 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797100960;
	b=g9lgUPPAv/FhxAVXi2lr8QDWod1exMTqjbUagJ5ko2+9Z9t6YRVLP1KH0NKPImNZv+AKOY
	en7vXwqBXqmfZ0bJ3Er+wY1aA6YtzvBxBBG28aGMOAXEG6cCx1VKO4BnJME5492qQMI3+s
	4ri7WOseVj0rHvGgvrlA16RyLR6dJtE=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797100960;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RhyuO6xdesawag8M+G8IgYRuyWRqaKt44bEWRGzt140=;
	b=0GBb3hkRKaVATK0hIQ0Yj6dKpaUCYaJC5eBFipOaQzYLhVtyELLijElsyHs3WZOKxOeN0w
	tOgvZhYAvNpZiTcQhysEG26Rjy2xZnC2QCPWVeKfBIyql5viHRi0kKlDn0SNA7dVBhDZcp
	MzcQupsV11TV+IRZzVzbnL++fG9XRFA=
ARC-Authentication-Results: i=2;
	imf07.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=eRZsGde+;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf07.hostedemail.com: domain of ziy@nvidia.com designates 52.101.61.33 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=axeI8wdaJ9LrsbX8zUNEhz5kYqq5KYt4WuhlTVTwSYOKLPKqeLyMwzuVzViLq+LBU/FdUZc1HMjEbWJRnnigDpunBRD4RakdOqSua+YSRZp8UB0WQyhvudrFR+9+HaqjVQm4/G4Pw/UFCKxka6xJ7MHve7hp6+WjK3H53H6GSUYje8KXgyPaxS229MBtLrF+T33ondrVEDbHRzowX2oSPZGL1e/tozGtjve1fczTOqtcRY58lODh84k3mS51zv/eYByaEnx6YG/L4wnG1OFBZLDEbxhT2xg6UxNdjtpwK6Oxb1KO6oed9eXCmJ+VkwY4aHSpaRBtB1g/sgn+/0NDng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RhyuO6xdesawag8M+G8IgYRuyWRqaKt44bEWRGzt140=;
 b=HEu8ngrix9C8QZAuVDL6V2B0iX7e4hdvnrpr8jWzzsvzsrQjEkvrJJShn6AXcCIyHSIkxqsAs5vPOAlp/IHHyES0KI77x4umWJCIfU9StWqrjG0NbEsh2y5HSm7xgqMMWSHjtbfuxovAl/gDZ2SKu7d4jFR/xnjwfzTIieT7RkMFQF3CnF5R/+uRPKSpIGLyc1j1HncxCbC7YU3saqvvJac7Wvo12IRJ0MEeqdLtwlkc79CNzLy7E2iZ2DZhtAPYAvB1jW8FfC3TmQzW/I8i05u9arPJmSgqMS+WT5E1Z/a3gwe79IgTiCUFO+ggFcsfsCKfQBngGMHV86OK6QH+iQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RhyuO6xdesawag8M+G8IgYRuyWRqaKt44bEWRGzt140=;
 b=eRZsGde+PD1U4H8DVLSNkt4fGq67gzks9Lk0p6BN6szwQIY2SS5mUIad0fxKTXcBqPdQYKBZGT/bzV2mmd0hV8SLSnZjSe0OVkg/YZZ/58yflPOPJKQQX2gYFuaoW6WZpHRCS5vv+TU9zgQwj9t0Ygw+edmIFbgQlbR0MHA0+jvgvgCPlCWpZmr6uALDBgsCTXvbWLZw0W0qB5LSXZCo3keC31gYUrIwcw83oT5CMdA4cOBIi2YMBbfPitXidN6B9Zxm617iMMn3pMwo1HUsUIk333SFR1WxmwhtctHnHRwgqHzo9VCSPpSH78dSOOZ5lf5kJ5E7gfkY35Wj7gfRbw==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by SA0PR12MB4349.namprd12.prod.outlook.com (2603:10b6:806:98::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sat, 12 Dec
 2026 18:42:36 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%4]) with mapi id 15.21.0709.009; Sat, 12 Dec 2026
 18:42:36 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 12 Dec 2026 13:42:34 -0500
Message-Id: <DNIZ4DCVGJ33.3KHOBRO12NLOD@nvidia.com>
Subject: Re: [RFC net-next 4/8] mm: add split_page_compound()
Cc: <linux-mm@kvack.org>, "Jesper Dangaard Brouer" <hawk@kernel.org>, "Ilias
 Apalodimas" <ilias.apalodimas@linaro.org>, "David S . Miller"
 <davem@davemloft.net>, "Eric Dumazet" <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, "Paolo Abeni" <pabeni@redhat.com>, "Simon
 Horman" <horms@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>,
 "David Hildenbrand" <david@kernel.org>, "Johannes Weiner"
 <hannes@cmpxchg.org>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam R .
 Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>,
 "Michal Hocko" <mhocko@suse.com>, "Brendan Jackman"
 <brendan.jackman@linux.dev>, "Mina Almasry" <almasrymina@google.com>,
 "Willem de Bruijn" <willemb@google.com>, "Luigi Rizzo" <lrizzo@google.com>
To: "Naman Gulati" <namangulati@google.com>, <netdev@vger.kernel.org>
From: "Zi Yan" <ziy@nvidia.com>
X-Mailer: aerc 0.22.0
References: <20261212010810.3436586-1-namangulati@google.com>
 <20261212010810.3436586-5-namangulati@google.com>
In-Reply-To: <20261212010810.3436586-5-namangulati@google.com>
X-ClientProxiedBy: MN2PR05CA0062.namprd05.prod.outlook.com
 (2603:10b6:208:236::31) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|SA0PR12MB4349:EE_
X-MS-Office365-Filtering-Correlation-Id: 44a34254-a5fd-4d06-1506-08df587fb09d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|18002099003|22082099003|10067099003|56012099006|261102123227099003|261102130727099003|261028144727099003|261026121527099003|261022105027099003|261021121427099003|261022075727099003|261009223027099003|261026140227099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	+BCXkYLgTm6gRi64+AIjt+lRhiUmP0KoePeOnYNtOGXUt9yuIaD+KpmJfaelnj0NnbbMzBitJVJewHSdVvnaSSn6aeBQStmnqo3gWaztcIeqSLAE7vWFIrK7WtnUYGCRGVGTTztjs7vUxj+SGqT3PDNAsrSLXCFwcyVK/UI1IfeZ+M982DFxgWfzdEQSa97zWkPr4NfcEWUb7QHr1pWOBlH+fTcWyD8RyGqojqxQZ32QX/aEUcoriKrepAJLA50XMcTazyKu3RxKpxsiclhaZ62hKBRCz8f9ItJuPBBFR3gVkcqtwpaybRemxyqTS8dwpSbIcxsUEyGVatgi1yXuVLO1NLlNQbMawzXYQgGE1FRaNi0HljslvkOcHGtQbi/OsJuvO5Qfh0UPzJUoPI0P2nh+lxY5VYGhO99bd6+YHHkjh1zI1fCY/gx78nquGIl8/eBkUOF6m1rpyUpO+Jq4nmq4a6DHVRliwWshSMUMnHO1zQTjvxMOT5Td5RyoB7DngGrh1OOi4riGIlIKdanAKKkiWxkqUU18bQs+h7k5H0oMcGmNZuZMpT/QyEMLVtdq9FbGHJzAc6vSOn4RlAmu6AUJP3chgimAj8prb8Zt5ExchyYpQptN7n/qhybUQVrZBwRx4LqioWyPl7GNmyWm5bPnxRFLMImZHCZ5dSgyW04=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261102130727099003)(261028144727099003)(261026121527099003)(261022105027099003)(261021121427099003)(261022075727099003)(261009223027099003)(261026140227099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ckJvamJ1bEszckU5SDQ5eDJKejRsV20zWlc0NWZJbTJRTEVlbzZPM1FTamNl?=
 =?utf-8?B?ZnJMZ3QydVNETHR5aEc3UC9LVkVZTkZDN2ZuU3M0Z0xwWnVmeDVoeng4VGxM?=
 =?utf-8?B?dklHMEpsNHdKd3hsM1pxS2FlMzBjMldZcGFFY1FEbkw5YVg2MVRWa0xHcWMr?=
 =?utf-8?B?ZW9ZaWsxK3kxUWdPMVJLRlFGTDZabTI4TmxFVFpIcVhiUFVqSDdSS3VkbEtI?=
 =?utf-8?B?U3gxakVzNVZ1dm55WFVNYkI3MlJiOWtVODh6ZnB2am91YUxUSWZiWlVvcWJO?=
 =?utf-8?B?VktxODFpeHh6Z3JSaUR0MHJlM1Q5TUZCNVF2TEYxcWI0aTd3UUtyaFdrTzRj?=
 =?utf-8?B?T3NjenpwTmh2ZmpOQ1NubmFKb0FiQWdXSUhlMy9sYVduQWFEdlVSZ2hrZllC?=
 =?utf-8?B?eEgwZnNPbmZNM040L1FyMkgxdFJtaXpCRWxTZU5xY1Q4Vnhsd3REbnBxM3NF?=
 =?utf-8?B?dVVGbW55RnNjdmRkWHIzajc2TkREMmJ2K2hiRUdSUjlFZ3JEMTluU0g3azJX?=
 =?utf-8?B?NC95b0N3WnZMdzRQTk1QRTlGck5GemlCeWlkTTV5aDRiS3VKaTBzMWE5SnR6?=
 =?utf-8?B?M21yc3FMZGVsL3BrRlVkUDh3SGJ4QUh6R3JwUWNkY2R5cU04aXFJZzdrb2ZH?=
 =?utf-8?B?VzQzOFlFMUZNWmt3Y1VPOGtWTjBpb2ViUjl4UEpsYTNZK0RGNmVLVlVxWDFF?=
 =?utf-8?B?cFRqT1dSMWg2enFDT1RPSTgxM2R3RTJYczJNbzh5TWxNRUtsOUtWRWJheTVa?=
 =?utf-8?B?cnNwazYwd2ozU0tDRjArSkZuSGd1RnIzVDlmZU5YV0V0ZktpSnkwSHNlUENj?=
 =?utf-8?B?VTRKZUZrNzJYSmg4SmRLVnBxNFlDbHlYUC9wV3I1RzBqbDhvdHJwRlo4UUk1?=
 =?utf-8?B?b01wY1NCbFZxeU1EdzZvYzZsbnlVWkdMcmJUbE8yMS9uY1lXOVcwdHUrdzhi?=
 =?utf-8?B?Rjg3eStlQWM2MUgxNGhYc0k1Rk8wN3lUTXpQaVhxSjRzU3lTb2l3ODlBcnJi?=
 =?utf-8?B?SGFDTThDYklMSW9EMTRUYXVBbXhBM2hna3h2SEg0SlM0eW1LNlBYbTM0UWRJ?=
 =?utf-8?B?R2UwdlpCNnJ2VElxSU5WNTdvSWorTk9DWlR2TjB6M2QxM1ZvVGhVNWtad2N5?=
 =?utf-8?B?Rk1TdStlcWM5U3UvQXNaWTlkZUpWaWFwdjZhWit2WWhCKzgxd0NLY0RiVkQz?=
 =?utf-8?B?MElNMThvbkxWaGJqaXZ2NFVqejhoSDhPQW01N2ZIeG5yamxhMGRzYW9qeGFz?=
 =?utf-8?B?V3E4eEpWaW9tcnByQ3NtVE04ZktvQ2taYjlDc1RiRC9hQ0xiWU5XdWRqT1li?=
 =?utf-8?B?ZDJFV0U0aGk5dU9wNEpobm5OU3RleUgwWkJtK3NvNmJkY2pIbGthSG1MaHpY?=
 =?utf-8?B?SmdHYi9HUXRYUTVTSUhaQmdpRkVWSTlnWGo2V0lvaHRBTHViQWpyaXAwdXUx?=
 =?utf-8?B?bHc4MncxZHVFOFdpMERZVW5Ra3pUYmVLbU1LakFSeFRkNENPZzQ4WEU0TXlB?=
 =?utf-8?B?OU9UK0Z0Y2VWSm5pS3k2aEk1YXJwdGN4RzI1elpzQzByekJRdU5ZYjJkbnB2?=
 =?utf-8?B?aUVGT1Z5MERId2x0UW9OTmNqcHlEK2dMbkd6d0JJMDZ2N3BoWEtDdkNVK3FJ?=
 =?utf-8?B?SHVJYklTV2VUREo4N0ZRc1pvVVU4VWRHYmtxUUFuZ2RnbVZBTnhMcm5IZ25i?=
 =?utf-8?B?SFlMSm5jQWRqb0E2TEhGUmZjNEJhck1PQkVua2l6RnIrOEFNWThaWjA1RFlH?=
 =?utf-8?B?ak51eEJsS1hmYkZ4REUzN0U2QjM5QzFWVVhnVDdiSUZhaUdnWjZUODZNbHhV?=
 =?utf-8?B?ZWYrQjhCdjUxeDc1Z3l4Uk1UMDVoRlN4bnZnY25TRHNJb0dzdDUwelMyZ0NN?=
 =?utf-8?B?a2tSK1Rsck1Nc050UU5iLzMvUyt1bis5aTNyNzNiWEhGQ3NYMWZ5Vnp1LzBi?=
 =?utf-8?B?YnN2YWUxY01pQUJxemd3MXB3ZjNZMXhqZ0hYV1RveFpWZWpZL2NlODUrY0lD?=
 =?utf-8?B?QUlKMVBhNkw1bWVhVHdBdzZ5eW5xNndmeW5YUFlyclNQYjZxdi9nSSs3d1o3?=
 =?utf-8?B?c2NVcFRpNnZyVzc0Uy91QVpWVnJhK3hwOXBrQzJaTkMwek5JbVVYL3h5anVr?=
 =?utf-8?B?VXB0OHB2a0VWVVhOUWRZMEt0Vy9uNHR5dTRpOHBkQkxpRHNGNUx5SUVNb1Nl?=
 =?utf-8?B?dkZ2ekk1cE4ybXdLWmJFcUlrN0hFejFuOC9WM2Q5L2xLY2ZMc1RqTEpQMnRp?=
 =?utf-8?B?c1NXMnlZb1ZDQTk5U3o2Y1dBTDlqcCtibHQrNmU4TEZpWHVFZXZiNHZZRHM3?=
 =?utf-8?Q?/kwIiJ0NbKVn3UZtlB?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 44a34254-a5fd-4d06-1506-08df587fb09d
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Dec 2026 18:42:35.9066
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FUq5nuTGCjnBVHDMVbhFAzDEJTs2nqMGyBWaP++VPAAMZS78qWK6shHtsPAUVTun
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR12MB4349
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 7opws1maya849qmxczsnatyx6yjafh89
X-Rspamd-Queue-Id: 14DD240010
X-HE-Tag: 1797100959-728805
X-HE-Meta: U2FsdGVkX19hTei50j0US3BY0ux0/N8zsCrA9JhZZdBFzbPHXc/blVzi5MK+i0Ea1FDXoJViCjBS01/OuxWAU+HV4lyjGCkMdUYlei5Au2d4bsi9uvQ9RzL8M5a2H43yUkkB88bqI+ALC38HZJ64qkIGxOEb36LP6/lmNNVyyXgKK6MTfb7ZIhg9BMXm39G7Nuyu5xGhHQKyVK6AsxaNV0/GDGitiRWykD55E/QPR3wxpmuj0pInp8VH8EuYwJrF1D/ONFxM36xHfpmlqkY2NUHNLMchlDnDIRr3a6wK3uoMFRj3ErXIQ7Y8OQb23KQqldxX9+IkVGf5PnlYr0/9Z5f9cv94heZdp9rOjfxjk+5goxdUTYzqX7lNJSf+OklkyedTLGoNG81np6mUNuUMkkFYI1MFZyBTZrvdanfUZODbE/7twThoWbUiVUz3oLiZ5c8kttanupg/qwjWHJeI5ISj2Q+90Kvf2NRoc1k3RnC6dloi8zHsj0YZw0wA+qzeLojCdFkPOPYPOsqMfklPt9kwUmrQHBSmiLHXC4KN6BDNOSa4s4uhk+5+qOF+cu2U90oiC8tPtgcxlso3vB/xIvLQQNQxr+9ozXz0nf6ySEFApjDLTg+pP7KwsXdNySCSYjbkmRqqIdC8SsD1Ll6vEdDtuV9o5ugZSfV8b/YHP8No/NfgdscHN93rW6rQte1yhqVpsnRq+FNDWTjCptFCLcaToPEsIysgYX9pRnD/qroF2OkP92PqnKGFwYS13mbepstPRmH7yV2ES6VY1WFikwEoxGl7XRZEbR4uty+EOplkL29MV3oeRTT6p0AQas732IK3CccJAU7zy0JcjqSo1Yh+OLCvq/4GVWBF0w1zj3QOmD0sOpc3qDCTGi+X95OVDj+XNms1flYAnXgglrgsLcMfkfkExo8aQgqPfsuhQ8UMFztpJRTWacuw3+Wl6Lo65VhQuzadeC5YDHflRL1
 rEQLswpg
 TRk42aPGxH/XIPNZK9vxO66PoamVQvRfPXcJw8f8bv/XVPoo3iZgUQ9qkU6stqZKiKRTTimNIZXjB6Bvxp9pxYVhxbI3e2Bl81fH5aA8oALsYI2QtL/L4voyhoCCa9+WS8nSDvuafBXv0nPGOrPrepCufhB+O3pq6wGbBntbBvQ7+Hrf9nUTrJp7FHEo+eJDILFzuM/qpHpm7uCqupadJCy62gAzAtk6yqjywiS3QSfgaBCzPfhOs//YYWdbvB7QorPLL/er5kKDSg9KkN8lZx0kv45OmIVv5OW4g39s3uoi5bJTEFAULYic8qa7RSTXOYuVTI4EZs3Xwex4rENhP2v7wb2fnniRhIhxwPl9DoOC5NDMNJGF7EQaNohZcwgj4Hkfel+NHSjPTpfx9seVGD8wD163iAoYrK6WpMl9jfUTppQHvCt245IO5gmF2T/sTp5xUBKlpOmWFYXWo2s4ekIhDm/GB9sQUYdPnenynRPa62zgUd5uIGTZGvyGGg35lJV+NHiM2DfPr3m/VaH3nLMp621fvITBGr6SX2NulXQg9wLGp+INB40p/tCudv3L/zFsHiARmOCO0xWrwpthlV6/oIjJ4mC1M0kXR9+/gSV/Z8wZwsQZIo4IcocxzZblvuTxbjM6gNLcM6K8hvKEE/Le+BotPxV4mG+TZ1zLnULkxiEMRPTOFdfFR1NTxkjCg4OWi/jTQn6md9ja0cAqQmQJrNIJrbpKSmRDAEaPwDwD+OoC6pDHv7HL/b5piBceAXejsZPeRdxLURSljtei10uxVOi725PvcaU1X
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri Dec 11, 2026 at 8:08 PM EST, Naman Gulati wrote:
> From: Luigi Rizzo <lrizzo@google.com>
>
> split_page() turns a non-compound high-order page into independent
> order-0 pages. There is no counterpart that splits such a page into
> smaller compound pages, which a caller needs when it allocates one large,
> naturally aligned block and hands it out in pieces that get_page(),
> put_page() and friends must treat as independent compound pages.
>
> Add split_page_compound(), which splits an order-@old_order page into
> 1 << (@old_order - @new_order) compound pages of order @new_order, or
> into order-0 pages when @new_order is 0. All pieces are returned frozen,
> with a zero refcount, so that the caller can keep them in a pool and
> publish each piece with page_ref_unfreeze() when it hands it out.
> Memcg-charged pages are rejected, and a page that someone else holds a
> reference to fails with -EBUSY.
>
> The page_pool memory provider added later in this series uses it to cut
> a 2 MiB block, which is DMA-mapped once, into compound pages of the
> order that a page pool asks for.
>
> Signed-off-by: Luigi Rizzo <lrizzo@google.com>
> Signed-off-by: Naman Gulati <namangulati@google.com>
> ---
>  include/linux/mm.h |  2 ++
>  mm/page_alloc.c    | 71 ++++++++++++++++++++++++++++++++++++++++++++++
>  2 files changed, 73 insertions(+)
>
> diff --git a/include/linux/mm.h b/include/linux/mm.h
> index 040cff64381bf..eef6543c03810 100644
> --- a/include/linux/mm.h
> +++ b/include/linux/mm.h
> @@ -2129,6 +2129,8 @@ static inline struct folio *virt_to_folio(const voi=
d *x)
>  void __folio_put(struct folio *folio);
> =20
>  void split_page(struct page *page, unsigned int order);
> +int split_page_compound(struct page *page, unsigned int old_order,
> +			unsigned int new_order);
>  void folio_copy(struct folio *dst, struct folio *src);
>  int folio_mc_copy(struct folio *dst, struct folio *src);
> =20
> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index 2fef4092c913c..c7cc8501d604e 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -3138,6 +3138,77 @@ void split_page(struct page *page, unsigned int or=
der)
>  }
>  EXPORT_SYMBOL_GPL(split_page);
> =20
> +/**
> + * split_page_compound() - split a page into compound pages of a lower o=
rder
> + * @page: the page to split
> + * @old_order: the current order of @page
> + * @new_order: the order of the resulting pages
> + *
> + * Unlike split_page(), which produces order-0 pages, this produces
> + * 1 << (@old_order - @new_order) compound pages, each with its own head=
.
> + * @page must not be compound, and the caller must hold the only referen=
ce to
> + * it: the block is frozen while the new heads are built.
> + *
> + * All pieces (including @page at index 0) are returned frozen, with a z=
ero
> + * refcount. Publish each piece with page_ref_unfreeze(piece, 1) before
> + * handing it out: its release store orders the compound layout built he=
re
> + * against anyone who then observes the refcount. A relaxed set_page_cou=
nt()
> + * would not, and on a weakly ordered machine a PFN walker could see a l=
ive
> + * refcount on a head whose layout is not visible yet.
> + *
> + * Memcg-charged pages are rejected: the accounting helpers assume a spl=
it
> + * produces order-0 pages and would mis-attribute the new compound heads=
.
> + *
> + * Return: 0 on success, -EINVAL if @page cannot be split or if @new_ord=
er is
> + * larger than @old_order, -EBUSY if anyone but the caller holds a refer=
ence
> + * to it.
> + */
> +int split_page_compound(struct page *page, unsigned int old_order,
> +			unsigned int new_order)
> +{

This function is a complete hack. It will not work well.

> +	unsigned int i, step =3D 1U << new_order, nr =3D 1U << old_order;
> +
> +	if (WARN_ON_ONCE(PageCompound(page) || !page_count(page)))
> +		return -EINVAL;
> +
> +	if (WARN_ON_ONCE(new_order > old_order))
> +		return -EINVAL;
> +
> +	if (WARN_ON_ONCE(folio_memcg_charged(page_folio(page))))
> +		return -EINVAL;
> +
> +	/*
> +	 * Shape the new compound pages while the block is frozen, which is
> +	 * the order __alloc_pages_noprof() itself uses: prep_new_page()
> +	 * builds the page with a zero refcount and the set_page_refcounted()
> +	 * that follows is what makes it visible.
> +	 *
> +	 * Freezing stops a speculative PFN walker from resolving a compound
> +	 * page that is only half built: get_page_unless_zero() fails for as
> +	 * long as the layout below is being written.
> +	 *
> +	 * A failed freeze means that someone, in practice only the hwpoison
> +	 * code, holds a speculative reference. That is not a bug, so return
> +	 * -EBUSY without a warning and let the caller fall back.
> +	 */
> +	if (!page_ref_freeze(page, 1))
> +		return -EBUSY;

There are other sources of speculative references, e.g., GUP-fast. More
details on in [1].

[1] https://lore.kernel.org/all/20261209-set_page_refcounted-v1-1-9608eebc4=
f7d@kernel.org/

> +
> +	if (new_order < old_order) {
> +		split_page_owner(page, old_order, new_order);
> +		pgalloc_tag_split(page_folio(page), old_order, new_order);
> +	}

pfmemalloc bit in page->lru.next is not adjusted. It seems that the next
patch is trying to fix it.

> +
> +	/* Subpages of a non-compound block are already order-0 pages. */
> +	if (!new_order)
> +		return 0;
> +
> +	for (i =3D 0; i < nr; i +=3D step)
> +		prep_compound_page(page + i, new_order);
> +
> +	return 0;
> +}
> +
>  int __isolate_free_page(struct page *page, unsigned int order)
>  {
>  	struct zone *zone =3D page_zone(page);

Can you explain why not just allocate 2MB compound pages and manage sub
ranges in net layer? It seems that struct net_iov is supposed to be used
to achieve what you want to do. Is that true?

As a short term solution, the 2MB page should be allocated as frozen,
then be split into smaller compound ones. But that is just a better
hack.

--=20
Best Regards,
Yan, Zi


