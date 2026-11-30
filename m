Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 24292606A32A
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 15:11:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=OSiLVJbC
Received: by kanga.kvack.org (Postfix)
	id 4298E6B05B0; Mon, 30 Nov 2026 10:11:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 401186B05B1; Mon, 30 Nov 2026 10:11:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 317056B05BB; Mon, 30 Nov 2026 10:11:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 113206B05B0
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:11:52 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 18C01140A7A
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:11:50 +0000 (UTC)
X-FDA: 85492125180.11.371ABD5
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010006.outbound.protection.outlook.com [52.101.56.6])
	by imf28.hostedemail.com (Postfix) with ESMTP id 3C14AC0018
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:11:47 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=OSiLVJbC;
	spf=pass (imf28.hostedemail.com: domain of ziy@nvidia.com designates 52.101.56.6 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796051507;
	b=RDivgU5SEp9HjpKn8vuRcIVqg1TowVx65xSHYxQqdDwvlwKcYZ1wgqPy51ljuGvjIRB1EB
	eihJQsg6/8RaecI6O2D40zbWblivXoXGZz2OQka/pbSc1ugAunLHWTOAZbDoWJqOolnAlu
	IkwsNjBM5wg/XrSkqDudJ3hvWk5ZhaM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796051507;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YLiqG0B5F3f6OYfMHhkVRkuZ2Pv5NKIVOF8DV8bA8AQ=;
	b=qavZELvJn4Ua+d17R+Jg48xmApF9lk3HQJNQGChijEKXYernYllIxSvVF2BNNy34/eNvYA
	9jY7iDi/w31TT6jx4FXkG9eqTk7L5xzIUqcWOPi86iOA9XcKkS57XaIw7CQ96aF37ktmRM
	L6TzdvZDHJ3Y4LkZyAq2bRt+NMWbMYc=
ARC-Authentication-Results: i=2;
	imf28.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=OSiLVJbC;
	spf=pass (imf28.hostedemail.com: domain of ziy@nvidia.com designates 52.101.56.6 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KF2z/wXIBOG/5zAVnKFl5oCbu545KzE3/ZjFNmiGit8SVSkY9apLzEtbitoPsrHhclFWkxxYzMrzCKMz7GaQvRH+1xPmm1OZZ0mEBu93tYK2ryHhb38fZBnIjPKots90SdHqIOrh9mI8be4sOze5YUvET4J7lyQtZnuVxM7/YfvaC0gexsqlD8hKN7HG2i1m8LqqLmouKECea7pbrjVbYll/Umf6MNF3sJdwUYUdyT+KLR36qr5tHN5h2RRKADEzXa1y/DiW8PLpht1+ixMAWlaT/vYzrh67JnKp1q6wj1E/OaBR6hXzyRHI2P2lqBt1mg6yXwvpq0BOIqj/X2dEDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YLiqG0B5F3f6OYfMHhkVRkuZ2Pv5NKIVOF8DV8bA8AQ=;
 b=RJQqnmflRO50YxMoSoLOvhAXpduPoOacT2jo1K8g9vfem3ETqLJoH0+3C4HY82fEjDN9EgMiWYmr3ErVXwjyuw6MXPJETCtYVzNXJOGZ+Gf9KCHYoQmhliWGvrtW0kDnu0qk8Bs0U5CMkXeWTujBHFt/2xm1zZthwRPKDy0+XVN5+UUgfxHXoGOx5bY0DPxOyVF4NTv8iU1KxS+9/fXPVIaxE/MJguLsP34iwSAkzmBOCobgfTphtmrRVFTQhLQn3iLVYYU7+7H+I6P7VqlkdCFUYNwbgDi6eQ9GuoGYFIbmPDSEqS3E36bqQJ6wfo+ypoh4bNsvFRAJrsnhs3GEEQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YLiqG0B5F3f6OYfMHhkVRkuZ2Pv5NKIVOF8DV8bA8AQ=;
 b=OSiLVJbCDldiRnjJF2uSFQicuyQmvFVzJsTjhiapdJZqrk+furv3SBNJdSIku3rdV4fxufivOH49x52kyLcZzFPEPeZ37vTql14iRY03h9dJHFiu7opRrGeoe9w2hdI8xcLogGiwJrjz+GryxmCh6Viw0K/2YTmFyerX1RO+tA5+CeE8M8KEKKyGgljic8Meha1VD1rSrwXKpcw98togqDj46ztQtiUQBWj3TYd6xX1StfFZlr+p1mrLkZYz23eoTXp4q48CgaoCDBzhlRkLiT4ARF9vzqpyoKENltHzgvxX8T/zP3BvNsR3o9NtcI0W42RGtQ7s8Gm+JMEsPlPFmA==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by DS0PR12MB999287.namprd12.prod.outlook.com (2603:10b6:8:424::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 15:11:40 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 15:11:40 +0000
From: Zi Yan <ziy@nvidia.com>
To: Zhenwen Liang <zhenwenliang@google.com>
Cc: David Hildenbrand <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 linux-mm@kvack.org, Lorenzo Stoakes <ljs@kernel.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>
Subject: Re: [PATCH v3] mm/huge_memory: order the MMF_HUGE_ZERO_FOLIO test
 before the huge_zero_folio load
Date: Mon, 30 Nov 2026 10:11:38 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <4E272B8A-661A-4FF8-A116-0167FD931B5A@nvidia.com>
In-Reply-To: <20261130125301.211855-1-zhenwenliang@google.com>
References: <20261130125301.211855-1-zhenwenliang@google.com>
Content-Type: text/plain
X-MS-Reactions: disallow
X-ClientProxiedBy: MN2PR01CA0056.prod.exchangelabs.com (2603:10b6:208:23f::25)
 To IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|DS0PR12MB999287:EE_
X-MS-Office365-Filtering-Correlation-Id: c03db089-886e-42fe-7faf-08df4ef43c77
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	DBvQlvP+FPiK/tocIvkoWgFooFEqNwrVv21/l+utS2RIObtGrGzh3vfH5pLvyiKDUKhVcXajR7xdlvQe33hP6auE980QqvPDMH0QZiYfwnSLM1W4+C/ssFegQ3qvr5XIXybTgSUlAMCFAiWzNsaqtZL/Iqcwy6q1NnVc48ATaSn87Nr5bBKC4MD+XXYZhYQYn67Pk/iw5SrYgW7JSMO6FHepgrLzCQ1rgACwlXoZM2MnCErNDBSxNeOW+afvBWZSO5fkY/ScJgdrF/d50Ks9BVElGh7uQBlNEeczrjyUwA/1kA6L1ulkKLDt7VksUFDgJebh/1oHOs0Nfwqgadgy7DTj66eC01+FUo2jmy+jApm8oofyv3ZHGRql3JfhERdBPKUKiX3rELgGMbbFQfgqcKflynyYPZ2jTbzuiOlm7ec2v9QjYZJG6T3oe/Ppvcvs8KNuhYUDEYhCQb97xv6oN+y42eSDZ9bpoPrDN5uGmwRuGF7U/IJzC3xQilgzBJsBk+FiUoHE63gYzzVNM3j4Ib+8Ad/+ukTYla5Kx3oPNI50adgdDUh6Uzge4Shm6CaYrLJyjND/oWhBrhgNjBDOMM9w53qhNfwJUKddhgjx+DCkI/90YJap7VjwnKLXRVUJaXW90A8RqAVsxSlJwJYaCm5P+q/4aSffuHAIqJKrBlc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(22082099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?kXHLgHgmuf5e/Uz6AyY2P4Gu8oLiruaP8t+hwsA3wzjUhC1+xCTA8keTt8cT?=
 =?us-ascii?Q?F40K+J+OK7W6zCKbjrlAFkxQsyImOxQuN77/fOx57okMx5yVtDr3p8ToQFEu?=
 =?us-ascii?Q?li8cMvoNUKZkfE4U+cyTZsjQFPa5zdnjvRnQ7h3J2lZKeuHrr92mLMxllBEt?=
 =?us-ascii?Q?c2JKr1Y46C0pZZjv6S2W+SeYqqacPeDXM9ndcxqgWrCQHktPpPRB+qVxb/5O?=
 =?us-ascii?Q?fumZig+H2ZrhOdO02XlEALKF4Mi5B/RyzHshATri/yV+dwTXc8Si2/0EVd3h?=
 =?us-ascii?Q?/aF8A9qlPrdinFmg+Yi/bHd2vT5sy4IkSm+hk94lublRXmTYjVADoUlgaeJ1?=
 =?us-ascii?Q?/Gq6v/NI97ZVdFXlfy1j3Hug939l/LxPvp9mXnCcJvY25Nu0pT7/M95bxDdC?=
 =?us-ascii?Q?DEmmFGql4Z7qnORBBmHylbbZLWcVGuOQbRLHP6XyyVEgjnEsExk2jBZB8R8T?=
 =?us-ascii?Q?bep8IWC7JKm0XZCpMegGztw5V7jLT49/bQZNtwxLNuwbn3w/5wL+8uW1UDzC?=
 =?us-ascii?Q?TllaOuVZv5PidWsKHMNJXrMbbgI3arXq/2nZDVMQGb6eV0nmS/vYKsH2h9ui?=
 =?us-ascii?Q?5+2xtYWO5b47N5nLDloElZL5pxzju/VeOXG2ugjEsWDU68hYTgBnUrPD7zSD?=
 =?us-ascii?Q?90jBFltMkNT3PESPpMewcgHiLD4eQHoKGkH5svaB9Be24UvGghYVu++GVuaQ?=
 =?us-ascii?Q?Dw5YqTaIiG/tJ7xvOYuBObmiBZRjSs7lNE/hqCgu++t1pEXkBU076rN18N7d?=
 =?us-ascii?Q?HY7yBFquV+/F0cLpH/ghMQwKZ5Ly6J9bJpm4J0jIIZMIymDLYNQP+wew3hq/?=
 =?us-ascii?Q?aSmMEk0V7rvi6A7RPs8eKgGu3U4knJCLtI6bRm2uK7GDPwVnFglOyjEQ8rxU?=
 =?us-ascii?Q?h7T3Hlh09vzxxd5i2TvFJAjDMtKXYCoYHFeSBQ2+eL5V1V2uDiq6YHi+i4UO?=
 =?us-ascii?Q?typOEUZrKNiy7jB8HOmYVy/80fHhGF0au8e5qRcI6FlekrWfxLl9UeP4/+GL?=
 =?us-ascii?Q?vl7Ni9/Rhqct4AaZQv1HupLPQfh5wynareawOM1rHEsBpsQq6Fbl/A4kEQAj?=
 =?us-ascii?Q?w96XePFsTL0pTII6yTNOc08cbyk0yIMZIFp+gKr9FbiQ9S+Sz6UewLPjWTcI?=
 =?us-ascii?Q?HCSxYKuvlE6vSiqOdHRtzxDUUb8YgAyWuIoXDzPOyyZCY4N2HhIw4dC8CgCW?=
 =?us-ascii?Q?OrGpkkAijvsAHAJMlwWv/RZVPnndcRnGLj13eiBkuFlSd89Pq91i8bu4FqoU?=
 =?us-ascii?Q?silg71qstSUCrFghrvVIJsXjIXWprtvVdd1ouB7VAGl4al9KwTXpEHZDyG2q?=
 =?us-ascii?Q?x7kaQKu8QUOJ76rbLxW718/hq9s7QTkcoXunjfTwPN4Zc/dg9JLx1jDXz+PJ?=
 =?us-ascii?Q?+aAJiEMSHqx1SY/A5LJmNRqjsEYXlW6XxvY+VTZaqjqSkeXBq4XdZo7Rp+m4?=
 =?us-ascii?Q?kVA62Vfgga+E4A66gwe7ecuOyGcXyuhqdvn2tP9JQpkylPLyKMqDZf9MURIW?=
 =?us-ascii?Q?K/L7aYjUOQGyMQrvbbw1Q3yLmPtdH1JzEe4GB84piMp2XTcUHGj5y+Qrbusm?=
 =?us-ascii?Q?p1RSuhkVbG91J969TQ7RCG0lxunLZ7/W+/4FTo3YmKOu2ldhBFBtP2Yc/Nw9?=
 =?us-ascii?Q?iBvHlxxB4GP81KA1wY3OJoGVoZAx87JCvNb51YyT25YsjPHZsrv0wEAL2/Q7?=
 =?us-ascii?Q?Y5gY9m+F2WCB+6H6UZ2fu9pSD8D0JmjNMRoS1Xc86C9LVQd8?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c03db089-886e-42fe-7faf-08df4ef43c77
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 15:11:40.4866
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZTTD3LRc51umh8sPekCEZKqy2LC0+rLd4BI+sX+NErktaIS7FeiEtFpM2SMpqja4
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB999287
X-Rspam-User:
X-Rspamd-Queue-Id: 3C14AC0018
X-Stat-Signature: ctkxtytjdbowmdo5yjwrrgu6dyx7zzqx
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796051507-826341
X-HE-Meta: U2FsdGVkX190oRBnxWofBnvPLZsG2Rc1vo6XwhmqIgJrjwPvf84YIqPg/dIG0d//PA7Dr/ZBd8pEJiH3mj75QUxsav8bJ1zOQIqzl5ZPTosBn7+vNVskUP0wo7xsM9rCVDxFS1KnOO7iCHz2SfYJL3BWQ/KkZUJe8fB/Nd5kRe1FAK8bblVNbwwzMAn/1SnZVhwBq85cpfEx7BFF3U4VRjizeXeinVk1IQs94vAWSUqXCZmxkfQgBwOP30tJZ6E4HIKGHttGt1VhytsU2Gsom8ej8FZpS9ZY2hx9NCOrSiMY6IjOtjDfoK1vT6MJceuHHbbg1BvdHZMMk3OH1+tNlghhlKZPsd6z6EbxvopjWiq9QbSu6/X2i7oHTfY+jm/afs8qoqvdjGi44FwX920zLD1OLSSFNK+oaYexjYJIkamXBYHDu+lodaEx9L9NUgu+B+ZBtjFIHHe7PVxsbbPA5WyNGDFy9jI0wXbpIxAdh/azseF5bkREl6ofAqWrJeseMja/vTm4x7scv/4mLFM9YtN++idJwATrbPz9TYK8huON1RRbqpOuAhlpcSWF1cNLH898y0O8QYpV3KWm72QZv4H0dpDCCiIySEubQKUXog+aiXewPFdpg4U21Y65tan6SEQUk6ohgn46VGlRoCbebxahs1FNExkF+9JXMy5UNFOd16nGh6WUMBMCtpnUcs4ViCRBgqaokKB5WfF2kICEQSsC4b6s7KCXYuA4A99uTnPA2D71hLrJ4GEtawx7T6TrhE8GHbDSW/aqGGcyVbnDFjlThSjPwYVesboV0/Cj/KC8n2NilGlhGxAoWYJwPMfS5xJArgFUWR73itE0kWgM5ZvZeRHG7W9O8uqNTn3exWb7X9pdbh+gcOAj4ekRPap8daSpRuVMp/mXromcX+8dqey9xPzJX/PpJcyra4Y2srfg4U5OVQ1eNZLYd2QQUDCreIFXNWVqFuUlMXqv9z2
 Uz9Bbz7+
 TK1MqnJczVmd5NM+Uuba+lpwTLRG88jXKUauKD5ZY3Hd5LQXhmAzeLvg0A1I8Da4jHDNFOtlNDkcs5icYumhUdXk/dvCIZ0EPuyE9N3n9lFBVV9jp64weATLO4ZiiGA6AQN68vEvcrederMs6P7PBdWfVqNFaCwgElxi7jjmfG024pUm0wUcdL3O47Qvmy1HHiem2q42LYxwRO7YF9clvO8qG4bjQ7gBSVXNMQLSyI8CUcDHsjnYnOnB1WYZ/87V6Ayr1Sqx/73Ww/G9NQMYL89lek4ShhTAJQ7fEfJaJlcPTv/zVefDMlk6hjuo8S0/6UgoUZWizwmD7LH0vdG6Deody1VWiezysCeGrqPGJbl6sVSqAjguY515YfHkKtShcRkdmJ59zykwJEjJ+Qk50UIyF5hF+CW0yTqZsQ44PAkOhrwR1KK99giEIGJ2dcdTwWt9Qy0uchC9LoPCMJcLWapnSuIL93DDR82PXt5iHGpdUp1A1hMQbMz0i+3O6Zu19gydAMf8eQw+c9g0HTe7h+F6UYsM5noD1IeGC/kGXwldXeG/mWzFQ7ZzlmWbyh6Nwxjrodj303HighlGbEk5/F2YFBAUW9L2x79jNe8VzFKBb9YVzJ0AJ5Qk2z9gQaGHW0z6+S++bNm3hPmu+U6IMOkZtcQGbPSjcriRyQJFU+o6Z1dJFXtkWWwlzN9ws0bdZmjU2V4YFHqAeO5tGp6xhpiwLKkm+4HpkmUeaeqT3aPy6/AcfL0QiuqT7QPV9QVMPeJqI2V8mcl1b1YkITRolGlReDkkgcK+vMYxn8PZAdAkSQbA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 30 Nov 2026, at 7:53, Zhenwen Liang wrote:

> With CONFIG_PERSISTENT_HUGE_ZERO_FOLIO=n, mm_get_huge_zero_folio() tests
> MMF_HUGE_ZERO_FOLIO with a plain test_bit() and then loads
> huge_zero_folio, ordered only by a control dependency. A reader can see
> the flag set by another thread of the same mm and still load NULL; the
> fault then falls back to a normal page. Add mm_flags_test_acquire() and
> use it for this test; it pairs with the full barrier of
> mm_flags_test_and_set().
>
> Compile-tested only.
>
> The problem was found, and this patch prepared, with the help of a
> formal analysis tool we are developing that uses AI assistance; I have
> reviewed the analysis and the patch.
>
> Fixes: 6fcb52a56ff6 ("thp: reduce usage of huge zero page's atomic counter")
> Cc: Lorenzo Stoakes <ljs@kernel.org>
> Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
> ---
> v3: Use an acquire bit test instead of smp_rmb() (Baolin Wang, David
>     Hildenbrand); document the pairing barrier (David Hildenbrand, Zi Yan).
>     Dropped Zi Yan's Reviewed-by because the code changed.
> v2: https://lore.kernel.org/r/20261129125223.1182465-1-zhenwenliang@google.com/
>
>  include/linux/mm.h | 5 +++++
>  mm/huge_memory.c   | 6 +++++-
>  2 files changed, 10 insertions(+), 1 deletion(-)
>
LGTM. Thanks.

Reviewed-by: Zi Yan <ziy@nvidia.com>

Best Regards,
Yan, Zi

