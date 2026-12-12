Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1F9F2606A325
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 02:17:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=c04H3chd
Received: by kanga.kvack.org (Postfix)
	id 050016B00EF; Fri, 11 Dec 2026 21:17:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 000C36B05B1; Fri, 11 Dec 2026 21:17:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E0A6D6B05B2; Fri, 11 Dec 2026 21:17:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 71B316B00EF
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 21:17:32 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id D3A27120BED
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 02:17:31 +0000 (UTC)
X-FDA: 85533719502.24.5D7BC9C
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011007.outbound.protection.outlook.com [40.107.208.7])
	by imf01.hostedemail.com (Postfix) with ESMTP id E507340007
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 02:17:28 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=c04H3chd;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf01.hostedemail.com: domain of jhubbard@nvidia.com designates 40.107.208.7 as permitted sender) smtp.mailfrom=jhubbard@nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797041849;
	b=Ni+azQvNKU0hF1mGTUVlxVfxFsKyZ7/qnv7W99v2wkMu4SXPmR0xWDc6JCi8JAfIp8M15G
	pg9Sbj/H4fNXogd7V5hb120RF9JLrB2HAORuMMstnWH8vJLSgTmJt7IipvCzDaORVXs9Wj
	fKFASTdtibdPM8M8Kvt+YVEMObJ1zas=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797041849;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=73qIc9QHnS/+J0BT/E6iEsOqyfRb2YhgQLpE8dFGvQw=;
	b=jV9LKc8kSb/v6fuZvoLo8vdwFNLW4HDrqRYOD7Npcq1zpqlbnacjdNeQIqa09igwglhW0o
	fkGkREN+Y3QjqEiCnj/pxSQwS/S8AfDHbK1jBp4OLq9XBRAt2F4e4xgZ+Fa4v4aw3mLFyn
	T0FIjq0fAsfdTBnvpw4+jxSi6RIUK70=
ARC-Authentication-Results: i=2;
	imf01.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=c04H3chd;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf01.hostedemail.com: domain of jhubbard@nvidia.com designates 40.107.208.7 as permitted sender) smtp.mailfrom=jhubbard@nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nTe3a75yu5Fw6iPUF52z/4g51OXM39rk5y00+QnO30AEYOxxkkIn8fsqwhK+iFIaYhRrABcZQzXngzx0vQJJKrcQUbMqQlHOIp3QjFJHBE/yvJo0bPISYC+P63L4X0q5bLov0mL9IBh1/mtSJKmZZJUNNHkqjc1GEneaexYrKv0uchCR7aHBsVdfXBsXnn0d57bFBi1Vn8Dgjmh9aB1LfWWly+dMlIx//szCxKUmUXYWEE/II46Ro+m8VTeSmFucpe44+9668vA5DVx4H8ZAQ53WXwqMiq/AFi/eJNsdGIh1NS7aBqhsq8FaMR0Kj8s31zItSi8qtU3T69Zp57a2ng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=73qIc9QHnS/+J0BT/E6iEsOqyfRb2YhgQLpE8dFGvQw=;
 b=hK99zs0/5wC/LFrv+PLjvYgFCvno/eNRgoNVzqchAFf9SHwjy/OTON1Qk0Z0ODSxx/ADyz4g2NF5xXRh6WhG6gHlFoJOa+Td4syeA40dvXveH54hv+Unb/ont+roVQDzAntScxrvNv66BnrtOxwX1NjTfJLQ0AUTyLgtm+P1bAqV08UaVuYfvRsl251r5vE2+C1nxRDpzZoRgTqPvs/4RY7SLT5sjGQwE61UygUS9GwlXF+rGHebi/j+d11M4fFuXexAJ6l/T74FHfTDQTu7wnjGFZYKJZ27bAtUQ3gRxfQJ115pdjdir08VZiy1KlPEdbkPQPAmfaalAkhm1VBiWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=73qIc9QHnS/+J0BT/E6iEsOqyfRb2YhgQLpE8dFGvQw=;
 b=c04H3chd37xsonPJK4eBeOf/laZCecCST60MEmIN2MI6BQCv87xgPmcK2+Lf5HyCjU5r+fO26jGAYOSW2L4oBGG59k0eaLwGQfS2k9EHonZtFYvd0p5ZVZNiktgEdtsPF4boWt4P3D6O3RMB6cwAimqKQvDsX7orcgabKsjGZqmy5eC25rByYzHOxcFEUWH83lt8EtcnuwTNxVETSQdstUXv+lPVm0j/mjfont1xZ1zuLDnUgxiDNXfjEyJLxDbxpchB8qrJFkmHTDMh9plFYebbMVygG8PE6/WXqULZLv4BpdmVlqIop5sZfmJdxaWVgSNUP42g/zSInapdr/QJVg==
Received: from PH0PR12MB5606.namprd12.prod.outlook.com (2603:10b6:510:141::16)
 by PH7PR12MB8425.namprd12.prod.outlook.com (2603:10b6:510:240::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sat, 12 Dec
 2026 02:17:22 +0000
Received: from PH0PR12MB5606.namprd12.prod.outlook.com
 ([fe80::2ac1:c264:1493:a057]) by PH0PR12MB5606.namprd12.prod.outlook.com
 ([fe80::2ac1:c264:1493:a057%6]) with mapi id 15.21.0688.013; Sat, 12 Dec 2026
 02:17:22 +0000
Message-ID: <9603d0b4-ef29-4b14-a2e3-7f25a6a3462c@nvidia.com>
Date: Fri, 11 Dec 2026 18:17:20 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] xfs: don't retry unaligned dio on every -EAGAIN
To: Christoph Hellwig <hch@lst.de>, Chris Mason <mason@kernel.org>
Cc: Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org,
 "Darrick J. Wong" <djwong@kernel.org>, Dave Chinner <david@fromorbit.com>,
 linux-fsdevel@vger.kernel.org, Jason Gunthorpe <jgg@ziepe.ca>,
 Mike Rapoport <rppt@kernel.org>, David Hildenbrand <david@kernel.org>,
 Peter Xu <peterx@redhat.com>, linux-mm@kvack.org
References: <20261210190441.31702-1-mason@kernel.org>
 <20261210190441.31702-2-mason@kernel.org> <20261211065803.GA27134@lst.de>
Content-Language: en-US
From: John Hubbard <jhubbard@nvidia.com>
In-Reply-To: <20261211065803.GA27134@lst.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ2PR07CA0010.namprd07.prod.outlook.com
 (2603:10b6:a03:505::27) To PH0PR12MB5606.namprd12.prod.outlook.com
 (2603:10b6:510:141::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR12MB5606:EE_|PH7PR12MB8425:EE_
X-MS-Office365-Filtering-Correlation-Id: 8a176a09-337e-4f00-6cf7-08df57f60e1e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|366016|376014|23010399003|1800799024|4143699003|11063799006|18002099003|22082099003|56012099006|261026121527099003|261028144727099003|261021135927099003|261022105027099003|261022075727099003|10067099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	b+dXEznjgzK5rcsZzZq2Chvmjh2K+GLFeGat7pdkztEmeBcxNlmPNubhTfGVWp6+kW2hZRpScGir5rylZsM2AcoVEcfudRhxUAvpDSHLqBqQQPnLoAtTYvKMlXZLZWgv8jSCBWPZnS1mLWHYp73boNpq4aJ4fsazKw6uKjVinA+zVgSRNcLEK1UOWM2Si+VvXafTtC6FBdpsiCU9yunR8DNM/xBT8ZmnJdKSusCidubGaOK3CpvnoFAcjP+WyFWEC/y1jY6FqoJqrOCTbRf1/SDSeLgyuR6QoJ9YUtBrXGqM092Mi9OG8s0emo0PGpy5a3+vBYPpZaO9Lz6XvEONZo4szE9ROQxXVndIhfiXSK9l9wRYFGYViwTA2BsR3sUrhBwwVUKnHudl112wRC0qQq7Pd1e1wqh2f3VqEiuNM3fPZj5vWJy+uKMLJuQqsJULk6LTY7uW0WOqnTg7hhJTTxI6tOoXOkKJRkgOs/vlRJcAiSTPBa0SY1LG+Sl5xvp0HLtdYJUTAfej8tcB7Fh3CL9iiwO/Uje6A87O+uR87CYIDoT8+BiIxeMbAGmFCJpi14+SbW9fPq8av2lHTKFydmmg2CdgC/WcGNNHDVqF/qwxKPWqnfV4iZSJ4gIawYxxdkYC7zt8TTpZ6yy9DnFaJoyYvk5U/uEsFVmVM+GDiPM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR12MB5606.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(366016)(376014)(23010399003)(1800799024)(4143699003)(11063799006)(18002099003)(22082099003)(56012099006)(261026121527099003)(261028144727099003)(261021135927099003)(261022105027099003)(261022075727099003)(10067099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?c2VhbnlaVDk3SDJRT21FNFNtV21qaWpaM0pJQnlPeitSVUUva3hiUGZZbGFG?=
 =?utf-8?B?VnVGY3dyS3hwTS9UR0NQa09CU0dSdXYyK0t1R09jdXFReE5zbGpXaVVpWWYv?=
 =?utf-8?B?ZkhQbGR6cVcxMlJDOWo2Vk9kR0tuWHhUMGgzeEVidmJ0d005aVROYjc1SDRW?=
 =?utf-8?B?cFBKQ20yTkVMQkZMbHFjRWV2YzJZbU1ENlhWMHZJT0dHMGVudlUvQm1xN3lt?=
 =?utf-8?B?emtRVjVLSnhMMjJTMW8zYUtJc3Y5UjBIQTVUZVVCUW0yR0crWDhBSkhsSUhN?=
 =?utf-8?B?NjF4MWozamU3all5aXZGK3hNMUY5UjRqQ2xsZHJhVG1BU1RhVzNiMmtSOEJZ?=
 =?utf-8?B?cmVYMXIyTFlVdTNEdndldXlNbkN4aGQyR3VIY09QRXFkbFlJY1U0Z2ZYeVVy?=
 =?utf-8?B?UWVSVzJXT1EwbEljYlhxT09LNjlEZkxOem14OC9DQTNMTFBXTGRDd2VrRXIx?=
 =?utf-8?B?U1RobWZFZFI1TGszenVBTjFXNld3bUFmQVhiRC9BMUhzci95U2IzM2Z1SGJ2?=
 =?utf-8?B?U2Y0ZTh5cXVjb213bXNQTEJ3VXNVcGdQYWVYdS9zOFk2N0J3MHI2U1VVQ3Fi?=
 =?utf-8?B?MUZxdGMzWno4ekZERmN6RTJGRXh4TVlpZ09KaUxmelg1aEc4Qk9UeEpsa011?=
 =?utf-8?B?Ym83NU1xNXQrQnJ1b3ZGc1ZrZVdmQjVRanR6UzlMTitTalpWY1BOWG53RjdD?=
 =?utf-8?B?T0NPWk56ZkVLSytCMlVldmZwY2REM1NyNmxKODRsalF6R0RkWEZHbUpIN3l6?=
 =?utf-8?B?UXlJVUJFVk16WlBoZGVlRXJMeXdVbVl5NFY3T1hMYS8rUGtic1NmVFc0Vnhm?=
 =?utf-8?B?NHVHQ0cxQThGaDEvL3RqeUxkUTJ3UTJDWVlHeGZpN2RxL3BjeGg3U1E0VlF0?=
 =?utf-8?B?VTJjSVcxSDFHUjI2dTY5RUs5elM2WHp6dkw0VDRTSStuOWFtWXZwU3V4NmlW?=
 =?utf-8?B?VHdjamJRdmYyTjBDRXR1cTBsWlJ4bmVFV3pzVk9waFNPcjFNQ2RxM3NtOEM0?=
 =?utf-8?B?NjBoMFdtQXY3ZTNEZFFVRmI1RzBiZTJlWjdreU5NSlZKTG1zRG9uaFB5dmc1?=
 =?utf-8?B?N2gyN0hLbHI1ay9rRFlnSnhtMjEwOUdxeEgrejZRNCt3ME9mNGs3REZyb0VV?=
 =?utf-8?B?SGhLNmxPekpuR1NLMStFdkd3OWNHeWVxK21zcjVmUXM2MW1sazNYMllwWGdy?=
 =?utf-8?B?WEwrL0diNmoxSW04bkFweHNjRk1GN0xNOXREQzZhc003c0RLQjRQMEJSQWJN?=
 =?utf-8?B?Slkzb3VNUjJMWEtqYXJSYkVkRjZiNWhLRGJKV1YvMFpDQU1KTENoYmVDTVZQ?=
 =?utf-8?B?S2l6aWZxb0loWjg1RERQSDRaaVdZRTNhdGx6bnplNlV0Tm1JL21BeW9rblNB?=
 =?utf-8?B?MlVGUHRDQjVDeTlrQ01KbGtZWnhkbVhmQW8zNlJacTY4MUo1ZXhCajUzV3lw?=
 =?utf-8?B?OU1TbjhjQjdBK3g5TXo0azZIOVBDUk16dmxmeTFENEIxVW9iUUFTR1RMRVNq?=
 =?utf-8?B?Y1ZGZXBXUGp4MmhYZ2lkYkNsakVlaTllU1lVZURhSTNoVkNWbVBrUXNmdkFz?=
 =?utf-8?B?ZlFPTWpxNnhBT212N1hrdnJJUTZERVo3RDFBVk1LNFpMelphTUFUTUZ1eHM3?=
 =?utf-8?B?My9URzl2WEVTc3RpOGVjZmRtaTY5bGtzczRONE9xR0ZHZlY3ZUF6UjcrN3Fz?=
 =?utf-8?B?ZnEwRm93VW1kUXRUck8zR1RmMFBBT3JURk01M1RNbzhTQXliMzBlY09pMy9t?=
 =?utf-8?B?aUdMSlhPRzlMRndQcG04b2RtY1lWeitqUjdIL0RYQlprR3NtNVl1R3R6aHZx?=
 =?utf-8?B?RU5lR0lnVHpLeW5TYW1UZ1k3cmV4NG1Bais3bWlvZmZPOWtxTEFTL1JNT2RF?=
 =?utf-8?B?L0tkUGlkMXB5K0NCVEtsd2prdEFpYTdFd3hYbGJrOURnYzlTTXRHdGpKTWNa?=
 =?utf-8?B?SE9oRkNCUW1LT0MweHpDWXIySThuMk9JYTlDTFVDb1dadU9OWEl5SDJZUGhH?=
 =?utf-8?B?YWpCWkdVZERWTThIa25nWWVpd0ZyaGtNTFhOMEE3dTJxSVQ0cWlhL1VVdk1G?=
 =?utf-8?B?d1pzSXdlWUlweGJsZXFoZTdTZ2szcGFlOG5iaVl2U2ROK1V6RG4vV2tvbXFO?=
 =?utf-8?B?UEhlMzhUNmI3Y2h4S1FZdWw3TGUzb3d0d000RTliZG05UnNCU2g2ZEo5VVpM?=
 =?utf-8?B?TFQ1alhEWmdTejB0UUlFaksvd2NoaWlJUGtYWnBkZnVrN0oxRnZKUTh5MzhT?=
 =?utf-8?B?VHFVWEdOa3hZYWI0M3ltTEsyb2w2QW1HWi9GR3hON3hDRGZaMVc4eWF3UmRM?=
 =?utf-8?B?bEtsK3g0OXFrN050d0hselh6RU1kV0VkNlN3ZVpjcUQ1cWZTd0VoUT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8a176a09-337e-4f00-6cf7-08df57f60e1e
X-MS-Exchange-CrossTenant-AuthSource: PH0PR12MB5606.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Dec 2026 02:17:22.2138
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FAULI3IB7TUhSlHnsAx0aJgWPy48e7kZbwLs3fkgTvzRzs3lxntAKhUYXCRnZbNMl+2WtScpmmXe+YjZy4aBcg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB8425
X-Rspamd-Queue-Id: E507340007
X-Stat-Signature: rh3k8k6cecpogg7hsqzi3z16gwrpsbjk
X-Rspam-User:
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797041848-628728
X-HE-Meta: U2FsdGVkX1+5qebwBKO5a5gRPBV2xiF0tvgNM9OPOFbK1hETEhJr7RuBjP25hBGwSKt+7v35JG+GhyK5WjnbXyQ0vPgKtXu7PDoFsi+BkBKFWpdIid80o9Lj+Y98TgTzZk24TyzBaNmDYy9rvzrdU5maemeK+Kfj3A7uHTBre8hIttIo1bGvmJh3p5t98mOrVmykPZtSDDy+z3XfTnmNl8fvFcjzSP0DCpEVqAogonVu6YYwtP81bvS8StnYAR+uDB7dp+ciQimhBvnB41i+C163MlMT/zEH4Q/++m4utQ1qAOsSco4kqne+uubrihZtlIb+LMMGJ0kjhwjl7r5lv4AjLWSPANmjwOwudhWN0hF8lp65X4KerXALBXByvwoEEtG5b941EFHt3eX2YLtDnXfGx4zNsOJO17Q40pGHSF1CSXjFbhOI7VRCld8+DdDK5FJpyqqSNDpR7AVzGVJLdvOnplczU/2xvQw+TJ5N1sRVQ5Dsljnsn1oE5ZWo6LtLgPxXkOxfhbbQOZF/uige91O5tm8g4ycYmZHKC+2V+6LlF+D3L60AKSPQQZH8d9tmwJQzs/OjKEKLd90ai6iGcn+8CNxsiz45v6ER9Sn/LbEWfgqAJ3p7S8UJc/49iDL5PdOVTOOZzjgBTcpL/fzqWeL6chE4XfunxGB45eiTxUKThFNixVs5ZE3md906Z8Omb9bIL0beHit6wPKd0aABaf0zsawQbbzhLFJOnsnfnw9y/2RPl/M9udYDisTsW2jxBLT6RW4dixNziGSkZ2eZuc6R/2tdjyXLim4KusXKD18bKk0MZShXiGxGXy9J/ftpGZA6vIPyicvD8m7yFqEVHH0biVCcDd/ZL432ix6WCyp5uOgfSccly6uCkWMZ23WuNnpdnHDWzzQ5C4114ze2orqGtJwM2svub9jduYInnLSKqEV0QGqnM8fjum2C47zzoUMZqwkNVsZCuLDFgXO
 O6NlFFue
 a9q+jCWa/hz+xw7OuSA2PDhwvAesOFPCDRlgC0eyvGal8M6wpSsWEUcAc46NykfO3vF5nyhA7TCzcTCJMyQ2N2IbvZLL7SXkdeXmgGpj0fMycUciU6UWnVZHOrZ+5ZdvR6WJxrHDwppq3HNHIBqtdY8iaroXsGvxB4FvmzwjBfWTwDI6VN+Ea1hLjLmb8j0qoBq9b5cXPvzr7BsN+ZXv0hVzdS0jySMNYhaXqJsdIz8iHPQoWs/ou7DUYopIforWdT4sMO3U7D/mm///NfW/tnNAgiRWXKqcT0OJULTutJG1XOCf2OCS2EDYJKV1YxA+v/xFzw5lsDBt0YBghCJtZoZqUNQcKE+A01YjGWsyqEp4yH0LaE0t4ehp0JFDrTv9pi93xxFuPM3L8PdinWz8Fh1JpnVfH0jDwhjcFMbaRXD0Y5zq+WO2nOEcKvw64S75E3BtxQSAn717YFfPsiDwngWmn9n1rK8v/CoXVbsIo9XGxpGxnOfo8nGycvh+oVR6HbHOo34sDjQpTwQRiw2b+961rvrgfIFtsTMZkoYkcOGZ0lefB0pBAHT7Vo733RbjnbeU3bzMDOiihI6r77NLMg3wwd9JMkhjGnjfWtvR3KOtE2LDhWWob+4LjxzsZJbb6bzMCN2gPRwCayo7Ft8h7LtwqiOBrUAWXHirlCGvDRqSJuCwtNZV2aZEHFADS23CEw/VMefmgTcIz+VkyFTi9e83CXPfVYmKLMp1+
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 10:58 PM, Christoph Hellwig wrote:
>> diff --git a/fs/xfs/xfs_file.c b/fs/xfs/xfs_file.c
...
> 
> The XFS overloading of -EAGAIN is a bad enough and we need to fix it,
> but gup randomly returning -EGAIN and propagating it up looks like
> a real problem.  A killed task should not cause -EAGAIN and this probably
> create problems for tons of callers.
> 
> Can we please revisit that design decision in the core gup code?

Thinking about this, I agree: it seems to me that using -EAGAIN, instead
of letting the -EINTR flow back organically and naturally, was in fact a
design mistake. Because it introduces an inconsistent, and I think wrong
return value for killed tasks.

In other words, something like this seems like the right thing to do:

diff --git a/mm/gup.c b/mm/gup.c
index 7d43ce717b24..4dab311c9607 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -1664,8 +1664,9 @@ static __always_inline long __get_user_pages_locked(struct mm_struct *mm,
         * lock must be released when this returns.
         */
        if (!*locked) {
-               if (mmap_read_lock_killable(mm))
-                       return -EAGAIN;
+               ret = mmap_read_lock_killable(mm);
+               if (ret)
+                       return ret;
                must_unlock = true;
                *locked = 1;
        }
@@ -1998,8 +1999,9 @@ static long __get_user_pages_locked(struct mm_struct *mm, unsigned long start,
         * lock must be released when this returns.
         */
        if (!*locked) {
-               if (mmap_read_lock_killable(mm))
-                       return -EAGAIN;
+               ret = mmap_read_lock_killable(mm);
+               if (ret)
+                       return ret;
                must_unlock = true;
                *locked = 1;
        }



thanks,
-- 
John Hubbard


