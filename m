Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 38212606A332
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 19:46:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=D1JYDl7j
Received: by kanga.kvack.org (Postfix)
	id 137D96B00EF; Thu,  3 Dec 2026 14:46:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0E8956B05B1; Thu,  3 Dec 2026 14:46:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EF3296B05B9; Thu,  3 Dec 2026 14:46:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 114F76B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:46:46 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 8EE67160133
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 19:46:44 +0000 (UTC)
X-FDA: 85503704328.07.F4C21B6
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010047.outbound.protection.outlook.com [52.101.201.47])
	by imf10.hostedemail.com (Postfix) with ESMTP id 6F829C0015
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 19:46:41 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=D1JYDl7j;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf10.hostedemail.com: domain of csoto@nvidia.com designates 52.101.201.47 as permitted sender) smtp.mailfrom=csoto@nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796327201;
	b=O48Gp87AbUh+uJTajycaH637otOsACdeyknkNYRIQxD8XWzh43Rn7N3+ddSnyqDGnt1yub
	oh85AUksraM9tzP5AAdrTzzhBU6jZl9kKAsfKHdOgDqL+ed82HnA7j5nvdG6z6KerpSBg/
	LzuhQNI+aQsB6gEG86/10lWIuIPhDMg=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796327201;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7BBZXsC5GU8+Q0wkWWDCb3YoCztwX1Bo0bY96jYzYHI=;
	b=H9xqzC+68JEdqJfbKh1kk7zGd9VvQdO3SNzXhcU8hECrVenwuNGdnpUG2dKEeS03iClC2H
	12fH6eMnLmhcso+jbdoWsY7ryvN28AQArDgrBi7LSRdG3DwzivYrw3pgFWN0pcJPOwcr5q
	r0lMalHmQVj7O0kngcaQPs6tPfN9ils=
ARC-Authentication-Results: i=2;
	imf10.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=D1JYDl7j;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf10.hostedemail.com: domain of csoto@nvidia.com designates 52.101.201.47 as permitted sender) smtp.mailfrom=csoto@nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HeBH17lCSCL5o5KmvuG6REmpznaMOCdfPypkzDfX0Z4d8Qf/gOXPcVQwouEPnOd8AMW6tZN2+GEZmXKXpdVOhnxzKDUBB4bhFwYQdE16WPXcm0j6/7kgC0WrFgZfE6Nmpodl6yZ+E1lM7yFhwcvz6xoOW9uRFxcM5v736DmEp704f3vcwWKfDBS+n8v/4++FBtZMKw5seBrt8F/esGGXBKw/m37ZBGgp0+nE6xza7qY+WHWIFkaQ0vGwh5FUu02bWSjAJ4ms5w5TrlaUJMcWXgFFETKszqEkahMvfAmIjifzID0gDR2ajzvnB/8Qy5jHAAk/MACdJ/0yg9DoaHeiog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7BBZXsC5GU8+Q0wkWWDCb3YoCztwX1Bo0bY96jYzYHI=;
 b=bAvfnpSOf3yMhlDnSxFbAV0qcWvFRUrvBB/8mLdL7bv+dRsVwSpHbUzWEeChnvZe9Z9sIkE9N9m9AMepViZ7W6NMBTz9rBlVDa2xqwyaMasTBSkwDleJcT+ojMGUD19LooYNVaCx8UUbbS5PyqVUNDIheFC55nfvBoUo290ANvvEXU2a3+7QUKA4Hew0lp2SInvZ+Z2JvkarD+FOChQo8ue30NOK8MLPBRn6Z8XqiN7pFRAPSIZNGs+Aw26puAN7D9ASzzaXxE4KcBQdmgA2otgSKskMPU6GRkcP8EmoKhqGC9O1oNTkHK8GPrvaQrhXON46ItT/ODvWLS2ndF4tfQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7BBZXsC5GU8+Q0wkWWDCb3YoCztwX1Bo0bY96jYzYHI=;
 b=D1JYDl7jhkXW2uyuqhbiyrvpEOtllOQz6VqeKOs3+AE/0DKmontxmRHegTYSsGYe1nKB/5in/GnvnoRofJ7Jy3eunMSv4er/0dYtu3W+ieC8I6ixE6ao3EfOZfzRnx385eKfnCs4REjqTkcExVg6SaHY44JIIWik2NmU50JVJtD5kw4HBTfp7c7XA6Q22Do88YJsIfRw4m01PatEGKv56XDaTBm1hNTMCUJ5QMD+zTvZyLYUptIJEki65GeycxA6IAb0/TDQs7QNB++rLQpj1GjQClyGJ5j4zX0gle6Vjq4djmmigpzpHs4Jte7r3DnzpFpMKVAOLiWNhUXeVpOOyQ==
Received: from DSAPR12MB473869.namprd12.prod.outlook.com (2603:10b6:8:518::24)
 by CY3PR12MB9579.namprd12.prod.outlook.com (2603:10b6:930:10a::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 19:46:34 +0000
Received: from DSAPR12MB473869.namprd12.prod.outlook.com
 ([fe80::6b5f:de45:4a:330c]) by DSAPR12MB473869.namprd12.prod.outlook.com
 ([fe80::6b5f:de45:4a:330c%4]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 19:46:34 +0000
Message-ID: <ef655ef7-0923-4c29-841e-4ddef25e36ad@nvidia.com>
Date: Thu, 3 Dec 2026 13:46:31 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mm/filemap: bring a folio uptodate if all blocks below
 EOF are uptodate
To: Jan Kara <jack@suse.cz>
Cc: willy@infradead.org, akpm@linux-foundation.org,
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, John Hubbard <jhubbard@nvidia.com>
References: <20261201212140.1168851-1-csoto@nvidia.com>
 <mw5nwobi2nqdpmescw4tt77pysmiypbsefft2uxzorqgm7kaqz@lr4spdzfpu2h>
Content-Language: en-US
From: Carol Soto <csoto@nvidia.com>
In-Reply-To: <mw5nwobi2nqdpmescw4tt77pysmiypbsefft2uxzorqgm7kaqz@lr4spdzfpu2h>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ0PR03CA0100.namprd03.prod.outlook.com
 (2603:10b6:a03:333::15) To DSAPR12MB473869.namprd12.prod.outlook.com
 (2603:10b6:8:518::24)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DSAPR12MB473869:EE_|CY3PR12MB9579:EE_
X-MS-Office365-Filtering-Correlation-Id: 1bff8a02-fb9d-4cd9-71c6-08df517622a1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261022105027099003|261022075727099003|261026121527099003|261021123027099003|261026140227099003|261021121427099003|261022115727099003|261009223027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	f1GQCwa2ByIh/JuY9mTeVCs6LJRPDtudW7YOzn4ubF9oZiVf1M4mtIW4ZyxEXtrvzpfP/6sz7S4papoP4+vHKGytz1D3Q2faVDnmlKw1HmAOQ0CfVVYFAGEXeMpj5t+RXvDuE3a3rKE8fo5n07tzWP3tp5M687RnAQMzgXVDUh+rGzS6FMB+8mlxJ78Uskcz1Dtte3jC4kS+jSScOhsrz43SdroCDQ4oJhnB25aVDgySVJ37I/E0LDXApZ0GiebmmjWKUYmja2WE1qZVDtNpIwCuUdjde7hItdl3DM6KAsROTuvhXY8zj/ClbfL/yJRuTodcYZqDshdbVyjHVL5rPqBbcPsU1MT/HkOI/8G0IUAlu7B9h/fLH/ozYEzLEBcXdP6oqRa6Mq9oKhVFi2/ujTA+qLtJo3LLC5QVjzGM8ShYgRw94BNzEadQGSKMIGt6LVkjZNVyrPDqN6bZsDza0NpnudI5vJ9zrtUmfco9IbcaC9O/UvOE8iF++2nw370/d6FhGtLwAaPzcTs1elFlRyaWa8CLdK/YV4xneXdUJY9UP2yCTrCP6jkW++PuLEmzQBlB3lIirPXi4PMt2Q+I7BF9kl03Pn4KFCnXmZMN/tUvLEA//GQh27Kb2lMArUeyWV7sztXze272Ny1bXKHlaHvkii889wMNvur2EM0xZvc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DSAPR12MB473869.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261022075727099003)(261026121527099003)(261021123027099003)(261026140227099003)(261021121427099003)(261022115727099003)(261009223027099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?emcySGsvamVtcUpsVzFra3R0dThJV254SnhnQThTVjMwQkM0TXZnUVFsdk4x?=
 =?utf-8?B?dEYwejhRd051QXNqRGF1MUowM3dYbm1tV3hPZmlWd2RJYkNRSGgwcEJjaHRa?=
 =?utf-8?B?bXVSeDFNWnZTMWJOaXIwbk11cS9td0EyVytFUmF0eEJGdmU0bXhhMmxtaysr?=
 =?utf-8?B?RlhTOHZlc1B1RVZUSnZxWWNpWFVRbGFaWVFpaTU0bUNIQ2hmUHFDNDlodjdB?=
 =?utf-8?B?OEUyVC9NMDlIZE9aVVFsdS9YV1dENHJITFJ3ZXFUdmtYSjBRZXh0N2tXbGxJ?=
 =?utf-8?B?Q2dlNEF5VElNaXkrZ1ZrRG9XT1g3QmZiL2ZSOC90SlAwR2w1RnVTdElmdmxh?=
 =?utf-8?B?UU01MGIweUJTZlRDVVU1bXNRZ1RVQ3Q4cjhsSnhJaVVQdmtVK0RZSHhkT2VQ?=
 =?utf-8?B?YkhJeTRQbWhrSTlrc1F5VzlKWmlwei9IeWVLUi9XZTZXaGZ0THNMNmREd1du?=
 =?utf-8?B?bDBuSElkTUt5aHU4bzYzVC9lV1NEL2c0WDI1eE1RcGxSQ2ltMThuRjZCak8x?=
 =?utf-8?B?QnIxeWxiSGU2STlvQ1JicDV3dDBrQUg1RkNTMzN3elRKb3IwWWJiTTNuM0RU?=
 =?utf-8?B?NDFzMmJXbUN4bDdVcUxSZDlYdG9oRzNBc2EwVXRqSS9neFBQZTJhUjM5YW9i?=
 =?utf-8?B?ZytyQzRqNHNDUFE2bFVuMFc0SWhIUjZQYWt6SE80Sm51cEozWWhzbzZoUzRr?=
 =?utf-8?B?NHRZb2l2dU5LVER1TmMzcUdjTm8yQzl2WkthR2RSRElqai9oUlM1Y1VTRmFW?=
 =?utf-8?B?b0ppWmdxZ0lldXNWd21qRElTeGR5eVRjSkhPaWZTa0xDL1RvSWZEMjFrRW1I?=
 =?utf-8?B?ajVjTDZSMWkwVjNQakxoc1IrTjlNU1g1Q2xyMUlReVZ2S1pyT2ZsbzRZUU52?=
 =?utf-8?B?R0E0TnhNU3d3QWttRTRZT0VGTTVOczBiSU00OWVsYVBwRGdmQ1owQ0l6bm5x?=
 =?utf-8?B?NE1NMXNubkNlOEJxdDVYeE9sc08zZEg3NUNEcStPamdyMVRSUUNLYkdIK3I2?=
 =?utf-8?B?TDVaN2w0dHA5cWZoWFVIeXBwYlNaODgrclNScUl3VXp2ajZFYkV0UlZzY21s?=
 =?utf-8?B?NzBkSGVtandoYjYwNi9RWHBVVU9wOEsveGNlNEhSRTJBa3h6WEdHNDQzWThv?=
 =?utf-8?B?OHZxSmwwSHNqZG45czBPN3F0d1dJRFB3UDBOOUhIYmFoSnB1U2Rqa3B5WkZE?=
 =?utf-8?B?NjZxT0I3UnhiTDdWMnp3UDZDdGMwMlRMMnM5WXd0ZXdzdVRoZGkrMVZtMnRJ?=
 =?utf-8?B?aFl2Wnl1STN0N2kzcjRJQmdoMlVac3hOWEdKMUwyWDFSSTNGZ1RGR1o0L05r?=
 =?utf-8?B?dUpicndOajRJNFQyT210WDFPMzlrdEFOUE85b21ZMzdTYVFpUHcydSttcFAy?=
 =?utf-8?B?Zndkb3IxTFVJdXhNK1A1UEZnNFlCWnFaQW1nOCs2RnVTTlhsZWIxVE1DOEtX?=
 =?utf-8?B?em85OW5hL25aS001MVBuZ1A3cmp5TUkyL0RlNmlya1FuZDBrMG84MUlQbmlW?=
 =?utf-8?B?bWZRY3Z5RTdlU1QyYUg4UnBvczEwdzlzYklOOE80NEdMbXQ3VEY5clQxMEV5?=
 =?utf-8?B?NVBEdEl3bkJzZERjdDcvMFhYZmw2aGU2N24xQklmb1hXbllmOEFBWDlOYXpT?=
 =?utf-8?B?dldXbDgvT1lycHZJYklJNnBNejE0ZGovbGNYMkhGSVNsUFFLd1dpTTNkZXF5?=
 =?utf-8?B?aW16WWs4ZU9HV1Z0VHk3YTRyMC9XaWRlaFR6S0hSVlQ1Z1I2SDdRYkF4emxq?=
 =?utf-8?B?QWxFaURjY3ZvRHo0NVpHcWtyaXgwT3Rjd1FSeWxiTnBPc2hBNHZQNU9PMCtY?=
 =?utf-8?B?elBsWkJnQlpYbW4zUmY3VmwyMCsva1ZvVjk4cThpekx2MFoxdmdFYWQ0NWt0?=
 =?utf-8?B?NHVidG1lN2hSQzBWd29GMUU0TzZyNmRwMmFqaGhaWDBlMmxwcCt1ZWpYalRq?=
 =?utf-8?B?TVZPZWhCZS9meW9KZ3NrdDV1cWJRdnJjeHZCQkFob29MaFlBWEdkckdTRjk3?=
 =?utf-8?B?dW81RlI3VEN0aXY1Z2JydXlhdUFHSUdHN25kOW82RmsyS2lDOURwVmdkd1Zq?=
 =?utf-8?B?Umc2Q0EvWks4WHNPUXlRWlR1TTN4K2UrbmRSU1E0VmRWamMzUUFzNVhvTEhZ?=
 =?utf-8?B?aU9QalMrUi9qeEYvSXVBRS9rMzl3ZXl2bVFBWDArY09sVXJoWEN6S1c4ZjFl?=
 =?utf-8?B?Q1gwbi9kNXdlQzRIRFA0MjRPVUJPd0F3dVg3bW1TVHFOakljL2hKS1dPc0wy?=
 =?utf-8?B?VWZlZ1I3NWlNMTdFOEpnSkpWS09HK3kxVnhLM0lyK2wyU1VXY0NOMHVMTTJi?=
 =?utf-8?Q?9tkVx9xTo1UI3Alr3s?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1bff8a02-fb9d-4cd9-71c6-08df517622a1
X-MS-Exchange-CrossTenant-AuthSource: DSAPR12MB473869.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 19:46:34.0361
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MIyuUFFvY5jzupEaDXcMmF3dE60L0HuT9yukhbI+yOtg8zh+MCXIGfGSeG7PCQ6S3nrGXjJDBzGGgrPl/442uA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY3PR12MB9579
X-Stat-Signature: 3758zeptwnm8eicsanx5h1q4hge13dct
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 6F829C0015
X-HE-Tag: 1796327201-718603
X-HE-Meta: U2FsdGVkX18EWyyZu/CCNDdV+lubpJPISxWzFhrKGvvu/nNC9KWCMXNQmkP68JF0uNrPGNV0EmO1fGSMXF9JjP2KxiyjSc3nqNk4v+Gjsjeyigu9zDY9qVupucq9eTqAyMcf0SOvWq8hiOI4K4yfpUKDTimF4/0mHUYViog9rnr3FkuSmL3gfGCpAolXGJZNYP3POkO6jJ2fm7CUY+uWKZgv3TA8yUpeNdZq0thwJiNITMyg4m8YBXjSymDqqQ+9BXx26nXOotS2p2nJEk/dKagTee392lHirHflOINoI69GLqaMClv1JIbxxAfLNzDtyCfAPW0/VKCk2T67HIKIUtAZbTl/ZSoDRpI9xcfMe9efepfMGzBgNVy192Z3lBGrf+GHPNjsC9aJTV6Z5QNus480n/+MuoNWjlP4KPGQ5IoHVuFkeyfeOz32u3ySoVZSgcapQtwPiRfctrDZv1i/nPBy1xgetdhIRVHrskeSTHVLw0KzKWFkaeBs/yRwaoWC9Siccb1wz/JqxSK7f/0yvXtaamyWs41j0HZ3URAn+n55Ippt/sHX3W6ucOEMrdzuhEJvGR3PkCxjteAqdBJogJECxBJyBbkqLPxSLzVVsTF68wRE4CNiVD76bf4V32deyzc7szINQ72BBgFZasbtJ4adj83Ef38e9lIWuasIuahPLcuv5XVu9ePfOhddlhloIRTtqWwAyxN9sQX1abnzzsUkimXx0YUBx4Bj4cOLdi18+/Ty04ou67Ca9qkaALSVNpTEC09jEzGoKwPUEaH8RLfpsXCWasCQtmBBvbNKpYGPEJVICDKL7JSp5CAknraG4eTklNRTJwZarS5JIWVztfMHcwsk9zH45L5ar1Mvr8YfbvN6JYG4Shv3uiUpHJ+BWR6cRUPex2jWqMBvqto8HNmKuQaGiCbS00mzcTNOWhixX0NVjCBp6reD5lq5IPsfPsIJ1pAQ317PdvfFoe3
 kEypgp7s
 Lr+teaNHWC+r3KIjr3gd04Bx+ORGnG5fYAiMn7FIEK2bysiN17UNf/IbOTErgew6M+XPbG6gNX62nKBps+hFZIJ/etcJxBFXg8OqV1pUO7a1HuZOg1746ALrA0DnjfAC9Jg6y1p5jJnnXPmWwPcIAGKlJccZjIKb+0e7U7OkLk8i+7vEe1mwqXMrEr7PaRHCvgtiFt+NhodlwyK3byE/gUG8MNC4Tz/A2X7z9YREROQcGx54BAjbC78V8DlFjwjbhutJSrivK4ZC1VNCfv18w8t17JUFGNNn6SuPNz+i5ESyEdmorli5y70px9RpfrLSSg7867kNSUjr0Rtv9+LIDR0vY2QeBQ25SkM9mGRZiEyr61wyyG4AJL97u/BGCThElPjDRX4V/5rA301znwRz6djY/W9e7Qni8DBrOrvV1LBZcUypFnOln2xlYD7zoMUGxv7RHfEHYgvkgoKumGP8NrUIHJHp271UXRswGUQi5t8jY1u03F9SHMTCFcCgasldnoo6+6gS8zaHx7xuFOlwCma7sWk1lElj7tFJeSX4E8tkMb5F7OboEy9AxeSNbMWLZdlEOrqtEr76qZp3lKmuuhNwNSAXd1zSeQXfCP+gFXCCLsMvt5KLZVkpFwyKQQXb+3agHa1MeVHJKPX7JmSVLeua2kGrNEpRe6yeybET7dPfDmr5bBGWsyf8/tY9MWxjXJevC3QX8rHL/8OE7THtYsNxfT2HnjlD/0m8IeP4DNAViUAl4Ww5PZm43wB4brYHXFmM4ZFICrO4XGETNQ8SaeKxrxa5gWYELcH0K3hVDpyM9C6Y=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/2/26 6:09 AM, Jan Kara wrote:
> On Tue 01-12-26 13:21:40, Carol L Soto wrote:
>> When a filesystem block is smaller than a folio, a write that ends
>> before the last block of a new folio leaves the folio partially
>> uptodate. The write marks its own blocks uptodate and leaves PG_uptodate
>> clear. With 64 KiB pages and 4 KiB blocks, a 1280-byte write to a new
>> file is such a write.
>>
>> A read of that folio takes the folio lock and checks the blocks in the
>> range that the caller asked for. If one of those blocks is not uptodate,
>> the read calls ->read_folio(), which brings the whole folio uptodate.
>> If, on the other hand, all of those blocks are uptodate, then the read
>> copies its data and leaves PG_uptodate clear. For the 1280-byte file, an
>> 8 KiB request is the first case and a 1280-byte request is the second.
>>
>> A reader whose requests are all in the second case never brings the
>> folio uptodate, so every one of its reads takes the folio lock.
>> Concurrent readers of a small, newly written file therefore end up being
>> serialized on the folio lock.
>>
>> Fix this by making a blocking read bring the folio uptodate in the
>> second case as well. If every block of the folio below EOF is uptodate,
>> the read calls ->read_folio(), as in the first case. The call does not
>> issue any I/O for the blocks below EOF, because they are already
>> uptodate. The filesystem zeroes each block beyond EOF, or reads a block
>> that holds fsverity metadata, and sets PG_uptodate. Every later read
>> then finds PG_uptodate set, so it does not take the folio lock.
>>
>> The read path calls ->read_folio() and does not zero the folio itself,
>> because only the filesystem knows whether a block beyond EOF is zero.
>> The filesystem also keeps an uptodate state for each block, and iomap
>> requires that state to agree with PG_uptodate.
>>
>> A read with IOCB_NOWAIT, IOCB_NOIO or IOCB_WAITQ set is not allowed to
>> start I/O and wait for it to complete. A ->read_folio() call may do
>> both, so the read path never makes that call for such a read. The fix
>> keeps that rule, so such a read still takes the folio lock, as before.
>>
>> The fix provides a 4.32x speed-up for the test case, which runs 48 nginx
>> workers on one 1280-byte file. The test ran on v7.4-rc1, on arm64 with
>> 64 KiB pages and ext4 with 4 KiB blocks: three nginx instances of 16
>> workers each served the file over HTTPS to 16 wrk threads per instance.
>> Each figure is the median of three 90-second runs, in million requests
>> per second:
>>
>>      How the file was created                Before    After
>>      1280-byte write                          1.255    5.417
>>      1280-byte write, fsync, FADV_DONTNEED    5.041    5.169
>>      64 KiB write, truncate to 1280 bytes     5.369    4.949
>>
>> In the last two rows, the reads never find a partially uptodate folio,
>> so the fix does not apply.
>>
>> Co-developed-by: John Hubbard <jhubbard@nvidia.com>
>> Signed-off-by: John Hubbard <jhubbard@nvidia.com>
>> Signed-off-by: Carol L Soto <csoto@nvidia.com>
>> ---
>> Changes since v1:
>> - Simplify the EOF-folio completion comment as suggested in review.
>> - Separate the can_read declaration and assignment as suggested in review.
>> - No functional changes; retain the v7.4-rc1 measurements.
>>
>> v1: https://lore.kernel.org/all/20261130181703.836051-1-csoto@nvidia.com/
>>
>>   mm/filemap.c | 22 +++++++++++++++++++---
>>   1 file changed, 19 insertions(+), 3 deletions(-)
>>
>> diff --git a/mm/filemap.c b/mm/filemap.c
>> index b74bc1e..b0d93a6 100644
>> --- a/mm/filemap.c
>> +++ b/mm/filemap.c
>> @@ -2553,8 +2553,10 @@ static int filemap_read_folio(struct file *file, filler_t filler,
>>   
>>   static bool filemap_range_uptodate(struct address_space *mapping,
>>   		loff_t pos, size_t count, struct folio *folio,
>> -		bool need_uptodate)
>> +		bool need_uptodate, bool can_read)
>>   {
>> +	loff_t isize;
>> +
>>   	if (folio_test_uptodate(folio))
>>   		return true;
>>   	/* pipes can't handle partially uptodate pages */
>> @@ -2575,6 +2577,17 @@ static bool filemap_range_uptodate(struct address_space *mapping,
>>   	if (pos == 0 && count >= folio_size(folio))
>>   		return false;
>>   
>> +	/*
>> +	 * If all blocks below i_size are uptodate, complete the folio now
>> +	 * so later reads need not take the folio lock.
>> +	 */
>> +	isize = i_size_read(mapping->host);
>> +	if (can_read && isize > folio_pos(folio) &&
>> +	    isize < folio_next_pos(folio) &&
>> +	    mapping->a_ops->is_partially_uptodate(folio, 0,
>> +						  isize - folio_pos(folio)))
>> +		return false;
> Hrm, this is the classical dilema. Do we pay higher cost upfront to reduce
> future costs (folio locking) or do we go as fast as we can for this request
> (current behavior). So I can forsee some heuristics back-and-forth here :)
>
> I can imagine that with e.g. 2M folios there is non-negligible chance some
> of the blocks actually is not uptodate and then this would just add
> pointless scanning of bitmaps / buffer heads on each read.
>
> A more conservative way to fix your particular case would be to just do:
>
> 	uptodate = mapping->a_ops->is_partially_uptodate(folio, pos, count);
> 	if (can_read && uptodate && pos == 0 && isize <= pos + count)
> 		return false;
> 	return uptodate;
>
> This way we don't introduce extra uptodate state scanning but OTOH you
> won't make the folio uptodate unless you read the whole tail part of it in
> one go (which again is less probable with larger folios, but your
> particular benchmark would benefit the same way).
>
> So overall I'm not strongly against this but I'm kind of reluctant with
> this change without a practical case we are optimizing the heuristics for.
> Because it isn't an obvious win in all the cases...
>
> 								Honza
>
Thanks for the suggestion. I implemented and tested the conservative approach, accounting for folio-relative offsets when checking EOF. It retains the nginx benefit: 2.34x higher shared-file throughput on rc5, with controls essentially unchanged. The targeted runtime tests also passed.
I haven’t posted v3 yet, as I’m investigating the write-side alternative suggested from Matthew's review.

Thanks,
Carol

>> @@ -2582,8 +2595,11 @@ static int filemap_update_page(struct kiocb *iocb,
>>   		struct address_space *mapping, size_t count,
>>   		struct folio *folio, bool need_uptodate)
>>   {
>> +	bool can_read;
>>   	int error;
>>   
>> +	can_read = !(iocb->ki_flags & (IOCB_NOIO | IOCB_NOWAIT | IOCB_WAITQ));
>> +
>>   	if (iocb->ki_flags & IOCB_NOWAIT) {
>>   		if (!filemap_invalidate_trylock_shared(mapping))
>>   			return -EAGAIN;
>> @@ -2615,11 +2631,11 @@ static int filemap_update_page(struct kiocb *iocb,
>>   
>>   	error = 0;
>>   	if (filemap_range_uptodate(mapping, iocb->ki_pos, count, folio,
>> -				   need_uptodate))
>> +				   need_uptodate, can_read))
>>   		goto unlock;
>>   
>>   	error = -EAGAIN;
>> -	if (iocb->ki_flags & (IOCB_NOIO | IOCB_NOWAIT | IOCB_WAITQ))
>> +	if (!can_read)
>>   		goto unlock;
>>   
>>   	error = filemap_read_folio(iocb->ki_filp, mapping->a_ops->read_folio,
>> -- 
>> 2.25.1
>>

