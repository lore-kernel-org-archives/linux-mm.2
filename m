Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B67ED606A33F
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 21:55:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=dP6vDPzQ
Received: by kanga.kvack.org (Postfix)
	id 74A676B067C; Thu, 17 Dec 2026 16:55:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6FABE6B067D; Thu, 17 Dec 2026 16:55:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5C2696B067E; Thu, 17 Dec 2026 16:55:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 26DF86B067C
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:55:03 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 9A16114042B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:55:02 +0000 (UTC)
X-FDA: 85554830844.30.098D1F8
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012039.outbound.protection.outlook.com [52.101.48.39])
	by imf18.hostedemail.com (Postfix) with ESMTP id 730231C0013
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:54:59 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=dP6vDPzQ;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf18.hostedemail.com: domain of balbirs@nvidia.com designates 52.101.48.39 as permitted sender) smtp.mailfrom=balbirs@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797544499;
	b=QtWZsFBSzKtasnKfNVCwzZKFx7zz9UWhbd457uhHXfz4Qp9Mc1J8/MX50LZRTe+Mxtjv7o
	bYOzCRlqXEFfcBoOHi4trMu/Wp6fcgCB2lGNwmdvi5tbPLE83aeamq6aFTHzmekYoC7lmP
	BLS23IRRkWnO4e19DQn3+V+EDWVX0SM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797544499;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4eL/4VyFNgSaVg2/6hS9rVB10CE5fe4NWJ038PkQMl4=;
	b=I5xAOfMlzfYg+sqZt+/t63DvdMtJIVy/LIT6a6h1Qfq6SL/gXTVMWiQf/9X/Yy48SQk6zT
	YkYZPYtV7aQNYnix7d+SRNm9Zj08Yf+J+mczj2raFbBIsK/S7aYMTDrcRNHmxbqmSgC1am
	UCy71kwAKSagNk4p/wiLcg5vssGkOtY=
ARC-Authentication-Results: i=2;
	imf18.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=dP6vDPzQ;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf18.hostedemail.com: domain of balbirs@nvidia.com designates 52.101.48.39 as permitted sender) smtp.mailfrom=balbirs@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=v/honD6mhOoCklMUJmBA+DhV06vVMWNH0lBRmfwDYld/LoPJcEafhp6D8Z6/niatBQtv6TUeY0idDMAQAiq/hW8z9+GkgkaaerMQ+Jr6Nvkl7aMB1rfdBnaDquzRi0bowE2Z18udpj88+pvN8lu7wEY1SpyRfvuQyjTyuCBlS3ZTVFlsCA6AmpnOQe6TnsTedTNBe2Ep9e05LVZCbIWaw/TW4m8WTFHSI9WU5DRiCMKhoj+tyX3crKKmUxJPLe2OvengeIPkTxDpZ0DB7tscGYjhJ649AhPTN0iFt8ahNNkx8c8ze+iMzMfV1w2TpRIbTeCPhwNWHtAm+BYtwswF4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4eL/4VyFNgSaVg2/6hS9rVB10CE5fe4NWJ038PkQMl4=;
 b=UUULRE0rBm/9boueLUVKaBp9lqnXYa0gkPqALiFJDJp+TJZAQcPdU4fdbyP9eZLVEs+qWtKCkQwnRjKE1U3Dw62nL8dZLsWwPAJGJD7FcTIk8f5TtH2PNZvGBlgVzytTEtLvpxYVRrr5nuYps/8fG4MEYFcmm6YC/F+k6P3ibt4pYG6HQjqOQ//DMP6c0m3Yj8yuI7KPVybfIFQB0MJQSwHT+lJgUG6igZpUhBgtkFLvKuepBDUtR3yQU7SK9WYJeTf99yXoxvlFMDB58afBkOjZQnm/l77sQ4JqWVQ6hnN4yf50MufaNXDnaLDW6aWLjbSShEx+Rl3ntnzBsX1hDQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4eL/4VyFNgSaVg2/6hS9rVB10CE5fe4NWJ038PkQMl4=;
 b=dP6vDPzQ/UsC/1l1JuYiTB5BmOadiSWBIvwkCNRurjQebSRm5Htk0XZOPhux+etQd3TnsaLueRhIRdOPXNicfuQPpYUX1HKfQqitsVc76n9qw4ZTu2YfiFJbo8lD4QWwYGmXolmxqiKfoIhxkPW9ieVkkOpUAoqac0XJkuuXAJ3wDgPgUEyoz6fV7cw1DLhiDScjOv4WPAOXhZ61h4wJArF/P+a0lkUUUyLGUznTjDqxPyaz4IZwXhBC6QqaE86wHtAcwAeN87Jo0499goP71rt74JcAigN8MDk1LxPPZEE8m2qB7IX42BFO/b1AkBDfr4YWCAxv16/rmC68m24qOw==
Received: from IA1PR12MB9739.namprd12.prod.outlook.com (2603:10b6:208:465::9)
 by IA0PR12MB8350.namprd12.prod.outlook.com (2603:10b6:208:40d::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Thu, 17 Dec
 2026 21:54:52 +0000
Received: from IA1PR12MB9739.namprd12.prod.outlook.com
 ([fe80::769e:ca66:82fa:aaf7]) by IA1PR12MB9739.namprd12.prod.outlook.com
 ([fe80::769e:ca66:82fa:aaf7%5]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 21:54:52 +0000
Message-ID: <62134689-4849-4757-92cc-0aa7956988f5@nvidia.com>
Date: Fri, 18 Dec 2026 08:54:29 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/28] mm: various (non-urgent) fixes, part 4
To: Andrew Morton <akpm@linux-foundation.org>,
 "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Yang Yang <yang.yang29@zte.com.cn>, Xu Xin <xu.xin@linux.dev>,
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
 Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org,
 linux-cxl@vger.kernel.org, Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Lorenzo Stoakes <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>,
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org,
 Chris Mason <mason@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216230418.a0b8c6d572679fdecfea72ef@linux-foundation.org>
Content-Language: en-US
From: Balbir Singh <balbirs@nvidia.com>
In-Reply-To: <20261216230418.a0b8c6d572679fdecfea72ef@linux-foundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ME3P282CA0006.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:220:80::16) To IA1PR12MB9739.namprd12.prod.outlook.com
 (2603:10b6:208:465::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA1PR12MB9739:EE_|IA0PR12MB8350:EE_
X-MS-Office365-Filtering-Correlation-Id: 1577d3ab-bf2c-4141-e804-08df5c886145
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|10070799003|7416014|376014|18002099003|22082099003|10067099003|261022115727099003|260925021311599003|260925021911599003|260925022911599003|261009223027099003|261102123227099003|261021130227099003|261021123027099003|261028144727099003|261026121527099003|261026140227099003|261022113327099003|261022075727099003|261021121427099003|261022105027099003|6133799003|11063799006|4143699003|5023799004|56012099006;
X-Microsoft-Antispam-Message-Info:
	UnZtlKU+i4af1LfWiLfyaMpfEdxTdxD/cRZh5YkhWnoEKt8eVOypWqaUB13Hxb19oMG3jwpxZCbre8zVF9tHFLLaaV4HAu5W/r0a0oSqCvfCeMPiPEKZjUsml5swoLxrLxXbUE0hgS/Oo+tuXer1Bwm3Z6PsnU0Pj7wTknIINCf8btMIPVwHGdiGS0sKwM0vHzUQ8XWFd/j9l5JvVSlEshdVY2TTAz7UuxEAp9VSLMmxbdpRWwM35r7+fK3cE6erQZqSlJpvJZMTWWZ4k3lqIIQe/c1R4tPij/pmidIYetX7JGRSogwZrVO8dZK3Io+tyOdG2I5rIUj4tTg4qN/z1scbmoNRw09lgFuBiHScfhJjYXf9xTgA33K2PVpmGfgRsBQTXuuWwXcHolxAnlZtv/6ATp97XwwxNaPDT5KGDCGZbQjJsxzNKGtR4XaDaYlLFYcfCYcOSuNoz6jhQwuMcBhjFMPFoWJ22co4QLEEMo84N0GfHR7Yjw4h/ZU9fCmAGEe3ivlZc4Oj0bfFI8JJzXn/hDPR5H1Qg+uyGK89+Yi+WCvG1Aoyi0QffVUeyUG7naw/zL/nF41fJwPkxceokrHd7FE8mc+1xaDMCNgZ5wXcqfN/FjpXrwgcbwha2aRTwr9WuUtYBasW0nX5BZ4GVwGXSBFnOJdbQZUBby9Qf5I=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR12MB9739.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(10070799003)(7416014)(376014)(18002099003)(22082099003)(10067099003)(261022115727099003)(260925021311599003)(260925021911599003)(260925022911599003)(261009223027099003)(261102123227099003)(261021130227099003)(261021123027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022113327099003)(261022075727099003)(261021121427099003)(261022105027099003)(6133799003)(11063799006)(4143699003)(5023799004)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NkpqNjBZenFSbWNBRU5EMWUvdTd0RDRicDVIdDhHL1JvOEc1QS9qMFRWUVZy?=
 =?utf-8?B?NFRXVTFCbFF6VklUWitWd2dTYTBOQnZtM1dQdjU3cEsrVktrOFhlYW1ILyto?=
 =?utf-8?B?b0ViT1dHSmVmK3RRVW1iYzZ0TDNvSjBXb2paVVdHY3pqdlJEOVRXeVNiMnhZ?=
 =?utf-8?B?bjc2ejZiTk5BNFZRUXUrOTBVMGxIK3NDcnVETE5XY2VwMm04MDdQaUt3OHZi?=
 =?utf-8?B?ejhrY3ZmblEyY0FYR0RqMTBmRkxxelRIbVFrVm91V2tFYjBoWXhadWN2ZTZ4?=
 =?utf-8?B?M0psZEcyQmNwOHplc2FSQXNqL2xveTBkbGt0QjV5b21GMjRBYmVReC9OQXg4?=
 =?utf-8?B?R2lsSTBhOHY0YnB3eEw3SDVxOXh3Q1RBcURDWkJjK3dDQWZPc0M5MitGWjBm?=
 =?utf-8?B?Sm54QXoyRG5kelV6N2J2dTR2MGpMU0dDdkc0SzQwVGpzVkVTN1dlZ0NZUHEr?=
 =?utf-8?B?a290VzFQYmxaVXY0TnJKRU0rMWoxZDdjYTNlR0FocDBiQjYrMU1KSWxkTmVJ?=
 =?utf-8?B?dUFUVEx2dy9Semt3amEyaVNWdjFkUkNNbmdjbEliWjBUaHhyM3VQeE0rNWNL?=
 =?utf-8?B?eGdtU1lkRU12VHBiYmxZa1A3TnJLRmRyUGs1QUhPeVFYU3ppRWcrUGhOaGxH?=
 =?utf-8?B?TmM5STBHM3BmckM4bG9qVjhlakl5Uk9XMzNxbmlBRmkzUXVjd2lkeVh1ck9O?=
 =?utf-8?B?ZUhVbmpKeCs2cUFuWnBSUWVZMDBXbzBhNUM2SnNLTzVueVlRT0dKaFRoaks4?=
 =?utf-8?B?NDA1d1Y2TEg1Q2cySWk0Z0NtZWlGS21qcUZNR1d0b1djSXJ3SU1id2ZOaEcv?=
 =?utf-8?B?S05tNjE0L2dEM0FWVTdWdkV1QzU5eHVxMzdIYkNVNjdxLzMvVm03aDBPaG1F?=
 =?utf-8?B?djBwRXRXRmsycEM0ZEJCcUFPSEZuSkdCdnlnamZ5bmU4WmhiTXcyWkw3NzRm?=
 =?utf-8?B?aUd2U05PQVozQlhzTW4xb2FuS2pwNzVmSDhFYmc4SkVldDByeStQeTZJR25Q?=
 =?utf-8?B?R2pBeUdlRFIrSktWbHRqYjFSS1hVQjVXODVxaktLNTI0SE8reWRmZFNxbkN2?=
 =?utf-8?B?TVluc0IxZFhXdVVrU2ZRTFcwemVYQ3IzMk4rZFU5NnphY1FWMlN5aTRQWVJ1?=
 =?utf-8?B?U1pnWHE3TURwVDVBR3Q3V0Jlc0JQRU9XK01oa1Y4eDZPVlYrSmVscmxUSC81?=
 =?utf-8?B?RVlETCtNeTZURjBnLzU4OXg2ODRHd0VHK1c5YzUrK2hZM2NldXFLVTRrQ0ZK?=
 =?utf-8?B?b1AwK0V1bklVTmpyQ2VPd1R1VlcrU0tpMVFOUUU0SFMreVlyVU8zL3ZnbVBy?=
 =?utf-8?B?dDgzQ29OeGF4MlAyTUhRM0d0UE5kS1RCOHBhWXFCRmkxYnRNay81bmpra3dL?=
 =?utf-8?B?ZFRpaEM1Z0ZpMjhpMHdTdTg1R1NHVHlTakFaK3RmeVNsdjZNY1pTQ1hTQWtS?=
 =?utf-8?B?RU1VaHE2S0F0c09LR2pJMElpSkN2cHE0MUw5d2M3aFovemJJMThGQ09DVGht?=
 =?utf-8?B?NEpzb3FndmUwVzRBcE83K2dHbTVUVU1RMkZQY2ZlS05NcW02b0lBY2FRaTY3?=
 =?utf-8?B?WmVydGVXMlV4R2Y4QVFTRmE0S01WenkyVGZyc1RMR3IrMXQ3QzhXTXNxSUNz?=
 =?utf-8?B?dFNMWkdIOXZRamdZZjdxaUxPNWpBL1BkZDNJeFhpb3BnNzJRWXZmeVI4ODJa?=
 =?utf-8?B?SFJ1NzlZRzN2SnVCQXlKWEVSL3BLdTU1bkJhV2pONHJSQjFib0htOU5hS0Jw?=
 =?utf-8?B?MzJjSC9kK3RHRE5ycjVYR2c0QkRhRmhUWWUwSVhtUlhFSFRvc1o2OXlwL2JE?=
 =?utf-8?B?d2t3RHpmWStvRjl4ZTR5elI4UHdRbGw5RS9nSld4ZWpBTHh2RUl1ZHlGd2tl?=
 =?utf-8?B?T3hRcEJlYVNmTTFSb21JQnRTSmJyRzdYcDQwYWJsUmFwUHRUWWlSYWhxaUU5?=
 =?utf-8?B?cVIrbnBLdEpnM2E2akxzWldhbnBWYUxJeit4ZlU4VExpK0RSZkhzb0ZvQjNZ?=
 =?utf-8?B?dXRhU01FSFI2WUIyY25aUUJRWVpVSXpUL3lObER6OERuMDhqMVZxU3BSakNH?=
 =?utf-8?B?WitsMlQvMisySWtSeWI5WENJQzlJUllLWjAvdjBhR1BoOVoreFBQd0xXSXhZ?=
 =?utf-8?B?cmhsUzBjdnd4SW80SW4zRHdlZFo4ZXh3MTBEeWNqVDdoWFpuRWV0aUpwL21r?=
 =?utf-8?B?WjRPbmVNbzFGNUpoY3kvSUh5YmpSVkU1MW05UTZIODlXRGk2NWZnY2ZyR1Qr?=
 =?utf-8?B?YmlzNEpub1RwcU1qREVsYktta0pSR1UrekZoK0lELzd3bWVtSDdybEZuY3Z3?=
 =?utf-8?B?aGl0ZXI2Z2E5UHhjUUF0TEZXVTdDbHdHb1BJZkFZLzNpRmVlYWpWSmRrMG94?=
 =?utf-8?Q?9YaiV7FAE8FF1LCZW/QEuO8/rdtD5607MT8htHD0GcjE+?=
X-MS-Exchange-AntiSpam-MessageData-1: 60fcWZPqPuoP7A==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1577d3ab-bf2c-4141-e804-08df5c886145
X-MS-Exchange-CrossTenant-AuthSource: IA1PR12MB9739.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 21:54:52.8561
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: b2aIsczoqHG4sZ6XZnevLLGJotzhN8Yv+0S5I/QNEs4PZsfXzeETRmhom4IT6D9UALZBQIF112ElMevGND03TQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8350
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: mqh4m7erb4sdbjb6czqe71kg5cc4u5cp
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 730231C0013
X-HE-Tag: 1797544499-444492
X-HE-Meta: U2FsdGVkX1+dr4Dw8/lkDogs4Oquswx2MquBWwUtluYektzBiUieGF6umRM8CP8F7Kc8uM86HqtIKcgQ/Ae5RWmSPWlchBJ0FtEnyPShWzeE0NpunrixfAWoNA7auhUIMD4VmXfkqVM5FVfnEKLKyOz67uRtCXSDLi88Z3y9Eati0e6ckqCmEF4Mx5spIAs+g4X2m2ddWWPSqOzNQMcCwItGtVcikFE1nvTZUbxSpMeL0QRIlu+WPUZ9gzacYysC0FbPPw170f43KGP2ohMobZ1IOcV0t1ZILw7HoMZVfx6Ozg99Jpy+fR/dAmyykLJHHgpkouMeZ5URrW9OKZLEbe15cL0S/gptNjOyYiLiZ5GCgcMxQRJRUBW9S+kId4EnPwB57CM4sMk6Q8yNMfmMFkrG0/IVT/MSMtrisMCjUoKYYaDCkyO0qUq0GuMiiVO404XQVj8DrGuwrCpYmecU1lm1mnqve7e4kAGakzn6j72uzIgAPbT+JnrqbKdkdmnQDO0sOFgvrRPpqCzLy+q12y3qGjF73s4ynLf4KcyZElosmiMmSg1Rbdb2YyXXQY/ev3kMUIghIrUmC/irN0X/RZ1Fn+C+vk0+IhcNpDHVFAGhPmHyJN/XmwxFJHWmSR/WbvlJM5+UVaihLtopSD7JNCTDajop+F6LwprEGXozAaJu0LI1vYjBdDg4bLwi7xdVjouHYW1PDAGAxLVpyt5DZxoruvcBpcRnDli9Xab70MuAo2BvZ1y/3cfnLkfyW6SLuvxyOGjIHP5f6DmDUq4eN6Y1y6eWKT5c3OX8zExZTpCrU+rQP/qWZz9UGjFoCoAyMfrrrDyzYVIzIXyh0dx3qQ1YwV/xOroAnibXJuW079YTE6UTsaL5n5otJmF8uWeDVwfjFPV5HYrTYRc5JjdGhiNTzNbPCb2/8NUi66fpx9Vq8L7jXCTu7+6j+iWa4SPJmalSJU3sl9SYcZEmmdV
 UinneNIe
 cqSTmQa3/xCl3OZftxFOegmAYUto7F1VR8QMOiHmqCBSB1zi4HbzKc3rwPHWVQ5m6zauscQd44e/iTp9XyvD8MDnoY43+Ng/CcFtNv5mdIwtAY09uDU8HiPvH9DNedpNRLtpdw1+KNzW6gOuqRiA9TDoxUMK2jzzi4XKaFQJ/wKL+cw0cpUQ7Bl23nLdhBjSCgv0Kf5UGX2pnTBjvOaDi4xk5IyZg7pzXydPV0DeOOTv921Og3uukPgK/RJ7fQwLt4Hn6S1AD8/IhloLeTAGgDF/aJBMF9pMBHv9yccqSjoeMwT9Ybb2y0FVX9KLl3tL22P/ezJHXJcacQTxrQCT35vejmkTJ0xnS7bqx7Otk6krEagc9ZJ7TLQCqQFX51D43mkaa+HvT8xPV9iOsMQWoZCRQxgVjiZYixtNb9QbiZP61iBL3UgAzG/ec7XilUSWwpqBEss2fXTRqGj4nSv6nE7sjavz55MvFV4ZDwCAqMG3TiNXXjCpTcNYtAnlDIJRKCmI/BoF7T1h661HpV0vR815qwNGiiUBb8+7SGewPw+vWfoNTDBjv3mXg+TfWxQ6k5LXV3XVh80nOLTRfrfzn8FB+0XSK3Hgsdbhx6hTXbP25z4rxezZNrzCssm9r8GgzPcBIN18ocTA3K8ta6iQTTvuU08FxwRjUbkVeEXZS2llSe7vZdY7Yz5QzIt3mIuQcPumvF/wZr3vErpuKfZfvJr36VRhBptn+rUg86W79Pw7GV3WovkzEuMhEJPunfA6BqroGH/ar10OlnVfQk/OOBoskCRLI8LxH1Acz8PObaVUa+4TXj9PMlKCYvVmHejoRhKYHxzq8QI6IEfjKPQ+xzNN9mrFFWBXUENyd1f1jJrrYwct8/yniCP17VfNR7GAQxQ+x
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 6:04 PM, Andrew Morton wrote:
> On Wed, 16 Dec 2026 21:03:00 +0100 "David Hildenbrand (Arm)" <david@kernel.org> wrote:
> 
>> here is another set of fixes for core MM that I will pick up once
>> ready. Nothing really urgent, mostly just low-priority things we should
>> be fixing.
>>
>> Primarily fixes for AI-reported issues, with some fixes found while
>> redoing some of them properly. I include 3 patches that I rather consider
>> improvements than real fixes.
>>
>> There are some nasty migrate_device issues, but they either need OOT
>> drivers or are harder to trigger with selected devices:
>>
>> - "mm/migrate_device: don't block on folio locks when splitting"
>> - "mm/migrate_device: split PMD migration entries of all processes"
>>
>> And some nasty GUP corner cases:
>>
>> - "mm/gup: don't follow special PMDs and PUDs"
>> - "mm/gup: fail memfd_pin_folios() if folios overlap"
>>
>> I did a bunch of testing (selftests, some targeted reproducers/tests).
>> More testing is always appreciated.
> 
> I fed the whole series to testbot.  Seven hours, oh my tokens.
> 
> Rock solid.  22 of 28 bugs were reproduced and confirmed fixed.  No
> functional regressions detected, no performance regressions measured. 
> And it was just brutal - check the first couple of paras of the below
> report.  Please add
> 
> 	Tested-by: Andrew Morton <akpm@linux-foundation.org>
> 	  Link: <this email>
> 
> to all 28.
> 
> As usual it found a bunch of unrelated, pre-existing bugs along the
> way:
> 
> - mm/kasan/init.c: zero_p4d_populate(), zero_pud_populate() and
>   kasan_populate_early_shadow() drop -ENOMEM from the level below, so
>   kasan_add_zero_shadow() returns 0 and memremap_pages() proceeds with
>   no shadow for part of the range.
> - debugfs split_huge_pages with new_order=1 on anon THP hits
>   VM_WARN_ONCE "Tried to split an unsplittable folio".
> - lib/test_hmm.c: two lockdep splats, from memremap_pages() called
>   under mmap_lock and devmem_lock in dmirror_allocate_chunk().
> - KSM, max_page_sharing=2: a migrated two-mapping KSM folio ended up
>   with three mappings.
> 
> I'll prepare, review and test patches for these, toss them onto my
> bewilderingly large pile of drive-by bugfixes.
> 
> 
> 
> Six x86_64 kernels were built (KASAN, lockdep and CONFIG_DEBUG_VM; the
> same plus race-widening instrumentation; and a non-debug performance
> build), plus a pair of powerpc64le hash-MMU kernels for the one patch
> whose bug only shows there.  Tests ran in 64-CPU, 32G guests with
> slab_debug.  Each patch's claimed failure was attacked on the unpatched
> kernel and checked again with the series.  That took 21 targeted
> reproducers and 15 race tests in which the race window was widened by
> delays scoped to the test's own tasks, with counters proving that both
> sides met.  Nine uninstrumented race runs followed as controls.  Every
> KASAN route got a fresh boot.  The guests were set up to reach each
> changed path: device-private memory through test_hmm, an emulated
> NVDIMM placed high in the physical address space with 1G-aligned
> devdax, ACPI DIMM hot-add and eject, iommufd, udmabuf, memfd_secret,
> AF_PACKET rings, KSM, UFFDIO_MOVE and uffd-wp markers, 1G hugetlb, swap
> on a loop device over tmpfs under memcg pressure, and the kernel page
> table dump.
> 
> With the series applied, 28 adversarial tests tried to break each fix:
> opposing race orders, partial progress, teardown and bounds.  Thirteen
> fault-injection runs used failslab, fail_page_alloc and staged one-shot
> fault points to fail the added and changed error paths at their real
> boundaries.  Each run checked the caller's recovery, not only that the
> fault fired.  The mm selftests (run_vmtests.sh, including hmm-tests,
> ksm, userfaultfd, hugetlb and THP) ran with and without the series. 
> Thirteen performance suites (25 measurements) ran on CPU-pinned guests
> with the host idle: GUP-fast and pin-fast, slow GUP of THP and 1G
> devdax, blkdiscard and O_DIRECT over mapped pages, HVO, ptdump, device
> migration, shmem read and splice, file THP split with reader latency,
> anon fault rate, MADV_COLLAPSE, udmabuf, kpageflags, move_pages and
> populate.  Each was measured over at least two boots per kernel and
> five trials per boot.
> 
> Result: no defect found in any of the 28 patches.
> 
> Claimed failures reproduced without the series and gone with it:
>   [1/28]  ioctl blocked 1.8-11.9 s on a folio lock; 0.4 ms with it
>   [2/28]  kernel BUG in remove_migration_pte() after fork
>   [3/28]  fault folio split (instrumented); uninstrumented not seen
>   [4/28]  unaligned range accepted; -EINVAL with it
>   [5/28]  ksm_zero_pages leaked 1024
>   [6/28]  stale page flags on device page reuse
>   [7/28]  KASAN use-after-free in walk_pgd_range(), then a GPF
>   [8/28]  UFFDIO_MOVE moved a KSM zero page; -EBUSY with it
>   [9/28]  migrated KSM folio merged into another
>   [10/28] GUP followed a special PMD/PUD, refcounts corrupted
>   [11/28] vmsplice of memfd_secret pages: 5073 of 14553 succeeded;
>           all rejected with it (the oops itself was not reproduced)
>   [13/28] populate kept going after SIGKILL: 50005 -EINTR vs 1
>   [14/28] khugepaged collapsed memory in a reaped mm
>   [16/28] 256 pages of data lost past old EOF in a racing file split
>   [17/28] snapshot_page() copied a third page
>   [19/28] [20/28] splice and read returned zeros for a filled hole
>   [21/28] guard marker dropped
>   [23/28] poweroff hung behind offlining; aborted cleanly with it
>   [24/28] GPF, KASAN null-ptr-deref in the PUD fault path
>   [25/28] page table walk race (instrumented)
>   [26/28] mmap_lock write wait not killable
>   [27/28] move_pages() of 2^31 pages returned -2147483648; -E2BIG
>   [28/28] KASAN slab-use-after-free in cgwb_debug_stats_show()
> 
> Not reproduced without the series (tested with it, no problem):
>   [12/28] overlap is unreachable through udmabuf (inode lock); the
>           iommufd route gave -EBUSY with the series
>   [15/28] 120 s UFFDIO_MOVE on powerpc64le hash MMU, 88k moves, clean
>           on both
>   [18/28] no deadlock in 165 s on either kernel
>   [22/28] needs a folio of 4G or more; a hugetlb control passed
> 
> Performance: no change beyond noise (within about 3%) in 24 of the 25
> measurements.  GUP-fast over a packet ring, whose folios have no
> mapping and so hit the check added by [11/28], took about 405 us per
> 512 pages with the series against 190 or 370 us without (bimodal
> without it, cause unknown).  mm selftests: identical results with and
> without the series.

Andrew,

Thanks! I am wondering if it is worth converting any of your lib/test_hmm
changes and other tests into a permanent fixture, do we need a new security test
suite for mm or should we get a new updated skill?

Balbir


