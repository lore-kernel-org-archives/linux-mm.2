Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 59668606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 22:10:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=g5wSbkPF
Received: by kanga.kvack.org (Postfix)
	id 452256B05B7; Tue, 15 Dec 2026 17:10:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 402516B05BC; Tue, 15 Dec 2026 17:10:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2CB546B05BD; Tue, 15 Dec 2026 17:10:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id DA65C6B05B7
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 17:10:12 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 2878440857
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 22:10:12 +0000 (UTC)
X-FDA: 85547611464.09.9D50699
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011012.outbound.protection.outlook.com [52.101.57.12])
	by imf15.hostedemail.com (Postfix) with ESMTP id 278F2A000C
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 22:10:08 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=g5wSbkPF;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf15.hostedemail.com: domain of ziy@nvidia.com designates 52.101.57.12 as permitted sender) smtp.mailfrom=ziy@nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797372609;
	b=RwXN0GQVyw2kmpJ3dRDU9OMkeqJMsY+ZYpYQrT5aeoYBpbO/x4kGE1CerbCEuMQuUlgwxc
	0ym6d+RGFScZZ2lLBPLoteXlglfb2kIW8qRlzubkEOB0diOTWV/x+OHG78OOQgIfZc1d2H
	f7noyydol+Wq+DpKaml9xKXNdsCySRY=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797372609;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9CxWIirzj/ciaKCIli75dAJkl1mhD0xXBOK4pqBdQV8=;
	b=3roQ5yYS1xzKg4ufmceT3jPxZAcfROMsZTTvy9BhMUBplUgidd0GEzBo7JI/dgiwVKxiZj
	03cAXTToLWbGmuqYA0Dmyz2DnY3UCkmrN2xQXKBDA/XjrGawcG2ApMNHVZED2hjO0sDBwJ
	WJF48oxNhrEY4RfQAAAaOUaf6LL6o8A=
ARC-Authentication-Results: i=2;
	imf15.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=g5wSbkPF;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf15.hostedemail.com: domain of ziy@nvidia.com designates 52.101.57.12 as permitted sender) smtp.mailfrom=ziy@nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=t9ktscqvxBKJcib7VXKFOegm8iSRsGYPV5ctNfz4wh37LXEYnX26++4xUQbn/iROcs/DLk8Z1L7qQXLIeifH/9vXGya1VKRNgVAyQQ5wIh4qCFO/5bKvfPZemej6/bzelKJoNuYii+Yo8aIrAKejwQBat1VhfnMxDNR7WHpaf5JohesaSAkO73a8qctXX220gb8ppWfrjn4/kx5gdqBGQHlLnvoukR+JGcr1PZhZgdUITBxhckd9RgJn7YsaqWlcw/KWf3ewtkDTY9BPP92HaGoYx2DbpcCHULrut6/GqGV/lu1BTOLUIVRf1GaaT4PRhSmIXyqJfaMirTobyEryCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9CxWIirzj/ciaKCIli75dAJkl1mhD0xXBOK4pqBdQV8=;
 b=APuPhcX8oSyj71eReBtJgt+wph7dzeTJrP/pOdIxeuFYkuzax+9S39+j1g6QgwxpOO9Bv2jbwgZwVfiW8YEU/OLmIV+KaBW1aDGldjSfT4z00E51DC0bf6bLi/WGpelQ/LOjrI+fTNeMlNuvl3SXbgoDhPmMxM1V4kUcwHo9BgsUqIYeFEVUhljgLbJCmNOnDII0IGeKvy82qOp/IvHSnk+m6VtNGCV0paBejjjLEQni5YFi1jsVHT9f9wDY5qM+3lZH4uJCt5G/bTNoItKCNEeCcJ2THedJoIU8Z/PlPcciByDXbOcq7N+GKGMwCCh+KQ4hu9jSAoBcx4yNaD6w7g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9CxWIirzj/ciaKCIli75dAJkl1mhD0xXBOK4pqBdQV8=;
 b=g5wSbkPFn0SGsHD2G8NTKyBLk63zp5Yc56WCENlf2sXw/YBhLdXb99J+o7GFsSIivcPvASeVb/cupoF+nmqlHoJ8qrHjCR+WrEZA/Iq9pWs/yIuigL6fPjoP9PBJQBSN8syNTVjlg+oW0TOAAZCUZk3ccxsyg4MK/HpII/RweWOTDUFYIZO7Qo4iryfnr+tY35ONel/pua+SWHfOAwPAglavmfsoKNj7akAP0N67ikrRMwn4+V2Y73haF/K5I6KGCBuZatnbBxOhKVphlS/vJQ8jISztbjYUlaXDsy+t+nO9VkoW2kX9pCK9Xkdo/a4HnlIQ831ENF6EmjGNI52NUA==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by CY1PR12MB9675.namprd12.prod.outlook.com (2603:10b6:930:105::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 22:10:03 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%4]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 22:10:03 +0000
From: Zi Yan <ziy@nvidia.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Kairui Song <kasong@tencent.com>,
 Yeoreum Yun <yeoreum.yun@arm.com>, linux-mm@kvack.org,
 Linus Torvalds <torvalds@linux-foundation.org>,
 Chris Mason <mason@kernel.org>
Subject: Re: [PATCH] mm/huge_memory: fix oops when splitting folio while
 migration frees it
Date: Tue, 15 Dec 2026 17:10:00 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <CC8E6726-9070-4875-B26A-30573A1CA420@nvidia.com>
In-Reply-To: <20261215-thp-split-unused-v1-1-f5e33a802162@kernel.org>
References: <20261215-thp-split-unused-v1-1-f5e33a802162@kernel.org>
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable
X-MS-Reactions: disallow
X-ClientProxiedBy: BN9PR03CA0875.namprd03.prod.outlook.com
 (2603:10b6:408:13c::10) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|CY1PR12MB9675:EE_
X-MS-Office365-Filtering-Correlation-Id: 5f659fe6-0178-401e-5751-08df5af82ad5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|1800799024|7416014|366016|56012099006|11063799006|6133799003|18002099003|22082099003|261026121527099003|261021121427099003|261021123027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	gb0fCTUcuW9NP3yHUDBr0CFDqoJEKVREWvp3iEkqf1fkuCWhvu2leRk74DerQtQt8HCgXf2HtVKZpbBEqqM9G3WYbB9Zga0S2ynApSDu1nhxrP5NSWXX9+qifQbb557Wi2lvPo9/xsHRXGy8uUTKXm0SITwzNv7Kdfa4UoKqGabANgzPXWEVVqJFZbcjIHZxFCGW1Fl12nHYcMlWSkY8MqBWa+13MZdsk7L3cjLdqxfWbjingsfmtONicKaVbKI3ot1qk0hbyM83P+My09ee/ZVHevN9pk8cMj/eNSfLspv0Nk+nj3UZCw62rRl0vsYGoTcHV2iURNFghvDD18kv7L05M8W412Uyo9xl+cRGeuIqnzBRahFjmhoJ8BzIMX36YpWa1le3QK0iiQj0C7Bf0vvnMQqcU/6A81iBU0LfUTpkCTDYc+dkE4N7SJb9KhFrDlmjcZBRqXAegxaNuMwYHIfifSplSnbM2KcwBP8QcrxCzkRGtMuqGstbvANIkNhR1r4TjHNkIN0GEJ+9IBHRLUXO4QibeON3/5XCIVtot3ta/nXz1DsqBudwch9+tprEgNxWAu2Gk9pwf8YtMaikHRj6+rvgoqzeSRzx3CiWbe45bhplT34yF00FcLTHVHNAK4Mba78BNoyux8hyPX2FTAPMRMQ8yL80bUsBU2s1OiM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(7416014)(366016)(56012099006)(11063799006)(6133799003)(18002099003)(22082099003)(261026121527099003)(261021121427099003)(261021123027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ulK+bvcSnwId5xiOc6PCPxWrHk9krfC1KKTcf/Sw3rTQgwRCyH5PIjIbPXFE?=
 =?us-ascii?Q?5oBIKayzK7zb0ENqq9YcIssCz+zvovdwEEkzloPBiGxCaJ06gTokO2r9UwF3?=
 =?us-ascii?Q?ieVr8dh+yQJJT7sCZ20zRfPn5AgqsjA1oFtM5zT55HsS0bkd0M9tJdmctdgz?=
 =?us-ascii?Q?nLuoN9KklmZR6Ub+dJnAbiXXkeLWDLe7ywZ0EZkZPPK97bSH1BFt8cKYEQKf?=
 =?us-ascii?Q?VxP69v/OFiVD3ok8NCpqhZAf/CA4D+oVfeFKxVeqsSKbVdje3jjHmVF18Yd4?=
 =?us-ascii?Q?hnDmzcmjiNkJldKQ2RBAzK1igUEvE5EPjw9c0n1TqlfXW7cbT5kOHhY8iSLK?=
 =?us-ascii?Q?NwNhS3ErTovDRfVJ6vX1ki7LuYC9J1+CDMPe7RMQfziGuBflJAwaRihBivbK?=
 =?us-ascii?Q?Iw3ECgZogiBySE8Vo9VdOpPjPou11aSoE3dV09D2SPba2Vq0ZOVcNYQ0IQoY?=
 =?us-ascii?Q?gTlt61AAyZz36J7xjD0Pms6RjrmdcTIqzjC7ZvZPetxL++f+yXB8MTQzvbOi?=
 =?us-ascii?Q?ZZ/EGGmzGxn+EE1AuOA4qunObtleFtdU6MFiSug+/dHVsj7XZ2+Oxnm50MWY?=
 =?us-ascii?Q?VRsbc27CCmLFeSID9VN9C3FKjW7gQ9n5vD/+iVETSCNhZnNOYcttAa3WKClQ?=
 =?us-ascii?Q?rMdb6b0HhdfiE9UtFXATwFdjuQQG2DJcf3X29iNDIOQXHgke43JQlIbTgvxO?=
 =?us-ascii?Q?gK/WkCFulLiKvt0ZH6+7JHq+iemSUtzxj4WzOxW4mYBol4W6JuSIdObNu5m/?=
 =?us-ascii?Q?eJQqvdIGFMdQPr75ujEgSdoQnivRRPsDIiMsu+A32TZ2qSmvPLeG3cL/9Y0i?=
 =?us-ascii?Q?I0HIbot7Dr5oGHm0FUl26zH/yLC9SNL4befgZwl9GgjJFaT2ZUmfuwvNLasg?=
 =?us-ascii?Q?O7qXwgUeYCiMKo/Q4VyxiyHCJR47cDQKnMbuxLvcOmkFZzx/+6T3mqSzPiYQ?=
 =?us-ascii?Q?+LEPOyAPmQMB6yueCa7QFtU6QdW4I8MyJ1oTOQQieKHJZyCcs4D2Y8kzpLah?=
 =?us-ascii?Q?vGzoai4fbO7cllC+dUaiwB4Kh8H9bYUBow1OyAKer9zmKt2xfRWHXeduGDzu?=
 =?us-ascii?Q?EODtz12vYP4iEceGmCEZT9QbDtGWTirEXohBHkRc9VfQLwDIhSAMQp/hirwL?=
 =?us-ascii?Q?bcinp1MvAGkv76SaS/Ne8rHrvGFbxhxbv33xpzqKW+gbJh/VefxABf4UfUjq?=
 =?us-ascii?Q?Xtl3h9UikYG9qOoTByEZF9Kqfnsr+GpTSgl3661wgyxAJhFPNvQAyveZKksL?=
 =?us-ascii?Q?OFIQWyTOPHSZFODSK8eVbMt+oxYrcD10L8z+2UtlgAGXFLjarldgphuDX4yY?=
 =?us-ascii?Q?TkKPQoqww1pBHTK7kHbc3FSP8CUS3Ym63Fo7zTD25ytWZd1vr3jNyxIT/Rcf?=
 =?us-ascii?Q?XO2gvxf7C6lmgMIlQtb7N0iCyOQZDd5JCptBRiC0le92SRiH6a7Z8bV6mfim?=
 =?us-ascii?Q?RuiPpHN6+3pe6V7AnwB75Mw2OoHIyc25yDM1qRzOfYiacPFJCUZK9i39VQ5w?=
 =?us-ascii?Q?+Xv69hXLQERsqMopqxjyqqaDWRmnWEjmbpsOtasfqrffKt/9kawSgiAQzZOD?=
 =?us-ascii?Q?Fy0yKh2+B5V49SWHaDo/xcrV+hflXpgZWCXlhaF9cH1ckUsdY2pFu7HI2o8D?=
 =?us-ascii?Q?kJ5teaK0lb1CcqQyEE5eFKFW5bwFVAHYEFe49ZAETRrgtBpvAZxdukE+1rfP?=
 =?us-ascii?Q?QZfnbhGX0ZAj+nVxNR95VkSdLsF6TZFMuys7rpo8rHF3AFk+?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5f659fe6-0178-401e-5751-08df5af82ad5
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 22:10:03.2795
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /gne1yV5NIyGCmtn5qhaSNuRBlBu6Bk/k9NZDaGeSEqPa4ZmPFPyYWvxli/K+l0A
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY1PR12MB9675
X-Stat-Signature: ortdzmpuaichc8yfuffdb5uam9rbf8hb
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 278F2A000C
X-Rspamd-Server: rspam07
X-HE-Tag: 1797372608-77798
X-HE-Meta: U2FsdGVkX189V7JyWMs9KzpEu5I7q+24aPb4S+wYsEo0+EWS4GgKWRARH6PJ739eGovtZ/P3hDlmhQ8jWU9PNBq8jDUbE/CxnZb7+18kUCWeDZG/8KMLeuwQmZROy//2/myhfKLbeW/2qVvW6XMOI6cHjyKQfZ5uPkTm7YAgBiXIQAjz1YkiNDTV1UOYv3Zo0Bre8+GEVuEA1R8SBIMw63sHpJBAOkBKmzTeFWI82b9bSbA47K0IycKkxAWpuRCKMEkXcU8rDymoCrwmf6QA9GCFJGtm+pN7SKct/dvMA1f6fzwR8hMzt4rMHDUFehVZpPc7YPdEepHIfoLm5juWBschvJ/JQof44sZvJzZQQu/yb4ddPLIp8/RTRQAQWH1wvlgDgmwJNgSriWZ6HHdWbxEDWbCQGgMU82D5OKWBC7SoZtVhxCf+ggUDCkhRB8polSGW8VyXmGGrATqEehiZXzWU0dYeRvnnQjHk/TczJGZHAnCJsGVMvdsMseDc3k52fHHuiRxNeM/Btmj5eYjdElvt2+QeKogqBvhJzpB9vdG+CKd7K1fum38AhUgUNxxE1zab/uWqpBzGqaeaBLrlq1kpWHKLoISbsQf+L/btoGFNDe/oUIb+YmZ6YZdXSvnZsmnXEhcRxgA14qC4+5UxonkMZxInf2LxXhpohoWewUxhbaGRw2ZGbPMm2+ydREZLMwvgyQIdKFM6Wa952NzBQcy5ZwKuN5IvNMv/P1WbclCwQhDmAx8WBRM3xXOffX6W8UJuqD23sA4NOQeBsOHxqpvCRXKcXcpoUEnwgv806J/leibx7vW8/VY02vW3CzTavxJxH4VE4Uyg9APHJLCyJsltMyWni2aUfEsm4OEE8jJvw+upDyxM+nOlwIhRHH72CgFeSXz9eVd3JHlIqci8bhxl+vnEuXaV1hjaG+x/JPvvjkFVGUFnKIWuxAxkRQlOJpl/RLczXtJ5ohA99Xn
 32P0sNGe
 fm09WpFvssN2SWAodKvkdKy0moP5L4ncts6etVXI8cP4HFM5CSQykrxJEfyRYnOG/9O1diHJE58gcqYrAKVSi+7wcnCmhPJG7ov6+tCgNXA+oTRT2n2R28EyfYNiKzCduPFKfkBDRMV9gL6gwPzhGkpxKbYyd12TuJegVoIUzhBPR8q8k7jtTYk5JA0sx5SUXrEzFPrlxuOHnE3YoGa3C/A4pU5BWgpiLRkNY6FA6RMAz89vu9E9BpnE6h+U2h9XqoYPw3nuUUnamxGqPd1ymEHtZpmKY85syZvAeWGqO1yzWSxky/2mI5h+cFWyl/00PyuaegcW5MOM0PGLbuwd7TeHvjsTwSrWE/Ssi6v1wJSX5ckZE/7JnWKsOQKcfHlr0vG9+OEXDaW0l/yAT3QmUR0iHig4nqPrZdE+HjDvfDYJ2OOQjTaKTSDTrwQUSSKhX18AADToLZfwE1rVv2OzxnfbgSrqyFSTrTLnTY5DgMoNGOvYkjuO6gBxqyb2Ve7broXERDhT6Sfd1GHcMNDa9tfiYxPB9EE+KXDrKYF8l6+ZFzcyBRMOB6tp1kwcyBDDXG8pD9sAZfjDM8kbQZvBs9eVm3DKPsQcMDRPNH9Nn/1BYHq9U6pHnQ6UaNHucP/5RmD+ctWvftj23NRtNjOAh2doY8xSjPbcl9029PAXRS95gwIlypk90pas09paDhId4vlzBgJQukSReDdH/qsaSdjPFqXH4l4I+aSSFwZ1gazm/k0BNteoX0rWfyyJU24plcq+D3vPUSCUbK/Gm9bpANvaTqA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 15 Dec 2026, at 17:04, David Hildenbrand (Arm) wrote:

> The deferred split shrinker can race with migration of an unmapped
> anonymous THP that is about to be freed and trigger an oops.
>
> Migration will skip anon folios with a refcount of 1: when they just
> got unmapped by their user and are about to get freed.
>
> However, a THP stays on the deferred split queue when it's isolated for=

> migration, unless migration manages to split it. If migration races wit=
h
> concurrent unmap (e.g., MADV_DONTNEED) that would free the folio, migra=
tion
> sees a refcount of 1, and drops the THP without putting it back on the =
LRU.
>
> If the shrinker grabs the THP at the wrong time, it can end up splittin=
g
> the THP that is no longer on the LRU:
>
>   migrate_pages_batch()         deferred_split_scan()
>     folio_ref_count() =3D=3D 1
>                                   folio_try_get()
>     list_del(&folio->lru)
>     migrate_folio_done()
>       folio_put() // 2 -> 1
>                                   split_folio()
>                                     folio_ref_freeze() // succeeds
>                                     lru_add_split_folio()
>                                       // oops on poisoned folio->lru
>
> This race was possible before commit fea0f0ed65e8 ("mm/huge_memory: mov=
e
> anon_vma handling into the anon split helper"), but harmless, as we did=
n't
> allow splitting unmapped anonymous THPs before that.
>
> Let's fix it by refusing to split folios that are about to get freed,
> which doesn't make sense in any case.
>
> Fixes: fea0f0ed65e8 ("mm/huge_memory: move anon_vma handling into the a=
non split helper")
> Reported-by: Chris Mason <mason@kernel.org>
> Closes: https://lore.kernel.org/r/20261215141331.35341-1-mason@kernel.o=
rg
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
> Hi,
>
> this is a hotfix for 7.4. I expect Linus to pick this directly.
>
> Zi gave it a quick review (no tag) and Chris gave it a quick test
> (no tag). I ran some THP selftests without surprises.
> ---
>  mm/huge_memory.c | 6 ++++++
>  1 file changed, 6 insertions(+)
>
LGTM.

Reviewed-by: Zi Yan <ziy@nvidia.com>

Best Regards,
Yan, Zi

