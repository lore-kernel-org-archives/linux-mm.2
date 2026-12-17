Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1499D606A329
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 22:15:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=W8CeIF/e
Received: by kanga.kvack.org (Postfix)
	id E80716B0684; Thu, 17 Dec 2026 17:15:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E2CCD6B0685; Thu, 17 Dec 2026 17:15:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CCD5A6B0686; Thu, 17 Dec 2026 17:15:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 9DFE26B0684
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 17:15:47 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 146C1A0497
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 22:15:47 +0000 (UTC)
X-FDA: 85554883134.13.1A1411A
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010058.outbound.protection.outlook.com [40.93.198.58])
	by imf31.hostedemail.com (Postfix) with ESMTP id 0DB4720016
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 22:15:43 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b="W8CeIF/e";
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf31.hostedemail.com: domain of balbirs@nvidia.com designates 40.93.198.58 as permitted sender) smtp.mailfrom=balbirs@nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797545744;
	b=DMZLAgcYG15+0es3G/c7fS0nK+NWNhLRoG/FUJnGvDXUR1GJGIwMhfQ2R92XhZ5anTJYdM
	R+Yk616X7csIl1tkdwMmwQVJxH+Qb7Mr8UAfZBnKcpbhTSaUdWQ5pi0FEKhui+g7LVyOo7
	3ps6ACSS/a0b1dljdPn3yCbtOUMNz4M=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797545744;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6ZqkEhTAQbqUACRZy0YT2SkccERcwfxYoIx3mGzDm2s=;
	b=OJerajTlztmoUv2qQdmgI2umbPjkfCBSYZR01WEHWBSdJ2LkKuYaf/s8WhGbHBdnDB60Kg
	C5PlBA556NZq045iB0p56X6m+pjPp9dt4ZSm8/ygjwpv1kNMMBbIWrtctCiToOaKQNsasX
	HKPVuuPlUkRSXxwGGuit4Xn7GckjLYo=
ARC-Authentication-Results: i=2;
	imf31.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b="W8CeIF/e";
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf31.hostedemail.com: domain of balbirs@nvidia.com designates 40.93.198.58 as permitted sender) smtp.mailfrom=balbirs@nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ln/Lm6N6s75lJMpBgUZzstu7jFwixmDtWF3oeANXTxX5Xl807P1UqEUAZ+X7YVkj4QaVJX32x2Ne+JzWHChA+VpWZ2iQ1tQ2WFVgGtKM0KIc7UvFYwMcwGizxsHOnESRh1Xn1Xlmmc2b0rtQTP+vBPJ2IHGCvVbW+Dd7LV5NS5rHaYNtV4ksWt2VOTuvqMA3fDMmi0wwEWTUTQPANDAguWQrzMyTUYmQxeqnf2ETu74vU4Ayxmmzi391/oPEN1pDEhZw9hWvTr/LkxrM6KWohmnti22ZzEmZ/pLGMkgyt/fXhHLUY24TNe/3FDHqhIRWs8NPiVYV62yAH3qwwgTvsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6ZqkEhTAQbqUACRZy0YT2SkccERcwfxYoIx3mGzDm2s=;
 b=PrzG7lEP+tw7ne3uBbFs9N4ck3lRQGDAVCAz9p450N3aM2UC3tO5jZMHI3FiMMoDZOvRY9qf+V5jVrdWMwtQddIRU9XYlCp547UcQJGrnMPDgdGsgw0elI8RrMLJa19vECECXVL4rlesUXBkJrEQFNNt4qq6uW70UpwC8SR20qGlQh/M6eotsxsXMrtmygyHfSJ0HD3JNyMw5pbf0ZXIqnARngBaS2GvVHfCpElu7lMNkfmTEvgYMPaNCMgvU7Z8zBzPMk+uvgmDg7SKbptOHAD7eZz0iLiBpgDEkxy6Tu6zgQJUwGSQkvrUCw9HTGwy43lWT7UyeRD7lXXlFpfU8A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6ZqkEhTAQbqUACRZy0YT2SkccERcwfxYoIx3mGzDm2s=;
 b=W8CeIF/eIyU1e8WMpPx2CLStCIYiX8kh571Xr1Cpuw67/v3RlMslZFf/i5UI/XfYL0totp8rnLlYjpffdYQBZmDF7LSfBUiyTV7ET5okUCqHr6g9X3XhttQFLvooTCqK2hptVLw6ByvfX2V6pb12kuEezscdM6jxOC5iaUXBNWwF73Bcxg/V81u3emuXiJwKami0SZbciv1ZY1qSDwhKyplTk6+Z6j7v+KkMUO0evpfXyQP+SyBSPgws9SD+Trpa8vDk0/K1/p/HLM9MA70Vlu3mqlCOTDQra82iRb2quTATqJouXgmGYnTmwMFZN/TwNOzfz46ZMV+aGe2sNDQ7AA==
Received: from IA1PR12MB9739.namprd12.prod.outlook.com (2603:10b6:208:465::9)
 by IA0PR12MB7774.namprd12.prod.outlook.com (2603:10b6:208:430::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 22:15:36 +0000
Received: from IA1PR12MB9739.namprd12.prod.outlook.com
 ([fe80::769e:ca66:82fa:aaf7]) by IA1PR12MB9739.namprd12.prod.outlook.com
 ([fe80::769e:ca66:82fa:aaf7%5]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 22:15:35 +0000
Message-ID: <033ee89b-1074-4624-8846-062c53cc3b79@nvidia.com>
Date: Fri, 18 Dec 2026 09:15:10 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/28] mm: various (non-urgent) fixes, part 4
To: Andrew Morton <akpm@linux-foundation.org>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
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
 <62134689-4849-4757-92cc-0aa7956988f5@nvidia.com>
 <20261217140256.cb28653c1a4c99cea3d8c4d6@linux-foundation.org>
Content-Language: en-US
From: Balbir Singh <balbirs@nvidia.com>
In-Reply-To: <20261217140256.cb28653c1a4c99cea3d8c4d6@linux-foundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ME0PR01CA0048.ausprd01.prod.outlook.com
 (2603:10c6:220:210::19) To CH3PR12MB9730.namprd12.prod.outlook.com
 (2603:10b6:610:253::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA1PR12MB9739:EE_|IA0PR12MB7774:EE_
X-MS-Office365-Filtering-Correlation-Id: bf21f8e7-ee42-4262-6f4d-08df5c8b453e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|7416014|10070799003|18002099003|22082099003|261026121527099003|261022105027099003|10067099003|261022075727099003|261028144727099003|261102123227099003|261021121427099003|261026140227099003|261022113327099003|56012099006|5023799004|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	H5+VOzyD8gWRRMDm6Wi33QiuOlNf9ZRPfNJKu3bqzvggP5jbz0bKgnoXecZ2cdfbLOOpN0Wmj0iVLvkiuth7bIeaG+8DKcaa8wZCjpKtqym/t3td3f7RyBuef65OZkERv2Bx5/erx1Df/ObgfB9+n+4H4QkEWZk2sbp1JA22cIM1Yw92kaB9WS+ZBZgjGwtprXfowlotvsiIlqMNAyzE0SwdyHTIIBydJRXww4lJ86HlOYYEVAdCLojDhnlLHR3UvsX9JR8ONzeEAuk5OjuDyNXRNQgOLvJQPD16xSJ6vtTJVQyHP+v18J/jBPunyxzcVDzHyjd2M4gAHtQHZOlvvS773kge8/kp8iOOQgeA2UZgPS4+8t6eJOfQYeA9TqbqniZXsmRX2HROxdOogbA9BjSFxFY2hVUIdAS30ICPJtIbSXthfXzPFzgZvvKhNMDt2jx1mICi3sEEt+tvtMhjxUzB1etFdiQklp4LlU7EzYt042LAM0kVZHiqjK3JsI/BTwJUFqplaIP6H0SIMjH172pNk+lDpWzYBfMiO+3IrnM3xE1U5lbqZ2H7pj8ZWxQTSyystfVURFDAuw6xTj/AD9fWhHIN5xt2Ps2pyr4sHtjxavctI4ci3xYlJwHUR0rnJb7t4tL1uT+Fo98B5F2edvNZ8oR/4YQodGCGZNiXGB4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR12MB9739.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(7416014)(10070799003)(18002099003)(22082099003)(261026121527099003)(261022105027099003)(10067099003)(261022075727099003)(261028144727099003)(261102123227099003)(261021121427099003)(261026140227099003)(261022113327099003)(56012099006)(5023799004)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MG14cUk3Ky9JVnlzZ2pPZ1VSWUFvYXVhYVpMN0trTGJYMU9rS08zZUxJY1hq?=
 =?utf-8?B?dG9YVmpoL0FlS0tncnh2U0xoMk9Xd3NmOW9vWW1pRnVGeFBibFI0VVJCZ2R5?=
 =?utf-8?B?RzBwU25tV0l6NVRCVlZVVnlZVC9pSWo4d290MUs1c0lYZ0hzOXBabTY0Um45?=
 =?utf-8?B?dFozaFVuOTgvY25PS3ZBSGdMSVF2YlhwT3Q4bHNBbFJFQ1U5MlRtN2FiTmdG?=
 =?utf-8?B?RGIxbHlCcXEzSGl0cHdkS3JsYmhiZ2MxUU9CYXJ4UDczQ1Z6TmRWeGV4bE45?=
 =?utf-8?B?RURyd3ZEcWNFYit4RFNyU1FPYnFBYy9TR0pCQmZxd2N1Y0g0OWEzQmxzMUY2?=
 =?utf-8?B?MXNvR1VPd0Z4SDR1dEs2V1NNRWdpaHlmclNUNmdSNUE4ZUx5MEdSMzhOZzlr?=
 =?utf-8?B?aDlpblNXLzNlUzcyQ3QrSTAxSU1wUzEweTdIZ0lmcHpvS0RQVHU2SVRrMmpj?=
 =?utf-8?B?Y01VWGREYU4vWWFIZm0zVFBIdXdFcy9wcmNRRG90S2d3dFlCZlBiR1lYbWll?=
 =?utf-8?B?S1RyYWIvbmxCSlg5VlNlbnVEaXVsVC84NzdrL2JzS1Y4YU94aXZtQU9BMUQw?=
 =?utf-8?B?cHpzV1FCU1B5SndDUlg0cmR1SXU5TmZ5b2FhYk9pYUhIYlAwU2t4emNWUUFr?=
 =?utf-8?B?WXpJVjd6MThxeDh6cG1Nck5YSlBzR0JaOWdhVWRUelpBM0hRK0t1a2R1ZllX?=
 =?utf-8?B?UVpnU1ZyK3FiUVFMZ2IrejA1SlA1bC9Ca0lwRU9oc2Q5Q1YxbmxoT3lwRTFZ?=
 =?utf-8?B?aDVUM1dRM2ozSWUxYWdXZEtQZnRNZTNKTm1CZ1B6ZlBGMW5SR0U1R2thYnhj?=
 =?utf-8?B?bEpvcUoyY2JndmVJWm40Z0ZRam9UZFVCWmcyaVFycXBkczFYRmIxTlpQYmdN?=
 =?utf-8?B?RU90U2tvWjc2NnZwbTlTamxENWxuRGxEMjc4N0FhMzZTSnpKQnRzUklSL0ZH?=
 =?utf-8?B?SndNenRMd0RrS1k4eFJSUitVU3YxaFZBOUV2SlJ0UndxRlhFMGtiSEJPOENE?=
 =?utf-8?B?K1ZNN05pUXRrV0dHSTYrbXdYOFV3UGxVc0RkOW5oSHg3VXJRVzdyZWVqbitO?=
 =?utf-8?B?MmJJc3FXWWUrK09xNTd2c1dKOXdsc04zSmFlVEFoRVdiNy9CTlhoem9jUlNk?=
 =?utf-8?B?ZWxLRG5OLzEzREkyZlM0eEFWZ08vTDRHa3VHQXZ3TVJIbnNXR2NYc25OY2pR?=
 =?utf-8?B?bWtkSFVMV1c0TmZEdkl0aWJvTWxwbVZac3pZN2JwSXhFTlZodUJkSVdsMW1p?=
 =?utf-8?B?NUVJcURUb1Y5ZldZSnRwN0lUVGlKSWdZYk1GR1pxZmpBYlRjWmozSWFmQ1Ba?=
 =?utf-8?B?cWc0SmplVkVNYkpNRDR0TGZMd1JuT2pPVkQ5cTlVbjNDOG1tRlpvaWZDa291?=
 =?utf-8?B?SkQ4U29KZG5xZWIzSG5aRnRna3BBa0JPM0lNbEdiVjVyL1lMZGcyMTNzYmJk?=
 =?utf-8?B?Qll0dzNsRFVrdmpoQjJBREc3WGlHWW9UcUFkOS84azB3Y0E0cmRWNmliVm5M?=
 =?utf-8?B?MnFER0lLUWVDL280VDdzT0tBYmc1WmJXZ1VaTVBCZXZkRjNITmJ5MHQvODFD?=
 =?utf-8?B?c0RJOGljMm1VSXRURFJjaHhTUlMrcmFMckk1TGh6MzJmWUtnd2J6c0Rmb1lo?=
 =?utf-8?B?NEwrM0xyTW5XVDVqRFhWL3pSNU1tZFY1NUJqanQ1SXZodVRlSkM2Z2ZNcEZl?=
 =?utf-8?B?eVord2k3UHdZTklrOTJHSi9aME1lcHhBTEp2c0xjNUhtMFlLKzVaY2FLdnM4?=
 =?utf-8?B?OE1UNnpYNEJzMjVON0Irdk9MOVZuSnBaMzN0SlJCTnAvb0lLQzNSTTlmM0Vh?=
 =?utf-8?B?NnFhOGxQTGczTG9sb3pqMitZV3JlaWFFc3ZXaTQ3SzV1TFU4SWV5bit2Y1k5?=
 =?utf-8?B?TkR3ZUZobkVnU1BXbnVqUWdlZk9LOEwvc2xyTG5zbktMbC9GWm5hd2I0T0x0?=
 =?utf-8?B?VVpOd0lhZnc4OUNkUEcvZUtTcTBoOTlGVVBXbURKemJ5KzBiaGpRcjVmVWtB?=
 =?utf-8?B?b0VRbE1HM1kvb2t2cHNuWGIxcEZBbDVUYVBCYWUwMFhXdFJaNHowQm1DdnZz?=
 =?utf-8?B?ZXlUVGFkTTRLakdqYzlLWVZ5WWhNbEZOVjF1cTRZK09sY3FVNkdBVCtPTkwy?=
 =?utf-8?B?dVlKcE55WFVPaEhDV3RTai9vZ1Ixc0dDK3lSUUdIb2JiRXlCMGdKcW1mNCsr?=
 =?utf-8?B?V1drQnJ1TDh0TFVWZW14TGQxR3V2YVZRMkJCVGxqQ3A1a0Z6MmIrMStDU0RY?=
 =?utf-8?B?N2s5VHpCRjVqTjhTSmpBQjNjZm1EWDBwMnB2UVBkTjlFTFlwbi9XOWtkaFBX?=
 =?utf-8?B?cmNkUDNONGNOTldYc2NNYWZNVVFaazNMMU5vOEFhUDNrL0hRQjFGVDhEUG9t?=
 =?utf-8?Q?P2i7JVCzfBs08Qq0z5P/qfeZrG1PYeSVbiQ9ab/JeGZaO?=
X-MS-Exchange-AntiSpam-MessageData-1: hpBuePbYJ3Vmgg==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bf21f8e7-ee42-4262-6f4d-08df5c8b453e
X-MS-Exchange-CrossTenant-AuthSource: CH3PR12MB9730.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 22:15:35.2045
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CIzB9IdD/LTvtI1gbyRtVWtemR0eq/KdOezlht46+ibSymBREuk+qVlUdLAJko6AX1URm2l4TNO2i/hN87D1Ig==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB7774
X-Stat-Signature: itazy6goxpkcy5dakfnwa9rt8hwrkz77
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 0DB4720016
X-Rspamd-Server: rspam07
X-HE-Tag: 1797545743-856610
X-HE-Meta: U2FsdGVkX19nvN+yeUcUEUz5A4htMVs/4gHO/vXaJ7zqSsQkA1HedZnFRzCd1gcSG+xaGikwzrZPKSXjTZcWnxlVoeuAmQFCv7xVyeXqhhrgVJxOIXfFlkbhgU390zVRAy9MKb4rnKaHV4UE1eI4XFJZZZNYCeyddxGwKxXyl0zsA3RIMjpKgp+0rjbCjLEIWrYRTvYY186Th761R0hyF9o15YsfKBztyTTjLCevLDxtT5iMDeTyE6zaolCnYQElJjMQuSOurI/l8FY9ucauiXwHMSuV03lzftUATKRaYcjF5KgmWPmw3pY8C/mOc32AAXcUvkrk9eeX52wgmq0REQMsMt/htHoYJ18+YIGZc4ewX/vxm0ALOf/2lU03jnH8/BbemH4LDPUA24GssKXzvUVQDM5mwHS4VH51PouMTdE07AOlgv8hduRp1oJ2qYATbpFdxyJ7fQfbg3a+1Sus3lyeY+RpC1LNI1ubuxSx96CCmjF8lo7V/+3xp+uJinof01eRnOX6hIROnQdnz8hs+C/kfyuUZDHiRxJxkEzNH57JvVXx7Zf4BRX3WeP4LcHieX8amsndg6B62VSXwWdv9YiVtxfhaw5nmFKpWI+6AEAVHmLfN2nNdQPrfu3ILgKmm2hey7orBMAYT1eHv8mH90Miwjs56FQjD4Bc3FN4cAMzKHNkgl1VKEmeKMBv3RoToSpn6FtQ0sDbXpAbslo9/TRtbXUJbkqsOCdTatkhIhnnYxlHY/jYJ+MGQT4vaFxKz5sH6jS4V5+9MG7nSsCSkqw/2CWE3ANuT/HskI0isWvv5r76MAop7/x5APMdPL4YymMEbuyVPgnovt7FdSxIycV5Vla+X3myauEhAqHxIzhefaYf1XF+Y+ErW391GJWymzXSg4rAhveAlPWGwkwAAt79V6hbFcRiqEA34li+AuH8WH2PDzcZ9l46PCI+8WReAlitH0m7qnurQOg34q2
 YygbXKvW
 BU1+ALESWeLBu/g2dlS3t2jJ1fo2YigObp29qwAChjBsckQX52VAusr40QFzipAcveUepB/WSbtl8VcFciWn7IL8BZEk9KOmvBY1G1Qw4P6JFFjz3jOWwwofYGDYC/Fkc7WgJhy+WfhnNr6+VkHT/Zrb3vrH0W1X2vL3sFhDFA07oTQTaYgdBj2j3f90oAHjluv3xMDO0igS33JwtZiJaR3o1HFJ0sR6KA9KxckX9BRCR6Pg87/4QIGwWyhZbb1Ixsj1lwKOhHmmiVeuGR99D8J3F1HKydFKoP5uCPjCa5/j33B7kPfO8rKcD1FOqQHpr1HBHfEJUcSk6Ir3d4b15EQpoq/4qYE+DDDvQb6ElHlDE4XzlHGnOL1pIJaMsUtaNp0D3KH3iARayVt7NFZLCA3YsRR8jAACQT5RuJ25E2Q5ba1u9/MtzHct6kSL2odBAGuCuD2muWDLsi6dPuJxfczuGfEAOSCxYAc+ZXRVHfa4URgL+cn9Ckie3a9yGq1NWN0AtVCmrPnVN/kbu9VB9u2RuRDBmQyKMYMwacWKxNTyyU5LMt+5sIRt+oCjhvlWkZKm1ubmli/Kgqe8WUoL6hsVQtszNr2U+KsqGsIMQzRaINn+goOFGF/H0VqYbzg9N86OIosFWyEUyvV4XSISrKNergcrtxFvXJ7kYP/uZr1vxFyEy3a4tkc776dNyhDuYBc8G+9b6cEorNiVIcBGtxkimB9JpSI1Mq44tb97hHseVUpRO696D/GJBDRGPR8UeSP4L
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 9:02 AM, Andrew Morton wrote:
> On Fri, 18 Dec 2026 08:54:29 +1100 Balbir Singh <balbirs@nvidia.com> wrote:
> 
>>> Performance: no change beyond noise (within about 3%) in 24 of the 25
>>> measurements.  GUP-fast over a packet ring, whose folios have no
>>> mapping and so hit the check added by [11/28], took about 405 us per
>>> 512 pages with the series against 190 or 370 us without (bimodal
>>> without it, cause unknown).
> 
> This slowdown was bogus btw.  CPU frequency changes messed with the test.
> 
>>
>> Andrew,
>>
>> Thanks! I am wondering if it is worth converting any of your lib/test_hmm
>> changes and other tests into a permanent fixture, do we need a new security test
>> suite for mm or should we get a new updated skill?
> 
> Sorry, I'm just not understanding what you're proposing here :(

Just trying to see what it would take to reproduce your results and it can be
automated via an AI skill? I assume that the test bot wrote new tests to check
for security issues?

Balbir

