Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 32022606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 23:33:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ApNxgbas
Received: by kanga.kvack.org (Postfix)
	id CAB9A6B05B2; Sun,  6 Dec 2026 18:33:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C83606B05B3; Sun,  6 Dec 2026 18:33:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B72466B05B4; Sun,  6 Dec 2026 18:33:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id DDDBF6B05B2
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 18:33:30 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 746FE1C42C4
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 23:33:29 +0000 (UTC)
X-FDA: 85515162138.16.810B670
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010014.outbound.protection.outlook.com [40.93.198.14])
	by imf31.hostedemail.com (Postfix) with ESMTP id 832BD20007
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 23:33:26 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=ApNxgbas;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf31.hostedemail.com: domain of balbirs@nvidia.com designates 40.93.198.14 as permitted sender) smtp.mailfrom=balbirs@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796600006;
	b=pJ/+muX2ws6EDnNde7KuV0J9FyUoC9lXPB7X9pCVGfiG5RBc4/AVl+JaqYdZtmUvd/6wMR
	IPEd/6XbKmeGRXXydf/LncbSm5WgzfPgm1V2QmXNtasI1iVGu+MtBtPC+AE6FkouzSFivQ
	MtQdpMaVulR4DZVzcsEZkxRWjek78mc=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796600006;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2eVqYImYMw+51f2CS6ZAsU//um2LSeWwBSDCD281Py4=;
	b=QdEEJLtRT/1170pBXyCJqfsXXHv0JR66J4eXmt0DulyHxMACn/zgP9KFXJoAqn55lV9xWu
	8r0ovQftau31KPgjnBky6g3IUvt6lY16LutgqXR3COY3ztcTagnKtEXxFhTRxV2Ju98wLq
	7E517hpaM4VClgyVB9sYWzTSjmyln0I=
ARC-Authentication-Results: i=2;
	imf31.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=ApNxgbas;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf31.hostedemail.com: domain of balbirs@nvidia.com designates 40.93.198.14 as permitted sender) smtp.mailfrom=balbirs@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eUEQlQKw4ZZnNmNDhreIBbqF7by6fquIVv1HBjHJO0T74W8JHHotmH5sx3v8Gpoal3NhFsHkGFzpDdDhOXzf7xxVVtbUiH/poESZi/l3jSDe9j694Ls/G82DibzTpZxpcLCsvfjTHcM4/DSpWfwz4xiVSmRmn2D7GZlHKF2nZaLaV4p8QhwGBPDNT2fptz7kSjX4x68klxZM/WmBzmLs420HV/S20aRy/E0w2xCVxJnAPZCPjx/nr94JJU4p5fd72B4Eyp5TSf9xbItWr6jOsnPUWzv+UJoip0TJy6TM4NOBDAAVxSDr9rh+HJcYBQd3PIz9aApgPEz2HpTCR2JD9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2eVqYImYMw+51f2CS6ZAsU//um2LSeWwBSDCD281Py4=;
 b=HdrsdZ5l9oNnMbptn7vesK+j6YuaWNmaWuKuTC3T3YUc+A6FZNDXC/NwPf77zBi+xeXRV6PteDW52o2ROqXc4TYFu5RZszV227jLN9TPsbvAcCnGJNS8qF9h662uA1XYaUfgE7lzw7+iWYham1zxvX3lVVzRIpNUwbH3l6/nmpornS86C2xmYTadQeDQce3HOFg7TTSVB0XPsSctl+3njW7VbkuaO2Nph1fvOxF9Nu54rv5LcL6yWsO2D7F9o661FskfIMWeC2rnSlLCEiYLAEx0dGR6ocCquz58JiPC4QZYJvl7AKt2y/Gp0F8vBu4jpmJBrSxAtIEG2cj1aB+eYg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2eVqYImYMw+51f2CS6ZAsU//um2LSeWwBSDCD281Py4=;
 b=ApNxgbasoOlqtdr6Bho0NOEQ9pgyqXJRtKdVM0LMWOkEmnS4X/u6Gy//JHsmHQdXEItX9Sdf9WLm+UrBmb5DGsRuqTeDGC7pBBb4UA3u8h8uQRJiD4P0YjnY3xD7RQTPI3+ehHA6oSkCuAKI1gfasd63eUvbB0m1w6JJsH1wRqEENMb4mDApHb0pbE02IvOt4DHvuIjTAbxmIUwRMhbd3iAdTorW3nXejk7kGZUnPJJs9Akag5pTBr//iXedNqSXEnvoErfwfE/3FclI6cKSYHVLBYGifTY9SFv5GJGS8tn/9ymF2Jd/gyP+Ln4AKyPu4D/53+yXCBkrkJUemO6LXg==
Received: from CH3PR12MB9730.namprd12.prod.outlook.com (2603:10b6:610:253::9)
 by SJ1PR12MB6076.namprd12.prod.outlook.com (2603:10b6:a03:45d::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 6 Dec
 2026 23:33:17 +0000
Received: from CH3PR12MB9730.namprd12.prod.outlook.com
 ([fe80::843d:c1f0:b2ed:4128]) by CH3PR12MB9730.namprd12.prod.outlook.com
 ([fe80::843d:c1f0:b2ed:4128%4]) with mapi id 15.21.0688.013; Sun, 6 Dec 2026
 23:33:17 +0000
Message-ID: <94ff4685-f43f-4cec-b479-2bd3807ab326@nvidia.com>
Date: Mon, 7 Dec 2026 10:32:54 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 20/31] mm/migrate_device: don't collect secretmem pages
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>,
 Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>,
 Michal Hocko <mhocko@suse.com>, Kiryl Shutsemau <kas@kernel.org>,
 Manfred Spraul <manfred@colorfullife.com>,
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>,
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>,
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>,
 Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>,
 David Stevens <stevensd@chromium.org>,
 Kefeng Wang <wangkefeng.wang@huawei.com>, Alex Williamson
 <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>,
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>,
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>,
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>,
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Dave Airlie
 <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Hagen Paul Pfeifer <hagen@jauu.net>,
 James Bottomley <James.Bottomley@HansenPartnership.com>,
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>,
 Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>,
 Oscar Salvador <osalvador@suse.de>, Muchun Song <muchun.song@linux.dev>,
 Dan Williams <djbw@kernel.org>, Rakie Kim <rakie.kim@sk.com>,
 Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>,
 Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>,
 Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>,
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
 <20261204-fixes_core_3-v2-20-9aad65727632@kernel.org>
Content-Language: en-US
From: Balbir Singh <balbirs@nvidia.com>
In-Reply-To: <20261204-fixes_core_3-v2-20-9aad65727632@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MEVP282CA0074.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:220:202::16) To CH3PR12MB9730.namprd12.prod.outlook.com
 (2603:10b6:610:253::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3PR12MB9730:EE_|SJ1PR12MB6076:EE_
X-MS-Office365-Filtering-Correlation-Id: 15601c3d-5f02-4de2-237a-08df53f14df6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|23010399003|366016|11063799006|4143699003|921020|22082099003|18002099003|56012099006|261102123227099003|261022075727099003|261026121527099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	EHr+k5miisBZwEC3Nf2ZBbl2U483zINzcDH2g064FmNDv2vlclTWK/ipTPxoF6NRCyAqwD1MOS1H7jom8k5Ao+oSZdGOeKD45AuiIRXnRoNv4jgkFqWkSH0pT7z+P2laa4K8uYIVakT0AOScdemzS6p8R5z2u9NSlw9miRxu4uNvXVltLn/29ULxKJtcrsORSD1nvpGf+lvfvrZjhs4HTVUNPFQ8f5y9rSxnWxWi9HMA704Sfl00e8hVPXCLadUtmvbOednEp/1P6C55zeAvz3yZ9xQh6o5/VjNM3qxl5dRp2tKjc2s7afP1hPRcoFwi19XCtNSooiG77HEV/nEu144M7JTwUJCTEj17uLqMG57PV027lW8JD3wqqqR2WMa9bDK9n2szxp0sTofVeCrS8zj/3jODDoO7O4PGHewoios+oX9QBtznNH2hvRyorvaPvcDUaFSefyEBLn31/QovoiBEP8oMbJjflv/SLq6Ut4CYoxJbgo95xrPOZMzR//hPvHEVEQOgztoDlRrWMx9uv+VM7lntzgAR5O7MToelvHNIZQoX7x8Zpdx3z+85vIlbB329ocKkVMtuykpKdMDnCFcwhQSoisfy9UFy/cfBqQc7Mo1yNyONZkpZJpkv0utqS5VpHuTA7u/d3DyGAHK7ZUEUsvXCeebcrZlqcPb8F2GFtBReMrdlmxcSC48tyXHDoP1nBopPvh/yRe/5u4gq9A==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR12MB9730.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(23010399003)(366016)(11063799006)(4143699003)(921020)(22082099003)(18002099003)(56012099006)(261102123227099003)(261022075727099003)(261026121527099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?V1cweTJ5ZW5qR3paYmJVR2ZmNm9yYmZXRldOTnBpWnlaVXorRWR3dGRKUHVX?=
 =?utf-8?B?dXdLRWZ0Ti96T1VKZlZyTGxQSWdCcEZZaVVUN0hFZ0trOHFYVjFsMEdNR3dJ?=
 =?utf-8?B?ZkpIazQ3dU0rbnNFNE15Y2dOV1RXb0tWbVlqdkVzdFdDaklFZ09kaEVNWGtH?=
 =?utf-8?B?MzZpRXZhOG15WE55QTFnNHVub1VCcitkQnlzN1hDZmMxdDJyNk9oVEJ4ZVR3?=
 =?utf-8?B?VE85d1ZPNHNjK3kzaThhT3RuY0pYWVI5cS9IUndCOTFHalFJL1YvTlZDQ0Fo?=
 =?utf-8?B?d21ldkJWbVNnamRoanhrdVhXR2VDTTI1ckhYOHdIbGxLNVFUODRmZFdxcUp2?=
 =?utf-8?B?dWVSNXZkU1F2NjIzbTcyWVdKNEFNUWI0enk4UXFKamJFeUZobFB6S3labXNn?=
 =?utf-8?B?VW01K2NLdGxWMFlrYjZOaGVnL0tWSkhBeFMzVExwTE9JU3dKN1FzV2pIZkN4?=
 =?utf-8?B?YzhseEVZKzRpR3ltNllnRGZiVERHY1Jia2lyNm5CRHdHVGRqa1BzNDFUM0VS?=
 =?utf-8?B?S0JlTjhYTHVYMW9xTW1RU1dXQXVFSGlUTEJwTURsY2Uvb0pLazVTM1pKdHdQ?=
 =?utf-8?B?OXRxK3VCRElCRFo2c29CQlhBSGZNUXROWTF5U1dHMnN2OGM0aXBBMHhkbTFz?=
 =?utf-8?B?VWRycmhMYW9oR2lQSG5UUmNHZEIwYW1YeWhDK3BGc0RCU0VEVGhzdzF5Smpl?=
 =?utf-8?B?Y3hwVVVzWDYrd2J4R2tSVE5GMnk4Ly9ac2FRZDRDb0lJemhmeE8xS3ExeURI?=
 =?utf-8?B?cTN1ZlZsWU1JOFR3dUxWdStsTHJZa0FoVDFaV1RZTkRrbmhjbGdZaTdnM3Np?=
 =?utf-8?B?V21kS0NoemRtRlRDaTJDK0NuQTlMdVdMWXBVcGtuUHFSQzJJYjdTbGU5ZFlN?=
 =?utf-8?B?MXNzYzlqcTJRWHhqcStpaE9jM3dXVWVYYnpSNncwQkdDSTlibzY4Y2VlTkk2?=
 =?utf-8?B?UThPTklaMS9iT1B3L2NyYXNrVGJmRTdwT3lxWnh0ZS90Sk4rcHgzZk9LY0JK?=
 =?utf-8?B?cE5GTExvYUtSWS9XOHNVcHlqcjZRUzBzK3hlQjd1dUlYcmh0NUpibzVKY044?=
 =?utf-8?B?RkJNL05HUnJvVFBSSk1VZUpVN2x1M1h6anE5dDJ0dWMxUzA1YUh3cVhlWVlM?=
 =?utf-8?B?dXpseXh5RHYxdlV4YzB3eUVZMk5KN3puTnhvemFKM09PS2VRRm81RkRwaHQ2?=
 =?utf-8?B?SFcxMk1PVTgwRTRZOHBYcFhrRmIyeDQ5YVV1SVV4VHdxNi83bEFkbkV0bEpT?=
 =?utf-8?B?ejA2OHlRMWNaTXhhOXZjZUEva25xZ1JjSnhsYnhTa05xRCsyOHlybllZSkZs?=
 =?utf-8?B?WDg3R29uRG1tcURla2pXTG4wN0dZVTJtWTI2SG5GSTk5MG1Mam85K3BYWXd0?=
 =?utf-8?B?Z0UwbDZ4SGt4L1Z2NkJmSSthRjArMDZEcDRtSnZ0R3lYeTJnbTRtQTB6VkJY?=
 =?utf-8?B?azBvVEEzMlF2SjdDMkxnMkNFN1psTGtWNjh0UzJ4a05vc09zQUNDeEpGaE1h?=
 =?utf-8?B?TDlXZEZPcVpUa3k5NmllMmNWV1NxcFhWUkxDZDY2NU1WVktNbk1wSUljVlFM?=
 =?utf-8?B?amdMYk1FQzZDeVlqblBpRlk0NGtlTjBoR0J1MmZIbGI3WVBHSGZ6bEVqS01p?=
 =?utf-8?B?bEFNNlNqTmkrSU9ZclZlZnVRc25nTXpRcUZkcWppd3V5RlUzcVZ5Y2Fqd2tX?=
 =?utf-8?B?NXJGcW5CNXF6OGRoOUpoZmtveWJBSXVWRkpWcDZWamlQZ1IxQmtzcjAwSEN6?=
 =?utf-8?B?cDFqUXpqRys4cWh0a2ZpUWZNYjVycWNpZ2NWN0dqeXNGanhaRHZwYmpxdDcx?=
 =?utf-8?B?SlhkSTEvcXlsZE4xQm5nVi83R1VmanNhZWtvY0wrdzFwTTk0KzRKM3llU0F6?=
 =?utf-8?B?amNiODFKaVhzYXQvZGkrNUE0WHNsaWszMUdRVGJwQzVla2xsQ2ZhY1hTSW9U?=
 =?utf-8?B?WEdtZ0M5cG1namZZcE9nMzFiREFnejRrUVpJbDhaTm5ZbVhJb1NEblJuTlRF?=
 =?utf-8?B?RDFwWnV2RnhzYndBbUFXQ0N3cjZ3UXUwUmdRMU1KZDVmM0plVU4zQXNDcEF4?=
 =?utf-8?B?dHB3K1I0LzgvaFNtZldXcENJOWNhYnl1by9UZTNGNWZqOHNzTXAyQzZFdjBJ?=
 =?utf-8?B?MU5HOFpDWGJIbG80akgzbGxaYy9YWjN5clNQNWh4TVhvRTJOK3FOcWhLY2tC?=
 =?utf-8?B?OUhLL0s0VDQrcjJ2NGpxVWYzRkY1bUh1Mk1jSnJ5ZE9ZTkQ3aFdSbXJZOEVD?=
 =?utf-8?B?dFN4b2RMQ1VjYTVpYUc3aER3Ymd2NG94a2x5L3A3WnJaOWhmSzJDQkpybVlY?=
 =?utf-8?B?TjE4WG16UldMN21lSjhuZVFNVzJOUGErT2VRR2FFS1FrSlJPQ21ldz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 15601c3d-5f02-4de2-237a-08df53f14df6
X-MS-Exchange-CrossTenant-AuthSource: CH3PR12MB9730.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 23:33:17.1366
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EkO45T7tc6P6bztzFPsowEW9jgO9/t4MK/TiAigQkhlGlA7NhlGGKzpyHNPw+tWsc/gpYNxsYrxuZB+y2k7prg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR12MB6076
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Stat-Signature: p8dufpjtahgcp7q3ns97pjp9e8wcz1ts
X-Rspamd-Queue-Id: 832BD20007
X-HE-Tag: 1796600006-20312
X-HE-Meta: U2FsdGVkX1+v7kgnbNESZLXRomoI0bM05VOvZSe13msDlaLrM9QEirVMRC6yyLsMBySGLxDbmBRhOGPHoObYM4icwsesM4FxRaziB6GrhGuGvebRy5DWzp/VPzuYD/8hJ+w12b4q4errpYkP/bZANebklUw5eXUo2LLNCgW+EL32DoOWRBLu/1Oo9rvw2YwOL6fj8xpyFY/wET+C5Cao7qZojGW1VFQHSnD+q00gdBnaqSj0g99DtnB3BDJZCnoOJ4GWXIBo0wN4nN9OwxZByP0QA3fC/oml8bPPbRC/xorJhVKWC3d+wV/KYtpSxS7uoB+fy46P1SlZTiMJAZwrL9/38XajxNDUvtoAJe7BeihZN4fYmA/IvGbdp5NGa+5u52WPMkn4GmZVcG2V9DrQIiIKmwHIF55umI4B5uAnl7Ih20+lo/fPLq+GpVqy0/Ezqhh78BXIuFWcycaZc16eVT0CqjwG9cKTHeRbl42/TpIwa9BpyeZrWjmHPro2UR6+RB/TUyB9C/1F6lPXPp4XKeM70wnQdMS0pMbc/2PGKJxy4OGIMtXxpqgmAKB5xFYWVRAddTXXkzClLOQQSR9hPhcLrpiH1Px+dOmnIqbHXrEi+yBNHRjB5EG6dJqIuZ/xjsKtqE9S9Z0reozA5SbZ6KslU1pVcEcaxUUlZenbS9zGWH2qIB5Sts91YTsATPwIgG5HgvjFIZhQ4Tws06nClbexqUz2bTtxdHnvUtJOON1wfC5q2BDPfa4tQxmg/3yFS1MzROKEwhtIH1ZKoEZueiyrXWNeKXq5EjRtOu/jje15BxNCzlKhHCCl/ddXzH02z7mqKghc/JImxeADJydJCPPHtY+xOPsXQaWKbSEFQy2LZZPrabyd+hZnIhHSw6+uQgG8x8RPuKYOjLHSlVAJL+6yY4krp84py+hL4fxFJjsV4ALZshOX6+9wpPGqcs9X8Vg10LOkVQsq9fARYo+
 Xl8mLh8E
 rH+PEaiEqBtNOA1WWfcAA40hQZTjmelqBHtxgSP8NvS3gx7noT1w5ZsJUzXjZajE9kwF1H1gfOPBUL/4COX24Dm9IiNxU01YIycxCWNN24bCFgaJ+wx1B2DkcxCSMz4q9mIrLWxAMS/Bxw+UEGZKRauGma7N3M958bXkrUgUvuMg5KHpxAr4Va52OO8sAg5hjHiC98izDvlOnM0+dq4l0jRS9KpM99A6i/c7+irCCYaGpie15Lyxg0QLnnPISEtdeuMmc7o89xWgHJ1XbOom6caEZaU1s4d1GdLGkX2m64IJFzkZ4jMDgajRrKf0NG1saA/AmkcfJnergRJhrWVw/ofyLndcfsEEIZR9RnvAMi6MpVYEJjz3Zf7iKzoUjJjVTz5r4uqHjiNBE7tiIzIZS2uWN0W0WfdeZnUoQB6Lzq6rsuetYwamgrsqDNngS97Rb4xM+H4ZLnu/C/grB25T+aKvm4+j3N1t4D3cRBZhBaFfDVZrJvm5y9XkkiXBBm+A0JjD4qqcfxCLlbeJtnMhoi0/9ZSsx76ncDJrXEAbAgBfj+tQSEdRmjqvzPPTUKGOlneXfivmMkeNd7oI/te6RqmzJoxgxlQwRXyM+kvfOnEWDrej/V5zqCwS2HqAl3Rb1hm/9YHjVYNLhlD3gqosKbM+ZEpNDCs0uLkOfX0Tf4re8Ffv1K1yJvmQ2cRaBuSebzHbQ25zjFN4KT1eug87i1rZzIyMveCsWkvfah5Vs+Dyx51YWWJaInNGxd+X+Ks1unrNWOc5J+1nYEM2MSHDIRawtw7yGebAV0M110Bl1ULEdoDNXAeq42XtOetAT4HmbP3aPTaQJREUuiUEtWa9VLWN9uuEzfdlBzSAFItymxMQfaBWu319i5LguvNprDBX9fPFf
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/4/26 11:50 PM, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> secretmem folios are removed from the directmap. GUP refuses secretmem
> VMAs for that reason, but migrate_vma_setup() hands out secretmem folios
> to drivers.
> 
> Consequently, drivers that are not aware of this might access these
> folios through the directmap, resulting in a kernel page fault. For
> example, test_hmm copies the folio content using copy_highpage(), and
> nouveau and amdkfd use dma_map_page(), where swiotlb bounce buffering
> reads the folio through the directmap.
> 
> Note that migrate_vma_pages() refuses to migrate file folios to device
> memory, but only after the driver already copied the folio content.
> 
> Let's fix it by refusing secretmem VMAs in migrate_vma_setup(), just
> like GUP refuses them.
> 
> This has low urgency, as it requires a driver to migrate secretmem to
> device memory.
> 
> Fixes: 1507f51255c9 ("mm: introduce memfd_secret system call to create "secret" memory areas")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: adjust description and comment ]
> Tested-by: Gregory Price (Meta) <gourry@gourry.net>
> Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
>  mm/migrate_device.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/mm/migrate_device.c b/mm/migrate_device.c
> index a953e7acbea61..578a4419bb083 100644
> --- a/mm/migrate_device.c
> +++ b/mm/migrate_device.c
> @@ -13,6 +13,7 @@
>  #include <linux/oom.h>
>  #include <linux/pagewalk.h>
>  #include <linux/rmap.h>
> +#include <linux/secretmem.h>
>  #include <linux/leafops.h>
>  #include <linux/pgalloc.h>
>  #include <asm/tlbflush.h>
> @@ -772,6 +773,9 @@ int migrate_vma_setup(struct migrate_vma *args)
>  		return -EINVAL;
>  	if (vma_test_single_mask(vma, VMA_SHADOW_STACK))
>  		return -EINVAL;
> +	/* secretmem folios have no directmap; GUP refuses them as well. */
> +	if (vma_is_secretmem(args->vma))
> +		return -EINVAL;
>  	if (nr_pages <= 0)
>  		return -EINVAL;
>  	if (args->start < vma->vm_start || args->start >= vma->vm_end)
> 

Reviewed-by: Balbir Singh <balbirs@nvidia.com>

