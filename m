Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 422C0606B7E7
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:04:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=gpBrH3Cs
Received: by kanga.kvack.org (Postfix)
	id 20B9F6B05EC; Wed, 16 Dec 2026 15:03:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1BC986B05ED; Wed, 16 Dec 2026 15:03:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0838A6B05EE; Wed, 16 Dec 2026 15:03:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D1D526B05EC
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:03:41 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 5CCEC40298
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:03:41 +0000 (UTC)
X-FDA: 85550921442.10.0D9E2DC
Received: from relay.hostedemail.com (unirelay07 [10.200.18.70])
	by imf24.hostedemail.com (Postfix) with ESMTP id 26C12180019
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:03:37 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	arc=pass ("hostedemail.com:s=arc-20220608:i=2")
ARC-Seal: i=3; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797451418;
	b=wmFzbR34/F+Te6q7yFysW1J9WQJwWRiYopwKeJ5+PV6o9e0/HBngyeRRJN9cepI6Zwktcx
	/dtMObdIpwD7ZGMYSxj9Duuf/WJplpz5d3y5zcf7HXN95vW1LHft5QnDvhs6maG53cRQLT
	jR4KeNCaY0NJ72EOvvrhwAWZwVjKoDo=
ARC-Message-Signature: i=3; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797451418;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yIG1Z3BoghQGrC/jJnDtNKUPVaVkymZz6ZvzgRj4Yfg=;
	b=uSOeB/0IMKkIwjBH1bG9hgKVvcUA+2AXV7TUgcN0h5EfCKXE1OqqZosrYLXxsDJpDXzfXH
	CWW+ZTKLqnw3bhg3tmcJgXElCQ8HsKRL5LJ6moohejMtPlzbqxYP1sJWr9/pTIiKLQv5N0
	Z478Sg4sbSD/ormP+935FuiLALwPosc=
ARC-Authentication-Results: i=3;
	imf24.hostedemail.com;
	arc=pass ("hostedemail.com:s=arc-20220608:i=2")
Received: from relay.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id AE9D3160B25
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:03:37 +0000 (UTC)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 804A7A88EA
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:03:37 +0000 (UTC)
X-FDA: 85550921274.05.9F35BCE
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012040.outbound.protection.outlook.com [40.107.200.40])
	by imf12.hostedemail.com (Postfix) with ESMTP id 7991F40017
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:03:34 +0000 (UTC)
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797451414;
	b=F2LalAnZnD2ddQQM40Tl9Bxo5dp7fVXO0qXH+9OL2Mm1ToyxjyeiJRyI+D4ah7kDBHacl5
	dHU0YzXB38X06antWhtJwWsmBuQyOv337ak0LIfQGjJ/pxZ5mrLVCzUygUmMw9+Krc80I1
	63/chlnjbc4Gr9xlDXPSjLpql+KbV1E=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797451414;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yIG1Z3BoghQGrC/jJnDtNKUPVaVkymZz6ZvzgRj4Yfg=;
	b=nBU34nhdUr9ittEwnfGR5lzajI0ucmnqtsVrkIPvzNo8u8nM4nHv2nVEpoWNDWqfZinMCq
	LesbPUfoOhQbniKBrxS7W72OopfM4X5Xo7WXPSMXNUhnejqHObPdIExS/fAHvPNP1A5vfT
	HAYTA+uqfR5zPYftOLSeWMn7ahpXZuo=
ARC-Authentication-Results: i=2;
	imf12.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=gpBrH3Cs;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf12.hostedemail.com: domain of ziy@nvidia.com designates 40.107.200.40 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qU6I0ufUDMfqFZoBE814wdSwFp2eu9hCeEWSpjX3ZrtDBUfOAa4tjLmqMuzUgPe6/NBXYUT+WIwyga2+D0wOvBofwa2+LHyHl+cidtTh7k/0oLIcKBEOtZnQ7eaFA27rcxE3VZMbUGh8YcJRxP8Kx3j+4/F2zKs8ZxFjPQPQPT3M8mfFYsfLWFAmSqW+JRzANqxg2tRI6mmL3HN9b32ReUj69Vyq8lS8UAFH8L/dlBnaPl7YviUteImPXt/tkPaUJHaVHJA8tghPLZW4D4TzZdYshEhZaptFOvPlXPZmoJPEF3jMJRhZWusfTbMe8ftgQ0rVJg2mQu6DSYDD5ZrxeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yIG1Z3BoghQGrC/jJnDtNKUPVaVkymZz6ZvzgRj4Yfg=;
 b=wFujkRP4ybSK2IQxCOeu1kFxCMUxIHYp4geebpuHeQALQNSLrNI+DZSVZbT/qDQsMNZCzQ5WK4l0Q4bNSrrhk6KRLMjZqBDoOaVQ3RbHOocD79PhiGFIhMWglNmd9XaRj6ldTsX4aym/M0E8WN3IYg7jToeRL7cHiySygeL4eGThJ8RCmyGq6sWMGHrxL1ntrtYLlO4r1VlQGosRSnL1/hO5Ofxy25ysBstVRdwXxqit48yBUwaTq8fv+4f/UTx+voqdzabWN2N+FLI6/c+DmJ8r8rgtPtBT2R5a7ZZvNagVlHLWB6Z+2qXdR03VQuaAk7z8vQMJkiFdoXcFIionUA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yIG1Z3BoghQGrC/jJnDtNKUPVaVkymZz6ZvzgRj4Yfg=;
 b=gpBrH3CsyC394IDOk03htAgERa1ra5BqwqRbr83HgbOtMyfccit5MbO/wxwYRd5l9gVac+FudU9BhcnlWP1fxo8bedCJGm6ePYJcVudDszt2jLux7kt+bGNR7ZPxWcQfMYz94/1ox18cn23haVMsdObwhOeD7xdn00yTHSZ8gWg7x509sqtdoPyWk1y3pejvBbSK8GCIC9dTFfgo4MCjW7hSvNireo5lGNlaaN3mikDqrlLIZagGeA/+KDI+NPoD6PpGFdUuXzUx5UCYhpnzJerW/VUJJpYwE4uRGECf1I4aFNNi1QLwQ0FkA98RA/qnhyXvnbYue6QAqSfXwE81eg==
Received: from DS7PR12MB8371.namprd12.prod.outlook.com (2603:10b6:8:e9::18) by
 DS7PR12MB5982.namprd12.prod.outlook.com (2603:10b6:8:7d::12) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.9; Wed, 16 Dec 2026 20:03:09 +0000
Received: from DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a]) by DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 20:03:09 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Wed, 16 Dec 2026 15:02:54 -0500
Subject: [PATCH for 7.6 03/26] ramfs: use alloc_folio_pages_exact() in
 ramfs_nommu_expand_for_mapping()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-add_pg_folio-v1-3-ee31b3b253a3@nvidia.com>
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
 Zi Yan <ziy@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: YQZPR01CA0084.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:84::21) To DS7PR12MB8371.namprd12.prod.outlook.com
 (2603:10b6:8:e9::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR12MB8371:EE_|DS7PR12MB5982:EE_
X-MS-Office365-Filtering-Correlation-Id: 3eb2ff5c-ada3-46bb-4223-08df5baf9b43
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|18002099003|22082099003|261026121527099003|10067099003|261021123027099003|261102123227099003|261021121427099003|261022105027099003|261009223027099003|261026140227099003|261028144727099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	mzoAxUS8eJ0PTjygwuOjXyVz+xmVoemigVmc9yn6E02Uqz0Wz77EfiH6yzNshDKl4g66vNM6FyDpCW+6wqC2wAIEdbHmAI2Z8jgWXmDByEOrkGu8VrhHyXNqCg8eVyElzER9BXf1O0IwDP8eV7PVljy/H6xAWY0U/8mLxld+yxg5srdNfZf8zP+xDBhvcgZBqPKhV39LdounJtgzF/x6v3pdEpizkYdP7j1n8xR6r+HnCoFU402kKkfcJ40molRJ9kZ0o6I7ATy9T/2lloW+t9GlMARvPz1C5JETD2SjobMuC+axamKIHnVoJ9/PUgjKti9BT5Iuc6g9TfvkBP09zywXMHE2TUTMiRX4qoWCrAK7QlvkKH55/JjuDYedrpzUH0wqnbXtjHGpnm/+Z5z9+HnZwbTOxtuCrX6d7ggK1wanZOhIhF/wUv5ILEoOvJN99gojine8MqUyULoAAY4d11PwPXKB3UZR+W+05xkWlvFMeJC79p3An/fMfJJdG77yWxeYoKJlemM6c/CZmMEZI7Ic03GVCTIgeBK6SOngUXyLcKaR2u4aNQGRD4QcdIeglgsPH4tTU9Ksi7qcVdUHK1sHCy4ka/H5X0GYGbz2khrZmnJaFEt7eZzYO9sY3JS8inCnGkwQq2BUnypl9ueBO/WQU6AEqhrPB5m64wAup9Q=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB8371.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(261026121527099003)(10067099003)(261021123027099003)(261102123227099003)(261021121427099003)(261022105027099003)(261009223027099003)(261026140227099003)(261028144727099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?US8xR2pHbjgwdE42QUZqWHhNR2w4SnZZM05sZ3pvZ0ZOUGlFNXpncWVBVGFW?=
 =?utf-8?B?d1NDeStaY3p1VWV4M0R2RWRBb2E0S1R1NUlWRHdpZkc3a2w5c1pPNlNlUTlW?=
 =?utf-8?B?Zk5ORmdaL1cvMXB4enNYc2hGQ1ZNV296UVA1NmJyUW1kQTF1WGR1Slp4Z1l4?=
 =?utf-8?B?b2tYZkdCTFBNaTQ1ZzlkZ29VdVJ1aUh5U3VZWXpIWW1GUzRYOWo5YTY2TytR?=
 =?utf-8?B?dFVpRlRtSG5CSmVwR3h6cjBaMyt4dnpBMDNnaWJwdmRFM1hFVkxLdnZYc2Qw?=
 =?utf-8?B?aWpFQkZ5U2lhZk5mR0FpVFFEaEMwKzdoWm9kQzM2cStWRk05MFNCY2dlTitr?=
 =?utf-8?B?YU5NejZUUWg1QWQ5M3hnZXR6Rm40MHVld09CaDV5SW01VDlSU2dzSGw0aGdh?=
 =?utf-8?B?dWg2Z1ZyWUpEV1ZDcFM3cEc0WXd2S1Y3VDZhbWZzVE03QjdwYVFIYmNucU1H?=
 =?utf-8?B?ekJpb0hzTEkxQjBEVVJhVDE4VTg2WWZZSC9jL3hCVUVTaFErZit1RlBhSWhS?=
 =?utf-8?B?MmFjZFFGV0t2ZXdGR3hyNUxGTFRuSmFrbzdrSE41N2tncDFGYWl1Rnl4TlIw?=
 =?utf-8?B?d1NST0JVSTJ0emZnYUNRck5CU3N0aC9iRS9ueWlWWTU2U1prblhaaVlnYjdt?=
 =?utf-8?B?OE0vaFN1UGJIdFVObnA3ZkdaRlNCZ2tEY3BlL1ljSVBoUHRja2xGRUVrallw?=
 =?utf-8?B?UUJSaVNIQk81UkNPQ1ZrNCtVZXN4V1pNOWgzSjNkc252Ylc5bW5pMytGcFh4?=
 =?utf-8?B?alA2cFBKc241SmE4RTNSNmVjbzNGZ3VPdDdFZXg2V005c3dvdkxmTVY1L0VP?=
 =?utf-8?B?MHdNakJJZTRnak5VNStTQU55WnI0a1g1L0V4UWNhRktvL0tLVitldnVJbzZt?=
 =?utf-8?B?OC9JTkpPS1FZWVpXY0dtWlUyekFEbHl2dTJZb0VIdm5vQ2ttTU50eFEzTE93?=
 =?utf-8?B?QVUxT1UzMjBibFN1eURUa0ozUlh5NjNwYjlKeDRzL3dyN0JwampvOXIyNGRP?=
 =?utf-8?B?bjNaNlA2M2JKZjNTL1pUYUkxL3JLSDd3SDNIWnhyZFk2NWlJbHBjSEJvTURo?=
 =?utf-8?B?RG4vS2tNRDdDYzg3dnU2M1c4d1dkc2NoVVZZd3NHTVJaOUN3dHhGT2VUYkRl?=
 =?utf-8?B?Wll4bittVzg0Q0R1WmtqK1JQeHZwcDZ2Z3psL2FWZGl5OFN2cjlVREEwekZH?=
 =?utf-8?B?dE1OUDJDS3JmTzhobldSdXMvaU8vTDNUUzJkOWp6Zmh1OUlMNUFDTEdrenNL?=
 =?utf-8?B?TWI1d2lpZ3g5LzNCRndqU2JUNU9sTE91NXY3OUFUbC8wWktWUC9tTnFieUZO?=
 =?utf-8?B?dnZIREtTbjhOdzV5S1ZwREpON1d3cHhBS3FzT1R4NXJvWC9pajlJdFFwL3da?=
 =?utf-8?B?TDVNcjkzS25sU0xyUnU2SXluRmsxajJISVpJM3RiWHBGbXRtWmh0N25OZ1VO?=
 =?utf-8?B?T3oyd2k3RW04MFVER21qSUhLUWJPdFBmZFJMYjR2RnBHRkNaRXhQN0p2MEZX?=
 =?utf-8?B?cFc5cDlWZ0tIUzhVd2dtMi95eEczNzNxci9xVTBSSkN1cFN4WHpLQWZFWnU5?=
 =?utf-8?B?bzhTSUFUMGR1bm1jMk9LeVFqcWtEOXNQNG9SMUtjem1NcGpwNUJQSmxlemN1?=
 =?utf-8?B?S0YycWl2TWxUdkdjZW5LY2dLMTFiS1lMRDRlSXkyR0lWclpFc0dZL215RFZa?=
 =?utf-8?B?dkMzWW5BM3JqVzdCWTE2VWhHMmlQcnNjd0ROTUc0anlHTTRaKzVabkZYL2pQ?=
 =?utf-8?B?SmtwSWM1RDlDQVdBUGFoY1hTVTF0aDE5NFZoVzZoRTRQYS9lYSs1cUZwVnVi?=
 =?utf-8?B?VHcrRFA5d284MnpMWTl1QU83MzNvTUVTSnZERGQ5L2FLT3I4T3ZpcGRVYUhk?=
 =?utf-8?B?cGRWQlRNd3pZR0NXKzNLNG5veTRobFFNRUN3QUpzamV5TFZrSmFwRHkzbk8x?=
 =?utf-8?B?cENBL0t2SUxOZ0hmYlBSSFVPZUw0aTJpWTFoOENITytCN2dLWXhvU0xDNTRH?=
 =?utf-8?B?SGdMY0pFRlhyaFd4UjhsVGVYNFJ2WUJ0L1RyYWVMNTZKQ2hWMnNUdUs0RVk5?=
 =?utf-8?B?V3hrYXhuNmlJa2xwaFZXaVd5NVBBYXdwQ0JPQzlZRkdaV251R1hZZDBlL3Zh?=
 =?utf-8?B?VGxTQ216aVZiRnJBMlVSNFhBRC82V1hDOElEc2ZUb1NrS1FRREcvYUVIeEEr?=
 =?utf-8?B?YUxoQlhPYmF6NUljNVByMkg3YzJWY1NOSTZmd1pkcWl6M25Nc1h0b3F6Rlhk?=
 =?utf-8?B?b29BaUx3bWdpOUhnVXVHb2RkVEJ4S1NIOTNKdjNUUURWZndOY0pIWGRyc1F1?=
 =?utf-8?Q?TqSBXkmrJUWXAop30U?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3eb2ff5c-ada3-46bb-4223-08df5baf9b43
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB8371.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 20:03:09.4712
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AGy4ILkie0iMhHgaHZQdMm1qbccOAYbPd9LCnDiAMlRjuszCzlWt7Lzw0+oBD7Bq
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB5982
X-HE-Meta: U2FsdGVkX1+EKrAv2f4JITEf2vQTr75guU6udUTPG/MDF1QJUD/7tIg1yslWccPPZTzmCLeCOskOVCwHQmbIvPX5En817S3a6OPdThE4mvEm/H5jUVLm6b5Uaw42pwR7eomu/mTEjy0G9UY5GaypOtmtNlIznEtsEdpFm1rxP8oCs5qa3phvzEHsnn5i/Xl5+7Pa6I18GOuSEJ+4R5oEIGV3eEzT6FwGluiMHmimcOIKvAahHsgmeVF0/2DTIPGpW9humJOajNt/aR7e/9Z1kAEOyd+96vsU70Sz47KAg+sGK+0phC+i65zHACL0JhrTOyYkw+YN6t99Hlr72opUFvnXviCJQnU48Q8Piv0n7SAsLj990f0ngpgE/YCE9AcEI2z9Zaxg+tC7p7oRxeoU/2VSBbxZH8aQbtDIEX/5jEDxWcJhc58fp0aKpiyqPjnJQKcWdlRWFqbl0AAq2C8l/Y8m5DXJIbhwh1hfQ+EFw4Q6JzhZcnpIVIHgaBqLO01dSX56FJ1QC/8tJwfWdrD5irqEb3N83F4d+9MpT/vKmk4Rt/QnaQjoridz8Zs1QFVnwNeqbBKfoKAUBXw++i9GVEU3yEL0iFPKicf4fuQ4//l66qrYZTuybFzd0Nq1tZZFr6wIx/wihprFNyKWBUvMHERHYr2+q6NG1+XD4xDWReh9DH4W0odmxDPhDS3eLUii52vm42gZmwFBv9hgR5u31G5KthaU/c84GMx2dVytowi5n7s9MPQGk27fWn58NitPem8tbSG6YCvSNL3/tG7GqN/v/QZ/vo2zaRf8wyLmhdP5OaIQptAX4F+g+RwR9cYPYuAtIJj8sIVpqrNPwOI1h5KqGkKKCOraiALVG7crfjMlWvPSlktBv7Yc+7Hnab62Q2KzIahqIi78yg1IWuBPrViTHjESmfwkMhPL1Afs708rXVgT0CHjC6d8M862DeSDWGQ7FCjRWqTNY3pIRbr
 cgqESo5n
 JMz+Egt9/x8oUu9DZ8nUE9rHRm7x1qu6Qqgx5B2J+JLaV868SkzT7k3Ge7GBjsbhmMyFBMw6hc2YEmPlRy3pzGi5Vzh1l6SOtQVR3ya12y1Kzezt9FH7xt0Z52nO5Vg6SFGQVu2CtHR9O9AdSclKslM8TjccFqgIDgL7LxjopSMFBqd7GCChQh5TQtRFjuMWVKpwI72OiNPEurY2ZSxrBFxIq2Z2ajEpST2f/wxitC+hwRSvwOtF3+DhqvOFXUmy0o8DCWeZA1gRqnoz2aWwy8VtvLu5eymHtlO7YPVLiX+8eh/GQX0uvmAo3JsNfVQfR1HcJkRotS6L5W2Kn0yrDFv4vyVWgXVSJnU2mrQBFNpp+CLHovNTTkYK28kxsIZ3bMnpjOH5ygck+mftqJ8w7QyTJgcss9MaPoRmvaKNVlKzS0oHM6yTJiO8HFrEW3r+BLpocqnaZE1zY5fIB7njZngQj1hd6ILS3fgUtonaasY59BYKqzwuLWlDCjs0+B2onRMxcWDp8OiQsF8WvwUNo9NFvjtb7lSUzks5jJJ0SzGLg33bKPf1hOM3VGJCEEDEUM0lPkCrfaJzyFb1wamk66IF68X1Ga+HhD0ZgNL/URUOGnUYz8FsIuVuTQWmW/QjbjSmCdxeeK50/txXt5T6u4o+qe0Mh22mWjfVzGUsOnI5icsmhnj1fT79VVVzpEWVJOdtnsrNJHbRBGMGndVnrlArw9sQ5ZJyNnsfPe8rf1r+NmDrrNDg12PDjxvg+siJsNaNZtVjfhbO1amgyix+fPJv3kSbjjEpyaQ5H5vFbdQyI14TeeCXNSrJKC6HdfcMX18PcUpcg0FgEJiXPAELOudDG+Tghu3Ri9LqWQuF/265npVpJbgW2bpuS6NTZaaJaAj3iSa/tv4QuyGHxsIA4Av2sXE4SOgnRL1fwff7zTQeeOc1UBU9KZN1ECmuo/1qbsh7eg2TTCPELar8X/iMetZd2mTFy
 +ZjtIqdM
 C+AzENBM5x9v+4LIwiSGHFk/kqO3B0EAklcIqcrllqRxXbR/OglOf9eamLOc1d4C
X-Rspamd-Server: rspam02
X-HE-Tag-Orig: 1797451414-326516
X-Rspamd-Queue-Id: 26C12180019
X-Rspam-User:
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: ycu95o7iijqpagdpa381qbjwper375z8
X-HE-Tag: 1797451417-851655
X-HE-Meta: U2FsdGVkX1+EotUN3Sy7ZZK1MQfBoy8TXd9EEvjxjSM6xH0u/QPC+3L+LQPKhn5h1chzZf/eBEfOXmgzz6f4jF9VNtvswV30/GpwgaBrebm34VC/UYA1u23M1gvvYU4dKn5CEe3Art30KOPA13BPY0arLCPYFQpPnxt8M4MwSR6TjU40DWJYGvL/FR6qKdhNMQySMg+97yya10T6rEgMbaIXkr0jXrTmCR/vg9jyy411DyulspZrMCE/OJswt061Z2MBuXD0JGCV543DdA5y9PV0+A6RdfIvgm67jvpWOs7LhCz3sIHzF1C5rFdK6EgtVVd/oMGuUPbKAwGD1FwvgdtjIYwcbe7VsIRmLCG723AJ8E6k6QRFKD5+JhXP3lBnqhmMmp1N4D0kOZEAurCdvnljJgBe/ZEnRphsunUQfZ/OwkLL7qBNYLhYSNW8XYUyqG5q3phVoIrYfcarGn9tNfVa8PJBtlx28gvwPznu67L3HXmcneWlOKRwJ2Jy2CLB5UcCbDajOjtpl/mou63VLn+joL6PrtSy36/KtzzyzTg6ba8RBIt6vSBXnFXPGM6JizMSEvusTeVUgLOKweXkXsdoNpAjsy+KqJwwsY0Uad8V5cKdLAf1j7raNVrn6RZDi+J1LosgopTqrO2ZuLihp0AELHcrFCqIujZcNanm1vKAOCj+JE105AIydlO35UN1o8GETy22HBJdIuowGnel8j06IHzAM96dBw6ZCtLDnxAbJ+NT+FZmRdKN05CQ9Ak9+9dTWSQuJJIFLCJhKk/1I4Fj8HhJiUc0r1nWtKk7kZZCHp7KrEe/yLnOTNQ8DbAMBj/cJY+u7EKfAXnP4lWUGEj1imBOjKhaZJaYWami1AdD2qWopupjt8C3AFvJqnYQtUUtTPXsF4XOIityA9vvXJn2BAk9M3Xvhl3lJmHcPeGv2h6e7PMI16IRfJZf+wmG/DfKczciGJhc0NwPnq/
 CyYjRys7
 JZeDXQfld7lBKD7N6JOETFekwl+TcFpS+vcoS+rSm92QiUy6NlMCUZAbvSXozojgcTHiUaIutY11yeWRi3FPKOUHvTdAViwAweWNFaHVjcHwi1GgT9iyUy7vzyTPdMZcs2oTDBZqtkWaXXv4wMomiI49YULTLTnjQ47cUL3Ji0RhnQuXmcHX94/5sogNrD4h3KTiLO6zwjfQnO4iR/Vlvr4eHdAhdy5z57kDuBH0d3fDtkGI0Os/xPTjoDCOw0KH4CCCgu4mP1tY7wEwy57DCD9BrtbWXyOlpBh/7h+ZLO3/NCBcq1//54wx0/wCgyW3wjmyztXzHewSIuQjApDAeqKNcF8nyJOYbbOoDus1aZSL1roSCzSPzh0SV34t8So/uKm62ethKZyZ2vmfjS1NV/tuwLU/sehNuxnRmJ9QVsULRkeOq+IyN+aUzieKIVsdcvQe3qVCVbjaAUot60EuXm3WX/GZvNOJyTvBtnmRmr5kgYtzVqxN5xHpepc/pUIy41WkXdXy1Jzk2sD3x4iQjCmCFUwkGGoPgLRonZiGlu5b4jc3DuH8UuF2HRd83eV/cv2CF+yNl4NW5gM7d9M5OkruEyy1j+1X7Wy53jiWcHMii2r8bQWCUhYTlIWiD8T09pLRiekl2xSJ2vmlUXib254cWdgaUTPtmmq2us30K2760MuXTm7PuaBVhPjXUVYNq4FGURJp1jVbMd+0eK3B1scex4RUHA3tMVYOgA9lqi7PWNVY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ramfs_nommu_expand_for_mapping() allocates a contiguous block of pages,
splits them into order-0 pages, trims excess trailing pages, and inserts
the kept pages into the inode's page cache. These are rmappable order-0
folios, so use alloc_folio_pages_exact() instead.

Signed-off-by: Zi Yan <ziy@nvidia.com>
To: David Hildenbrand <david@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org
---
 fs/ramfs/file-nommu.c | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/fs/ramfs/file-nommu.c b/fs/ramfs/file-nommu.c
index 7ed6fba134c67..1584ea3076234 100644
--- a/fs/ramfs/file-nommu.c
+++ b/fs/ramfs/file-nommu.c
@@ -61,7 +61,7 @@ const struct inode_operations ramfs_file_inode_operations = {
  */
 int ramfs_nommu_expand_for_mapping(struct inode *inode, size_t newsize)
 {
-	unsigned long npages, xpages, loop;
+	unsigned long npages, loop;
 	struct page *pages;
 	unsigned order;
 	void *data;
@@ -84,20 +84,11 @@ int ramfs_nommu_expand_for_mapping(struct inode *inode, size_t newsize)
 
 	/* allocate enough contiguous pages to be able to satisfy the
 	 * request */
-	pages = alloc_pages(gfp, order);
+	npages = (newsize + PAGE_SIZE - 1) >> PAGE_SHIFT;
+	pages = alloc_folio_pages_exact(npages, gfp);
 	if (!pages)
 		return -ENOMEM;
 
-	/* split the high-order page into an array of single pages */
-	xpages = 1UL << order;
-	npages = (newsize + PAGE_SIZE - 1) >> PAGE_SHIFT;
-
-	split_page(pages, order);
-
-	/* trim off any pages we don't actually require */
-	for (loop = npages; loop < xpages; loop++)
-		__free_page(pages + loop);
-
 	/* clear the memory we allocated */
 	newsize = PAGE_SIZE * npages;
 	data = page_address(pages);

-- 
2.53.0



