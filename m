Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EB3AF606B7DD
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:04:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LOCSSgEo
Received: by kanga.kvack.org (Postfix)
	id 4A39D6B05EB; Wed, 16 Dec 2026 15:03:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 47AC66B05EC; Wed, 16 Dec 2026 15:03:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 344826B05ED; Wed, 16 Dec 2026 15:03:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id DB6CE6B05EB
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:03:40 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 2BAFCC0B2D
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:03:40 +0000 (UTC)
X-FDA: 85550921400.01.73AB8E1
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011052.outbound.protection.outlook.com [40.107.208.52])
	by imf11.hostedemail.com (Postfix) with ESMTP id 5415440012
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:03:37 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=LOCSSgEo;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf11.hostedemail.com: domain of ziy@nvidia.com designates 40.107.208.52 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797451417;
	b=SzwbtSFCUXraRS8eb34BmQrxrCM14SfqXJ4rmRJGftiIP3dVfA7p9yiddzJI9A7ljj4bUK
	U2ncg5AXCYrRE1ZtHg0vqszFLV2CN+JlUTXe259I/D52RD1e14FYRRbMl25To+RdgOVnrl
	9fLMsFsO7f2e9rJTJaiW2d4y/atgXho=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797451417;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Nkooily0jH5hq9KSRj94wfMrkpoDkoIeAP1Q21wBBYs=;
	b=TQPgTCZuXZ7cJXr/VTkZeAPtm1VLkUx6+yDpFrcKzzKX6afq7pKpqIAbebBUVVsgSV8lDO
	fR08XhmmNWwj9Bf2nUIhWzOerTnFX/wqvURHNUYAhjTGn7r5pOXNUovluBvM/MEzVe0GMP
	UDtJG3IBpjri3NQpfIJZSZQXnDaocsY=
ARC-Authentication-Results: i=2;
	imf11.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=LOCSSgEo;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf11.hostedemail.com: domain of ziy@nvidia.com designates 40.107.208.52 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iP0ihCbWHo/ytfe6TztDexL8nrPVire+iUFznLsZ5ijjqHJIDyeL9qAIp1SHng19AyNeUsUuEA0ra6OK7xap4vj//uvZtKlWp+ncH82dr4fojS8xEAfY9TmvamlY8RDuCaRJN4pOvjJtjUy51C79bRKWKiFSA4pM7LjA8Yu+fJ0FdFlN2CsEFr4ZGwaXiKtJ7Za0OuSBbMHEXcZShdc6uBaNuUecVxBDptZHCZZa+LwVKGoXgUEXUCfPkSs+zp4NUrbq6z0ZtJn+EjTgZsu24EWpZdZLIWKCIOG3LA1huGtouKgBI2qcTnynnPNWC+GI+SLUWcNHMrJ/leHH1srkFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Nkooily0jH5hq9KSRj94wfMrkpoDkoIeAP1Q21wBBYs=;
 b=UjsCp1hJywUs/pA3RxA/NRcmFF6WBfR8AjV+1HPNCwLrBkEKqDmoeuHOMqhgoRqBC/rNCzyOAG15FzUyypX21zc3pfSTC0oMJBkBiq6xaErzt1X/tkjBYNHOhNnedIjpjSEa2kRJvT5N6BntZqLNC6X57DQeFGSNH/cG9D2S96slK6vYiIya5h39V2XeFTD4XaAc3qx4OnK0QQPwzlu12aYNcGxjFUqfMonayVR71eYvWdcy5LG8HnjE6J93uaovkIYU1TgOljMp3ukGhcgipAosQVMOZg00lOITh546vx9jfrURpsGCeR5aFUu/trCKGNX1ItDrg/aAnQutfR/QFQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Nkooily0jH5hq9KSRj94wfMrkpoDkoIeAP1Q21wBBYs=;
 b=LOCSSgEoDyJac/QheGrkN8VbtDGf/Xrfj31knIBEhQiznKTq3H0//kN6bjEEbI1QN3oZ065jPDHbYrSEOjRXUDq87sQZzrazOQKWhJnRJzudhl3kPp1zYMx3EA9NuKde+EZWzjZ4SNAmsyFY1ARgZIfG7xZphfCU1021GsTjH8hh+Pkg84qFy8xm28BzY5afO4SLWYuIDwf0y4XwuOrYBmhoCChrc2+LyR054RPa3HtR8K000/wHUtVsWIguUboFqkceZL8CKRT3XJ0qf+fCSOoPjcms1n5dGXMvxZ6wLbhXgg7VtXhQ3+J+KKn7ovoeKPySSVZaqYVPyuKFLOCPOg==
Received: from DS7PR12MB8371.namprd12.prod.outlook.com (2603:10b6:8:e9::18) by
 PH7PR12MB6859.namprd12.prod.outlook.com (2603:10b6:510:1b5::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 20:03:21 +0000
Received: from DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a]) by DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 20:03:21 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Wed, 16 Dec 2026 15:03:00 -0500
Subject: [PATCH for 7.6 09/26] mm/zone_device: use zone_device_folio_init()
 for device private folios
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-add_pg_folio-v1-9-ee31b3b253a3@nvidia.com>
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
 Zi Yan <ziy@nvidia.com>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, 
 Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Nicholas Piggin <npiggin@gmail.com>, Michael Ellerman <mpe@ellerman.id.au>, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Shrikanth Hegde <sshegde@linux.ibm.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: BN9P222CA0012.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:408:10c::17) To DS7PR12MB8371.namprd12.prod.outlook.com
 (2603:10b6:8:e9::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR12MB8371:EE_|PH7PR12MB6859:EE_
X-MS-Office365-Filtering-Correlation-Id: 6e9c92e2-9409-4ca8-e28a-08df5bafa28c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|11063799006|56012099006|261009223027099003|22082099003|18002099003|261021121427099003|261022105027099003|261021123027099003|261026140227099003|261028144727099003|261021135927099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	9F2P4B5V01hiBS1+py6SWMuHRct6tPhgrwGA/4p1RlNyobNMl2PGaM8M2q2ZoHkkmH2lcM6wbuAto2nQzVhP4IpIWJ2xE6PT2KoOzNsQfnYSFdR1uxv2UejlKukEhekmt0J5q7cQXC2qsmDde6hGhSDjgktjjj1k1Zrm5xb84FLXdqEnU2z0GRZSRq/EKB3nQZ46e/vGI9W3qexA4Mold/90rnqxn7SXYZxEXp8kR+Eaka7WFmS7iZu6H8D8Aqkg5HhFgWCwlgyDWa5s0zDLM1FUMAgahOoq4e9cqbnV5+qCY2K0QwNeDLXJW8hEI+RUm5OCgukgrU1a6ZxR5qi888lynRDTzwTsjbnupJ2Lt7Pr63YQXYKfbame7R058ahqiB7jR9b+YgHz55ldUcjRwzck6g41hx/0Y9+TbeuHi5/ei4z6InnLZebmRu75bnuAf98uzvtpDUr1SARuHDdvSwwGgqse6aVbs5dEypy5eG4vjA8RUycjg8TL9EEQqWcJDO1wgGe82ZkDh/35kK4t7/qEcUj3j/M4jT+4TJk/Oo7l/8W/OYKVNskiiAbauZ8/yQdQpn1SNK+gIASv4VgSIOro7s4V8dzij/mfj51Dk7iVhVG5c4tX4oHWeU98oekGgWYT6sQiGbQ1FA3322Wtbp3MFQ6iNLR4fh75j8Eo2UY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB8371.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(11063799006)(56012099006)(261009223027099003)(22082099003)(18002099003)(261021121427099003)(261022105027099003)(261021123027099003)(261026140227099003)(261028144727099003)(261021135927099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZThzaGhZeWlDTFk0Z0dUWUxyRWFLMmNDdkFxQnp3QmphZ3ZDMTU5MWR3ZS9X?=
 =?utf-8?B?b25Na2drZDQzL092WTRzbUI3dkNzUEVDcFZ2cm02SXBYWXpqYmtUVHRLUmI5?=
 =?utf-8?B?WS8rd0M2aERjZDhXTzRISkV2dGdrR1pvM2FkVUlrelBHa2FBQ3J5UldEcDJr?=
 =?utf-8?B?bFhyeVdkKyt3dlNEdCttV29RcStjcWp2RzJ1WExWcWszaEs4eXdvTkdtOG8w?=
 =?utf-8?B?NFo5eWF1T2xJNklEdW1Va0l2cmNUVU5DU1RDb0xOSVNiZ0dNRkloWXRmZ295?=
 =?utf-8?B?c1pFMEtlRU4zT0ZFdEwyTVF0SmNPNU5xOVJudFpjM04wUDQ5UEVDdU53dzRT?=
 =?utf-8?B?UWg1QlFwQVhDUnZOdVBlRVkwWEd1aC9TdHhjZlRuWlpvL1BzTDlnc3pVUmps?=
 =?utf-8?B?NGpLaXI1UmM0eHZ1enJSSGxOY1VOcmg2bG14VnBEb1dSTFYxbG42cGN5d0RJ?=
 =?utf-8?B?cmlXUlFWd3FuWnpoQVNkZ0pmYUc2OUk4VnE1WVJXNHZmQlE5Zm81UlRzblo5?=
 =?utf-8?B?U2RtaW0ySUxlVHB5TGhJTG5ZN3RncndHTHFtdy8wTmNySXhTVktYT2VmL3lH?=
 =?utf-8?B?cnhJajIwTDFzUzFWUmR5ZXdxYzZtRUZvVkFuODhWU1JPWmdiSlJRMGp6WG01?=
 =?utf-8?B?dk04RUk4UW5uK0Jrdkhub3JPY1pEbVN1WXg5RUdwclpNZFl1KzdrMEYyVGdk?=
 =?utf-8?B?QXdvV0ZSU0Z6RS9nRnJDeVVGUVhNblNVVHQxbmhzemV3Z3BqQUNWVzV2Z2FK?=
 =?utf-8?B?cmcrT1laMnM1Mllrb1lVd0RnSXBNTm1ScjFiMHRVdmtDUUJwUVk3ZFlJVVFV?=
 =?utf-8?B?MTdmS0J3Zjdvc0lIbnhGcDVacnZsZXZrWmJscWVJQjFQbE9UdGtzamEwR2tJ?=
 =?utf-8?B?M3RKd013d2FxNFBoOStwOEJBblV6WXRGTUZPNGdlR2FrOWZ4bFFXaVdDbTFZ?=
 =?utf-8?B?OWgwR1ZSM1RIdkhBQXVJVERrQmNGcGpjdTRZU085MGFvNGlEa2ZOeVlIclk1?=
 =?utf-8?B?cGlnQU5zZFhQcDYyejMzLzFZU1BlclhVQ3Npa0VtL1l2UC9wMUdIRWtHMXBT?=
 =?utf-8?B?MEZoQXpZb1MxSE54aEp3cW9tK04zeVVqb3plQjZYNm42ajFOd3JnSlN1VXpw?=
 =?utf-8?B?QVF5WVYvOXhzdXREbDNVMW84bEo0ZWFtM2ZqOVZQaUZVMDBSQ1BBRTc4Z0NB?=
 =?utf-8?B?blhsbjE1Rmoxem5NdnpoZDZ0WW9jZTVqTVpyKzJ0TExFUHRaZ2hxa0xQcXFQ?=
 =?utf-8?B?aDhSTi9vbmJnVkYzMHFwWmMxb1lEclJxVjRJczgzQ25sVkZPMDlITklCWW5h?=
 =?utf-8?B?Ukhmc1ZzT0g0Ny9aYUpJbU9NdjkxVGFlK1BuVTIrOHIrczhIWVlVVzk1MjNn?=
 =?utf-8?B?OVc1UEFtNTF5ZXdGNjE0bXlTcGJoVmxTUnhlZ0phaUJubVRpNnNBMmF5UHpO?=
 =?utf-8?B?U04yNmtxSjdiQUE0WGZna01IUHNML0d3NGFlRE9rOVdVVTRPUFVqMnVhZHhH?=
 =?utf-8?B?MGR6SVMzUFhXSW9lUTBKRFA1NTV0VGFQakR1UVpoRWU5VnFPS0lza051bWtI?=
 =?utf-8?B?R1JFMEh0UitzY0RvcHpCZlBlRFZoVEtLVE1TZGpwV2RuQ21wcW1BM0I4cFNz?=
 =?utf-8?B?ZDMwTnQ3NElnWlVqdWtoOFZNSG5WZ3FMZHd4NVhFMTRjU2xhRXFhZTR2blo3?=
 =?utf-8?B?RU9IM25SMi9MUlNNT1ZVNjRiNHN1ZmljOThyRHprM1lTdTd6SFBraTZtT0F6?=
 =?utf-8?B?NHp4LzFMcEliVEtuN0NaMkVnbG84MEVicXFTSnBCV3pFU3RON3YzeXMxcVdC?=
 =?utf-8?B?cWdDYTNoOUZLREhoaTI5R2VWaHFCUWUwNHIzU1FmSzdDMVZidVFjVWlBMHZR?=
 =?utf-8?B?TkhRcmhtbzJCRkxLN3N6bHhTa1FIUUhYcDYzOE5MTVJDdE0vU1NCUlloUXZJ?=
 =?utf-8?B?MkNNSXdtZVh2QkgyeFJkVVQxNE1BaG5CcEJaa3BObm9CUGJzczRYYk15clNB?=
 =?utf-8?B?alVLYmkwenpydGpDaTBIMXAwMGJCdHpWQ2NMdnIvaWV2NlNIcDVieGZrNXJh?=
 =?utf-8?B?dW1uTkM3cTBUYTVIU09yTzdyRnNzRy9qT3pHRTFXM0g2NmlRb0hJQlkvZE9x?=
 =?utf-8?B?Z3hLVmNCZ09IZVRzL0VoeFZQVUpIdzZyKzFGeEc4RFdMUzkvV1hJNWprUVp4?=
 =?utf-8?B?eWlVSWowYVY5Z0hYdlg3VFpDMVFMZUlsNFBFZzlwalRocG84OGZZWWE3Q1dY?=
 =?utf-8?B?Yk9jR2JTYys4aHN0b1B3QUlURmttQkdsNEdpR042M0I3eUJjM1NuMlRkRFJB?=
 =?utf-8?Q?xsYT+39Ro3jJZp48yv?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6e9c92e2-9409-4ca8-e28a-08df5bafa28c
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB8371.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 20:03:21.6705
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: J4SftG2ZPgOPeBlu6ovfomk+OyOXuQOuwMoT7BxvRxb+/92zBXmlqetC5r//J6aj
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6859
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 5415440012
X-Rspam-User:
X-Stat-Signature: buo9zjsfnbixwtdkzdh4646hyainbjkb
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797451417-22762
X-HE-Meta: U2FsdGVkX18sT+w4ZHQIxB0pvsP5BJXyh5w7iqwi1EBU2rCD/HZ/m8yoLb9HWEcVy5mRS0bEErUt0DNhbPvKyXNJpaeN8SKLBqBeeDphpk3Jez2kMCqhgMu7Del37UCWIk7Y4SAAAtePs2l32wYQa1b6R6y97LjNgtiRqsJwD8FlZWf6p1YinpPnNPANZx9HGpW6TSfh3Bjq+zHdmo+nFpkLiFgy5vCwOFUmPoyUgss3LxhEqollip5MEX7NEWzw4B1mNDp+ESPLl2SYZGHnjM34vqpGFmQi/gW7itv7AomtiszAXw7yNQf8mquYJxDjc9S+U8zFKjeJAkJA/9CJNoU9qCs1nIwhAEcYqb8bd/Gbm10BP4FTVK/+LPwRCVNuuPqeTBCgbJquW9cX/ORwphPM1LkYnCqozSUS/9HRsdMmOTc2h/W83zQYH8WAyZ4reCdmT+gODkVQvEMnNxAMw6yB+jsmyNNItZ7wy8Gd5+Kou0K/BDWOELlaiCcRxNOye/ZQJjlG8+w+Ny/yFh4HIPfZ1c3btM9IIrA7Z+NUcxaj1dSUoT+tQKwmaHHHKIhgfM7w78J6YFqQWOWzPzJEJA7RLysUZ5EonjyYlXX2dYHnMJ7nfxIgSlW8FYIbNPCRkuvudRPYzpBvaDEZjyjuj+R8cK9WijqQ17oIWnJ7pNRmwxNJ9yWHww7NIsAKKx2NcMBDmqUKc0vfDMaNllY02bQFGkzKacXolqPaicJGJfk4wLv853piWzLbE7lHwt1xJNmXPZK8uF41+iRvQltuFcqa9X8LcbYS5u/34pAlrb4TkUbu/5Nm+kKtWYr/aEul2ElsSTi0igC4Kz1pJeuMMCdWtP3ter9TKqh/ysNPRIIFFyUUgSqAty+pGTUwi0mgemyOlCDGXCJiWbgGpvDkSn3ziHmmR7GghvG/ZWwLSZgmILuhusPXyWfgp0oB/tNZiL6zICF3So9DqdhCUmO
 WPhQ/c1S
 tIOtVlHfBjXGl+SwoSfCsVfRh2ibUEIDKORl4iS/2oNOjBzA9alO8Z70duB/3UQIe4MtQW7EL5M5PD7VAbwWIYhhTyaIbsAGwQTPdXDvYt5Ar1WoppNaADPWZsoqAWNFXDve6moa1tNYi5rIat+tYc4Wr2sQsZoXNbk2kZ0e9UqV7Hag8J+2g8Eq4RLFxkVNAxRe/MEc7xL4RiGnlYWbBQ9hwqO55UlqcjtBKVNJSS0bGty06aQMDlyMw2hNJwjDwXzqsQqnZi48FbZfHlK24BkBHjRoBCeGJ6vOT7iqtU0mPocEksNagXslkgAw7XtpWBYPILl9dGI5AFshSxhiilku1fRBf2gK+v46s9dgjSRypd53Nw9WBGAgemChz8GdJO9uok3sTskxobCMIKJzrrVfymM/NeNc3taKng5J2gOQ0AO3fazALgF1v1BRjujI1IqMXU9fTlcXwvIGf/OHLx8A+JYmNc5acJgk6fCHi1fClLR+u5Ig7W8vTy7RLTikJ9zWdyjUqFxMsiVfVxRWUK5yXbOQTX9WhrKku0Erge0lzNctP94FOVU74pnWV/k2j79vmw/15Hu/ZT4tUCEPxkKS9HSpnKLYZa81EgK2rPOlDc9933qlqCPkL+ApRHBn3waEbBxTquuspvyTv8+BUDi8JWZLFlhhv5TXOcTdTS98fYj0hg/4DuNb/e0nPYUG3VWFF78L1RvS3xAWvTxBUWGPAcfBcRGXbQ+Slg1XVJu72gLmlHSXwf952PVwdZMw2Dem0G2sUwNRLw+U7EUXRfsdwpeowsUFA85gaX9s5XEH94S8w05T2E3lMVOM8mBaGtLFC9aWwT4gZWYe4y5+4r28Cd1lL6LdXmID7g6jnTPH2YCZFgLajL7EgT8zLkEmOr6Cumc4hepT6S3N8zPQpaJyenV+Sx4GNjq+MOEfRUIfycmSvScQW6dEUGjhk5ydHTdnsSXdaz76Z1ajWYVi5Wzr7yNZW
 fKxjXXw2
 NOFNULA8uQdq3wV/c+oqp8SZVLC1SFsoNRZXhRH7MEvDMlxq8aZQa5UwsJl73Li2Gq/Dy/eHhFZhkVR6AIgdaLPC8dbtf5En
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Both powerpc uvmem and amdkfd initialize order-0 device private folios
using zone_device_page_init(), which has the same effect as
zone_device_folio_init(). Later PG_folio will only be set in
zone_device_folio_init(), so change them now.

Signed-off-by: Zi Yan <ziy@nvidia.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
To: Felix Kuehling <Felix.Kuehling@amd.com>
To: Alex Deucher <alexander.deucher@amd.com>
To: "Christian König" <christian.koenig@amd.com>
To: David Airlie <airlied@gmail.com>
To: Simona Vetter <simona@ffwll.ch>
Cc: Nicholas Piggin <npiggin@gmail.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>
Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Cc: Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: linuxppc-dev@lists.ozlabs.org
Cc: kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: amd-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
---
 arch/powerpc/kvm/book3s_hv_uvmem.c       | 2 +-
 drivers/gpu/drm/amd/amdkfd/kfd_migrate.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/powerpc/kvm/book3s_hv_uvmem.c b/arch/powerpc/kvm/book3s_hv_uvmem.c
index 824fe27cf34b6..0e8a6be2b413a 100644
--- a/arch/powerpc/kvm/book3s_hv_uvmem.c
+++ b/arch/powerpc/kvm/book3s_hv_uvmem.c
@@ -723,7 +723,7 @@ static struct page *kvmppc_uvmem_get_page(unsigned long gpa, struct kvm *kvm)
 
 	dpage = pfn_to_page(uvmem_pfn);
 	dpage->zone_device_data = pvt;
-	zone_device_page_init(dpage, &kvmppc_uvmem_pgmap, 0);
+	zone_device_folio_init(page_folio(dpage), &kvmppc_uvmem_pgmap, 0);
 	return dpage;
 out_clear:
 	spin_lock(&kvmppc_uvmem_bitmap_lock);
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c b/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
index 18652ecc0eb9f..3ab6ccee39635 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
@@ -226,7 +226,7 @@ svm_migrate_get_vram_page(struct svm_range *prange, unsigned long pfn)
 	page = pfn_to_page(pfn);
 	svm_range_bo_ref(prange->svm_bo);
 	page->zone_device_data = prange->svm_bo;
-	zone_device_page_init(page, page_pgmap(page), 0);
+	zone_device_folio_init(page_folio(page), page_pgmap(page), 0);
 }
 
 static void

-- 
2.53.0


