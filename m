Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AAE6F60A3808
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:04:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=sRzrb28w
Received: by kanga.kvack.org (Postfix)
	id 0846C6B05EE; Wed, 16 Dec 2026 15:03:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 05CBB6B05EF; Wed, 16 Dec 2026 15:03:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E66106B05F0; Wed, 16 Dec 2026 15:03:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B68486B05EE
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:03:42 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 385DF140AFA
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:03:42 +0000 (UTC)
X-FDA: 85550921484.22.2F443AD
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012040.outbound.protection.outlook.com [40.107.200.40])
	by imf12.hostedemail.com (Postfix) with ESMTP id 773B340016
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:03:37 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=sRzrb28w;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf12.hostedemail.com: domain of ziy@nvidia.com designates 40.107.200.40 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797451419;
	b=TFmKY5zyYKe9j1AzFR9cWdGcqeAfXdZ1FvSP5uekKwmfwokTz1RFzUdi4cNvetxv3T1Cxv
	fhAXLE7ekLgO9Ww7yUBOq9qsFJNeIBHM2Z+n+37zb8/7G7XWthe8w7xOyGiczoI2scvt8T
	d2i76SCWIHaFts9zdBLVkSH/tMeNno8=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797451419;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aEvp80mJ34oyvBRUhJwe17M66cGIqAQo9HOsqXE6mYc=;
	b=2TZfxMUciVDFp2FFxiDHP6zmdnB1ckXGvGu/1L6hXoh5eftHX/G9GhpKwsCNr5Cowe0wKg
	T4LptZ7dVi0Zuh48RdkENvs2aIhIiUhNcOnBhNnC9OYnk+N65RTCFKL1kDpZPMwvMq2FH3
	biKEG4+oG36TuSICPDdPaRZx6kfcJ8E=
ARC-Authentication-Results: i=2;
	imf12.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=sRzrb28w;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf12.hostedemail.com: domain of ziy@nvidia.com designates 40.107.200.40 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qZooQutCrguDMYISmkQvQfh7k1S1rQ4UbrdpxfO87DpRMDvWE1ofdmWWADWOs7Huu9a1zMpc5tGP9RZ0B2P6VJNFuj4TnHUXTCV3R3ME1XL7nRILWAsj0FfEkM2ovnLvzsk6d5mnyKkP7t3207uw4pGbDYP7tJjpBoC5ankkBStZcEvw2qyFy+jbE3OgKpkGIzIJu7BPTi3C/6h5EDl1p0nG9PlMKy8+Od+R8NB7Vd7cPL55omHxQO9Q2LoC+/zpbDIE7qc17Khq73J+cwFKXWA3USSEOBf7YeYAE+Q0ni9Gwst3assO5wIgMyNfu6YhXraNbk662kQGZZHvwSxzFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aEvp80mJ34oyvBRUhJwe17M66cGIqAQo9HOsqXE6mYc=;
 b=tnqNi4cjRg4C+pG7Et/dSidJ2ZTj6dkt549ySQLxzV3ZMAVnI5KplnfiBMwVwUGVMS2Rqfqsj7FN05aWRtVGbZwlzd/3wK03qQuY47oG0vKFCsWaaM5DxPpEU+ASELOLT6dQmAZSeC78IyPdwLR4VkKyvMzzg/0IOw885Jcn4BhAe+yx0NZikloOj8RdMAAn/pawyZvl+CGN73mHsRYBomYCWfH3MB8LXJT5EC8S4Z3wi5K31KL6c008TUkrOPUVWFPaumPV2MBa0MXmUrwZdlRVId0otilt+5QOspaqPYLNm/YaTa/4tuhG4MMAmE2/XvpKLy/wwPuG45WCQ7vnBg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aEvp80mJ34oyvBRUhJwe17M66cGIqAQo9HOsqXE6mYc=;
 b=sRzrb28wUPIpub6l0rh60iVqMjH7CccXFHfcf8HayNbV1uJzE5E4gfopjigkrn4qBXojE3WlRxwWpiCozR5+0MytiR1mAil4Rj+k6Tw2R1ON3yZ1SPxITr9OkgkV91IM8Qt/f44y9ldln6tXsTQapCDb2sr2Gt9BxSVN8vOKQ68jMUW6DM/g4OVK5e/XtbSpdgl4gLaKzKsM21D28zDttlGKiICG7HjTKL04+BBW8rJ49rh3LTWxw/lVS2JLS/KOpK9e/lwCv63v0R3a0Vuo3GkVI3KAWqC85aygTvX0XeY278tkY6fAwVHlchBkPoTfiR5xsgmFKXOpOk4ocjpz8g==
Received: from DS7PR12MB8371.namprd12.prod.outlook.com (2603:10b6:8:e9::18) by
 DS7PR12MB5982.namprd12.prod.outlook.com (2603:10b6:8:7d::12) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.9; Wed, 16 Dec 2026 20:03:11 +0000
Received: from DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a]) by DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 20:03:11 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Wed, 16 Dec 2026 15:02:55 -0500
Subject: [PATCH for 7.6 04/26] squashfs: use folio_alloc() in
 squashfs_bio_read()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-add_pg_folio-v1-4-ee31b3b253a3@nvidia.com>
References: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
In-Reply-To: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Michal Hocko <mhocko@suse.com>, Johannes Weiner <hannes@cmpxchg.org>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Hugh Dickins <hughd@google.com>, Muchun Song <muchun.song@linux.dev>, 
 Oscar Salvador <osalvador@suse.de>, Alistair Popple <apopple@nvidia.com>, 
 Balbir Singh <balbirs@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, Barry Song <baohua@kernel.org>, 
 Brendan Jackman <brendan.jackman@linux.dev>, 
 Byungchul Park <byungchul@sk.com>, Dev Jain <dev.jain@arm.com>, 
 Gregory Price <gourry@gourry.net>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Kiryl Shutsemau <kas@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Matthew Brost <matthew.brost@intel.com>, Nico Pache <nico.pache@linux.dev>, 
 Pedro Falcato <pfalcato@suse.de>, Rakie Kim <rakie.kim@sk.com>, 
 Rik van Riel <riel@surriel.com>, Ryan Roberts <ryan.roberts@arm.com>, 
 Usama Arif <usama.arif@linux.dev>, 
 Ying Huang <ying.huang@linux.alibaba.com>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, kexec@lists.infradead.org, 
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 linux-btrfs@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 kvm@vger.kernel.org, amd-gfx@lists.freedesktop.org, 
 linux-cxl@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 nvdimm@lists.linux.dev, linux-mips@vger.kernel.org, 
 linux-sh@vger.kernel.org, linux-doc@vger.kernel.org, 
 Zi Yan <ziy@nvidia.com>, Phillip Lougher <phillip@squashfs.org.uk>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: YQBPR0101CA0260.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:68::34) To DS7PR12MB8371.namprd12.prod.outlook.com
 (2603:10b6:8:e9::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR12MB8371:EE_|DS7PR12MB5982:EE_
X-MS-Office365-Filtering-Correlation-Id: 2fb90616-98ca-4ace-e872-08df5baf9c6b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|18002099003|22082099003|10067099003|261021123027099003|261102123227099003|261021121427099003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	LRL2aHKiVAOLocq1fX3N6HCJ6oHyoW7DOEfsGccz1lBZCsjk8oQ/BCVU+RcVgRMcqlDwKHJImoxETG7atwlMa01QXuhN9OQCOTnftV3YuGS6k3oNrVV+i4zk6jDzGsiJ4vdB/cjYESESOp/Mh7T6zh8oRYiB8x1kAnYWh142r4c7RIqeaRHPs/5LwnNrA1SecuotcCLJp/lJUAso5XKd8g1AQHbL8NEdhAImxi7a7wbHubnp0VyU7BWPsogLUy8ZnO5KqZiTtC8o/MEgduPThrubIsqLZc5HhCD3raLkyo+vy+WHvrBtgnnZ53FZQ0KahoZw2BaMj3nBGRf7KBOeGz0R70bJI5PHeuxfeuXmgHO/xd0nwGLvGSiQQdhLu/sRnd5+m/rPDZc7jWbIjehZXkVLyhavKuAu9oRtKx8idruyPwncnh717xcdz+kgeDj3WbtmwkGGo1SQt/Q4JGIj+a9uV044o4T4lIsgPVkB0mnqrouvpEV+Og83WK4RhEp8ZNcFhIpJGvsnpv5IEmBT6917RYJ+Gyf/eqM1AIR/eZboe9vsrJaRKql22HCGSUgjCO24u2SZihzYz3gUfZ6/EdHvAUZozGrlJpK9Qs810lR7R8qEPGavSw/xdjML2FCRBS+wyUPI6kEj+JK4UJmMfvLjtsGS3KH6tUARAW/emvs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB8371.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(261021123027099003)(261102123227099003)(261021121427099003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Y2FGL3FvYzBFblpldVdscEJsUFVML044QndKRzBXcy9PZTM5K3VTN2dNT3hj?=
 =?utf-8?B?c200UE5PRjdOQWxCdG9nMXo1bGRaRmR2cVQ0M3FOMSt0THlFb3AydDZNSzNa?=
 =?utf-8?B?NExCZHhhK2xMMm5KRDdDQ0I5RXplZ0QzaENCQVFrMFgxWTBWTmpyTTAxbWhw?=
 =?utf-8?B?MTRpY1p0NWlvakFiYlVaM1prR0ltc0E2MUU5Rnpoc2hKQklISy96Mm5NM2NF?=
 =?utf-8?B?Y0lJaHBYaXk5L25SSnNPU2h3cEYrSzVKaEVBT2RkNlM2eHB2cDhLaGR2ajdO?=
 =?utf-8?B?bHI4SWRPN1J2RThqQ1BwYllUemxsTUxTNW84QkVYNzRoL3NaRUYzQTdYc29E?=
 =?utf-8?B?ZWgrb1NKTTluY1dSYzdCTWNQaVl0WU82TzQvenBpdHc4M0NIZzh2T2NRWnhT?=
 =?utf-8?B?STd3NGtSSDVzR2xFMkowNWhyNzd4cXdVUXQ4T2RONWE0Z1ozUUl2NEw5Y1BR?=
 =?utf-8?B?V0NYTjFHZXNCZ050eU1IbElDeExMVVc2YVdjWi8wN0VTQWI2aStwbkE4OTZI?=
 =?utf-8?B?RU0rT1V5MDdONWtwTVpmWWJBVFFUV2J6aS94cGh0dEhLMDhGQkdTNDZPUTk2?=
 =?utf-8?B?Rm82SzdNT1JqaldBcHkvVStoeE5TWFV1VFhFVmxVR21vdUtKYkF6cjQvSUtk?=
 =?utf-8?B?TS9EUVZhZ1BRWEZqeTV5UndjajlZZS9lWksxT2MrWmRTekpxNjBFMUVmRCt2?=
 =?utf-8?B?UEw2d0lVdFkzeW81STJoamtoNENkYnhrcEhwOHlnakR6bjJGUkthRnVwVzRT?=
 =?utf-8?B?dzdDWjJDOENERUI1M0lkZFNkdGVCKzlNZG44eVJjbmZCTndpWWRiSm13ZjRB?=
 =?utf-8?B?YjJBa0pOVTRSTVhYNHNoZUw1TTJvZTVNSThsbXNrallIbEo4eUhaWnlxbEsx?=
 =?utf-8?B?N1gvVlBEc1ZaeTNDTGhnMFRWRXE1SHUwNzV2cnBEMHE0WEFGV1JFTXdyMXZn?=
 =?utf-8?B?WTBqakpWdjk5RTNhSzA0S1M4ZVpLSERWalkwS3QxcldyQ01BbSs1czdWOS8y?=
 =?utf-8?B?ZGRiTW5EaXp5U2IrdHNHYUg5UGxreVRnNVpvQ3R6UEZXNVJxbjBJUjRtdGxn?=
 =?utf-8?B?ZVJZWVhNMTVvd0Y0ekkyRnpYQmtyUHNYWWtaVUN1Y3NCaFlVMDFHQnVMTVdh?=
 =?utf-8?B?VCtMRkFCTjQ4M3JUQmduQ0FDZHE1LzVXWTVGYkZXSVFHZUR6blVGQW1tZWxO?=
 =?utf-8?B?MWtmM3NzRlE0MHpGaU1vOGdsNVFZcG9ldFlKdHJrNE9LSVJKMmdtKzNHQjlH?=
 =?utf-8?B?NkVsT1gvSU1uOTFRRit6VXdUT3h4a2x4bXZIak1Ca0Z5SEU0VzFkd0F1WWJn?=
 =?utf-8?B?OHdTSmtQTThJdnRwenU5TDlaSU03UGt6YUNSZTRnWHlybG9Wb1R6eGhYUWxS?=
 =?utf-8?B?QUo2TkhiUHY2aUdybjEzd2VMUWN4ZTVXN0svR1NzK3ZNd0RvLzNFS0tTem5v?=
 =?utf-8?B?K0RmUE9NWWw5MWtYWDlZeGRoWCtiL3d0S3BqOWlmRE1WVXAzV05kSTQ3OWUr?=
 =?utf-8?B?Y0M1dGs3cktpTnlvQmZQdVZPbUFyR2lzdlVFRGRwcFBYU2p5R0ExRkVxK3Qx?=
 =?utf-8?B?WTB1QXdPTkpVRGp3Q3pKeEIzang1eG9wUUJndC9oZVZ4T3RLMXluQmU5ajg2?=
 =?utf-8?B?ZHVXUlRwTjJSN2hZdlRveXptdGlNWkVXTUNtWjBrWk5VdXE4bTlIbm1COHls?=
 =?utf-8?B?WlJ5OFNlbmo3NHphbmpqQVJQSVhWSkYxcVQvLzdpZjY0SWJRUi9oRDdOUVMy?=
 =?utf-8?B?azRkRzhsMHQ3aHQwck5ETENvUENCYzJkcXpSSmIrRlBJWDNFTzkyekRkc0o3?=
 =?utf-8?B?aWFXWnhLUG51VlNFdkdVYm96VklyM3d5cER5dVNUdk1mSHJ5eWVJZ21zdVRW?=
 =?utf-8?B?YittZUdsRUdwMGJBM0hhcnJHek4ycnd2V1VUTmJ6azZ0cVdCUGxqVkJHb1Y5?=
 =?utf-8?B?cWFhSWcxTTFTWEJ5UUs2UDkrN3pyNVVocVF5clFMY1FzanVmaFdDWENPa3Jr?=
 =?utf-8?B?V0R1Z3VUZFVmK0VjVlA5dHhXcXB0VEE5VnlwYktJaG1zb2lBdnRqTFRnM2ZU?=
 =?utf-8?B?c1NjbDFaNUg0RW5tL2JxZWNGZ2s0OUtRMS9vaXRkTkJQYkFHR3lmMzBoVC8v?=
 =?utf-8?B?THFFUHA1MlVndDlTc0VycllnRkEzM25HQ2MzVDh2L2dubG9ramU4cG54SmI1?=
 =?utf-8?B?a202dXhibWtSL0U2YkZhTmFzNXR6QUFyVE1QN2ZiUkhLNFV0b3hlT05pbTFQ?=
 =?utf-8?B?Qi8yYWJ6WVpTZWFmWE9qL08zM0Jkbm1OQW8xY2pIMDRXQWQ1U1k0NFk1cVZj?=
 =?utf-8?Q?rpCeHa+B8qxFvK9aFX?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2fb90616-98ca-4ace-e872-08df5baf9c6b
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB8371.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 20:03:11.3691
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: E7o8Trs318x0xZjOpom+YIXd9yNG+wFKGr+Y3EvsuiUaqODWDoOImwMxM0qOHcZ7
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB5982
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: suhgg6guktbqhwbro43a3rgirmd5yi1o
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 773B340016
X-HE-Tag: 1797451417-763324
X-HE-Meta: U2FsdGVkX18185lM8GWQmdirQUZSXVLtHPkxSRBXfgFIacSBac2LsO/JEgyJPSw6DDqWF0dQdua/P3sjICqIiRmOs9sGuqXIo5mT/9+GcdavsMOnSDb7nmleZkzki5s29r56p2stvFvaXOBtNd6DGiEOXPNcb5RW/Guv10cdQMhqPUvrVZuc33Tm3lMPzYMLaetzAp7fV+fpXZaRceLSkqDczohyLb1xpuycRSAf85n0utqogCU0CzD5v2JKl9lS8BAdezO/mIh0POwjMdaeXBd7BlP0AY2Dd7Im+vcmslDvyy03z1v5oM0FOsDjkOawQhurMJAXLo1RiTYrPXM63aM+5H3Wg+r3e9QCkA7Zj4pa2WsdfikyN54xV9W4n/mwKy72SCJeELKOY4NLu29BOe3gbxi/VHdrIyfk8J5uZHX7RD8at18IxpRakNDhGUPHu0jBXrY+tbBYmzrdeN8Y5VvXvcW8dwE51g5i8o51I409X1iDFAL/IlaguqmLz/eeHHsbrLD4SP1+LdAciFTx1DfhILerTkQISmKkWAXvnLCZ+04vaY1ZGq28ZncOn/10Armn/48nfCRvRPGi7sUfWCCNZKZpFSHPEg/kAvJWBojcl5Z3tuEsdHd9Ep83EvFdznOxxQivTMjt9j8dXiD0NzTxUQvGQvvSeJXlxs5oEqYaPq1uwRppsMeEDwWEZbQOVbApLOYPE+npXspi7P9rVrFHzsuRIChzLkTlpA0Fia/XsNDfvR2Xgf7cYxrrzrXvCiGL2pn3HmYOalOBGesKniX8KF80/TI8V2lQTN0JjMRMWcQbw5djkZkiRFtPamCBV9frgVXk+2CWaz70OmX0NhF8QXLLT+3zIPVG60Ep0qHGnOGCOIX/ynejOG1uUq2n9CjXafX5jvLxpJ6awJ2KPWPJszjqjzTnIFZJV+4jzyV1HtB0KJTvoNZc0cXhNrm3xNYp8mp9LkQzwxN+Frj
 29UZ3YUa
 k27jF3aYW6rF79PWgLl+3inFDG/JZ6QH8WnlOFtD19xzf53sfWZST9Oo2Tkepbvp+Skb2w6P/XPWkNGg4gYbgtW1ZNFZC24MHFRDQvHpoM07j01LF7IO0Uo6bdVmOadpOr4y8yJ2lpdOEzfOgNR24MdAW/BYZScRWcEoG8oRFqBme8GXlmyFIfp/Ui8F6BhFiPkvluF2y5XowDXRllBo0y0cL8os1uG2Y+yyUXOJcfSW3at8P9cjBFyl6uFj7boq08yO2yfG9UQC5dCBz8PZAXLTkl9kmgTtDdlfFqMWRPyWrSxtei/1Zk2fm82VEts6Eul1GoXpxKYflGuYIitUtxcyPERyK9u269hByHXgeONKo99ERbqaISwc3GzF0HdWP0N7ZKPrmhgiBJrjFcrqUer1ldVnyC8jjDzHGUxMEs2vmDSs/sl38O92P7s7W7sUaujgCivOllWrrNdckihtjbzvelixytgEbW+Uw7I3GNr0GJoUf7SZ7Jk5ie6bcd5mSUWoihoMebOlBwXvE5UL7KNEyk9oKT0sd5mHB4cDioB3mHjKVbzBsH8d03M/G7uLNTWjdt6urjLMY6EbWUcp08mL/5zIhUGl3LTMUQ3a4M0bYTGyab8MInkrJBj5ADiEafdd8Ykd9UkVxEWviVIw0lU7JYlxXhVr/vDI+8ne0/m7Dvwx3ai4ER+OFoUl6FFya7wXOb3vY8OTHYd+HOWYiZMhEuhKbcH0G3Nd0lztVG1oof1TZi3e8EvWb5qKLw4E23YkvKDDc4TDkt0TU8/ePReb+K+hM5gj3WbPMTJ+3q1aAypPOTeK2thxrtWvS4i3vEAc3l8f8/UyMMz60epee4eVYWRurgu+bAiHMUj6VbZ5fazUhvrmmky4Tbv+Ch0Zypvzb260C4RTeR4wab5zJERZoJ0hqI/vY5bkF
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Pages allocated by squashfs_bio_read() may subsequently be inserted
into cache_mapping as rmappable folios. Use folio_alloc() instead of
alloc_page().

Signed-off-by: Zi Yan <ziy@nvidia.com>
To: Phillip Lougher <phillip@squashfs.org.uk>
Cc: linux-kernel@vger.kernel.org
---
 fs/squashfs/block.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/squashfs/block.c b/fs/squashfs/block.c
index 2d58501680269..b206b98f4c086 100644
--- a/fs/squashfs/block.c
+++ b/fs/squashfs/block.c
@@ -241,8 +241,12 @@ static int squashfs_bio_read(struct super_block *sb, u64 index, int length,
 		struct page *page;
 
 		page = squashfs_get_cache_page(cache_mapping, index);
-		if (!page)
-			page = alloc_page(GFP_NOIO);
+		if (!page) {
+			struct folio *folio = folio_alloc(GFP_NOIO, 0);
+
+			if (folio)
+				page = &folio->page;
+		}
 
 		if (!page) {
 			error = -ENOMEM;

-- 
2.53.0


