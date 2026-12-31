Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 91A0F606A683
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 15:13:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=GlN6//m/
Received: by kanga.kvack.org (Postfix)
	id 8F5146B05B2; Thu, 31 Dec 2026 10:13:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8A5906B05B3; Thu, 31 Dec 2026 10:13:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 76D666B05B4; Thu, 31 Dec 2026 10:13:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E2B0B6B05B2
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 10:13:56 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id E18C780D0C
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 15:13:54 +0000 (UTC)
X-FDA: 85604623188.18.1C9D66E
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010010.outbound.protection.outlook.com [40.93.198.10])
	by imf26.hostedemail.com (Postfix) with ESMTP id EA86A14000F
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 15:13:51 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b="GlN6//m/";
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf26.hostedemail.com: domain of ziy@nvidia.com designates 40.93.198.10 as permitted sender) smtp.mailfrom=ziy@nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798730032;
	b=uGfRHaW804dYx/W6rfhoBetttJBqP39hGYAcoWaYh4bNUCYTT4IMUlLwa/EXyQuOw9us/Z
	++bHqLGWTzQguWE6OVpJMEu/ySUnuuzjf78W23UHsHG/gowPBoQ33NEPfyW/M6Ky56Ya6c
	sqJAf6L5BTzDOOeFsuFveR6e2d1z86g=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798730032;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IZepr0hm0PvdRYHSwm9ebO1TTNQf6gkMoUYrPV+ohG0=;
	b=5Wg7aotIXYRtZ3vV5ZQVJ7LMUokfE5SmacrzRU+Om/U5bE8fvePcWW0mycQRCwhnqUSyQ/
	7YgvWcV4R1dUuQv2R8KsH4+fUetfnOkWL/JRPLLllV7Vpksm4HadzBnOns+risx5w4a2hX
	w9KqpcoWWblXEUDV7CUsuqSIxugCiYY=
ARC-Authentication-Results: i=2;
	imf26.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b="GlN6//m/";
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf26.hostedemail.com: domain of ziy@nvidia.com designates 40.93.198.10 as permitted sender) smtp.mailfrom=ziy@nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=X0ApMMVhiTQjKrHDUNPugP/yyBcFayhmPSRstE57OYp0PBNoySMNu3a6LZ8SV0MK1/YYobHHdWgoJet1yenpKM7muhn4tNkM11Qt1FOJNHTPUSEOjtJWL12o1GYRANR9rFZigHgw0xO93IpHxgWrRegOC5V5jnJK2I1UAbHn4aTnvJfi6KnA8hnIAx9JYxcC/RRjj/FNQy8QcuO+vVp4g9FggWLf+WDEnHfMN7RPNTfDmpvDPk7kPXgI3ERV/Vc4j/A/yC6bW3dRTJRvtHjZ0RZfNsSMy2Ny5P6W3WJOj20tWXQMGO5WwQ1txqVZoNCOHsy3YNWfoq3crZpx5bZz+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IZepr0hm0PvdRYHSwm9ebO1TTNQf6gkMoUYrPV+ohG0=;
 b=hrZyPqOZ/eC+Gw0CKUVyamutlY0PrCz5DbBoInto2f/FqsuUAEu0WsjLExvzx6C1dvQXkNsI25yFqGs9XZWWBMTcd49kPA3JZR5fLnh4cSdpSOwYO1PaEjZtkbn6MMzgtizisuM3SvVGBgF3D4t/38+BfzE+vZhXIo8v8fFOD99SDlyZJGj2JY/lDRwHi5E0mPORQaI2bOWvad78r9j8AtJMa94AHy1tF2H+2YMG0yASH90SEVsMlrjtbL72sqExkAk3aGOudxiSnUy9CqewH7IQHpYAA52iiAbbsjg+oP+J5ZyNpjLJUnco3NLT78XYMA2qJIXeLZKHPesTBzrDIA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IZepr0hm0PvdRYHSwm9ebO1TTNQf6gkMoUYrPV+ohG0=;
 b=GlN6//m/1iyKQQNgecJ3J7MMWY9FMynXli7uY0d8HhGvqe3K4CnD9ZmsAGdQOm3egnPyIt15ssnq6KK2/FTuJJnRt3GePTqwlKhHNjJDQZYUqaHNtCGBtzO4zC1w7vlIPGVA03f6KDgnk4dtqGsOO0Vi/J5VN1KB8VOdMwqANZujGIrMtFvGZJLDhI2aD8cEArqxC/0j/w5CaX7TweJ1nbU0ajQPusk7Uc9TqlH5azeQMyYY5Z7L7oI/p4a1lVCjG5ggPviMDVF7ibcvv5Zme0sbDH2SW6pRrLTczpZbD/Yi3ExA6D7upNHp/8w5WlNRs5nB9ZpqYX1Fzi0tS6kGog==
Received: from DS7PR12MB8371.namprd12.prod.outlook.com (2603:10b6:8:e9::18) by
 SA3PR12MB121967.namprd12.prod.outlook.com (2603:10b6:806:58a::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 15:13:45 +0000
Received: from DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a]) by DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a%3]) with mapi id 15.21.0779.008; Thu, 31 Dec 2026
 15:13:45 +0000
From: Zi Yan <ziy@nvidia.com>
To: Muchun Song <songmuchun@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, Harry Yoo <harry@kernel.org>,
 Alexander Potapenko <glider@google.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, muchun.song@linux.dev
Subject: Re: [PATCH] mm/page_ext: skip kmemleak tracking for early sections
Date: Thu, 31 Dec 2026 10:13:42 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <E7DA7E0B-EE72-44D2-9B55-D2E860C2EBFF@nvidia.com>
In-Reply-To: <20261213103641.857677-1-songmuchun@bytedance.com>
References: <20261213103641.857677-1-songmuchun@bytedance.com>
Content-Type: text/plain
X-MS-Reactions: disallow
X-ClientProxiedBy: BL1P222CA0030.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:208:2c7::35) To DS7PR12MB8371.namprd12.prod.outlook.com
 (2603:10b6:8:e9::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR12MB8371:EE_|SA3PR12MB121967:EE_
X-MS-Office365-Filtering-Correlation-Id: 5ecba353-b3ae-4100-b8b5-08df6750a97f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|7416014|1800799024|376014|261223233116899003|18002099003|22082099003|10067099003|261021123027099003|261021121427099003|261102124527099003|261102123227099003|261022075727099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	rKJPnbNZl6INgR/f1XrCkET6q2O6Zpn9w9oiZKaPzE4eOfqMRyAKKLJ5BkSlxI9ZvVxawXkmnh7piIr+HG9kaIs97Vvm2iX6cniOA4WsbAkbo09VFpSZkhPYatq+jZK1TjjzvPnp5xbwbHy6Y4bvuTx/Fn4G5WpC2T9doeOxdHbhihC611eJqkAx33fSNUCjZEx5ECOPfi4Iop9p3uI004FGWttw2dPESMe41DHUa6WE6eFdcgy7ysevG0xWagn+OhPHrOMBJbc4PeFZnBmLpuQukv8WsVSWFNwtRSELOorkWpdaWmyDi9RugqC9gwnMKIwxBBGKRqzXoWe73pYF4F2M81rMU0ys/O5LAtS2Rqys0LSwZfuo4CHRnY3mUTD5z/9Fb11XeHrZZE40luoE4ygtA1WuBDBWiOEzbd29xS94sbbuEayukbPHKG+VK9mLupcM3XGuJVFi0CZUpplLNc1F3OkA1ApsWihf8iel9G9aNnNWHw9Y++/p4928QhEs8/Sr7MVnMi13keu0G+FShLlUu1nFa2xKBoMw4g+dxi8REEq28f7ncrxn+pFLkqBMbIia/vw1OUPkxTpQktOTYQf0AVBER+77Yh1nKFWVc1562XTFo7Af2XjvBb39M/lxbKWzNbQxImD/8vChd4HaomOjc6HeV+Y6Pi4n0Nog2KI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB8371.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(7416014)(1800799024)(376014)(261223233116899003)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021121427099003)(261102124527099003)(261102123227099003)(261022075727099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Em9LwJnq3A6QBaOOlTiOrbN66UNwPdms+Gew0UBVzYWMgt+jWZwmXf4ii/9A?=
 =?us-ascii?Q?h3915i2HTRZLtColaBJxWH5gtn6PD7/5e3HVOD8SGuBtEN/0N4ddZksfA4Ex?=
 =?us-ascii?Q?C/7I2+QX7jQ9yvgRxbKKBBlafMdhoA38vK0a3TkkoFy0zlOy7MiI1HfOnYo5?=
 =?us-ascii?Q?VcvJdoWAz24PIjMIl+2tNxDDAi09a6M7ZKHgbwDOChY5dreYEPvc4F+TqIVx?=
 =?us-ascii?Q?jVuQzZfReQKFpdhpZVmACBjZljc8+PlyBVJMbx9/C14p4Al7d++D65kbGfgl?=
 =?us-ascii?Q?GdNHoXVtHE2wF4HDLprUtMBUXR4dqIpYuw2tctcmJyt4ewZ19FM3RxoT9tJH?=
 =?us-ascii?Q?ySUeQAcgAj1TfwtAz1sgabGnyctE8VKFrSKnFxhjRqlensfl54guaDw+UYUF?=
 =?us-ascii?Q?mk3WBRJS4WZv7oydbBWg5eBJUYZZlPllMpcWT/J6GvoCT3IseGIf2fTQGBfx?=
 =?us-ascii?Q?T4zIV0G7MSWXdrozAJjAIsWT1a9BfQGRjg4XO8JgWwSqKsFwVNmsag8QwMdN?=
 =?us-ascii?Q?ZaRw7CTsHk7+Kk70Vi91b8/FBwI/vZONV677ths6XcbtruD+JHB7kl26IbFP?=
 =?us-ascii?Q?AKuIrhfWZUW00WK07DnYAqypWHUDxnBg/otHHagbTs3NvlSUc0MxOUl0m/w+?=
 =?us-ascii?Q?dQV8IrEf+6/Wvc12B6Gali2Q78X8P0OMQ2YBctgbTv5XvkJ+jzYLYe4iQF1G?=
 =?us-ascii?Q?3Js+lvvLxMdS5de0+4/v3tbjKf/5Ux3Frl3zab3HUpQLcT+u54rokQgQzcBT?=
 =?us-ascii?Q?Fh0JDwDZ76rfLkKKte/LqD7HKwgsFruaXF0LDlqRgW3jMibe7g7oY5NZ3Wka?=
 =?us-ascii?Q?+VkdxdI1705tNOLpu4oHRZiOQBhEAFbxmJZBx0P3hHwNRwOZR0ZAOxNZTAIo?=
 =?us-ascii?Q?2jQRZple1jDt7ooVYNsgbDKagY6RJMZA81rcCv2f+h6EhXAJm9h0Utv1gesW?=
 =?us-ascii?Q?nZjSSmoM5bydSUqYMfHDPoxm1beQNcvi3VlT4nabImRXAymhQo6vqBW+Aefn?=
 =?us-ascii?Q?8cQpqhFEKg5FILhn6WsUep4VT6pm2CBwir2TItnrRibXYDR4fe9geVZsZUFQ?=
 =?us-ascii?Q?F34sroIhiPCUSZHq0gRFCUoMASTcF1zw5UeUGZzaxDbZHnS5FmU71Ogb093v?=
 =?us-ascii?Q?i99BjoJExOacpcQM4m1MznJqYne782j+UxYyYunpmc5Erda5A7BeiRHXPmh/?=
 =?us-ascii?Q?FT6tEsSIbMEiU+7dRk4UO/Mhqwg/VZY73Rejb2Rvpj+opAp6exPM6QocBX2m?=
 =?us-ascii?Q?tsL0SsgCpexTfoIw8sxKlSerWIlo146vWOP2A+WZy1K2pYawkYf/P/T8abBY?=
 =?us-ascii?Q?bF+abAxyk3HsNGo0lxxNj/kaGNXhfpruvyie8LOJ6IUZpYQad+5h8D27aDs+?=
 =?us-ascii?Q?pT31Ee0EeX5lIckRjETFHqxBn/J6YArzkS9s81c/0ghL1AzDbLGKKUthG4B/?=
 =?us-ascii?Q?ctMRF69qDy8HjDvKJvA8DKC/hLGChsnezFqcK/nHC+wYLkJF63ULf8AUGylz?=
 =?us-ascii?Q?atehe5inVYsZysYIDwG3tz9Jb3Qg3SFEbr4Q4xbWUpTfKaSjAAjEVFMuJuQs?=
 =?us-ascii?Q?RvdCb/7JN8jkVsuFklULxEd7UUn73rBmUk31wUriDwPSEyMPkr66oi9XiGHt?=
 =?us-ascii?Q?HoQ9VDhiML2pdtpTalFgW7s+IYV8rsbBEiTjfaYYnD1wQ+EBH7EDn4PtZ3j+?=
 =?us-ascii?Q?HsJeiDiuPajcmx/O1mHVlWWxWAI9AhQFemc+0117XEyyMYB3?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5ecba353-b3ae-4100-b8b5-08df6750a97f
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB8371.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 15:13:45.0172
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cYuLNXixPQtXKDTb4ZnTZtSb4h8t214l4oANhOntUMAfwGZUBge3vmeRpb1zjYQj
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB121967
X-Stat-Signature: dz3n84jtmoaft6yj5sw7wga6gyymk6ir
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: EA86A14000F
X-Rspamd-Server: rspam07
X-HE-Tag: 1798730031-933443
X-HE-Meta: U2FsdGVkX1+N6RTtKM+mPTF7XC2w4ktdd7yS+wRWf9Q6IcDhSx6FmyyGCLcqHp/jryrHufOOf1leIwSd8SETU5mq3gXoI85Tef+5+/WM2WrV2WG0n9uMRcAQa+/fMr30EbZ+XMRGpO/KndxDAtMH1BItNDX11fcczuF6aaQaNyCCbZ6BVQwhcHmE7MixW1KeQ4SRAvQkbJzF25AD+S7EtebBHUa0hw9rMigr7XZ04U/JyZ9ZGcBzA/KqK8TdBnMWkL0Umg+sFpyBVmeIYiJ9ILLYs/Eo4EW+CWy2De3ROWCppR+n5zbWZm6BPbERvSsaj0CeEuN0qpoNWRto17OqK5Vnen1D+cT2qMoqs9E5hzfe6FR2Ij6mpZUsCuTrLuoDm2rBBFMS7g8TNSBWGSJA2Sd1yDFloYDwoFLH7vDcepTA8qe95FQGkpIfnt/GOnGr82I45BKoP6jrs2BCZJ34mtRumBBxE1ltV2r6rN+cNe3erKhOg5Gtrs+AKa2ESI7Gap5ocYAuHdPpH92fM/QLpYsijqy/uoVy1cWvpadjnbFbY/8sFUVcdZEVs07dsqDYyYpzbyP9Rqwq1FufmlSbkhdvEXNJJhNoQj04eUIven2Gy19f/gP6jSjENfmrYXIymBuspOpRC73cv6Kr4OyimoqokUkPsM7Uun98rUEFVjAGJ/g4LCf3a25q8gwMl4Ta/SJWS5L20Rf3J5Z+/uhvUNs3QlsaNnsxXj2fcvONymRI//yrxtskD0jEea2rL2Nib39FFqkyVCfKJVe5FIbVzRysS7OWM0FiBwdWCuoJHiaD1eF1tB1luLqu+UDgAXxeSEULRUkf/BVAUviTkv3dJiSg25APU6yCcHmBJVvGPo2Ja+KNyVUpIZswJyZRDsF3crVjwWad+9HFOnxFzrZZEOb7YLz+M9+72lANdj0uF0sXQPQr7uTVoX194xxJVjAQAtTrJgJgrHRwM44NUzh
 SOYA1Sv3
 liVc8bU5/UyYu83WGncxjEc3cE7huGCR7uC3bZJ1Oat/U0cIT8+6RG0BsI2KuoFkF4iAimdYp931r9rqcKX5nJMdNUZQkBPqTLqcE2tShKneb7erKk5/jeoR7tKvNNhB2t4Iv5udJ7ifEJgbyYPacnCLWguzUPEWBtQvTqjnj7q1j6vvOM6G+fQA59hS4t3MjWR96ZcpmDY8K/0tPrqYI9XgZwK1wdeasT4jdWPkG7MhirSIDr2S5l0xABhURv1M85Qo41s7pf6L7dU3pAKbaeVsb4WEhjWrX5WP8o0cJn3TqqmnBbHIBUS9/NRfduANOt9C9Wew+Qykxb+8Akltl4cFnzekDqBUcyzlfeoYoIZ/91gpyJt49JUmmO4KKSOdiCPCe61l7646UdADONmfXJqBZFXuTDBUpZXjbkJ3jXigGxjU+SokjncA/7aPtaY3nYgP9EBt5Pelv60Du3qLymm9VcijYgeENGeidA6eO1YdTAFyiyDh+pv+LJ9TiK5yJPwsKDvwdMXQddR+R7FkXEh0AxJbvXXBY13pKVp5XLAPasiNLalpBtfWnRZacUjnSKtGfC+vTbU/lj+/fU/lrLD7CYLw4xJ5NTJVXVDFgL1iaZPAlKgueNg+Uee+pQ1Nn+d6poNtYII1fcSZJ9dHmMT66G1gCp2oGe75KtfMsZE98IIZ/90bIaJewEHVoo2Bh0W6z0HFiNIosVy2keIyHAOVF3haM4s9e88lWxuN0HsmosW0XZU3g24yraeZz9ZTkM1O8m5IkRqM11Pj7aYnYCsN23g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 13 Dec 2026, at 5:36, Muchun Song wrote:

> Boot-time SPARSEMEM page extensions are allocated from memblock before
> kmemleak_init().  memblock_alloc_try_nid() with MEMBLOCK_ALLOC_ACCESSIBLE
> registers each allocation with kmemleak, taking one entry from the static
> mem_pool (16000 entries by default).  One allocation is made per memory
> section, so a machine with about 2 TiB of RAM exhausts the pool and
> disables kmemleak permanently.
>
> Allocate these sections with MEMBLOCK_ALLOC_NOLEAKTRACE, matching
> memmap_alloc() in mm/mm_init.c, and drop the now unnecessary
> kmemleak_free_part_phys() from free_page_ext().  kmemleak_not_leak() is
> only needed for vmalloc-backed sections, because section->page_ext
> stores an offset pointer that kmemleak cannot associate with the
> allocation.
>
> Fixes: e662086a66a1 ("mm/page_ext: allocate page extensions early for SPARSEMEM")
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> ---
>  mm/page_ext.c | 19 ++++++++++---------
>  1 file changed, 10 insertions(+), 9 deletions(-)
>
Makes sense.

Acked-by: Zi Yan <ziy@nvidia.com>

Best Regards,
Yan, Zi

