Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 99445606A333
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 09:10:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=T0z2Clcj
Received: by kanga.kvack.org (Postfix)
	id 793A16B00EF; Thu, 17 Dec 2026 04:10:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7445E6B05B1; Thu, 17 Dec 2026 04:10:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 60BC36B05B2; Thu, 17 Dec 2026 04:10:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 326B86B00EF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:10:19 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 9FA72140271
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 09:10:18 +0000 (UTC)
X-FDA: 85552903716.12.2227C67
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012027.outbound.protection.outlook.com [40.107.200.27])
	by imf02.hostedemail.com (Postfix) with ESMTP id 8E94F80012
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 09:10:15 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=T0z2Clcj;
	spf=pass (imf02.hostedemail.com: domain of Christian.Koenig@amd.com designates 40.107.200.27 as permitted sender) smtp.mailfrom=Christian.Koenig@amd.com;
	dmarc=pass (policy=quarantine) header.from=amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797498615;
	b=tyqNAyVddGHeD+a5tfvKnjhUmAbWtLe2evAjkOs2IpZ/xch/XFtEEd7gkCmT5md8IY771X
	e3nOWfxgP1KOvidRmKt7t6LIQa2Q7iKwARMSuT0ezFCnY+Kr10kTryu3vuRwululvu3OY/
	AZn6YAxj4eiXaO1bejIo6L+2l1Pqy/w=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797498615;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cCOptrznv9Mr8h4LGTN/6DCjV6rjDXbLz6I/xLXgiP0=;
	b=BO+wrP+AS29ApeGzuk2hW+XNgzoolZxAh5fMusEL8tMpGRjQTdbTZe1fT7BAF1FOI/mk8L
	qxrvR3IQ1lLFucAsfpm36M4n3eBHbztufPiThi77Z9/vbh08Qk5dABiQ8dFfyDU3LsFAdW
	0tP/LLvI5Yx39D7zNj61zdm8aWUMx0s=
ARC-Authentication-Results: i=2;
	imf02.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=T0z2Clcj;
	spf=pass (imf02.hostedemail.com: domain of Christian.Koenig@amd.com designates 40.107.200.27 as permitted sender) smtp.mailfrom=Christian.Koenig@amd.com;
	dmarc=pass (policy=quarantine) header.from=amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fxel+I4AYkD6f5QXRGzJrpq8lDCtnpHnwraGOE6Vv8ZlyzPYtDZRZgSD04X+vkPywb//bHj0HUTgtsCafHSgnxMOrOCyqP5PLJd1HV9GAi5MT1hniB/b6Du2SGdzry16wARf475nrIfQayD9oO5aS7t2r8fzG6Svs/RBVtHVLqMLrrbxbhkRbC3hl0INON741zmEZIEGaGuu/DFRykarLi9vqihS9tOdbrHFSizg01KAKTsdX7JPnRtual0591URGLgl2U4L7DMbYd0uUpirR5FcF+6d8Gq5SzgHsRD605/UbVlRWoyR5FrlnmGt32pXG9bH93GDcOWeHW43MhhWLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cCOptrznv9Mr8h4LGTN/6DCjV6rjDXbLz6I/xLXgiP0=;
 b=JpB5Vbt3I6lpHlYnEg/a4h/D7pPbxNmv+QrLlQz3cUik+0Z5aNnBnWAeYrD2CYDxqgdjqUSf+BnOve87ptdmZ+8tAsduXvsBmuXbw8YMmwcS+NfOSMUd3c1CNaZ00iZebrG14t9H79DHeWW0zze2bRxeRKEGUwpt60HJbvWXDibC3HN0z/hMPWUdzA73S1QgYBYoXItW/ZuHqakAed7kFIgB8AyvvHvhQL4yFCV/LLRmZamv8cnHyw8gYb60urdWSdAw7kPsTQgNMWXqPN960WP9i5XcYw/CBFIGrwj4IWf2aADmWzkEltCMVrlldqmIKwAGr5VY7XcqBubaglosgA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cCOptrznv9Mr8h4LGTN/6DCjV6rjDXbLz6I/xLXgiP0=;
 b=T0z2ClcjD20WJARI442MrnN1L5VcmBe3lGsAIQkSznaDL9GIPbUjXjF4ORuuFDVOL7ynN8Wn3ZXSTqyN8D35+soICQkAsVXJemsmP6u19wyvb3USfWQViMjkr6qPU28pCwjRR6vT1llkEL0+92DdEppsNM9ewwygp9wN1vK53U4=
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by DS7PR12MB8370.namprd12.prod.outlook.com (2603:10b6:8:eb::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 09:10:11 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0688.015; Thu, 17 Dec 2026
 09:10:11 +0000
Message-ID: <b5114247-0b80-499a-9980-420d931fcda1@amd.com>
Date: Thu, 17 Dec 2026 10:10:02 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] mm/gup: check write access in memfd_pin_folios()
To: Ding Feng <dingf3ng@gmail.com>, Andrew Morton
 <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>,
 Jason Gunthorpe <jgg@nvidia.com>
Cc: Yiming Qian <yimingqian591@gmail.com>,
 Keenan Dong <keenanat2000@gmail.com>, John Hubbard <jhubbard@nvidia.com>,
 Peter Xu <peterx@redhat.com>, "Liam R . Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Gerd Hoffmann <kraxel@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Sumit Semwal <sumit.semwal@linaro.org>, Philipp Stanner <phasta@kernel.org>,
 Kevin Tian <kevin.tian@intel.com>, Joerg Roedel <joro@8bytes.org>,
 Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
 linux-mm@kvack.org, iommu@lists.linux.dev, dri-devel@lists.freedesktop.org,
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261216181137.9736-1-dingf3ng@gmail.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261216181137.9736-1-dingf3ng@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR4P281CA0162.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ba::16) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|DS7PR12MB8370:EE_
X-MS-Office365-Filtering-Correlation-Id: 1d5856fd-202b-44bb-702e-08df5c1d8dbd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|56012099006|11063799006|261009223027099003|6133799003|13003099007|22082099003|18002099003|261026140227099003|261102130727099003|261022075727099003|261022115727099003|261026130827099003|261022113327099003|261022105027099003|261026121527099003|261028144727099003|261021121427099003|261021123027099003|261021135927099003|261021130227099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	HnvdPU7dNi1ggLC98hE2Rakhe4LJEa0TP4bDF+l6mq3CED7JvCBGhZPL6sxByshnJsfNCUxJ0OfGjdgejdtkVOhb5KCp26+xUg2RKUGwSXPNz4swP0wIRipKHWOr++Ieq4uFIjxe6p00sX3v6JHmCf1EjpF1A5+Jzt0T6DH/J5JlV9VTBZpl67c2eBw4giQoENjgw7giqdFfQUvnpo8TFGQKbbCh4Z+qAf1+vOmdo8PPUpQN7b6/cXK6Q8H8zlrN6/ilS4u0uKxQc6cpnJXJ+QMga5HjgFu78OOukBj5bj7R6AzFDNbstKWIDX8E7znJzejS87/1V4xm1XGXMQ06Fu/JpprcYZ4TLI4jqTQxb4IoIgt/MuPqkISMNrSILMDdOCaEwGomTHFt6Wfns9qJnrv/cfwzw3DVjnHOVp8Fspa/RNBN82ynWz9UtZ6m6fCAIBEQHixj/cQCXLJCXSCqxHWXe9xK7bKhAPXTryAvZxUCsKOZeLsFVqoM/q5j5ZY5uQpnvsH5OKRjy/dzVAJA1NG5J12bEwVzIUGc0bwx5k/lSlqvJzmbBLu8dhFTUX2MZRWVEp5fGJ8PXL9X84DszxBAtTTfLAl0MGiRXDCY5eM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB5685.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(56012099006)(11063799006)(261009223027099003)(6133799003)(13003099007)(22082099003)(18002099003)(261026140227099003)(261102130727099003)(261022075727099003)(261022115727099003)(261026130827099003)(261022113327099003)(261022105027099003)(261026121527099003)(261028144727099003)(261021121427099003)(261021123027099003)(261021135927099003)(261021130227099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TlVVVzJxMjJLT3QwYkJTN3ZtNWdPV2NnMzZjMzJJRkZ4QjlsL3krL1JHbWZz?=
 =?utf-8?B?Slpwc1g2V1BmcXllY29rdDAySU9CdDVvaHU4bWlVbjd1dUM5d3FtR3VuajlN?=
 =?utf-8?B?eTJWdzdCTnNWNXpSNnBkb2s3Sis4c01QNGFqbU44cnBablcrbkhjS2Z4WFM0?=
 =?utf-8?B?REpZRVBEY1J5M2N5QUpiQUtyaXlTRXZsOUN5VTV6VGd3eUhFOER6bkJBaTlW?=
 =?utf-8?B?V0Z3Zy9JMTdFT2t3d2VxTlJ4amE2Tlg1akhSQ2lMNWxsRzNPdCtBanZhSWRu?=
 =?utf-8?B?clUyN3NJdU9RVHE3WUM5ZzJMa1dTUlM0elZYY0NGaTNxMHB5TnQwQlVWRi9n?=
 =?utf-8?B?V01kdkMwK3ZBeUs0eDNJZGZ1a0hVT3U2WkFKSG5XM3F2RFpmRzJLaUxGeWgz?=
 =?utf-8?B?Y2VqdFA5UHlkZU9tQWk0L0dLdmhtUnllOXVETUNOdUoza1laRlBHdlFOS0hq?=
 =?utf-8?B?RHNLSHE2YjBSemJNTE9wUVhncmNZRVd3clBRSGh3TjJrSGgvbkkvcWFlZXBo?=
 =?utf-8?B?c1EycDMrdk9PUi9LMk5wMkt0N05iV2JObCtRcnpRT2JrR29lOWt1WGNQOVN0?=
 =?utf-8?B?NWR5bTdhVFBxUEh2VVdQSk1vbURYWHREcFFMTUlrVjFDaUd0NW55amxmV2Zq?=
 =?utf-8?B?NjBaTEVuUWlUWmM3aHljZkpRb2FWeG5HUnJIQmRJODBiNVRKcEZ0eGJyUkov?=
 =?utf-8?B?ZDFSU25GcEVtdCtnYXpnUE1NaWpRRkR3NlJLb0k2QkpRVHFiT2hmakgzVHFO?=
 =?utf-8?B?RkM1MTBhMk9mOTMxc3JWcEJ1L05kSlNKb0xuWjBnNkR4ZGNuR0pUaW9jYU8y?=
 =?utf-8?B?QnJ2a0FWeGpiZVlkR2JPRVBMMU1ocms4V1JsZjlyQzB4bUlBR2RucklaenBT?=
 =?utf-8?B?QXRwMU0zcGFueTZqYVlJejhXUnhiS0VNbTNCZkwxSDlidFkwZ25nbVpGN1Vs?=
 =?utf-8?B?T2JVZE9FL0g5NWNtNDI4RWYvS3kwT3c2TkdJakdGZzRoMHVCUzdtNm5KWTV0?=
 =?utf-8?B?QklPM0l5Q2djNjEwYjQxMUZoS0xFcWwxNXRDQTFUQnBJTzZNbm8rblJQS1h0?=
 =?utf-8?B?QnRlS2NWT0ljY04rKzI5enVkVjVuOHlrcUUxQ1gxdEo3cDJJTE1hbFQ5WkhJ?=
 =?utf-8?B?ZUVITS9GR3ZDL3ozZ0pVOUVFREVITDhPandkWWE3RzRsS0NxdGdjaU9WU1VM?=
 =?utf-8?B?ZU4wRmhjOEZuYjFuVU5Ia01sYkdkOXN1dThVSjFXRUFHcmJLOXAvMVpRaTdT?=
 =?utf-8?B?V0hqZitvNzR5c0NtN3poQXlkZkxPMWQzOUVObTFVWEoxWlduamRXNDE5cGx6?=
 =?utf-8?B?eFlQN0w3UE9Qb240TFBjb1ZwUEhxTnlOcDFpREZudFZNdGFsSC9tMmM5d1Rl?=
 =?utf-8?B?aWowYXlPaHFpL0lJSTFEWXZJTkRGYk1UVUtjbThuTis5Y09QQlFlMUxvWmJ4?=
 =?utf-8?B?a3Uzd1Z3WFNsWFp0bmNHeDYwdENUaDFEcHVIYnl0WmVPdm9LR3dmZzZGQjJN?=
 =?utf-8?B?bXRLaVlUWEMwYkt5R0pvV3NOVVUzZ3YvWjdNYkFteFVzK3BaMzJ1SFU0KzJT?=
 =?utf-8?B?T2h4eURwUGVrN0M4SzJVRHJnSk9OSUduOFl3R3B4SFQ5LzZPM0M3ejZ2N1d1?=
 =?utf-8?B?NWdmY1NEam9OWlZhMW1FbVRYdnRBNjhtZ3EvZkcvK1g5TWVkVjNQclVLYWZW?=
 =?utf-8?B?TFpEa0o0dXJzRVNDV29qS3pIWTBDNmxPc2NUaGNqYnJIS0NxY0JjZ3FqNTYy?=
 =?utf-8?B?Qk55bW5SSjZVQ2NYMnBUTW5MVzQxSU1ZUGIzaVpLMzdBdXVqMDF2VFpaZWtX?=
 =?utf-8?B?YjBYWnQrTi9VeGFSaXpCKzlTR0JheFBCSU9OZTFvMHorZ21UQWRDVjBPRTBB?=
 =?utf-8?B?V3VTaVNQT3B1NDFkcmVIRHI4eXRzYUc0aFoyR3hueEhlaUFSY2xrY3FVcWdQ?=
 =?utf-8?B?OVIrNmpHOUVLNEdDbkZidkhxTkt2VWhweWpoMWkzSTNLc3daYlJaN2t5ZDZN?=
 =?utf-8?B?NTVkdjQ5YWtrcVc4Sm1TN3B3WkFHcFNBSlJvd2poTDJvVFFoOFJYbGFpUlVT?=
 =?utf-8?B?VllRRWhlZVN1MnV6MFhpZ1M1K2VmRk1QdW5LODMxYm9WS0RBU29BaG5vdDFW?=
 =?utf-8?B?cGFzY21EOWc4UEVWTFpCOThDWnlXTUp0Q2txUVFBa0J0S2o5NVNYdGp5TVh6?=
 =?utf-8?B?NTBkd1ppMEVPQ25HbStJbDFwaHM1YkJabVluREhtNlFpajNkM0MvOWFJUktO?=
 =?utf-8?B?NVphR0ZseWgrM1VkNWtWSitGNXdSdk1XTW9RVHVKOUV3dW9RdVFWeHhJOGFj?=
 =?utf-8?Q?4ycSOnxNe2dRFWvQE7?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1d5856fd-202b-44bb-702e-08df5c1d8dbd
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 09:10:11.3206
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3/OxCPlyTRVyzfcdnqCv2ptZ3JpSAe+bu07+0IxXYRzFcPb6CAJum/S+E4RzhUrs
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB8370
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 8E94F80012
X-Rspam-User:
X-Stat-Signature: 4m87mqqk9a9w3gqipb6enmg8znrxdq5o
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797498615-141938
X-HE-Meta: U2FsdGVkX1+faAbnnWoG+IGE5lxFZJq6YvwLSHh83B4SFgskF4jG5UAjJBvzZjLyIO7Uy0UaIIU8P0EhKeYMpPkCneA80qKBeb6BraZzXQu6pKaTbhzvVSAX2kPy+0FvNy2EL6jinMIJwLyQ6ZcC3yvPI2/8F6BR2wkql/lki20jwIqGJcRAj4se7hQM0GCW+P3tZv7sV28kCHI9PCRw45W2X7hypmckEKgybr8p5jlNlbUv/irKdB/2Tv/i6qkQ7xCRIfZjQH1B6ifZ1CIF9rwZm0b6ByL4t5oWc1tY0fsyIHaSd/qvhSgkJUU2skR4T+h6FfybIjDnNCvqRx2tmIZLpFhemCzS4bKbkKvJdxZzRrS+DrxfLc4hPHxphjsk6yL86qM/bB3ZhdyO/Dbv3RDwCraaVKZI1J88+wg2EVJUJXUOkaE0+3IsRu6fefQcy6+L9pGn9icv2xOyq2+aKUrJiZE6MvoIMlHhKMtynC7AJafKKqtQTy0BIzz6f+DVW3AzJHNvLWlAfm5QL0H1IhKUEDV8G85N5U0MCnBYC2RjdYH+XgaLd1ft2O+V7acPUN2UPDJJYCh+1gE9H5nZ+9ThLALalAudG4JGNCi/WAABFf0xYfCQ8lLjDSGGOKJL53b7g3M95Fi3D3HG2DUM1NA1Ga5iNuhVAMgKIOUcIYaTW4/aksywtjxEyKcAi5HF2niHygXSS6X/cRU0nycJCr+dyxKNnhf2udoHdtEEBRnj3sNWWNYnL0Mgi015H/CjHiIz9DE29zCcp+GgvC0lmJtn7hzq1KF2Hiy9c03KrtIIc6vtecw6dzhPBcfUl9zrXD3KkmqiUiur95GSfHQmtQjzgirl6ujZNPZjJzYXBtip7oJUVEtmR0aw63t3lSTdTUuXNKFGkyJLB525Tkbdmjc0LS91tdCDH+WqTp1y5FcgauVnfoFgabBihj28rchXSMoUxWIWjcpvEzOLdkF
 WFY4c/kz
 ZZ4AWOkyuh158vgRcfIS8ye2MbcMlg3r0g/7IEmi9f91LRvRlrEgbMfPa8vLkF/2rlF4kYLeNusT4wymwavEN5NlLIrNQVjLjaYCyYeOQ0VAAloyT81/aD1M1CC/qcJiJBBNJGaTeVFJJAJ9jzntiG8a7Y9COTfUOINqeFcmX4+u0DTdRfiZdhXf0KwTtTYS8WNsTCC2lGrdGH2nwj766PNpcPzC579/TGbG+x3sPQ+VMeqlLqiivBf4JnCu95A1mbUgvgPqqqnHBOy8OucQlJl857zn+c8Df+q0daJJh1uVBfqZ0sa0g4An/ZVMy0kDMpOMQ5D5jM3b+QAXIm6IylZK6Gk7SSLdovi3kXB4kUkb0yXT+69p0GVbBLxW11QNp7VMeMGGrCDwMcJ8PjTtGdezoR0sP8JB6uVzio6ISxkibI8iDOZsXaAKTwP65w+G1DVgzELlxZj3jHmBwZaYwSy8AbRexEtflw/s01pDYUbjSvNXDAkfyqvwPNDY7yehAugYLwkXaIYbt/0kQOjTZm0+uEt1aVW8YGyxELpjA6dFpQOjTpKZgRwq3xt0W5jydl0sDMMRzUmh0BluMusR9TTCCIA5q/QLoGFCsp8TuAwzXYCTgDmSX+jer9FQMUqdAzQL4mAD3rF1CBpkb2IL7TeMBGqH7HUJIpi21RyxxRnUQcgpcuBWUNMaff8PGGlzVZmRtqye4++jAqUZSHV8O+pcodYIdlrqfY0bnXvuq8yyHWKic/nYsf00bbdzUq45zttqiN0MRCn9/TMH+Z/iVHdHliMpgjjakCcyaYtcF99L5U0lHW1xs2WejS3PdVEhxGHuFTE46IW8W7cJ1eXAldfXPcuBp4hsqoVVt03dlRATl8QUUGzSmktH/h9fE4ZypvDTRX2ZoB1QwFINDwNUw7SPfHKfEq2HxkWa3e3YcxqnXDuQyCgJh7rK1tuwPzG1WaFUslh8DiQbW0LFkPYR6SSNOC47a
 6PcgcSza
 5n/lSHvULpDCBmqCPRePsw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 19:11, Ding Feng wrote:
> memfd_pin_folios() pins the folios of a shmem or hugetlbfs file without
> checking that its caller may write to them. udmabuf and a writable
> IOMMU_IOAS_MAP_FILE both let the pinned folios be written, yet neither
> checks that the file is open for writing, and iommufd ignores the write
> seals.
> 
> Treat every pin as a write and apply the checks of a new shared writable
> mapping: EACCES if the file is not open for reading and writing or is
> append-only, EPERM if it is sealed against writing. i_mmap_writable
> stays raised for the duration of the call, so F_SEAL_WRITE cannot be
> added before the folios are pinned. After that, memfd_add_seals() sees
> the pins.
> 
> udmabuf exports a dma-buf that its importers may write, and already
> refuses write-sealed memfds. For iommufd, a read-only
> IOMMU_IOAS_MAP_FILE of a file that is not open for writing, is
> append-only or is write-sealed now fails too.
> 
> memfd_luo_preserve_folios() does not use memfd_pin_folios(). It takes
> its own references to hand the contents to the next kernel and never
> writes through them.
> 
> Yiming Qian and Keenan Dong reported the iommufd case and sent a fix
> there, where Jason Gunthorpe asked for the check to live in
> memfd_pin_folios(). David Hildenbrand and Christian König asked for
> every pin to count as a write.
> 
> The udmabuf case was found with the AI coding assistant Claude, which
> was also used to write the patch and this text.
> 
> Fixes: fbb0de795078 ("Add udmabuf misc device")
> Fixes: f4986a72d6e4 ("iommufd: Add IOMMU_IOAS_MAP_FILE")
> Reported-by: Yiming Qian <yimingqian591@gmail.com>
> Closes: https://ratatoskr.run/linux-iommu/2026/06/17098367/t
> Reported-by: Keenan Dong <keenanat2000@gmail.com>
> Closes: https://ratatoskr.run/linux-iommu/2026/06/17098367/t
> Suggested-by: Jason Gunthorpe <jgg@nvidia.com>
> Suggested-by: David Hildenbrand <david@kernel.org>
> Suggested-by: Christian König <christian.koenig@amd.com>
> Cc: stable@vger.kernel.org # 6.11.x
> Signed-off-by: Ding Feng <dingf3ng@gmail.com>

I'm seriously not an expert for this code, so I don't think I can judge the correctness of this change.

But feel free to add:

Acked-by: Christian König <christian.koenig@amd.com>

Regards,
Christian.

> ---
> v3:
> - no flag: every pin is checked as a write, so udmabuf, iommufd and
>   include/linux/mm.h are unchanged (Christian, David)
> - EACCES for an append-only file (Sashiko) and, as in do_mmap(), for a
>   file not open for reading
> - argument checks run first (Sashiko)
> - v2: https://lore.kernel.org/all/20261215142008.23424-1-dingf3ng@gmail.com/
> - v1: https://lore.kernel.org/all/20261213005548.9685-1-dingf3ng@gmail.com/
> 
> Jason, this means a read-only IOMMU_IOAS_MAP_FILE fails for a file that
> is not open for writing, is append-only or is write-sealed. QEMU's
> iommufd backend maps every shared, fd-backed RAM block with
> IOMMU_IOAS_MAP_FILE, readable only for read-only sections, so a guest
> with memory-backend-file,share=on,readonly=on on tmpfs or hugetlbfs
> would fail to map its devices. If that has to keep working, I'll bring
> back v2's flag.
> 
> Based on next-20261211 and tested in QEMU. The udmabuf and iommufd
> selftests give the same results with and without the patch: udmabuf
> passes tests 1 to 5 and stops in the hugetlb test, and iommufd passes
> 236 tests, every file mapping test among them, and fails 5
> (area_auto_iova in four variants and reserved_overflow).
> 
> I have more tests, which I can send privately. udmabuf refuses a file
> not open for reading, a file not open for writing and an append-only
> memfd with EACCES. iommufd refuses a read-only file with EACCES and a
> file sealed with F_SEAL_FUTURE_WRITE or F_SEAL_WRITE with EPERM, and
> F_SEAL_WRITE fails with EBUSY while a mapping pins the file. All pass
> with the patch. Without it, the udmabuf cases and the read-only iommufd
> case fail.
> 
> The check runs at pin time, so on an IOAS without a domain
> IOMMU_IOAS_MAP_FILE still succeeds for a read-only file, and the error
> comes when a domain is attached. An error from the ioctl itself would
> need a separate check in iommufd.
> 
> Kernels before v6.11 have no memfd_pin_folios(), so udmabuf needs a
> different fix there.
> 
>  mm/gup.c | 29 +++++++++++++++++++++++++++++
>  1 file changed, 29 insertions(+)
> 
> diff --git a/mm/gup.c b/mm/gup.c
> index ace9e68..6b920da 100644
> --- a/mm/gup.c
> +++ b/mm/gup.c
> @@ -3598,6 +3598,24 @@ bool file_is_memfd_compatible(struct file *file)
>  }
>  EXPORT_SYMBOL_GPL(file_is_memfd_compatible);
>  
> +/*
> + * Applies the access and seal checks of a new shared writable mapping of
> + * @memfd. On success, i_mmap_writable is raised, so F_SEAL_WRITE cannot be
> + * added until the caller lowers it with mapping_unmap_writable(). After that,
> + * memfd_add_seals() fails with -EBUSY while the folios stay pinned.
> + */
> +static int memfd_pin_writable(struct file *memfd)
> +{
> +	int seals = memfd_get_seals(memfd);
> +
> +	if (!(memfd->f_mode & FMODE_READ) || !(memfd->f_mode & FMODE_WRITE) ||
> +	    IS_APPEND(file_inode(memfd)))
> +		return -EACCES;
> +	if (seals > 0 && (seals & F_SEAL_FUTURE_WRITE))
> +		return -EPERM;
> +	return mapping_map_writable(memfd->f_mapping);
> +}
> +
>  /**
>   * memfd_pin_folios() - pin folios associated with a memfd
>   * @memfd:      the memfd whose folios are to be pinned
> @@ -3620,6 +3638,11 @@ EXPORT_SYMBOL_GPL(file_is_memfd_compatible);
>   * would be controlled by the userspace. This behavior is effectively the
>   * same as using FOLL_LONGTERM with other GUP APIs.
>   *
> + * The folios are pinned for writing, so the rules of a new shared writable
> + * mapping apply: the call fails with -EACCES if @memfd is not open for reading
> + * and writing or is append-only, and with -EPERM if it is sealed against
> + * writing.
> + *
>   * Returns number of folios pinned, which could be less than @max_folios
>   * as it depends on the folio sizes that cover the range [start, end].
>   * If no folios were pinned, it returns -errno.
> @@ -3648,6 +3671,10 @@ long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
>  	if (end >= i_size_read(file_inode(memfd)))
>  		return -EINVAL;
>  
> +	ret = memfd_pin_writable(memfd);
> +	if (ret)
> +		return ret;
> +
>  	if (is_file_hugepages(memfd)) {
>  		h = hstate_file(memfd);
>  		pgshift = huge_page_shift(h);
> @@ -3746,10 +3773,12 @@ long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
>  	} while (ret == -EAGAIN);
>  
>  	memalloc_pin_restore(flags);
> +	mapping_unmap_writable(memfd->f_mapping);
>  	return ret ? ret : nr_folios;
>  err:
>  	memalloc_pin_restore(flags);
>  	unpin_folios(folios, nr_folios);
> +	mapping_unmap_writable(memfd->f_mapping);
>  
>  	return ret;
>  }


