Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E8A5B606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 22:42:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=i+6/8ZiL
Received: by kanga.kvack.org (Postfix)
	id DCC7D6B06A0; Thu, 17 Dec 2026 17:42:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D7CBB6B06A1; Thu, 17 Dec 2026 17:42:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C44706B06A2; Thu, 17 Dec 2026 17:42:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 5566F6B06A0
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 17:42:21 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id DD62E160416
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 22:42:20 +0000 (UTC)
X-FDA: 85554950040.21.504F14E
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010021.outbound.protection.outlook.com [52.101.46.21])
	by imf11.hostedemail.com (Postfix) with ESMTP id F13B740011
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 22:42:17 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b="i+6/8ZiL";
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf11.hostedemail.com: domain of jhubbard@nvidia.com designates 52.101.46.21 as permitted sender) smtp.mailfrom=jhubbard@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797547338;
	b=hQDkeP9HyWnHp9+BvNZKbMWjIhJR8U6XJZWW66vx/8L5nbsm/gB9sQSYKZb2r/oSEsndRz
	ZYZu/7old63M5eznMsvNGCURXWQagv6f66HroM8g80tN/5sBOrrS2Dwb9PrMHma9yzZ3b8
	ZV0AGZ5jSCjkeGgvphusNwPzdRr9T/E=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797547338;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=946UBO7UcM0TAJJ6HgUjpzJNHbKG5y3uKf6ghp7cpIo=;
	b=esVBY8RuCfnw0Mjj9b0IQOInOMX/zJ4MzumYXsLyVbzm7bNpNZpTRVSrmtIU/1KUAG8m99
	EgqvJqwqLXKVJ2dpejWDTiFSND/DgCiYltgKwOPNrZmgSdsXwADJYal2GarNLL+3LdnDqo
	ZrnCUwplHFIdzjoy4p2MwVQGhG0MZn0=
ARC-Authentication-Results: i=2;
	imf11.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b="i+6/8ZiL";
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf11.hostedemail.com: domain of jhubbard@nvidia.com designates 52.101.46.21 as permitted sender) smtp.mailfrom=jhubbard@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WNt+902qN8MrqkOx96Xl4tzquyAHdCsYDjqO3KPrfumlk1yzo3SraIxNie5T2zdtqJ4FTlxrjxN5CvGwRQuQ/tE6Im2TP7ig5bPBWnke2l5+EdgQ7gJJc6wr+FinpGL/WH9pO36pZCKPBPjbVLOnEx/Znk7AH6NXed+AgSIZq+9kxQHNcn2m0Jjk9QqW2lp5hA5+A1ojp43+MjgFrd/gD5iO7STMUJGt1AjXBJ8iLX9Nlv9Am4xy+EDcjhBpp+lV6QA9IneMgnowYUEAeS1HzyAAMNrOJfySdLpsRQ+gpk6mGLdz3GC6hr1N4Q0CWvQQ9WT35V/ephceMcwFpO7SgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=946UBO7UcM0TAJJ6HgUjpzJNHbKG5y3uKf6ghp7cpIo=;
 b=ebNn0m+v7BcEZO5MM9ufnoV7fCCiUENLRfLOpLmp0U0H7Jy46rMk/cxUChDF5/jduyqLcJaT9RNw6bs1NlTGMI4KOQRkOpz11HgY0Ti4sKZR1JqlTcWEgLU75TxPFv/2r3lgNEtvAXfkLTJx7Wm6sNnTcSWG4DwN56XeCU89je2APCH/0vo+JEMOfqSsXVMKYbEYkXe68ffnXY08kCJr6s97sDJaJWt+MlDueEG57K0s9suzJ8VyVyiSjJkjbtxyRH3C59amHIxi+Z1eb32iKYZ0joVjZnk5Z3eYQHFRKrxoF7barILWp/GHGIGR9Z1Lngvw0z3KvcE4BINqWRIDjg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=946UBO7UcM0TAJJ6HgUjpzJNHbKG5y3uKf6ghp7cpIo=;
 b=i+6/8ZiLTZKOKp7fRjDDjEgmMpT4Eedhj9Wwq8bBx89DTmp8wK557BebjYHneaUi9gHoDmEod8UNpiAFLYSGi3nkX8EAn5kfqJYMOV8V3UMGTcU4samqSw3lPaybHjAZ3Nmj0HOs6k1UyliKbK4UE49i1I2wc71mC502pRSg334mAFKhIwBKQJ0AUSYzF1Wf3vVlG6wHM/KrFwVOYMA6Ntr6CuBMHQZzBZkEnI6qCgZJHFMt6K3WiJJAI0jKaSFJpV/Iqr+8UhskiKPhaybeAn/wJWNFdZs4eZtXl8y7a+SOa63xZP5aqhuBAg9TUZyRBDescYEl0DpPIa7TcJjiaw==
Received: from SA1PR12MB5614.namprd12.prod.outlook.com (2603:10b6:806:228::7)
 by DM6PR12MB4185.namprd12.prod.outlook.com (2603:10b6:5:216::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Thu, 17 Dec
 2026 22:42:12 +0000
Received: from SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6]) by SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6%6]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 22:42:12 +0000
Message-ID: <d23776af-b420-498c-9574-331d9875bb18@nvidia.com>
Date: Thu, 17 Dec 2026 14:42:10 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 3/5] mm: gup: make mmap_lock acquisition in
 __mm_populate() killable
From: John Hubbard <jhubbard@nvidia.com>
To: Yeoreum Yun <yeoreum.yun@arm.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, Peter Xu <peterx@redhat.com>,
 linux-mm@kvack.org, Jan Kara <jack@suse.cz>,
 Josef Bacik <josef@toxicpanda.com>, Johannes Weiner <hannes@cmpxchg.org>,
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>,
 David Hildenbrand <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Harrison Crosse <harrison@crosse.dev>,
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
References: <20261217-infinite_mm_populate-v3-0-240e400d76e4@arm.com>
 <20261217-infinite_mm_populate-v3-3-240e400d76e4@arm.com>
 <02854069-e927-4bdd-a379-488657530d43@nvidia.com>
 <ayROfrE0uAdSbhLO@e129823.arm.com>
 <4966fc38-c9f5-4d82-a3b4-f5550af37de4@nvidia.com>
Content-Language: en-US
In-Reply-To: <4966fc38-c9f5-4d82-a3b4-f5550af37de4@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR13CA0064.namprd13.prod.outlook.com
 (2603:10b6:a03:2c4::9) To SA1PR12MB5614.namprd12.prod.outlook.com
 (2603:10b6:806:228::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA1PR12MB5614:EE_|DM6PR12MB4185:EE_
X-MS-Office365-Filtering-Correlation-Id: 1f13d091-f918-49ae-4ac4-08df5c8efd83
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|7416014|1800799024|11063799006|56012099006|4143699003|22082099003|18002099003|261026121527099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	c3vR134zMcXEsjvwBRLMN01vn8QxUX0w0glHvifHAFYN/n+K/1HTk7CGFuktKkLsTBfuVFWcG/Akbpl/ExcQxsTqlfD1DkJ0Cx7xn1P6DPwKYVfcDkOJaXEMwSFqxepL/CwINIkcJAF106BSN71cdJoVI2l3e1iLBuuAcqbz1jBNCKxe7bTGEyAAkv08JrDamfSyoztEtB9P4IgiTwkJU/f4eIQYUxt2XIwqJZDJgmNQdKQbOLnFBz2HeNYWH5xtY0hmK7rkcsdyGPW3ZjfO4zjntyYlITIl6O4HtOI+Q/SZc9dC6hS9Vi6ldUBr5nBsvLCEz5bQOvo0HeY4r/9kgSBjlDqgE6fbpPweB8tvjc7eD49zWNwfq2wUDvZPQFNLz85NOP7C4WuzVG9SKd1sOhjHuE+wdxPbwEIhCqqEjLBTBseBmqt0yQoGCwgEEy7Q6OGtvo+D6jI34XUQYtD30eMwgSLhKSAOFiJ8mZsPyGDKZIIZ9Rs2h+C6AgP6yEqhWIvLnJmOWnDmZxAwynup42zDKziIa4hmsYcrg4F4iS5fBik5gAwMMLXsrjVDJK3z1spGZLqJx1XiySYQSZ7rSzN7P5bl8uqVXlU8YltznitJy21UYzk8ACo/ZDdkee0r59fPSHbkoYrFhWz/rX+hPGpVO7HbikcCmsgRGd2DI4E=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB5614.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(11063799006)(56012099006)(4143699003)(22082099003)(18002099003)(261026121527099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cnVNcFZLNmI5N3ZiMmJvc2REbW45K2NReHVQWHNQUHBaZXNNZ3hNOUdBWi8r?=
 =?utf-8?B?cVNuOFlJeWVxUCs1OVpGbzI5N0ozWUdqbGNEeXNxb3h3a2VZamM0Z2ZyTTlU?=
 =?utf-8?B?QTl5S2NpdnlvdzdaSkdlMi9sdnhkcG1RV1ArWnROUUVDNUZyUFF6MzN5aTFK?=
 =?utf-8?B?cnZqQWo4OS81V21PTEhxSW9SNjBhT2w4azF3RFp4MFllMkE4c3kzR3U4djVY?=
 =?utf-8?B?TExFeFVKWXZHY2NPM3dlTUJCNDdMSURJdDRFOGNPMEQ0MkhHTk9FWlMvc3Rj?=
 =?utf-8?B?T3ZqWkJCZnY3b25OZU1rVHdvSW5XdFcrM1ZWR1hueTA0aWdndGttWUN3QWlz?=
 =?utf-8?B?UXFVeHpnOXdpY1V2TFRsZnBTSURUZDZNaERWQU1TT0pjMUdCSDl3YTNUZ3By?=
 =?utf-8?B?Wno1ald1N05vTGJtM1IrTmV5WDVMb1NGME0rMTVPTzFNd3dwRDRWL3Vyd040?=
 =?utf-8?B?S205UFlGTkxWNHQwYVFnamVIOVpycm9GY3cxOGt1TWY2K3NOVGFxbnhiN3lJ?=
 =?utf-8?B?eXpjZ0oyS0pROFZSaWJzUVFKUEJCUnB4NTNMVGt0bEc5SjJmUDNZVzc1NGpS?=
 =?utf-8?B?aWxyTm1OR01LMGVuaVNiYUJQZ1lZNnVzZkYxc0pQVVQyVzJTUkkwck5aWTgy?=
 =?utf-8?B?L2xzclR6dlBvUnRyRE9ZMFdKMHBHMi9vNDhDNHFTQ3ZCdkphZ3NYd25EUE12?=
 =?utf-8?B?R01YVmxUdXpzMG9pdncxRFRyV1lGd0s3VGRmZmR5cldwZ1ZNckN3bkVqblZ4?=
 =?utf-8?B?M2xjZVE3MEUzS2NIVVpvOVNzSXBXL09iMzRBRnorMjl2SmM5SkFpVWN2dUhm?=
 =?utf-8?B?a2JxbStjY083a0QvVi9WdFBwY1FSU1hUVFh4dkZjZ1o4MFJvZWFmeENHbjNV?=
 =?utf-8?B?enZxcHd6Y3pEUlFobXBWRUFzZ21TZFAzbk9vc3ZzTXBDTXZINXRRVTBrc1Fz?=
 =?utf-8?B?aUpBeEhvdm9PdEltSk1BYXcxUlJKS1NoditnV0dSOWFyeHFZMEJGVmZyNjVJ?=
 =?utf-8?B?aTJqb0xlaE9QMGNYcnF2cjZhb1E3RVM5Zlpod0NSc1hTemVwbUc0bDR3TDM4?=
 =?utf-8?B?QytqQW9jQmpXS2JTZnVyL2t1R2dIcjk3aFFFTU5MQUFKYnlrMzF5WCt1ZjZ3?=
 =?utf-8?B?Z3I3R1dlOGMvTVlRZWphU0NtQ1hLRjVLZ3JtTWdwSVlsQ0hWNjV0V0VkalZi?=
 =?utf-8?B?V25aZ1FVVU5UVk1CZnlvZjNSMzNiRnZaQ3NHWWdRQytERHR3bncwYzNmdlVm?=
 =?utf-8?B?TlllRkV0M0FJSWdSUi80aXh1S0QrZGh0UnpqU0pZbmRXaDJPcUhZQ3Z3RXBl?=
 =?utf-8?B?QllIRXNPdlVzdUd6bUpVbjBFTXB1OUV3ckp4U0R5MEUyaEFNRGR5OWRacjRG?=
 =?utf-8?B?UnNkRkFURFp2eUpXTWh1clk4SjJOSVRyZ050ZFJBZ0QwSURNZ1hxRk81aXdx?=
 =?utf-8?B?UzNtdzVzMVpCSWc5ZzVEdzltYjc3bGRBbkNINDJiSnpQb0ZYOXRvcGp1OGtG?=
 =?utf-8?B?YW1qZDNxcVFFQjVxdXg0TUlCbkVUejR0UkJkT1lVOERpUEduUnFaZ3l5dFhU?=
 =?utf-8?B?eGZ3VFIwTmkvS0ZMQUErdGg4R1JESEIrRUpTNkpkelpHbEdrQnl5b1VSSCs4?=
 =?utf-8?B?SmpDaVk4OExFaW9KcDUxbGU0TXJMZzBHTnlrbno1elBhbTdYcHF2cTB1SGgr?=
 =?utf-8?B?SmlGcXc1YWxocmNyc0Zvd3ZxTFFYK05KelNpT3JibEx2UXo5cU9CSDl2VFFY?=
 =?utf-8?B?MGVEMW9kL0tOdnpBOWxBYlVjOHYrcnlPU3kra01Ybmp5V21mUjlHSFI1eEpp?=
 =?utf-8?B?QkhZWkpzdi81ZlZueEFhVnNxNUtVOFpCaHhRQk1sVTRoWE1zUTgzb25jcDRi?=
 =?utf-8?B?ZllySUdCeEZBa1ExUGJwMHBXanJ1MGxVbFFNdFVpM25XWlFpNHNjanJ1d1lz?=
 =?utf-8?B?QTB5VnM3ZlBnMXdKWWpMREswV0gvZUZUdytpQy90SGNzL0NSek05NlZYZ2h6?=
 =?utf-8?B?bUtrYk1qSGRUYStEa2J2WGZCMnluSEcwd1NSdXBXMUlncmNoaUdJT0tFaXpH?=
 =?utf-8?B?NTF2N1hsbHFLTk1xRVJLeTZMTGVEaWRtRysyQ0tMSjVSZzRDcythb1R4Rkkz?=
 =?utf-8?B?OEQ5VkFxeElkTUFnSlh4OWhKT1oxVzZxaDJTcGZQNzBXelRTdXh1U1hOTFpx?=
 =?utf-8?B?ZjBRRmppMWo0WlZBVWo4T1dUM0pYU1BCSzhLMWRybWovR3Z0R21Yc0pOK2VZ?=
 =?utf-8?B?TmdnV0tFU2lZS3QvWk5xSmlQTjhJaEwrQ0ZydEhtOVAzU0FOT3p2YUVJdjNW?=
 =?utf-8?B?dm9wSXVyOCt3T29MZVRnbTFPcUVuN01KdDJibHJUWFpNOGNhc01rQT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1f13d091-f918-49ae-4ac4-08df5c8efd83
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB5614.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 22:42:11.9792
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QeFBJeay2yBzdEjjuBCltPcxDUt6n5387clqNXxBc6DTVR9jgka742I4KTPqx7G+QoUtejzfl6ky82nJseHo3g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4185
X-Rspam-User:
X-Rspamd-Queue-Id: F13B740011
X-Rspamd-Server: rspam03
X-Stat-Signature: g3jzbb1zjkci8kzfghytzz8kd9axzxwu
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797547337-34210
X-HE-Meta: U2FsdGVkX19fXz3DIG78zA8/MbYwp+rUoA2JrZ7Kq8XVhujAL6/i6jicG+6w6Zr7tMPl58gYexLPIksovKo2zCVd2+gmrierl4B5jZFlHZKIChlB9Mn4z/tJOsxwu5NBczqddQM1Cbz1FJ4gbK9MFzsLeNDPJRHntZafoCUWw2tbxGD+Q2lJ15YjAMWmzbH4mT5jfY2zgEq+lYTXGTclI+5A6PS4XVkZYF8+1Zc8rvuYgJskDxZ5SxF5zlUcP/gGAfs0Vtg2Fc1244+/Vgzxd9zcuV9c664XqM7BcyEV+DDAoPNK+FwonnLduGomgszoRIcDJwxA4eUxdcnirZu4MDjezc3Yf+XDPSg09XbqmM3hX1xA9EkOGf7xcXiaeDl+qzXTToXmK9ammtqfQIfnmdzGv4g3ZBFPVWl6EvoKVW3vdJ9ZG9RGtLr5Xg7Hv7y1f5deOa+er3b4ixcdhBpdKe9rOChwfvlSWWnkB8rH01pm20ykcqTGP6G4+0Eazsis9342wJf18lp0L3N7gyH5KwEL61dKjWtZqjUOAQbO/zGTf+lQ0dS2MvnbLTcbCfxis6H5Z2xCda+aL3ItGjMKhXydep51G8osGY3cyZJ0YaMs3scl3Wrypsn/0fK8ds4d7W6+ooU0NGErifqRstj+9nfAomiPvA4mLhMDlaMbY8LXDChHldxkskvwUk4Z+60YYTXnnOEFD3xrJgxujB4jwnsjbUOZB7OgrVFFHQodn1quDn1gDSJhvw1ycX29eJuCUVlWdd4pe7DEzDTbb7aMTAKlCGtA5Qt12o274UE10ixx6XhtUoxat+EtZYPcIvPxUKMaZ55VCyLpWytVjtAU+hqCImCzDxx3QjqJO0cKTkfvzU10yXpLthK8iW2AxHvWqb2NtnyEn6figRsaRwD35XUxrmydhD03tUgNH5NxaFCx6MY6Z6J3pv0fJlSjRXbakwYCgMHisKP0B7/ZaUp
 GL93hIDo
 QFwsfS8Z6Mcf4/g8VQwx6QiRe1SMQEvi/LpSE2o71YzGQKZnGPaet8JbFys/gPJyuR/PGBYPLjgVdlNYUTJEhX/y+75AIykgvsCKEKM9dSQRplO6FwnrW4dsNQrCksrL0ZZCywS2Pjh5Ak8rPuJBDQCZoJXPAaqazFNlZx3EyilCSdNfAax/xK72rrPiAiDMnvwphE5apD3Kkxpk5bZ8eC3V1ZqfelMi+U9Y5Cp9n+ftiKnOmnWGFtwec//RB2JoSak6MWvlvT1UQEpkSwE8TQh0AaGdwYzp9x5Huy4bX7RXn5YpwoF5hhz/YK30wp/n2LvDArWDK2f0h/FhNvsTZOpB4lna7mEuA0713NGtc8FrXCaUkFCIDY1d63Jra1l48xBClricrPzMQB+W/m4TrptN+/bvJIoxTQu0hbzQbbFbFn894HS93LvdOSqR5POUls3QLWrThBH7GC4+/x2ZYl6KeU3B7jwB/HHxV/amnRlKWqOA651U9savCemqJyIv6eVgw3BG4D93hXy1uTwKtgGE4Ti4kOl7Vrdq8SGHDPimyrNv7HO3CpU/tF01HQMYFoeXe1eJmyhCo1u1jlzWdCiPl6+X6Bapu8uUDFwZL0sEwyHi7ZK0r53LJ9MhK7UcBJpTG8UrVWZCZZUr2rhlp89mQi7uk15m0oGj3hQxjct6qNUmp2cXDqy4XevyF0O/rvPpw9nOzhsnxvmFb/GU9Pc9HdV2ctjm3goTQhNCJ3qBbwcebVBtqn1sd4p54qxYfcP2bgzVr8PTHLU5fuv4W50nIJ+g5M022SdXbCUA8CUPbhWM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 1:12 PM, John Hubbard wrote:
> On 12/17/26 1:05 PM, Yeoreum Yun wrote:
>>> On 12/17/26 5:56 AM, Yeoreum Yun wrote:
...
>> On a related note, continuing __mm_populate() after
>> __populate_vma_page_range() returns -EINTR seems unnecessary for
>> the same reason. We should stop on -EINTR even when ignore_errors
>> is set and I'll apply this in the next-spin.
>>
> That sounds about right, yes.
Correction: that does seem right, but David Hildenbrand already
has a patch posted to do that, unless I'm misreading the diffs:

  https://lore.kernel.org/20261216-fixes_core_4-v1-13-294d43c772ab@kernel.org


thanks,
-- 
John Hubbard


