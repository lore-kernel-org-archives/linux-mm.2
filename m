Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 71F63606A32C
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 20:30:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=bR9nksBM
Received: by kanga.kvack.org (Postfix)
	id 723F86B0617; Thu, 17 Dec 2026 15:30:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6D3E86B0618; Thu, 17 Dec 2026 15:30:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 59BAF6B0619; Thu, 17 Dec 2026 15:30:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 279DE6B0617
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:30:06 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 8F2A81603F0
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:30:05 +0000 (UTC)
X-FDA: 85554616770.04.5D38C21
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012006.outbound.protection.outlook.com [52.101.53.6])
	by imf08.hostedemail.com (Postfix) with ESMTP id 9F5DA160017
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:30:02 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=bR9nksBM;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf08.hostedemail.com: domain of ziy@nvidia.com designates 52.101.53.6 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797539402;
	b=H6P8O7NggQlOM6v1aFlc6CyLqUSipLCG2K1SmgRNHhzy4Tkhkg6R3BYuGLhY7uWdooCIBS
	ZAcl0QjuBNM59wqLDMrjTDFR5ELdDM0DBHmY8AVcADzlwzjvNSZkRwxLEI/Fy5rxu+t+4R
	+VXogMSML3fMUdd9ApUZcRDQ8HxffWA=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797539402;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kOx7lOn14LPXFa39NyA8rMrRevuZ7T+Z8bY+ACVsnvk=;
	b=CFN+m15ljKZZz2ZV5gP+KdWY+1rDKvhZZJD0pyAgbVn8fPdw+Ji96C1TSQIA2vqcqjZNzC
	UeSRVhZA01ecWp1uyWBE1+mPrQF2LUpUBB/H9wCw25Q9kveKhqCP1sBlvP0s1iqZfaq9Wo
	L+CPWkYRsLb6aq2krP+AVAIn+u6iiCo=
ARC-Authentication-Results: i=2;
	imf08.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=bR9nksBM;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf08.hostedemail.com: domain of ziy@nvidia.com designates 52.101.53.6 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Q/0rzDCMBHlJwEUYjtpFaMaEEKjRMjmqf13R+s0mcPHFIcFCKEsRBBRXWyIqr86n52HjqT2f7q2rtEeO8lpldfx3Whs4+MNXQgJ3ac+G/esWqSIktgQNBHT7u9EfImIYcLRpvCGJRDS6gsrKev+e3GQ79R4vm/dAMARJEIFIv/DpczTyLDcBvNaSYFGoBTj2SlVworEVFi9OEcxZj9+butDA4gFgjztaX+8+pfLkkyPhIaWPBHj3kdwxiTctKOhsn7Iqzn0YWXk/kJLvUvy9U+gST7BjGKNMdEaTnSGWtqGy9Zn2O9KqLuQ4stCxE4YOv7IUWa1mYn84ROYi5mudww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kOx7lOn14LPXFa39NyA8rMrRevuZ7T+Z8bY+ACVsnvk=;
 b=Z8Csv5pNNHIUXr36jiDNRj5IQ+hTi6KqeD3dneoGWNhRTJQ7LeMSV3xfD5YSCNxB55dbDAI7ARMXY/4Mf+I7hU8ZM5xMo23zZcZoXf/65YqqPv0m5eZw5JChVLNRU6wedte79CgXChHZT/RXJhhnj+G8yWtJQPZaYQY4BXwV0TIXfohnacSKbDm8W3OVG0wMWIWAvou5EzV9baddeTJd+d6GkNVxkPPI7ImPIrCueA9zUzKssLSOErJi0d9Ra9CRsCEL17tGW6WzUHmt/WxOUeO1rgfdf+qypG7KQnlvLXx02uTB96WQjIwRdAsbRjhip2C6vEwR2JawqQWBrdWdyw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kOx7lOn14LPXFa39NyA8rMrRevuZ7T+Z8bY+ACVsnvk=;
 b=bR9nksBMzc9U+EBNmKQqd1ZgA2OnFJAO+9Kz5S6180tNYItiUFsKWx/jsELWgjgxzvP2c7MJhWjpx82B7Q0g0/nyQ/XnZ2jmFxk1Php7sJu5XDQFWEG3522/WRW3COaG3pFRZrx4Ed4wM4Ux/W1K0g4KN1ZG1cvkb4WN3EF2J9pqb1JPyHTSsx34HlpLJBSGQWKCKs58H367Snj9GTEMScG7cAPQvrbh3KMOg2M0LeNRsQ5Cq8UNzpMrqAWhf5qvqMQED4n7NMw9IAwSEtwztMXFgznPjs/a6776AOzK/7U0OsDEtzyelxdV1PrjlSgm8obAGRK9+ctbzDexWjF7dA==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by IA4PR12MB721289.namprd12.prod.outlook.com (2603:10b6:207:10b::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 20:29:58 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%4]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 20:29:58 +0000
From: Zi Yan <ziy@nvidia.com>
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>, Johannes Weiner <hannes@cmpxchg.org>,
 Matthew Wilcox <willy@infradead.org>, Hugh Dickins <hughd@google.com>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Alistair Popple <apopple@nvidia.com>, Balbir Singh <balbirs@nvidia.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, Barry Song <baohua@kernel.org>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Byungchul Park <byungchul@sk.com>, Dev Jain <dev.jain@arm.com>,
 Gregory Price <gourry@gourry.net>, Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Kiryl Shutsemau <kas@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Matthew Brost <matthew.brost@intel.com>, Nico Pache <nico.pache@linux.dev>,
 Pedro Falcato <pfalcato@suse.de>, Rakie Kim <rakie.kim@sk.com>,
 Rik van Riel <riel@surriel.com>, Ryan Roberts <ryan.roberts@arm.com>,
 Usama Arif <usama.arif@linux.dev>, Ying Huang <ying.huang@linux.alibaba.com>,
 linux-mm@kvack.org, kexec@lists.infradead.org,
 dri-devel@lists.freedesktop.org, kvm@vger.kernel.org,
 amd-gfx@lists.freedesktop.org, linux-cxl@vger.kernel.org,
 nvdimm@lists.linux.dev, dsterba@suse.cz
Subject: Re: [PATCH for 7.6 13/26] mm: add PG_folio for rmappable folios
 except hugetlb
Date: Thu, 17 Dec 2026 15:29:56 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <8FF83E59-D39D-4080-A3F3-C736A986748F@nvidia.com>
In-Reply-To: <sashiko-outbox-276125@kernel.org>
References: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
 <20261216-add_pg_folio-v1-13-ee31b3b253a3@nvidia.com>
 <sashiko-outbox-276125@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-MS-Reactions: disallow
X-ClientProxiedBy: MN0PR04CA0021.namprd04.prod.outlook.com
 (2603:10b6:208:52d::32) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|IA4PR12MB721289:EE_
X-MS-Office365-Filtering-Correlation-Id: af99fb8d-af41-4abb-6e43-08df5c7c84e1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|7416014|366016|23010399003|22082099003|18002099003|261009223027099003|10067099003|56012099006|261028144727099003|261102123227099003|261022105027099003|261026140227099003|261022075727099003|6133799003|261026121527099003|11063799006|261021121427099003|4143699003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	lKS55gxcFEJ8Uajzjm7NUqT9TDOHUeZBGCVberMWgbBjtfj3Z3S8HV7xGWpAjgBMCbD3Dqk9iCEqPSmDE6TI1PmTuRWeZLZ8+m0LmmAw1G8zvdL2nwsF1lV251ZXt0Ryq12amdgLF+dHfZJ0GWWGSv1aeKpzud6m4BhrLm7hvHRND58+SekHYj1rkjR7lyHp7T8PSVNeviWVjyS09xVpUoDIZ6tHgLcCbR56yq6oY3k73o1+hGvYnDEfof1xIDEyK+0CBCmWdNtVdkVRFeYgA9glUJEaKW8r0oqa/F23vCdLmz+WoqeopuQx48A/O2hxyQJ+xFWN9FsWfv3m6Pq8TwSAAyXS4xO+2/e4c4aXSF/XGXaxyKPVKHYtYNCCxfBBtVhbNCzf06sSM38SOxBZ1/cPJzuBR/N3MHjIeBTGcJGuRGr2qVheJY8Jf9oQOzFdT0SX+OaZBt4yQjvEYaA8Gq/S0WY82alHPseBrNO4XlERrrAYRc1pNNT4lWTUAla6PknqElyLrzWvA2+5I1T4VORzIYfPlKa2lATfhMly0EuUyHUKgNz5iQTIovinbWUMts3XQtk5vy/4rfyTnQ2MoQ3KB6P1a9hIKc9hD81uWd1E3Sz5uZJTNaO6auW+VpBAeyYZ+QcclYznACvYrVZ2GjErOt1z8/mAXRRxNRVwn2Y=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(366016)(23010399003)(22082099003)(18002099003)(261009223027099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261026140227099003)(261022075727099003)(6133799003)(261026121527099003)(11063799006)(261021121427099003)(4143699003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SlFpMnRJV1NSYXBaQXJMcXFEaVFzUXZsVjNNdmtvTE1GNlJ1RnExRjNEbllU?=
 =?utf-8?B?UnhJVVhPTHdYUjEwajJCRVVtTW5PMEwwaUFkUHFUNDBmaHBFU1pMcE91ME5I?=
 =?utf-8?B?V1pwM2JKRTQzME55WFJuc0FQK2U0bjlzSUNBOEZzMnRJYTc3RlBnSHByLzFq?=
 =?utf-8?B?ejl6bzFOK3RGRGUxK3FzOVVmYlZCSWx0cTdLbUt4RTk5UEtnVlg4QmpzSkhm?=
 =?utf-8?B?clYxMWEwZ3YxNkpUMm4wc3Q4R00vZVZlSWI0aTMvOEtqNTEzMWluWkhSeEQr?=
 =?utf-8?B?SEdrQVBUNGJyNjJOM2w2LzYvSFhBUDRaYUg4aTZzZi9BZHlZdDJvYVMxV3B2?=
 =?utf-8?B?R2U4ekxTMldsSHNtbU0xOXRXeVZMZGlnKzQ3MFFpem5HZmRvVUhhcFBpOWhZ?=
 =?utf-8?B?VzNPKzVEWnJkS1l0VExmbk4vZGxpeEJpOHM1Z0NzZVZUZUZKNGdMZW1qZ1hC?=
 =?utf-8?B?SEViay9IajdQU01laDRZZDBxTUVpV0ZyaWlxSCtUVk1CQTJNc2JRZk1qSXho?=
 =?utf-8?B?aFpvZW1uMi80N042SVBVWi9meUlvUDdEVXFkajhQUHdqcEp5V1Y5clpMRjhU?=
 =?utf-8?B?SWdaUUx2RDMxcUNMWUNQcVAvNHVoZnQzdDNsSjIvNytNUkRlVFNHUzE3Vk1S?=
 =?utf-8?B?QmNSSW5TNnVxTjZRMFZYTHp6NDRZRWU0UzVvUG9GeVRUaDB4SmJ6aktRdDlp?=
 =?utf-8?B?dTN5SjROc1B6V3BIOWphNHYyL1J6dHJDZll2YnpjNWsxNlZqVDg2K1ZBSUs2?=
 =?utf-8?B?Sm9lRUZFcVFiZG1ydlUwcW95V3p3elpDTVRRWU1IaFpjS1hBdjNoK3VsclFE?=
 =?utf-8?B?TzBYOE1KSlFUL3ZGVTBNa3hNYnZkVnZrSDlPb3ViSEYrT2RodWJMaExyQTJK?=
 =?utf-8?B?S1Q4NUtRdXVpTExZd0ljZDNzZVBYdW5kSVl4cXdlNnJaeUZnbnpIMjAxd3Vt?=
 =?utf-8?B?QWhub05nbVlMUTVKR3U2akxqdE9zakQwRFpCZEEzYU81NXBOSkg2c0RCNjRC?=
 =?utf-8?B?QlR3c0tYN1QrUVNVeS9ZRDhrQWgvZGZCS3hQb0RVZFE1V0h6K2t2TUxZVGh6?=
 =?utf-8?B?ZFZOWDVnbDVBazF1cTdPaXN4V2lmQTNHKzRsOCtLMjE5TmFOeFE3cC9zR0J1?=
 =?utf-8?B?MTZnd1BIOGQ2UlJ4QW5FVU1hQ0ZVVEV6cW9aTkNKbkRHNFVNYkVzVUFFc3d2?=
 =?utf-8?B?R3FwQUdORHRWcnlocG9FMkhsR1FxdFJGK3ZsNDZZaEdwY1ptMG1PbFZsVUV3?=
 =?utf-8?B?VXFPdUxpUUtJcmozaGlOSzQyUStZcTRWSXVSTzBLNHJqMWFndFEzNXVFNWlD?=
 =?utf-8?B?cTl5OXBMY0lHV3phclkveWRoRGJBNXFVaXpBRnMxRVRGd0pkQmZGcmVkUVdH?=
 =?utf-8?B?cFZEWElqdDBvelZBV3g2V0FCL1QxOXRHYVBaKzd4WUxOZTBHMmpMNUpCK3d0?=
 =?utf-8?B?Zm1FQlZZREpZN2grQk5HbmhtcC9CWTYxQ0pDWlF6RFEyVkRWTFZQQnVZN1Bj?=
 =?utf-8?B?NmFIRnczSmJjaVJBd1p1b3U5Wmg5ZlJlQjhzeWVJZkRYNmZhd2NleERjMno3?=
 =?utf-8?B?WDVVK0JyUjNGemVLWE9EYXdtTEE1NDlDTzh0TmdpRnh1RHQwQU9leGRYZm1I?=
 =?utf-8?B?Tk15NnF4Z2xXbkw2alMrUHhmYURRN296b3BFcnpkd2N1K1AxYUhXNXl4d1N6?=
 =?utf-8?B?V05LQjU1ZGFqaXJGTTZkNThKY3lZdWJYbFloZ3lKVWFFQTU0UmV4dW85cmhq?=
 =?utf-8?B?RDRLdnhVTUl2YnNDaGxHUUdnRGtzNG1GOGZwNnBTbGtpVlp2d213WVNOaU9s?=
 =?utf-8?B?eS8vS2JQOG5yS2tmWkFwSGhheDJuditWb0orNXRoSVhMSWwrRk9jMUVheWQ4?=
 =?utf-8?B?em1FdUNram45bE5WcGtyckFoTFljSXlnU0I3UHA5Yk5QeEJVa0FHWHBlNW5C?=
 =?utf-8?B?NHlER1VMWDZKVldYZExZTjFpdER4bFVMV3l6VWF2WUsyUGhzaVNEaWtmTXdt?=
 =?utf-8?B?dmFROWhpRXdoOSt1bGQ4ek1vY2U4ZUMxT0lPMTZjU0ZzVWozaHFhN3g0TVpO?=
 =?utf-8?B?TTZIeVhTVElSR2N1L2M5L3VsS3d6UW8yQysram9wd1QwV2JjQjl1YjVPeUNQ?=
 =?utf-8?B?M3NzQ1ZadmxwV2ZEd05BZHI3TTM1SlNnRnQzUDBPcmJaTmVSaXNUYUxLQTho?=
 =?utf-8?B?VmpkVU5Id0FwVUc1UnFFODNRVU1kZXBDK1dMczBtbTgwdWIyaElWeEYvWG4y?=
 =?utf-8?B?YUh0ZVpiKzYyKzJDVlBOQVg5NDQ3RnF0RVBuVDJrMGpPbGgvWWZpS3lzWUFu?=
 =?utf-8?Q?OjsWMPRNkt/5cTqS6P?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: af99fb8d-af41-4abb-6e43-08df5c7c84e1
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 20:29:58.6434
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 13h+HuadI0A3I38wapoJ2cJmEhiDWCX5yhxcfFj4VeJZglRTmUoylpS9O798jekZ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR12MB721289
X-Stat-Signature: dr1bitqzyek894fh3erdyojacsenqkxm
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 9F5DA160017
X-Rspamd-Server: rspam01
X-HE-Tag: 1797539402-659002
X-HE-Meta: U2FsdGVkX19WHji8Iz6I/gKsXPMvcFYKxBKssGKoBKaAom/s6yGnxcaERsMM6Zl/046R2XrNyf9pK1Umbvqlk8jwZRlFo56EKuICTqRuoet1xdOklSxmTQKS24ayGM90WtW4hetMjm9FNWgshU0RLxd4QgSRNx5pIY7SHCywoHahz5ImRxXa5u+atBWv19J175EFIOhjoBEGndfn7gIcqmvA5W6yK2+RYnaFw3Qee5CFgV0aAhN5185jv7B6V1Q28icZZQ0NcXXYY2Df/97wGPoeE87H3VrzNAdjUQ73k6dChu0HVz5vXCj3r5OpPpY5zJgodKjSI1N6e21AJznLP4lz4xHwO5Epq9Ati+eAy39ahM1rrmt/VHB8L682fa6w/pcsD16dLyfdwwVKqxJy3qonE87gXNg+HXQ8a2uIoIrL5XYNeMwvzIk0LorYhlurFv/DwVX8ubmZLcnqVO5arCfJCjuGidlP5B0Bd06Ss5Mqeu86sUa2DLYgLj16249Cz4nPpaKANLlOhQetwvIdnKWdl3iV/1Y9Mn3OnFholhACMdx+D/+QYFL7zBzcTftyf8Mw8U/vE5capPrEBf3MXURlrp0jf8crDA30Qxi6IHZnMDmY7NX3fv+Z9rQbF1jvB2EC6mPAwR6kWvlQSt4uvyJQXliteEiL4hZE0ty2QbbvEaBQ0nYZD5+XTwqp2m3TpKoSDVKbWwl83DZ4Qa2/eEvBIqFTrg5rQAIqyuAwujma9sby7dEdf3/mxmzVW6PTKf/02v1RyUte46X7SDkN5IrD3MmSeH6NPVE+kxDig5Ej1UYttfTJDJuPfsJU+zoKby8b0dEvNJadMe3gxzNhsn3IARnyMO3SscmmdDNRQZUxi4qyIbxUmlAZQDpDnbREVHrg0n9i9F9XQ/O/mxBLu3xnJDsdj+PbB+Gc0gbfYVHno3fnmRhR4SH/GVk6vgwDFBToUMBA+MrYppW561p
 XoQd2yME
 jGlNZ+8berv+ifcTcw2CmWePNVNU05GSYEmNgsnNDcPTw/S1Kxpakgajc6YMZACkeC388wAQAiULsw675F9M8UqpQ7FMeWzSOtVXDmOHKtdOhVBRrO6jUxwVaHosJs/RQa63Ii5ymREVyaddmtDgyoP64RULLW8i2lADlNwqngMuGEkm7T1yOt8DhCDL3OkmwLDOYgO2fH0gI5TFzB/XqSQwDJyq8dRV7+aRkTbZkHInutTb5B60KJ9v8nSmQXtmD23rWLyihwxbRROXl44JYgpjPZCfwJ8U64b1fcHzQpnPZZEXwWuOpsPPkYrU74EXEq4M2nweuGSvGe1sK4k5q6LubEAtafNB8Wlgi3dmuDfpUxXyE3YJXN18UMNQDWOGBgNwsuQstTf6VJrTNmlrgiUMWblTHaihXSkgW/YHpxV78bzrooiBptarW5auQ61AL86NnRpzE6VBwSakSYZUZcYkVBzk+KQy6hlxdzwy/iknengZ4UTJJpyOlR1tV9yYGst6juL/e/gokqnuyOEJsXMEBNiF8kQYE2Y+iPaA4iERF8rD3T305xtpbpvSI2+xyWhwyzU7HJTOq2OfPKOFv69ia4gLJScx/5E2ymVn5atCkig4F51JkDl6QGLSPN1pl6lKqusJccg93NCyLTrY9dS45lSaS+QX8gEkShf8tGnaVOq1UC0dDveI2UqAqhRng2HTUM5jaQtD7yypM+gG8qs+oQMHXPzBGqra0AdUAGz6thhKIoKJJsoLTNWXwAMF7HQN8ckLTlnKfg0NIzvTwS/XkCx3yaDNwnjG/24EnWo16xCRuAZar7p5gZb4RUzu3b9kvQpbLA5ePsfhInxpdww4vzDpvhL+9nTvQZrWHnk2Ao63DO1YYiP1saQiqV+cymWDyHZiZ7LQxPLRBRy1D3r2cK6GgUZ641AOH
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 17 Dec 2026, at 15:07, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] mm: non-atomic __SetPageFolio() race in
>   memfd_luo_retrieve_folios()
> - [Medium] mm: duplicate tail-page pass and un-hoistable loop in
>   page_rmappable_folio()
> --
>
> commit 67f268e3c05aa827b62f509390a5bc69ca92d30c
> Author: Zi Yan <ziy@nvidia.com>
>
> mm: add PG_folio for rmappable folios except hugetlb
>
> This commit defines PG_folio along with PageFolio(), __SetPageFolio(), an=
d
> folio_test_rmappable(), sets PG_folio on every page of a folio in
> page_rmappable_folio(), and propagates PG_folio when splitting large foli=
os.
>
> [ ... ]
>
>> diff --git a/mm/internal.h b/mm/internal.h
>> index 23c6b6d19b6af..eba5cff203763 100644
>> --- a/mm/internal.h
>> +++ b/mm/internal.h
>> @@ -822,8 +822,15 @@ static inline struct folio *page_rmappable_folio(st=
ruct page *page)
>>  {
>>  	struct folio *folio =3D (struct folio *)page;
>>
>> -	if (folio && folio_test_large(folio))
>> -		folio_set_large_rmappable(folio);
>> +	if (folio) {
>> +		int i;
>> +
>> +		for (i =3D 0; i < folio_nr_pages(folio); i++)
>> +			__SetPageFolio(folio_page(folio, i));
>> +
>> +		if (folio_test_large(folio))
>> +			folio_set_large_rmappable(folio);
>> +	}
>>  	return folio;
>>  }
>
> [Severity: Medium]
> Can __SetPageFolio() race on page->flags.f when page_rmappable_folio() is
> called from memfd_luo_retrieve_folios()?
>
> Unlike callers using page_rmappable_folio_unfreeze(),
> memfd_luo_retrieve_folios() calls page_rmappable_folio() directly on a
> folio from kho_restore_folio().  kho_init_folio() already runs
> set_page_count(page, 1) without PG_reserved, so the folio is live:
>
> CPU0                                CPU1
> memfd_luo_retrieve_folios()
>   kho_restore_folio()
>     kho_init_folio()
>       set_page_count(page, 1)
>   page_rmappable_folio()
>     __SetPageFolio(p)               memory_failure()
>       __set_bit(PG_folio, ...)        TestSetPageHWPoison(p)
>                                         <-- PG_hwpoison update lost
>
> Because __SetPageFolio() uses non-atomic __set_bit(), it can clobber a
> concurrent atomic flag update on any head or tail page.
>
> A concurrent PFN walker such as do_migrate_range() can also succeed on
> folio_try_get() before the loop finishes and see PG_folio missing or only
> partially set, with no release barrier ordering the stores before
> _refcount becomes non-zero.
>
> Restoring KHO folios frozen and unfreezing them via
> page_rmappable_folio_unfreeze() would close both races.

Ack. I might fix KHO to get rid of this issue.


>
> [Severity: Medium]
> Does this loop add avoidable hot-path overhead to every rmappable folio
> allocation by reloading folio_nr_pages(folio) on each iteration and
> making a second pass over tail pages?
>
> folio_nr_pages() checks PG_head via a volatile test_bit(), while
> __SetPageFolio() runs __set_bit() (asm volatile with a memory clobber on
> x86).  The compiler cannot hoist the loop bound, so even order-0
> allocations reload folio->flags.f and branch repeatedly.
>
> For large folios, hot allocators such as __folio_alloc_noprof() already
> sweep all tail pages in __prep_compound_page() right before
> page_rmappable_folio_unfreeze().  A second loop re-dirties every struct
> page cacheline (32 KiB for an order-9 THP).
>
> Setting PG_folio on page 0 first and branching once on folio_test_large()
> with a cached count avoids the repeated loads on order-0, and folding

Acked on this part, I will try to optimize it.

> PG_folio into compound tail preparation would avoid the duplicate pass.

No to this, since PG_folio is not for compound pages but rmappable folios.
I deliberately set PG_folio in page_rmappable_folio(). I also plan to
move all folio field initialization from prep_compound_*() functions
to page_rmappable_folio() to further distinguish between folios and
compound pages.

>
> --=20
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-add_pg_f=
olio-v1-0-ee31b3b253a3@nvidia.com?part=3D13


Best Regards,
Yan, Zi

