Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4386F606A333
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 20:09:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ljA3XvKm
Received: by kanga.kvack.org (Postfix)
	id 5B0226B0610; Wed,  2 Dec 2026 15:09:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 539CA6B0638; Wed,  2 Dec 2026 15:09:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4003B6B063A; Wed,  2 Dec 2026 15:09:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C931A6B0610
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:09:50 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 6365E160482
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:09:50 +0000 (UTC)
X-FDA: 85500133740.10.D2F9C3A
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010070.outbound.protection.outlook.com [52.101.85.70])
	by imf13.hostedemail.com (Postfix) with ESMTP id 6FA3620007
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:09:47 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=ljA3XvKm;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf13.hostedemail.com: domain of ziy@nvidia.com designates 52.101.85.70 as permitted sender) smtp.mailfrom=ziy@nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796242187;
	b=HPZYwaFz4TGk0mk1loxvtlKx5itr8EurgUDj8cJAgbBvV2McQbsHRaUJaPa/iG7ZVDKBoU
	baBR25fa+VP+MiEbMZj/sm844FGj+1mIfroKTl6nej7UZVaB5S3DGqZ1foPpWpYAS7Jod4
	Xpt6WKP9VTUAAjrsfXYikgSEcaBF9hw=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796242187;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eY7kY+GWmgQg2CzzPXtToP+8ve+n0sowee5SHBHbQdo=;
	b=jGX/g4zD46ReuplyTy0Lp2FkAq8e4NiR8IybJW/DquJT2byTDo8nQFI4njb2QnkoTrrUAO
	Q2JVh+fH7UOkttDoybX8MXd8ZY7H3Ppd8pSE02Vkr+xtgUMLgxTPSy3xRV60zz6CtyotU4
	zbRTM+cpKbgpbdsO1V6IcF9X5aovYPI=
ARC-Authentication-Results: i=2;
	imf13.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=ljA3XvKm;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf13.hostedemail.com: domain of ziy@nvidia.com designates 52.101.85.70 as permitted sender) smtp.mailfrom=ziy@nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tEaB9cQ1pdIC1NBbkkjqzksJmP+kgez7TldXOBoadSEzIZH+tburNdBj+mrkJvK5SDzhy1B5nVRsNr+eUfsYvj3V7DD1kaNn+UOOenK8hmEidl9lUCsC6R835zAvENMnjUZj0W8L3AwjNgHpV3mrUDGhXr4GfnnMlLaJx3fuwrAY/WBqr9sHeXDP2L2yGb5U4QRNzYoTGMl278CI1XPBYFXlgbQek6G7IQ4heIJpFa6QPtAXqrr4JunHA8aQ2JtQYNHiU+0+YV0CFsXmXywtBJe3v6fjIP9Mvj47ot5HzBrmzo2RDq+4RjjJSOVjxUEUXwgyUQzYIIXujfG+OF3oew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eY7kY+GWmgQg2CzzPXtToP+8ve+n0sowee5SHBHbQdo=;
 b=lobD7zzwnlabD9PNAlxSI4pg0hIgJvQdC5vMu6PAHRsJvCi1tURu/xPfoGTSBj9IjxHO5+BOhfdsTr31fjDug7a1P2kMdfT2WC44QQvfBovBTsdVL0N2q5gGXJPMN3NpSm/WYkescrR7lhFyixwPOHOLyK2loA95SOL+rKSM+1e7HxBfPQkNQs4D/PD0jFssas+9So6vRDuboVfbL7rtKzHcBjgey7L5tijo3yBTakpBFDTtgQr/Lf4tdGHEqUkrjidpJmegoOyVwUsc95gVODWtB5gFvdYTr8//+ul7Fo2VPUddNHcCRorj1n6n1DcdB8kB3RhtatGK9SkdUsnjHg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eY7kY+GWmgQg2CzzPXtToP+8ve+n0sowee5SHBHbQdo=;
 b=ljA3XvKmzWi6se/Ig26OZUXl9u4uYcxulJCSLAq48lHDsfEmV+sBoBRaYNBt8iCUXiNvb5aXQo12cp6a36w7Zso1LPYC1X8SL0Xe5bf2tjsuNdla/bzS2HjF+41/q/pYBRvnwvqNdNcwm+13nO7b6CrgdAeSb5EdHUh5nBIhRMD2jTQL2tmSyXNDm3a0NEtBxe+Sf5tJbInSiRlbBWfa3ak2IGfzaj+E9weVcj3NHlrPrHTaGBcFwOS6y7Pl2vafFTasyXXR37RmdJ+8WBq3zANKDaF6abqN6gyJxij1D532vSbRs/R/BRtohtJBqKIQiFOfSr5u0RcX955AVyyVFQ==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by DM4PR12MB8450.namprd12.prod.outlook.com (2603:10b6:8:188::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 20:09:31 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 20:09:31 +0000
From: Zi Yan <ziy@nvidia.com>
To: Elkin Cruz <elkin@google.com>
Cc: David Hildenbrand <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, llvm@lists.linux.dev,
 irogers@google.com
Subject: Re: [PATCH v2] mm/huge_memory: check VMA end bounds in insert_pmd()
 and insert_pud()
Date: Wed, 02 Dec 2026 15:09:30 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <6EB93B6F-6B9A-49FF-BCEA-306BA516A37F@nvidia.com>
In-Reply-To: <20261202200056.3555477-1-elkin@google.com>
References: <20261202200056.3555477-1-elkin@google.com>
Content-Type: text/plain
X-MS-Reactions: disallow
X-ClientProxiedBy: MN2PR06CA0017.namprd06.prod.outlook.com
 (2603:10b6:208:23d::22) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|DM4PR12MB8450:EE_
X-MS-Office365-Filtering-Correlation-Id: e9544703-9d2a-4305-57c2-08df50b02d70
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|7416014|23010399003|22082099003|18002099003|6133799003|261021121427099003|261021123027099003|261102123227099003|11063799006|56012099006|10067099003;
X-Microsoft-Antispam-Message-Info:
	UqFd4oqwzdMARh2xzF8lIgCOT4CbG6vx1H3qmN7QKX1/v8mj4rrrngALA7NT5F1JSaP/WwwMOIhzXuRJQNff+PzmF/FTMM9/kJHv//KOXM75nYAKpRha9Tm7IOQDnT0CRVFjKmDJ4B7TyMcr0oYKMD6UxLXP7WH8CUdwZp8drXPrPuK0tJbFldc6qlcGKajBduDBi6Y9V2qhd9/qv9zgP5DM5QLtlRlNprLoFOD9HP8YorwbBDgfzohaCy63TVdHForF2c6oBsDwlW/JwZtdx2zSWZ7NFq21t51ykW73pCuctl86Y+kfReRgbF5eTmnEb5iBj/L57gkWmGnt9PpU+vrXY6zzzOTH4lpM5lTe9rnqF8W0S7R0TLhaZbL/oPoPfusr6NmIzzkm1M29Sw+1aIxuoWrtckzEUbi/RVIXHK6Q4aMb9TN+p5Hfnf714Hfl8N4wd/6yyojijgYYR5c1CQ3jsRM3HA/pUZHOyKZyBg6ycrQ7CUb2rHQQ+DKQHGtwJ2DH2HV2nbVvTgtWaf8s8PE9JBGGHh/Adv+GJpd8f/CouQ9crTnEk420zWpqhdbqiBTrYOsUaFbOrYmJE7owsUs+FvO+qW2PALllNJIQTWy5rIBmE4VuRv0onnoikq9heCIKIpdkY1wZ+07UdRWA59K2mbY12e9bBKLBy+CKPSM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(23010399003)(22082099003)(18002099003)(6133799003)(261021121427099003)(261021123027099003)(261102123227099003)(11063799006)(56012099006)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Jbft3nOXyTZ41NC5NDXX9+W7mTCSN7Vv0SzT1OzvROjUAuCKiDSlsF31Llcg?=
 =?us-ascii?Q?vbVTONLk452Leis89zCpiJcqO7s3AIGsaS6SUpk0qbsY8VtmaZjweGNt9SGp?=
 =?us-ascii?Q?SdBSfiMLXfwlhio6pPefnPYPifcmUXRx/xcvgxlyxSMJhveWyola+3kv6D6D?=
 =?us-ascii?Q?daGMfHl2aPiIeobDhnoo6oKbyrFZ4ZeLVDHR0Sersu/9yiJaqN1GXkqDF4dr?=
 =?us-ascii?Q?z1eA+oW3l2L2u69qXcbz3ozPOJ5ofZFLDHovMvBqCgJP4Om/GHhz3FSir+5O?=
 =?us-ascii?Q?vq3PlGaS+xia7UZBXzLzrgc/g/+hcfJGf2pvCsfVXMTYcGrtCKHe3DsVCJ6o?=
 =?us-ascii?Q?BpWWUFtd+hiCzPHk6LSLqlacHd2TXuxYONqUioMrdJa7Yk19rEFZY/wnY6up?=
 =?us-ascii?Q?ggLV6hp7/YpwWX9xKAR7CuactRGznZ35g6UlTTmPhJT7atTGYcXuY+5FxGdN?=
 =?us-ascii?Q?hLPLg5PaY3TdCOjATVVlIMxd8gc0stbwWPiQJEtMXlYTWyY4sJCl6rwpRcfc?=
 =?us-ascii?Q?uSXJaRcNCinREZWEu5sCN6uvxc/DPQFBsNisLzvx3kKV2L0zog3+amfLxb7L?=
 =?us-ascii?Q?TzxBNHGl2xvTSgoT7Cpsb/7btTUbpLxWv7SGkjWtQq6xw85PXyf6AvfbThst?=
 =?us-ascii?Q?6vSd3WCd/sBchg89286QbbAheBqJuiwGEZw0khIf2EsRHpSCImDdQo5u2X7G?=
 =?us-ascii?Q?aUtE+MYL4vofaV1d5S3uy8Iv/qTT78NtEQQYu1CAN+kisBGyJh/bAdpgGQoY?=
 =?us-ascii?Q?mOWU8VRQh4Vot7Oq+AWXiKvE9bJjcRxtYKhnr72GJCbo6HjewJUaMFjWrA0g?=
 =?us-ascii?Q?s3i7ERQUovNB21j5X4VccF1lbWHzvfD5rTfWjc6oDVjccmXwcOi+PvM1l0Ws?=
 =?us-ascii?Q?/kVPh/NeqRgwPGvcdJfeQ5dZcl71Ju3lhqxJUXSXw1AESlQP+u9BHGWazLo8?=
 =?us-ascii?Q?AShuwzjacIK/fFnADxRm5gNdcPlCaewlvBArPhAWZzrRrzwknx7xN+oFEPgh?=
 =?us-ascii?Q?zUrHG/L1r2G/4rh+aDyPmjcEEX3Sh4HYVbUGPG21SVjSQIcPnK/6XMZ5qJzm?=
 =?us-ascii?Q?8H0+OZ0dYtkoqE9Usk6jzHMaOtZXsfhqLbaN0JTCygH8JhCm0zrRX4Zdduf3?=
 =?us-ascii?Q?s1OpOLlGV9yN68yEWQJmIywpUVxbAy313n1WENSj8ddzwMMg0uPG1hv6b4hu?=
 =?us-ascii?Q?W+fe6wOkjDa59203NVNDW/EuV3HSANh8Z+Gvs3ZnDjN9/RteDsWa8PL+f60r?=
 =?us-ascii?Q?+elONOzRJMR1sekrCb91Jz8j/dtNjNhxisRT7xAhwAryssuhsMT/FKqZqIIU?=
 =?us-ascii?Q?952KGOHNRyq0nsBN+N5oMByYEr1fqWyYQF0BIx7SlHNpsLBKT0Zf3eoI42tq?=
 =?us-ascii?Q?AGUcXDbbE7gzUpUiCRHRiD4dlOjZg2tv4rpl4drw2LqPMaHR1yd8/Pt7RIiO?=
 =?us-ascii?Q?8JIQhbxDbZuUvzc17GrGUp0cwAwIpiq9ujkIgLJhu8NOIR6O+7MbuqEhkfNu?=
 =?us-ascii?Q?86oc9id6oYmGwew3ndnZTFJJ5mZfSsFMK+k/1rwbxS4kHqHQWWJJUX2jiLAR?=
 =?us-ascii?Q?u9AitD9iy71WDJFsyCy8C4pMdt1CR2LuifDUw8FeZYQgKj8jUnzzsgSNKcNb?=
 =?us-ascii?Q?tP158IpP9AcQHEPE6Giu6B3VFibEBMQ2oIc8HDgcM6m9qwaSnnA7gD5E9ekI?=
 =?us-ascii?Q?ObKt+1KJQj561zKWnXtc4DWU6v0N+1yvpBwhWZfVx1zgvE2NNkxr0G+eApBy?=
 =?us-ascii?Q?YHjH8yGrjA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e9544703-9d2a-4305-57c2-08df50b02d70
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 20:09:31.7580
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: c3IxnqNEKPUsH7SBK2gKSTpFcIXaPBgoy4waB/rT+GkRhcRZU7njSD9r2x6TRRe4
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB8450
X-Rspamd-Queue-Id: 6FA3620007
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam03
X-Stat-Signature: ns44mzeqjs3a5usqu6wj1buy1p3n18st
X-HE-Tag: 1796242187-863313
X-HE-Meta: U2FsdGVkX18+v/hp3ij/epJoDVHzTZAg2Dis/EgYHI/SPBwilxKPdQ3rfICwzb2nwVleVSE0bi7QlUb6AVkQfoRhjlL01tGnxSH1m49iieiYZHbgFt5GEhYOt+X6nVhvBYOH/qiUWoxKu97GsXOerNL1FBGG9LYrYyhpKrrijT0+fxRfL3gKk0xTPU4xdfnQtDrGKbm0Jqdyb1od+AGahV9TypUcB4kRynUSIgjfG2k67SWThp8mxZ6pBIotMBY8Vlb7aHfOQTd/UGM1NOWGK9goYaHiHoK6wteK0svig/FmqnoZtlZSrZUI+ks6ancVJpOpdFf9hp4fZfXTSQqySAQlEJF7nQV/CjLsDrrdIXKs2xDXD9QMDksuAtWk1WOqzLVr8ALcmX/vzNMwRKcCa1HfcIDkinvqMC2z7N9ZvJO4m8CScJ8f50k+IPzZYUweCvDjQz0eYbF0ePAvoucyI40H/vGPwUJLxFp4iBXF5xczv6UqbkuNohSiPZl+e1u0WvF9vpUcoIfYnDScjFSxb0Bv907XWXDLW+nDiBbD1t8cYxQuQuB0p9KGU8/IJF3vd4+7jTGLjqU0XquNBBThw916XP8TdiJBB/vahAOKr07fyWTLYSF2uOOzHKZRRA/wzbQ2H2kAUseTGanN5g1zXQG7dTGJhw+meTB39XaJ8VShHbdBFI3WJnQvc7hDFwXczq0lbtjFH1ZA/d40BDRVsv/jwXwD6eBLs3Z5cVtm+s34YkDfjVI6t16rMt+M1MA8IlPlvkmeW8ierOlZGQtOTncl60WIWtkRDxgB7SWYk8Rl71l45SZqsWz69GfURLdxpTueO1JAHdZVL0bUQo1HnQL36t/uP/QZUmo6h717P4Y/JE8OnRugp35ssvcW7pgR6RmmQjebtCaLpieFmqlCqSXwkC0YBDCCdDQACarZ2eSmsg4OpuN873dGTKdCZJAr7rdKocRkRucJybXUZwj
 eNrXoJ20
 4VVVH9BrM64IXpqje2DqiURqAoPHyZmfA/X7vaN9w/OKIiAsDGO+SUUfHVjKMRI6hIOab0d0FVIuUgZc5S1FZFd9Ucwbqx4YMTg0YPWWMZPXspsrGECGVk3f8ND8/vJulVkRM52HzOh8FLYJm7w5GAE6eP7gPoJIJu/LWpv+YTaVF5hH38bUmY7dGiXC2l+apua6M4oQE4Z14sHOq4j2kb0FxcdjUlw6P5Jk5w+9DDzYxioD2zxqasAHBfMOIzBJRzHe2D4tq/gB8wVsAuq5RQWSROxEg6n51n+D5UwGHrHXPGOS+g7BWLJ8wR8oZpHLjPbEUfM7mw60FTba1JSNWMNO1RmNLNdk0fPVWaCd7Dm1cTjdZj3wh30rkjPcM8bFIfDlXeyies3PQT/kAIONjy5UpBLNxDz/JThDRWRTYHCUiSmU/+JczIMAk12MF8gxfX+IneetrwmpHiOWDuDdoITQVPyi3s7+lPesgGxgbJG17IgTKv+HTPgTTXPG9FnPdNqH4TqBmICRW21fYwjo/gFF9jpTgemCiCHKiTXDT3iRg0TQuZDx6dK11uxFljzi08VIMdLWK2j7SiTDnD4TrNYusQ/xQYRZkyMuzIzNLhdnCo4YRS3KqARBLgbViV7yvBGh808ger/IWCDRPG+m9hRpQyuVSV2nvuWX1dJpKAMQnJnlis/o03z8I9tEELp3+6g1Vn+OaXSnzfvw6iHumYh4BncaZOFNLYQOEudOGy+EQnuXtIkVcpMi/Pt/9w6uVaqMzmf0MtAmhAHX4qNDDsNf5fT6T7ZGdGEf4FuqrLC1Qr/4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2 Dec 2026, at 15:00, Elkin Cruz wrote:

> insert_pmd() and insert_pud() currently check only that addr lies within
> [vma->vm_start, vma->vm_end), without verifying that the full PMD or PUD
> mapping fits below vma->vm_end.
>
> All current in-tree callers already validate VMA end alignment/bounds,
> so no existing user triggers this. Harden both helpers defensively by
> requiring addr + HPAGE_PMD_SIZE <= vma->vm_end in insert_pmd() and
> addr + HPAGE_PUD_SIZE <= vma->vm_end in insert_pud().
>
> Signed-off-by: Elkin Cruz <elkin@google.com>
> ---
>
> Changes in v2:
> - Simplify checks to addr + HPAGE_{PMD,PUD}_SIZE > vma->vm_end
>   (per David Hildenbrand).
>
> v1: https://lore.kernel.org/r/20261125221911.1425213-1-elkin@google.com
>
> This came up from a new Clang static analysis check for kernel bug
> classes. The fix is entirely a hardenning change :).
>
> Thanks,
> Elkin
>
>  mm/huge_memory.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
LGTM.

Reviewed-by: Zi Yan <ziy@nvidia.com>


Best Regards,
Yan, Zi

