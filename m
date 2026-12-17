Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B7D15606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 06:47:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Q21ve2ud
Received: by kanga.kvack.org (Postfix)
	id 739696B00EF; Thu, 17 Dec 2026 01:46:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6E9E56B05B3; Thu, 17 Dec 2026 01:46:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 58B576B05B4; Thu, 17 Dec 2026 01:46:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 2BA446B00EF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 01:46:59 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id A718FC0219
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 06:46:58 +0000 (UTC)
X-FDA: 85552542516.26.B502779
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010060.outbound.protection.outlook.com [52.101.61.60])
	by imf07.hostedemail.com (Postfix) with ESMTP id B0A964000E
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 06:46:55 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=Q21ve2ud;
	spf=pass (imf07.hostedemail.com: domain of balbirs@nvidia.com designates 52.101.61.60 as permitted sender) smtp.mailfrom=balbirs@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797490016;
	b=PpuxGA858OMZVPPs7PikdVWm/QDNNO8ek+MlDxtkxPdG9uUaqHdBOuvELczrKxpjodUaWJ
	5y4Z52EA4G3fSK6Nbh7VhdxZEhyepLO8hm7BkHj/J657YNSHY0ygLxBt3U3gMiE584mZoS
	dli+Yp4deFaq6VduvYl0RCJqbVKzKFE=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797490016;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=etKZEqBRhDuWDMKMpcDZ/DdVyjH7TIESfjUPdT0d3S4=;
	b=RDlQ/6saNdkDlwpdCSaUSEpBen4JWNSEqeJDAmj28/h4+8nbeVenyi3+Crp2fIjinM0JaX
	56iIODSdCNSP0PHJjW8e+W60w4/Yv/wjSzdJKhRLGiGOd76fxAYkNLJg72qCimWR91FDcI
	zNbnjtmRw3lbk9vi/g8UhfKaArk9s6k=
ARC-Authentication-Results: i=2;
	imf07.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=Q21ve2ud;
	spf=pass (imf07.hostedemail.com: domain of balbirs@nvidia.com designates 52.101.61.60 as permitted sender) smtp.mailfrom=balbirs@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uZ/vkCcyJpSs+NvaazI0/2Wy6eFqv9o4JwsZzYspOOScLEkFobWOTZORvjEgjXIi5T2AIvkwabl2hCYZjZfHhzdO4kN9MATSsLu6hbotiL0RABTZSlSV/23AYVLbX1R06luASvMYx6dqhNZqww83E1jKMzpb1hDV2DtzOuUWpW+B2k9HN7WM5/N0iiMI5yh6ShMHfp70mwxI4Cn9GmBZYM0AJXzMpPY6e+/0nYhjrN7jn2dkCgRsxwMHqOPPQNrQAPHJJAeXfEXdHTmxSPcIszh5wQTiJz28R67s0MUAmVhMplQ2BTb4PaQLksNxxVdx+Bco2y789aQDMDyp4osHiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=etKZEqBRhDuWDMKMpcDZ/DdVyjH7TIESfjUPdT0d3S4=;
 b=FrAzvW9QrFZ0sIwaCsGFOFQPile/1xYYHWPlJhlwlGEMXDbWJCSDEyRPtW4izaP81E7MCQV7QpDt5BJK79K37iNdxS7BNBFMDB3bxb0m22g/3g1diCIa+omJTv96EK8jH5Skebz/EaTXhcd8I+NVXuKmNZHSGy9w1k/F8dMut7GDgmR7kZ6001K4TmzIgjTTLJOMCU+L2Wu6xIilljdJ3KLViSwpUT4ccNueDycy4brcvMor4YhUGnFYaYKhBXM1+20lAwCAvaZUY9G5GI7KJkvEQHIjLaDkqqK4dPaj6npViHHnY33XsW3Cp7bEDlSD1q3AMNrVsvIsdUBtXiqZBg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=etKZEqBRhDuWDMKMpcDZ/DdVyjH7TIESfjUPdT0d3S4=;
 b=Q21ve2udoUjmTbiAtb8LzwdmER414c6inP2psbPOzC9lzfZuoHuOrXyEBcFNEFjq55y8Medh3piWkqwVD6JXIJa6oWKrp7JvhqLUdyGJG3QMPun2PjjWg419qN2zRL0WXvSnCgyEjdtQytdSXBdnKTyc/tKGgYgMPGYgU80ox20oPHI3++LEQOUWNeHM40zM2qDVPLHb1lWbCP78jMJkaG5akZSf7Cly7V6qMAHF/x6ZAgQkiJYYxSPIqmftCsspGH7tDumaoxY7Rj9mXag2p2Rrvpn7fFDbY/LGBGUIkbvMmg9TL/9Al+I5ezn0sKeMuxOYTvGBrEpJcfX5wNf1yg==
Received: from CH3PR12MB9730.namprd12.prod.outlook.com (2603:10b6:610:253::9)
 by SJ2PR12MB9116.namprd12.prod.outlook.com (2603:10b6:a03:557::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 06:46:43 +0000
Received: from CH3PR12MB9730.namprd12.prod.outlook.com
 ([fe80::843d:c1f0:b2ed:4128]) by CH3PR12MB9730.namprd12.prod.outlook.com
 ([fe80::843d:c1f0:b2ed:4128%3]) with mapi id 15.21.0688.015; Thu, 17 Dec 2026
 06:46:43 +0000
Message-ID: <a6d1bca9-8ffe-4c4d-9c2f-9f7d789af90f@nvidia.com>
Date: Thu, 17 Dec 2026 17:46:24 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 02/28] mm/migrate_device: split PMD migration entries of
 all processes
To: "David Hildenbrand (Arm)" <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Andrew Morton <akpm@linux-foundation.org>, Yang Yang
 <yang.yang29@zte.com.cn>, Xu Xin <xu.xin@linux.dev>,
 Xiaokai Ran <ran.xiaokai@zte.com.cn>, Oscar Salvador <osalvador@suse.de>,
 Dan Williams <djbw@kernel.org>, Andrey Ryabinin <ryabinin.a.a@gmail.com>,
 Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>,
 Suren Baghdasaryan <surenb@google.com>,
 Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>,
 Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>,
 Naman Jain <namjain@linux.microsoft.com>,
 Michael Kelley <mhklinux@outlook.com>,
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>,
 Gerd Hoffmann <kraxel@redhat.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 Anshuman Khandual <anshuman.khandual@arm.com>,
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>,
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>,
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>,
 Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 Kemeng Shi <shikemeng@huaweicloud.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Lorenzo Stoakes
 <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>,
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-2-294d43c772ab@kernel.org>
Content-Language: en-US
From: Balbir Singh <balbirs@nvidia.com>
In-Reply-To: <20261216-fixes_core_4-v1-2-294d43c772ab@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ME0P300CA0019.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:220:20f::16) To CH3PR12MB9730.namprd12.prod.outlook.com
 (2603:10b6:610:253::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3PR12MB9730:EE_|SJ2PR12MB9116:EE_
X-MS-Office365-Filtering-Correlation-Id: eb1484cd-6564-4539-ddaa-08df5c098314
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|56012099006|4143699003|11063799006|6133799003|921020|22082099003|18002099003|260925021311599003|260925022911599003|260925021911599003|261022075727099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	WgksCITgrRHwkrM+aRT0+vtuc10NssGUor5yOoD9YHFt+sAATX0g435rQDtwQbxquwS3/hE+aK5DSZvp6WG/S5uKWtWaayT2319/Y3U9PaOuYtfsSTTUu4RUoxtIb1Yie687GhQuvMA8Ds87zkFKTV75HCSo3/bCmqku/AtBeJK7j7CSR9aGEe3PebZ/DPNqD5CoaILX/ib3puNrOEoJETRuNOuWMtv+NhSXKkpquahYTPiEeutZDaU8QSvgCpb5JLuliMvdROvYSR7/ypvXeCjWXj8FaYG4495Rsqt3wMxiuyLjBGs6pDc6hzBc4ZvoAbyHmnRpjBg6wZOhEJxVZboO6/AkRtGm0HhAZL4s4NobV12Gabflplcl//dkOZkGclyVBfjuZm6nN25/lbWyC39AbwxgxnuKHeP2rkJzgvtsA4ECIWzW/ld3hat+Xd3eol9TyuHupq+bnrZf39ZxXY2Uh6a/4CB3Q6ZwTlCRJjugkpgiejWQNdkEUdxza1kSa5cZKgG30ca5ta9nfqnJ+cU/NHhlhq47pI0q1j17AXm/Yo63lfWSlnlvEPgpmh2x/dj4utDTdMMyKJQtU6V3VtOjTEmqptWqGRbxGTQ3JDpVKvIdwwTNClW1haZ0jJCfAQuBRfkROOBesYs+es7wCG959D17XSxfQosCX9b+B3L4am0HS2GGHmMR2az++9Dn6+n29iP0+PLfMg1b/jIxKQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR12MB9730.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(56012099006)(4143699003)(11063799006)(6133799003)(921020)(22082099003)(18002099003)(260925021311599003)(260925022911599003)(260925021911599003)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?OUhXOUZWK3hpQ3A5d3ltQUNaZDA1QmtSb0E3aHJuZlJ1ZnFZaGkzQUhRRkxJ?=
 =?utf-8?B?R0hhM3l4Qk1rbTUyU3JESmdOQ2Fpd3ZiRGJrd2VKdDVMTTdLaEVZdW5oV05q?=
 =?utf-8?B?V2lmemE5MXFndTFscmJXdGlOU3JuLzgzKzI3ck9UZDFQbmhzbWV2V3hNSFNS?=
 =?utf-8?B?a0hyR0kvSEJ2YUE5OFJTaHdkeUR1cVRqWmlmS1hzWGpsZmpXNWZ1d3BCLytD?=
 =?utf-8?B?aEIycWZHQTNKaHVFbStWN1JHWkZjc2cxeW5JY1lTeC93NjBwQlhrc25SWU50?=
 =?utf-8?B?dXJHQ1BTOWZsNlBQM0VjaGlRSkJFcTNtMEtsMmFQNVRmbVZiU3dWbFpwUDFv?=
 =?utf-8?B?RnNERnkxdXlXMlVrSG9PZGt6dHMrVFA3NjhNVVFxbitMb1B2NGRJc0xKK211?=
 =?utf-8?B?WnNWR3Y4VjV6bzRxSkNKaERCVWY2blczZ3kyL0VKa1RWQU1FZzZBVzVpbExM?=
 =?utf-8?B?T2tyaWJDNFNWY0lqWUN3WWF2WjlvK3JSajFHaU1UbHVoV0NQT2ZCamtBVHpV?=
 =?utf-8?B?RzJFci8wK285eUxQVHRGaFVuVkp2YXNUSC9zLzN1bXpkUm9aZFNEL0h4TUZK?=
 =?utf-8?B?U2lOelIwUlBPUml3QkpjMlh6ZmpnMUdHUy9iK3lhMGlBSG5pT0J4UDRZSnBB?=
 =?utf-8?B?STd4dW9HVlhXWHc0OWU4NFNQTkZJZDR6L1Azd0hhdGh0TW9yRzBXY1I5aEpi?=
 =?utf-8?B?UkNqRXhwbERwZ2tZZEZ2K3F0MTRMZEY1V0FRMnF1Rjh3V2FoVmpWbHpycER4?=
 =?utf-8?B?K052K09NVzhTMTdJdzR6SWRqNzAxUU14blErU0tNc3E1RnlKUUcxb0lzRXZr?=
 =?utf-8?B?WXRiL2JlVWFpYWo1YVpHc2I2b1JHMFNuZ3A5YlVLYi94bmFDem5MNUJ2Z05a?=
 =?utf-8?B?VHpYVnZ5cFBDRDJCdTlac1Nleld5UVMzWFF1dU5EQUJ6Q083UXRJbXNTc2pN?=
 =?utf-8?B?N1JleTBkWTdEUnAzUXNiQkZDY3dVdkhwc01mRUZRUDlWNjIvUS9WRHYxK1V6?=
 =?utf-8?B?d3BtRXZVV2ZScVZmMzFWeCs0dUt5S1FGZ1EyTk1XSnRZVDhQbUFJc0UvdlVa?=
 =?utf-8?B?cDZwemYyL3JGbGVWYXRvYjlXdUhTb2JISnliUzBPWGdiY0srOVRBMUxITjZN?=
 =?utf-8?B?R2JXbXFKWVBUUWMwMzRFZDA1S3ViSno5VVAySXBNeXR5blJwZU5ROGJoUmdC?=
 =?utf-8?B?Zzgxa2ZxRVg0Y1RHOWJob3htaFBGanFlK3RyUEp0ZFVmdEZqUkdDSWthOW4y?=
 =?utf-8?B?SUsvY0l6T0hGQWVQVVZiMkRWVTRvYmN1ZGdJV3hYNjEwRUxjaDczVzJrenIy?=
 =?utf-8?B?TXZxRytQNlVvVWVYZUhMMGQzRno3c2RVZlFNR0dZVnoya1NRVGtjYVFCQnRz?=
 =?utf-8?B?UitjREFLTDBuQ2hXSTRwM1hzT0gvNTlUN2NwdFJyNmhraUdVRkRjNTZWSWEv?=
 =?utf-8?B?SmpadWg0V0FNTVNTQmZWbTN3d25HN2pudkdTeEdwSXRUblBEU29YTDdiMFFk?=
 =?utf-8?B?a1J2WnRmRTAxbFBYL280RG9PTzl5SnpsU0F4K0RIazJleisvalVNeTIvL1Rm?=
 =?utf-8?B?WTE3dVhZZHRiZTM0UC8vdHFBVGU1ZEtEWld3dFVRNWEveDg1eERhaHR1Rzdr?=
 =?utf-8?B?dWlBa2xEUER2aUQ4bmRCVUN2WWhKYXJMR1NJNFFvbm1HN2NDVk95dzkxa2VG?=
 =?utf-8?B?K1dNNlgyK0xHVXRnUUVLWWhKTmZQNXdhWXlNVkQ3ZmdvT2tjSlRLdWtiVUlI?=
 =?utf-8?B?Sm84ZWZkWU5XVFJ3Qk8zUlhmVHVobkpXcG10Z1BaalZmUFpId3gvV1NzeCtH?=
 =?utf-8?B?Zkl2dlNSZW8wMk5iaGZ5KzZDaGdncHJwbGRRdm44M2JEZkJPRWZBaGF3MWNU?=
 =?utf-8?B?dGVVZlY3S25SYXkyVUNNbG5hcmVYeG9mRCtDVGxXdmFLcjVIMWg1eDhnREhK?=
 =?utf-8?B?Q0wrVklpZFRzVGFpR0pzQkx2cWdZMG5PZWZtbzJMbmhmanN6dmpiMkNmTkoz?=
 =?utf-8?B?UWQ4UVRTd1V0V052VWNvbm12TTk2QXpZUkxlRENKNlp2M2RjaXlqMFRpL2pM?=
 =?utf-8?B?VmVWS1drMWdsNjZGbldpWHlTalFyKzNHVW5iM1pIbGRSR3BYeTltVDd0K0RD?=
 =?utf-8?B?c01kMVVCRk82Vkl4K0RhSGNxWnMzbDNTdHhreUVOWThVcmZ3SHNkYndlcXB1?=
 =?utf-8?B?NTBzeGJ5Qk9laG52VFpYUWFUYWl6UzFXcFBGc1Q1K3RkWjBEbkZGcWd1aWl0?=
 =?utf-8?B?YlRUZXdIdGJxSitSeFlQVXJKM012cDIwcENsTGhpUENiaFVQWG80ZEZSbFZk?=
 =?utf-8?Q?dijb4GLwfbDPhedgca?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: eb1484cd-6564-4539-ddaa-08df5c098314
X-MS-Exchange-CrossTenant-AuthSource: CH3PR12MB9730.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 06:46:43.4775
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vrHStnY5uh/+wn/a8/1N+OrrO3S5dmmEqZAIlLtxmM6rf7z3Tu2f6BUyj7ea82OZXE9Qmla5NA+36R2/OPyKvQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB9116
X-Stat-Signature: fixueuf8866uiw15fh7uw1pcfeymuwse
X-Rspam-User:
X-Rspamd-Queue-Id: B0A964000E
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797490015-183638
X-HE-Meta: U2FsdGVkX18iCRwjexNcpDi+y/RiTvUEyPVtslu5yWRMr+UUGUhButoekmhUJgY2nqjs9xix225HdIp6lhlpuIvL4O2QnP250hGD8RMttYZEomQPwv4SCmkJdUS3loe7UgG5qBq3e47RJazyTWNgb6r34c8lKAPmVUGQ1RRFa8EbDgKd/EIZh4FBQSGH5Oj/g3jd5W2FkBnKyAj3O9z+aULWbxHJ4SEPU51I2wEvHtriGxLJ7jH11S4IfJTUgZRsjxsWxjkvFMUSq+7wWqC03WB8JMVgGbKL3sYVbkIPTMOUpbEZ+heH1TB0rvu9+zVR0BeWIb2uHACe0Lyxz+B6t4u+Zym4+OwXcOiAwJGjnTfq3UtNeEzXpoRxBZyllqwdEW+UPO3rJgjA6cHrZS/3vvk2z0CfwsqN18UZjsGLPa6/PIWdjvRzADQO57OOyodzPg/oyyxfBlW8/7j1v+bbnJIxjZ7pXLsDlM3pvKkKvAOTf0/t0Ul+vgoGCQhgqumahj6Vbm4w84u3XlaeuZu8P5LRa0CWwGz0BtXFtpuEVQOhM2567qwCVXo3d1hAZcFNihEMNLQif4j+qnFt3L4TSLX1Ik06Q0jZylRao00yHyJ3+slWrsK+MFmLPIY94OfV+lBnMmqUjqs4/0iwUjjiBk/3VnhlTKfC9mLi6BaVlWmE1UjGhYl6vymbnShVymfgSOt4XjmXWcCjYw5f57o+3+27zcc52Zs9pALZhLtsj7ZFoXKgzoTwA2vh2XhnyJM7ORovBJ0Hl8Bc7ELVrWNRgdv21A/TgsVG6VQDvhdU4zahTeTw/ExhrvN/QRSciKxWFuQZKy7M70laZb5MB1w4dDHhPcHbPBLkYFG3t8SV02asf6B5phkEL2bx3dL8G88/h0x1DLY8eryR8Xk7AnBI35MjRR11u4wb88TmD7YOfIR65mx/VNoC3m8Dlc4N5K1cBXiBDRQ9o92MY+Nm4uu
 f/Yicg/d
 qo62OdkFtE++LDGgvTBWCNmXxVGX22sYk8c7HY8UMtnwiqM62Mjsa2RRm2j4k4m8b5Wa2+rnmxMijPaH6XsK90ew+8TaCqBvCjnDJ+crjBPbw4wH/aIsKPYkxK2I2OcXgXyQuie86Ruow4ppP4vXpXaXcXJuc62L8u2QwwJ0v3uQdMQ8M/IhdMMsBQGAPW4ATRdwiLRe2i+X9dTyXuCLDmUIFXSzHVq00b5vElUfyJYF+rJx1UuCz9/z1IdMVzsFhw6WXNgzlnvVJpqG2LJNxf6tEGLdpAYdPrs8eB+8NqqztK/uf1/m/Ufa1VPCTzGiyFHmH5msFTEBMcpF6DXza3AN/GsmQCD6bk/3+AQ1J1HoEOQ3QX9pE84V+h7KhdXxrUuUKg+AfniuQyV05zincmoepaTr5/m4vuofS83Ogl0smv0P/GF+44wrCStvJCN46Z/4ChTphetOOKZN4bMS4FHsAwm15D4i1CvpNbAx5ytXOQ4DDoC4MOCPahHpx24pUfPSDzPk3hZYcVOLssiPIvbH6e95pUX6xo7kNu1rwaYysSP6HYEcDjCm7j8/TstCBSoO+BLsQIoPO5LTQisTo6U0qOA0KIL6by+LLYx0/+AFqJTyasCVTqO/tjgNQJ9QYrl2Bo2uCu3oYtljP4Fjs4VnOwG5jbly0YOFnkyxxflY/YVbbCuVcnTxEv0uhS+/nhXAKjQxC7Z/OHBA+WjTnJ6+JQadtVC9Nx7BLVWNYVVfWIylg1Igh/XzcVKB5blOI/XaDTIxTQKhHiLjPSaFIa4JBzQxmXWzrtjL+kT+xUJvbl1tBBfEJf3mO1jN12VXLxf06XoIAhIT2J2sGcIRWFdur2axPEhJPzcsUuxQode+CtGfl9FECyzHqHGokt9daQ+WpBaWqHc0GXA3D2ojr5B/8Nw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 7:03 AM, David Hildenbrand (Arm) wrote:
> Ordinary folio migration allocates the destination before unmapping
> the folio, which installs migration entries. If it fails allocating a THP,
> it splits the source folio while it is still mapped, and only afterwards
> unmaps the source folio.
> 
> Device migration, however, installs the migration entries first, and
> the driver allocates the destination pages afterwards. If the driver
> falls back to small folios, migrate_vma_split_unmapped_folio() splits the
> folio and the single PMD, but leaves PMD migration entries in other
> mappings in place.
> 
> If the THP is shared with other processes, for example, after fork(),
> remove_migration_ptes() then finds PMD migration entries with a folio
> that is not pmd-mappable, triggering the VM_BUG_ON_FOLIO() in
> remove_migration_pte(), and installing a PMD that maps a small folio.
> 
> Let's fix it by splitting the PMD migration entries of all processes
> through an rmap walk.
> 
> Reproduced with test_hmm by migrating a THP shared with a child process to
> device memory with HMM_DMIRROR_FLAG_FAIL_ALLOC set:
> 
>   kernel BUG at mm/migrate.c:377!
> 
> This has medium urgency, as it requires migrating a THP shared with a
> child to device memory and failing to allocate a destination THP.
> 
> Fixes: 4265d67e405a ("mm/migrate_device: add THP splitting during migration")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
>  mm/migrate_device.c | 30 ++++++++++++++++++++++--------
>  1 file changed, 22 insertions(+), 8 deletions(-)
> 
> diff --git a/mm/migrate_device.c b/mm/migrate_device.c
> index d59413d92b089..c7c7752657298 100644
> --- a/mm/migrate_device.c
> +++ b/mm/migrate_device.c
> @@ -964,16 +964,33 @@ static int migrate_vma_insert_huge_pmd_page(struct migrate_vma *migrate,
>  	return 0;
>  }
>  
> +static bool migrate_vma_split_pmd_one(struct folio *folio,
> +		struct vm_area_struct *vma, unsigned long addr, void *arg)
> +{
> +	DEFINE_FOLIO_VMA_WALK(pvmw, folio, vma, addr,
> +			      PVMW_SYNC | PVMW_MIGRATION);
> +
> +	if (page_vma_mapped_walk(&pvmw)) {
> +		if (!pvmw.pte)
> +			split_huge_pmd_locked(vma, pvmw.address, pvmw.pmd, false);
> +		page_vma_mapped_walk_done(&pvmw);
> +	}
> +	return true;
> +}
> +
>  static int migrate_vma_split_unmapped_folio(struct migrate_vma *migrate,
> -					    unsigned long idx, unsigned long addr,
> -					    struct folio *folio)
> +		unsigned long idx, struct folio *folio)
>  {
> +	struct rmap_walk_control rwc = {
> +		.rmap_one = migrate_vma_split_pmd_one,
> +	};
>  	unsigned long i;
>  	unsigned long pfn;
>  	unsigned long flags;
>  	int ret = 0;
>  
> -	split_huge_pmd_address(migrate->vma, addr, false);
> +	/* Process all PMD migration entries installed by try_to_migrate(). */
> +	rmap_walk(folio, &rwc);
>  	ret = folio_split_unmapped(folio, 0);
>  	if (ret)
>  		return ret;
> @@ -995,8 +1012,7 @@ static int migrate_vma_insert_huge_pmd_page(struct migrate_vma *migrate,
>  }
>  
>  static int migrate_vma_split_unmapped_folio(struct migrate_vma *migrate,
> -					    unsigned long idx, unsigned long addr,
> -					    struct folio *folio)
> +		unsigned long idx, struct folio *folio)
>  {
>  	return 0;
>  }
> @@ -1166,7 +1182,6 @@ static void __migrate_device_pages(unsigned long *src_pfns,
>  	struct mmu_notifier_range range;
>  	unsigned long i, j;
>  	bool notified = false;
> -	unsigned long addr;
>  
>  	for (i = 0; i < npages; ) {
>  		struct page *newpage = migrate_pfn_to_page(dst_pfns[i]);
> @@ -1240,8 +1255,7 @@ static void __migrate_device_pages(unsigned long *src_pfns,
>  					goto next;
>  				}
>  				nr = 1 << folio_order(folio);
> -				addr = migrate->start + i * PAGE_SIZE;
> -				if (migrate_vma_split_unmapped_folio(migrate, i, addr, folio)) {
> +				if (migrate_vma_split_unmapped_folio(migrate, i, folio)) {
>  					src_pfns[i] &= ~(MIGRATE_PFN_MIGRATE |
>  							 MIGRATE_PFN_COMPOUND);
>  					goto next;
> 

Reviewed-by: Balbir Singh <balbirs@nvidia.com>

