Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 58EB1606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 21:17:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=AF0VUnFk
Received: by kanga.kvack.org (Postfix)
	id 7E8236B05B4; Wed,  9 Dec 2026 16:17:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7BEA86B05B5; Wed,  9 Dec 2026 16:17:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6AE436B05B6; Wed,  9 Dec 2026 16:17:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 06E426B05B4
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:17:43 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 96ADE80570
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:17:42 +0000 (UTC)
X-FDA: 85525706364.18.36C0136
Received: from CH1PR05CU001.outbound.protection.outlook.com (mail-northcentralusazon11010011.outbound.protection.outlook.com [52.101.193.11])
	by imf03.hostedemail.com (Postfix) with ESMTP id B8FE720003
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:17:39 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=AF0VUnFk;
	spf=pass (imf03.hostedemail.com: domain of ziy@nvidia.com designates 52.101.193.11 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796851059;
	b=h6b4P5HCkAAi1dGDrxXTjm4zIYkoMDyRKCe+4o6DSl0eBJDYj0xdHWPUn5iXMMqWTl3WM5
	l1OJJ/vHjD9m7rqCo3rRW9fuk6dCbcY8JeaeHKY16d28HpfMtJ1Fbt9wdZ0CtA0vjD1cWL
	2hv0SA7kr5PyXY7d21Mg/eQB1TqQCGA=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796851059;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ucwga7iCLX8ukMgGYKZ8H/kiKS3SFUxSgdTBdARuMuk=;
	b=eLdSYoKVefaXjUeq2lFVwbgLEWGzCHfun4Xe1rSAidCNZbTvbozKU9BQMx01nNwh+GJmWr
	x5nHpm07wSKXjIDBCF3PkIEg4CEnC4PyCbJ/pUC/bnjyF4A1MeRgyL2ZCmjOv//tCRDM7D
	jNxL4FKuQxtoXeBflPA12TEk/t4VmJA=
ARC-Authentication-Results: i=2;
	imf03.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=AF0VUnFk;
	spf=pass (imf03.hostedemail.com: domain of ziy@nvidia.com designates 52.101.193.11 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oMqnVJ5pKK/T25Ua19CCuwx49msbyLEhRMJtmQSjBAS0LOvWVJQTpcPOYvdeIhzph4W95gyCKKPDNTLhUgVU3tDvmdQSJGxTM9fnIY6gU2zWfyKiMM35yjfX55gIhia6LBEDipPQKnG4RQNrTr6ggaG7n4xA+EDtT24694JF/RD5UcccC3jBUuMc2MdgRKZMqBeScURDlJsTcbKmvyo/ubJsuy/zXSRA6MWoRkyhu7skv8g7Aicj84xAM5AQn3D5OljgSOnjZvDXFyI2Om8okr8SB9hAwdSDJQxl35IM/PedLhiUFvfj+xUhju+v403DuFLJg8JVy9CVOz5kSxfytQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ucwga7iCLX8ukMgGYKZ8H/kiKS3SFUxSgdTBdARuMuk=;
 b=p+2so0B5Hr8LDshmopkiV1tC2+P1AAXof3braTrt8k8o0YK5dxA08yUEggD2yLb1yjd1LgDnv/OjgT+m4Wr/9G7D3g4BQddw2xsld8GI3ilDobPHSy3Jt2UxgdxMoAhRFmIBmytfbalKW9C9MilIyRI1fKLDBcLPP8Ao2H+RkuU/WMVUDjajkIs1c63vn5wQ2cOJYwO4B4INsUb1I63qbiftZAUmmb+YUoFfNJgfEZUP4sju5ShoszG1i5+RK7L6/Fu+6GX9q6YChij2VXyrsj60QsYPg5K8da1RdPkJuI3GuEi82ptGVUHSqFB+C5f7+VHSivF+6Xxou4i/ndJhhg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ucwga7iCLX8ukMgGYKZ8H/kiKS3SFUxSgdTBdARuMuk=;
 b=AF0VUnFkYNfOqBIaYmi4Np7OqBBDBZqQblMc1upI33vDnTqTmGuJiVC2EEX12zCM3zpyMz2/lsHlaK6L+KI0UBPU3ID9OP0tYUhIMGBza/Nui1g5B3NhayD+mlxC8HOiQfhoiq9ms4D2qjsRNr5RnfSrMWfbMiT+cu50li+bZuIjebki1N+HLhIEzJfKFheSFMxgWbi7x14F/XZDBMihowrpZ1eh/Yym6/vj0ds+C/e8eHXG4qb02VANpRiUb6QWZRuh4IjUG8lZpH1tjR1N67UDyXv5ewKC+dlwfBRzA7bF0Qx/Lbcd/rV0ux6FwUODukzkGVH62cHbewiIQEHV3A==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by DS7PR12MB6214.namprd12.prod.outlook.com (2603:10b6:8:96::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 21:17:32 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%4]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 21:17:32 +0000
From: Zi Yan <ziy@nvidia.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Andrew Morton <akpm@linux-foundation.org>, Jan Kara <jack@suse.cz>,
 Kiryl Shutsemau <kas@kernel.org>, John Hubbard <jhubbard@nvidia.com>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Oscar Salvador <osalvador@suse.de>, linux-mm@kvack.org,
 linux-cxl@vger.kernel.org, Chris Mason <mason@kernel.org>,
 stable@vger.kernel.org
Subject: Re: [PATCH 2/4] mm/compaction: call set_page_refcounted() after
 preparing the new page
Date: Wed, 09 Dec 2026 16:17:30 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <5597DA2E-7C10-419B-BA31-9AD000CB2743@nvidia.com>
In-Reply-To: <20261209-set_page_refcounted-v1-2-9608eebc4f7d@kernel.org>
References: <20261209-set_page_refcounted-v1-0-9608eebc4f7d@kernel.org>
 <20261209-set_page_refcounted-v1-2-9608eebc4f7d@kernel.org>
Content-Type: text/plain
X-MS-Reactions: disallow
X-ClientProxiedBy: BN9PR03CA0102.namprd03.prod.outlook.com
 (2603:10b6:408:fd::17) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|DS7PR12MB6214:EE_
X-MS-Office365-Filtering-Correlation-Id: 7a92b102-e37e-44f2-bc4a-08df5639d699
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|18002099003|22082099003|56012099006|261021123027099003|261021121427099003|261026121527099003|10067099003|261102123227099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	crXTX7bnb2MYLvHQTX6YHTnQd2REUGHLabDUzq5ngzG5XOm6hFDIYPpnCMS6NBZgro1CCcc1DRMjTXGkChbJuHmc3UNSzR+X7y5LvQ2yDfxfDrtxDuM+mQfAxNmW+YTupRXy5kA7/UhlnTGUyQ3SieCgwilUe6X+mzBl5wbnnyg7i1ASV/0wCclUETVCIszMf7+LE/roFcRldTgMaQam/GQkkFBnDu6/O6ccP5KEcV1dwoytM/8WspLmIEiI4DUmllC8Cyanp3I/Kh1bmcs99CaMKGIrxBlhu1NHYxUTw0+7j0dDNTdpSKMsK2IDT1sHkmwIvdH/yRAtcYH/qg9Y5GHziHlf6ski8bUjD7YmrCjsJze7fIhI5OXs5JF59DxqKBi1/GcDWMoljUdukcVfzZcxrZt9hhO335QhBH41Ll1cRCK3gucO4VJxddWZ0p1cLBysws5XWktjlCPdSMWAxHYkcKK+OHpENbGG8/yisQVKRbN9vg9SvhIcunFiywCSOVihTBUlBOPo2x9YELfiNJ/qbeFdNvZUHMZ3PabWryO320g6NxtwdbivYb3CuX0mWa530lJZzabre0pB8SIQjDKtQzOlrJ0nOwpiEGFWUWZQXnhU2KQ0hAcufos/KOAl6uyIWrixFjAWH5kJusKe/lAfs0eKRaS8J/RmRcKjv3s=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(18002099003)(22082099003)(56012099006)(261021123027099003)(261021121427099003)(261026121527099003)(10067099003)(261102123227099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?aHzuhKUormAutD6rk656ROc2ScWzT+4IROaA3un8H2lMsVgNRZsUhlAlg1Bs?=
 =?us-ascii?Q?dldYhbt4s8nAIJ58kC0qYWz90fXYNKlNLBW3EXLXSe8Nbz3E7JV1+R+PZzTZ?=
 =?us-ascii?Q?yvqSx00h8nZEawAC5tqWjsnvTCWO/e2nbBepsUfx2HNrPrEKvZE1BQtrm2F6?=
 =?us-ascii?Q?qI+r3CiRXU16172P7VR2I/xqKg7T4jQsZXoftktRf5dqtA4A4R7D0hD0mBq+?=
 =?us-ascii?Q?mOyHwQbIs460GdFzl2dg99jsxMWjlnnizVZkOqF+6IPIGiT4Roos1GPA4HkF?=
 =?us-ascii?Q?NKnuz7CH27mbciJCNgYKhouS1TXx4VnhVr7k8ZBzugsI4qs7IgKQnNTweYOd?=
 =?us-ascii?Q?gB0NdjckXAXoKGf0aXTEVs4eIXpSjzq8/4X61J24oAKWEqclbooug9SyJUVN?=
 =?us-ascii?Q?sPlvZxq2mifK7DUqK5zeLTX7KA7TO8E+ISNNWDxJcn3TP09IWT3IRUUnLJ8b?=
 =?us-ascii?Q?200tQeWIPKv2yAUAzCNVMRc8BfueldbSxpo2j1EvjjlLsfqbp5CBwTuRph9q?=
 =?us-ascii?Q?6zDhEuz2HMzPwcbzunYOILYgSkuIAcxOLAKm/cOH/R1lb2w8pKEQs+fKRA+T?=
 =?us-ascii?Q?qLnF84Na6wIbf3CpE0aDd1Npe93QU6ojFg3BTittzJvs6Uzz+5cCHW+5e7B8?=
 =?us-ascii?Q?nlsAnsSsYh8Gq2kJxq7WV3tsfScwlU0YymrIib8TG49EFBxfPZb+ry3H1zJP?=
 =?us-ascii?Q?jUQpJcZ9skzrRJhm8f0bi1y2rmYeK3Dof6Zkp3UI96hx32c9Ckvn7w3R0OJI?=
 =?us-ascii?Q?t5czWAKFn2cHREzlO5XXHvgJBX8tOfM0d4049Rl9t/NR0upPXdmL1pdvh0RU?=
 =?us-ascii?Q?PPyrSS1JbK2fVSwSae2kNVpihasY8lkIk3YOp85avhLYYoitCEpcTjrUAsrO?=
 =?us-ascii?Q?Z2kfOOhTM7za1ZQ3oyurf+BgSowNcB+BENGoKojGJeNGUm0xPudvpGQVLD6o?=
 =?us-ascii?Q?WYjExhJhUMudF+qRi2mgJgQFQopnkP8bbBIqHZ3aub1Cf1pdIFcDnA+g+vVl?=
 =?us-ascii?Q?1LILAVprvI9M7Bmu2DyY30KfQWYLuPq0opiSkvSQJ8b4P1kq4ntIMSASDfpi?=
 =?us-ascii?Q?Zczlc6U2FcP84wYv5299cFNJOGhEQbXs+/GzRkhjwSc8/ZDTvcTNAPb5CVkH?=
 =?us-ascii?Q?A/EnhZPIYc+916ef4Vm0fyu6diUf/0B2LVDEfRS79yFRB3aMu0qM2XF/XVym?=
 =?us-ascii?Q?7PWkq/Rqe3kIx030LUIo4f1rUcAaRnvJs+uSCBMIWEFc79wQafCP4nVSrdKo?=
 =?us-ascii?Q?A6Pfz5uWvvsYPwBiBCWl9MBjj/SviteOehPhL3gLKrVo31IddcCGozi4HwAp?=
 =?us-ascii?Q?95gj3pwlLE3g/MYNY4eAJ4yQuGD0LMBIXgpizdAbpMpzICs7is7uTd+ZWwzn?=
 =?us-ascii?Q?cZ5TDENszeXV+79jENdJ6mJEWTuJoWOCue0X2grG0CUXslHnpLAyHqJDqa69?=
 =?us-ascii?Q?6ABdq/oGM9UOspaQM1JNdH316inz74jZLfQDeqZtx32r0YVN+Zx6wvVnTlKw?=
 =?us-ascii?Q?2EqtWA0Ny40pc2Tms1XlYToRMWR2i0Ui14PjLlhaMhHFny82scRRZ1TpupNU?=
 =?us-ascii?Q?OA3urxw1O+mkkskWlH05UAWhAMVKBn6hEeFTDhEyhJ2nL40ts38fAMHzogjI?=
 =?us-ascii?Q?S8YqVSfkxSKI2bfKyj4KJ8TZaCWZ/Qinh4klv7qTNnpcet/bkyHtS0jwbX9F?=
 =?us-ascii?Q?zTztiDr8o8K3TgGrN7jxSt/uOPSlyw5QuN3Qom7xsZa2hMO1?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7a92b102-e37e-44f2-bc4a-08df5639d699
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 21:17:32.4063
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pgANePhGCg/ALo9jALmbG4aLzIAZK9yfTLQo9bAeP+GYeeNd687JDzlNZMUt4nYv
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6214
X-Stat-Signature: xspgwpx3ysk7edqu9z4bd5fgjd6sniem
X-Rspam-User:
X-Rspamd-Queue-Id: B8FE720003
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796851059-728420
X-HE-Meta: U2FsdGVkX18BW/OufN/G0s2iV/VO9A+x4NSWqF8yb1s3bxoD7+w32vuJfVZGQ9b7QHpJkMbD26Ndz+zSbYDm4gGi8MrCv/fBEG5keBWGtiZ728Mya6LOkIQr7DMA2nwEr4hcQs2/iPoZKD1vlgFPKalW5M3DdRU5Q3xD75EwYmp5PVplwR3UWd72XsCQTNsjHuo+wn157ZHHX0RTKG7uUfVVin+TC3JE1XRq317aIyP82w5Mx8EkL3+tHlVHUE50dZ+arv/KuCXAtZG6AF14gSIbZQJYFi2NGeI9dEUOcHyAsGbQ0o0izwiT37wZMYYEXXWKJNY2LvDqC85cc2BnYloz/AKzf4/t+opZDYEH4jD2WM7l5VEoaXtXJI4QaJSH10KPWsaV6ymSB2g1RPhUTTHC3Vcx2ph3Nkimcygp8M64JhqnOOeQtxExsJT8c+uu33Juat4HGEEXXwynxa2a/ZZUQwF6DbGam/xh66wF2AUCIwspgbc0CoGgP8dRQP3BoUjeOYKdyXSxt5GssYH+UQk5XfHcjWDlS8zItCuHtNchm4rZnPY33yeVTKzN/Xy0Z4RuQlcW3gPCEn6RGJJERr/Og2QaH8QW/4U5yF527+RHGTc9j0hnvH1cuOWQMDpb3QAzs7D4h05SjPLmhq2UIu6yFu44j12OBB/edYo5s2Ci81jVum13UW9+x+7qYGTCJITCN3W5boIf98B1GFoUfCoCjV/n9qjNGJEXpKVHGPrJSkZnHsp1oBwguIyTQV9BlzvmdAoNOqyt5oMRjquCHoyNTfVU9v2Zi/ju+0XqIE+KsSaySdYy8wX0sow5kD2mogfGWfCkylVbP8JydT7PhYgoAfRM6d9AmgneIViyv+qh5gu8ymJ7V+Qe3XZMhsojgIIyRzQ6eKFJ/YAZv3JGnQzVTq+ZLo5Suev+Oo4z7ONrQHK81N7nMXnCWBRc3hUNJB6SSkPQbFVom+T1oWv
 d6gzRK+M
 p0IiGNifYNXevWBrr52D3tteSrWS24ZUHHHaerFlEifZCsvPiFqXxJDhC92VPi06BYg12C1FX0yjmHLOKtDkuxGimzBOk4437ccDYsyaJp8fN1JwEEq82VslCSAh6PrjWqdmZhU1jHBBdqvf50gb+IuwWBykD2LKD10oTPy0yHwUwEaxW3cp8oKtISRKwEIZzqDpeTOSmTkRCLMzmshs3bgz4bjhr9QEHKR0XjyrW5IIlf8/g8INCa8S9J35WHqhF7XYrZgRcJqhtIsRbuj3IJXMQwXr7rC71sEg3wOMFFn2aVutyIIv3h4hDEQylNcpJcvXflF8GqnIk/llbl9WQl6pdyt4EgtMkgpI5WJHBhvzz/BxI3s2A9nYMt2F2PeGTm4Ul7jovvC6lGj14CqV5vCIojVkjI7ebHANccyCP/IPU1hJlYxR1jSJp3LCEtdOiwQFICSrqJB8j5CoOAE+Yj1OFQUBn3/7Z7VNWR5s9uC6GOvgZxupHIVxmwyKQF3Gts85f9Uisr+Hsbb+WLQdRhXbZ5f+6qJHtEr4MtURzwFkDqPxlwJvNUDiAK6WsvYlHa3xlog1dGZCtcfUzIIIOe82iwQ+N1DPXycl1TCwa2/pK1ljAti6KFg/E8PRelD4N3nxKIOeu7DFHsEe0dnZNZA7h+UwoZ1gzKXQgva4q4Kazv8Y3RucA1oJ1nfvRJu5dHKTYxJ8FK22E/KUIOQaMvM5kMyrCnW1I/5XrGH59eULZj1PQyn6DCO2OGQwQKCczd6MvhKPXnbS5818lC7BAN7QhTg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 9 Dec 2026, at 15:20, David Hildenbrand (Arm) wrote:

> From: Chris Mason <mason@kernel.org>
>
> Speculative references, such as GUP-fast through a stale PTE, must not
> succeed on a page that is not fully prepared yet. For this reason,
> we changed the buddy to set the refcount to 1 (unfreeze) after
> prep_compound_page().
>
> compaction_alloc_noprof() still sets the refcount before
> prep_compound_page(). Consequently, GUP-fast can pin a large folio while
> compaction is still preparing it, which can corrupt the _pincount and
> leak folio references.
>
> Let's fix it by similarly unfreezing the folio through
> set_page_refcounted() after prep_compound_page().
>
> This has low urgency, as the race window is tiny. Still CC stable, as it
> is rather unpleasant if hit.
>
> Fixes: 733aea0b3a7b ("mm/compaction: add support for >0 order folio memory compaction.")
> Cc: stable@vger.kernel.org # v6.14+
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: simplify description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
>  mm/compaction.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
Makes sense.

Reviewed-by: Zi Yan <ziy@nvidia.com>


Best Regards,
Yan, Zi

