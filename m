Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B0D7560A382A
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 20:47:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=qPRjdOQH
Received: by kanga.kvack.org (Postfix)
	id C2EAF6B062A; Thu, 17 Dec 2026 15:47:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BE0256B062B; Thu, 17 Dec 2026 15:47:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AA78A6B062C; Thu, 17 Dec 2026 15:47:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 471356B062A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:47:48 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id CAD2B160426
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:47:47 +0000 (UTC)
X-FDA: 85554661374.25.2896B44
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011023.outbound.protection.outlook.com [52.101.52.23])
	by imf22.hostedemail.com (Postfix) with ESMTP id E4E5AC0009
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:47:44 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=qPRjdOQH;
	spf=pass (imf22.hostedemail.com: domain of ziy@nvidia.com designates 52.101.52.23 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797540465;
	b=DotPLCMproccLKTjxM37pw34os9l7ypSH+03dmT64Yt2uAGNUWiSMaldxsZ6HjlZmK9HhC
	Q0PK/eoEtHBr74qyu1URF1Y37wcPqADbI1a0b85cBmLEQzfeNFpqn4MLo84wJ7cXtrN+iE
	XlbV+TGE9676KPfB1mhTeNAwEPPTAf4=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797540465;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rtCbEhlQEpAMRvIsof2Sfv2u0n4R4FF6/xXVmKGfMtM=;
	b=wkxBkJriCsCMY5O1ISKiZGA3/jzcEWDaRA+aW7cUiPr7bYo8XO6R7Pve1AuT3WXI6oDLhx
	FQgGU8a+SkG1biY89oHROTgOSPRc+GZg+9A/+ICf5fnBMv88quW7Ss7qv/X/WFBmBXGBQV
	bL6QEqDOCPSgZlzaltkyaoJHTd5WiQs=
ARC-Authentication-Results: i=2;
	imf22.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=qPRjdOQH;
	spf=pass (imf22.hostedemail.com: domain of ziy@nvidia.com designates 52.101.52.23 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=el4PXDcheujxVo2t1Wqiqmu8zLTQIOJLNKOf7yx6EISP789FYN6jIR8FJsmih3DCFxlj+4rPyPTL3DTP/g98X5wPIt5hjZ4rr/DZO8QuXzTjA9P/+/A9ARIW/XaP40Opfl7dV+Ycw2USKjilfIOB969p+AR5NcY0pQLELFYpxFA0LkyVNKA+5QOH0YKh6V1RjeCRE0J3eDeRZyovd/s9URvnmrnPPvRyn6bzg4J6g8rpvOr2MozzNtn0sC2omksMYyg/i3NRXpSoUCKGT/JNj3/FhZYSth/mOicIFKfY0/pofDk98DlCXMHZM/V1MS5gcryc7cIEtL4BiqSTLx8DtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rtCbEhlQEpAMRvIsof2Sfv2u0n4R4FF6/xXVmKGfMtM=;
 b=fotj2ee0qMui6yiQZdU2bEwAd4x7CQXuNWEW965G11Ry6x5dE69YPwD1QB1vdiFZY/PpCwNVKKQTrheZgjW5yFAqWQqdjuLNiJEVNLQ4vfjzOBrRA1dgpKT40tBb4cJbFBfq2A1+SOy2eiYbqXq+W2dxVtONLppzW4z5EINVcOgWdytHmOkKdWFq0BujneKN1tEyCLPCrvCATid+h2iXvePunkycBaPHgC56tJ2en56NTxFzLL3CKPfF+SWNsibjdinRUzyMefPxKlHxvVLD22W3P2tpQKsc+OegUa5rMEgnQIQhVeLX4zSRrbm2pqRDtnZgtDpwMtEhiYmfEuYSkQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rtCbEhlQEpAMRvIsof2Sfv2u0n4R4FF6/xXVmKGfMtM=;
 b=qPRjdOQH8M/h7S8JOtvpdPXDYxveezs12KRWmnn3dSNn//S9/YszcaIzVPnlxbcmlqEbL1lPj5RdrVdHUhyoxp/Nwlzpm7sX+VzrJ32nUIlx5CZulmLhUx8/oCEOJYLjaVX4wkgPdSaTie/8go2e/EoLd9qh7nM5kaR0joB9q2stp/4y0t0AfM/5BeTLt+RFVqr3P1kT8vktAHD+enH4UZRZX0Q8JYKSLTXwgpuuPc6A3OQHEhcYC5sVqlwNzpvzIk3ShHNpRhBgsnee8tl4zwa9amA2tXc4yScuwX3kBSk3cx4/4IqP7VU00zookI5iQSpi/CHFbZ2qqJnu3Xf3YQ==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by SN7PR12MB7275.namprd12.prod.outlook.com (2603:10b6:806:2ae::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 17 Dec
 2026 20:47:28 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%4]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 20:47:28 +0000
From: Zi Yan <ziy@nvidia.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Muchun Song <muchun.song@linux.dev>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Johannes Weiner <hannes@cmpxchg.org>, Hugh Dickins <hughd@google.com>,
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
 Usama Arif <usama.arif@linux.dev>, Ying Huang <ying.huang@linux.alibaba.com>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, kexec@lists.infradead.org,
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 linux-btrfs@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 kvm@vger.kernel.org, amd-gfx@lists.freedesktop.org,
 linux-cxl@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 nvdimm@lists.linux.dev, linux-mips@vger.kernel.org, linux-sh@vger.kernel.org,
 linux-doc@vger.kernel.org, Phillip Lougher <phillip@squashfs.org.uk>,
 Pratyush Yadav <pratyush@kernel.org>, Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>,
 David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Felix Kuehling <Felix.Kuehling@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Nicholas Piggin <npiggin@gmail.com>, Michael Ellerman <mpe@ellerman.id.au>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>, Dan Williams <djbw@kernel.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>,
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>,
 Vishal Verma <vishal.l.verma@intel.com>, Dave Jiang <dave.jiang@intel.com>,
 Alison Schofield <alison.schofield@intel.com>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 Yoshinori Sato <ysato@users.sourceforge.jp>, Rich Felker <dalias@libc.org>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Pasha Tatashin <tatashin@kernel.org>,
 Lyude Paul <lyude.paul@maintainer.cc>
Subject: Re: [PATCH for 7.6 00/26] Use PG_folio to identify rmappable folios
 and their pages
Date: Thu, 17 Dec 2026 15:47:24 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <ADE7CB21-7DD5-4C27-AC11-534F66FAAC70@nvidia.com>
In-Reply-To: <809ce62e-d7b6-4ab5-879e-3911c3c69526@kernel.org>
References: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
 <0F796BAD-D4C2-4857-BCAE-B134D5E780BB@linux.dev>
 <4857F316-E9B3-406E-83AA-4A1155890D09@nvidia.com>
 <D28F2AEA-B037-433B-9A2A-D189089805E0@linux.dev>
 <809ce62e-d7b6-4ab5-879e-3911c3c69526@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-MS-Reactions: disallow
X-ClientProxiedBy: IA4P220CA0012.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:208:558::17) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|SN7PR12MB7275:EE_
X-MS-Office365-Filtering-Correlation-Id: 5d05df5c-60a6-4940-c197-08df5c7ef667
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|7416014|376014|1800799024|23010399003|4143699003|11063799006|56012099006|22082099003|18002099003|10067099003|261021121427099003|261026140227099003|261028144727099003|261102123227099003|261022105027099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	puNaXh3EyCZ7ji9OAyJKUj++5f0ZURnNcz0RPeqI/L72pDUSb7TSnn4nmTtLmu2cJgJpYBexmG20qP9Si8Cf9KOUdQYI6Cpzag0JaB/9XCYy8ymYe0wvmboViPMaN18bDlNXPUxNCELJ8E8fi1Qf4ztLiU73Fjk+mTd5mIatjvLSMXttnwQLThxivFfBnufliAmXUfueDEn5pPijNsLWmTA6Jtn0hKi01v/PqCB+LJs04HZkerGr5y4e7QriDdLX0DagD5gbYQEMhTQe6nvowvKdPIQVo2PEfNCUu18h5yx3Apx7A8yGpVeWVE0d7dLGp4LUuFCcphI58r/DIG+U4dv7mn+X9aS7MRBVsSLYaHMFpvLTgEDRn0BPsnp1yyldw0o6dIGVxxztMtsm5RU4XrGdCl5RAIlOz8zbtpA/eZ/Whq3k6G+V3zSVHSFCQLOoyJtbz2Ik/nn8NCscUHYrcB6oYs9Y+2NoEbTyAKuvLOZAyuDCdS4krTCOjI2k0OCkh4M5fOuXH6owphldLkykEIQLR9muM1zJj4MBptwJ/tYCDNo7O17gmqmausrfE6yglR5mXCMAKbl+Q0cxxLLXRg26NeTR2m05TJv3X2Pj9/qhMHKyblA+HkTl4HkwI7pIuHmSZRZelMgsNWYf2POJNRSA5T0R3Mvay4HsznW1ZSU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(376014)(1800799024)(23010399003)(4143699003)(11063799006)(56012099006)(22082099003)(18002099003)(10067099003)(261021121427099003)(261026140227099003)(261028144727099003)(261102123227099003)(261022105027099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SHl5R093V250eUZySnAyS0Mxb0tYVVlGMGR2bDduRjRrODMvT3E4UUg2dUU3?=
 =?utf-8?B?dUxZMnRGdkMvRDVtVkFQQlRkOUZDanczZTZHQkVuUXk1RUpNaTlRN1VVRWtW?=
 =?utf-8?B?alZHcDE0RDVsY2hjVzZVaXVqTVRBVVVHN21RNmF1R0pqWjhiVTQrU1pPRVJM?=
 =?utf-8?B?em1IWGIwbDh1bVJUUkVFM0JJdWZ2M0dEWVIrdlBmMllXVGphS3F4c25JbjNO?=
 =?utf-8?B?bHAyS2FMY1NkOUwzNnVxYU5BNS9NZmJBWW1NOVpVYy9BUzZrNUdJL005VDdo?=
 =?utf-8?B?N3lIS0JKclRXRkwxK3loNzdpZmNvSTdqYmJibmc3THZVNml1SktJK0FLbEVv?=
 =?utf-8?B?OHJ6OXM0N0FLTzE5bUd1UjlLdHVmeTNkeXBYa1VjODdYdTNaRlFMcmhCMG9Z?=
 =?utf-8?B?a2syQmxxOElEYi9vR1BKZkxJdnJxVWpPTlpGUEZ6ZlpLK2U0RjFmdmRLa20y?=
 =?utf-8?B?VTlPa1Q1QkZua2FsUmUxNkgxL2pBVkRKby9raHNrYit2VUI4cFdpYjVCU3JP?=
 =?utf-8?B?YlNzeUtqWi8vclhoUVVNMWpCZmJ0enRsOVNrVVBTUnN3NHhaWWZZTTJnYmN5?=
 =?utf-8?B?Rm1DWGZFdTFNSHdYR1Q3RFMrNTRDYnlyYmVydUp0YW1nOWl1U3dMcTBZdVBQ?=
 =?utf-8?B?S3RDNGhrWUtMa2ZhUVI5ZXlDWDZtR2FXU0djYkVWWW11Q0RmeUtnMXM5bTZP?=
 =?utf-8?B?UjBtWC9MbURIaWg0bUhVWSs4NzdPejRrcjRTYnlOQW52MTlXQ3hBVExwWTg0?=
 =?utf-8?B?MWZLTUJocU0zcnpxc3Z2dHpEeTVxN0pUUUI2QUFJcGxsRCs2VmdqeFhCRzI1?=
 =?utf-8?B?UWU3alR6UVdsYjJvNXRoWUExR3pXRGQxTkVFYmpoYjRHaldKcVFuK1VqUUR2?=
 =?utf-8?B?MWdGU1hwMk1PcEJBYU5WTURaQ1ZlcitnTXg4Y0UrdU5XMmF1UjdSM0NBWFJ3?=
 =?utf-8?B?eFU5RGNmelZCV0pLbnZ3R202ajF6bExMNjZ6L3IvTzdaWkMwSzZEQmxzbHFZ?=
 =?utf-8?B?b0ZzNE8xbGhKVHZDeEFmUkE3bXgwemtmTnphelNpK3p4aEtQUHZ3RzdIU1h6?=
 =?utf-8?B?bDduNmw5bVNMQ1dLT2ZzRk1iMy9YdkpyNUI1VjFsMXNhemt2T25oRmpUQmdq?=
 =?utf-8?B?a2RoTkZMUWUyZ3BQalI2WmN5dDZPSHl0UW1SdEhGdUhOdEdPYmdBS2JKVVRr?=
 =?utf-8?B?dEtuK0JtTG9lbFVLdHJ1WjRhZUNiKzVHTzlTNE1TSHhMTzZ6Q0NWUUpIU1Uv?=
 =?utf-8?B?OWtiWkV5R2VIY3dUdmd4V3V3MVAxalFGdXRGTGp6bFA3N3VISVlaQVdNWlpZ?=
 =?utf-8?B?RmxvQjc1L0dhTkw3V1Z3cnZzWU5lYUlOSU93ZFVNblQ4eW1DNHRMUkZoNHhG?=
 =?utf-8?B?ZERwcThLZ1pSQ3VROGZzZDBETk5JR2h3MFlDSDhFNko2T1kzWnI5emZrUTJQ?=
 =?utf-8?B?elFxOWY3RTZ1U2VsYXVGNHg5d0VibXFPMHJvbFUwTVQvcnNkZUpiSUtWQjVF?=
 =?utf-8?B?dDJYTGgyQlcrM2JqNU40VEh2RElQY214QUgzYjlDeUphcWdyOHNiZXUyOFIx?=
 =?utf-8?B?YUlrUE5QUjlJRVI2OXBUOFBYYUVvR3lZODVCZVpHSVZYak5jNXFnbk9ncjY5?=
 =?utf-8?B?d29pZWh4MVlZUW9DR202RERSUEhtOXh1SFNQcEl1SW85K1VjdVBzc2g1S0NO?=
 =?utf-8?B?VlhNenI1NEp5eWFGR2hSZGlveDlzMmoxbU1KeTA0aXlqVTd0TWVMVmNibUFo?=
 =?utf-8?B?UGJzMGI1Rm4xQ3F2RGVOZmdZMUg3aFk3Y2RwdEx5UUNwTjAyWmZPZGorNkQv?=
 =?utf-8?B?UGdMUTBHLzJaMjBScktZQmYvOXNsTEtMenIraUdRNHd0WGxxSFpaa2Mxalhw?=
 =?utf-8?B?c25LcDZFcWZGa2lEaWhtZ09CZVJ6azFPbEpqNGNzNWdLZG45M3lHWXQ2bDhI?=
 =?utf-8?B?dldsdVM5eEhHVExHNDZCOHpQZmRQcU5OYVJaeHg4VEtKSXFKWFJ1SlNpT0Vp?=
 =?utf-8?B?a05odEpudHdGM3U3NGVMUkJhQ1g5T0J5dS9TOG9KZnBjUmMwMUNUL2pieVR6?=
 =?utf-8?B?Q2txM25SZHZZb005emQvMUl4b2JDQWZsN0E3ck03cndSREMrV2JBNzdjcStT?=
 =?utf-8?B?SklxV01KdVh2UTFUV29qM3ZTTFc3ZG9reXFubStJczJNVHNQbHRBRHBxODFY?=
 =?utf-8?B?SXB0YTk2cHJHU0pEWmVPTWVHYVdDSnZqZU5ua01rRHZwTCtnUHF5K2RneVhq?=
 =?utf-8?B?R0RBQU9SR3lkSDI0L1o5LzlCeGRtRXFRTFJsR044elF5ZjhzUjRLU3pzWHJ0?=
 =?utf-8?Q?gptLthrXqKUwIUd56p?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5d05df5c-60a6-4940-c197-08df5c7ef667
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 20:47:28.1958
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Iq7NX4lN+SqPyabiRFxthTN5RC6shepMdr3HOthUXmt4muOv9c28zx8ppeSPiDZM
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7275
X-Stat-Signature: 8mqppifcq5xkc573ptxf8mw7n4whtatg
X-Rspam-User:
X-Rspamd-Queue-Id: E4E5AC0009
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797540464-582444
X-HE-Meta: U2FsdGVkX1+FoHfd9XyH5XPyeWwGYtHbGEPNX2rhsBba0Wr23pjP5V+6lckxudsoqD7cH0dW6gS6xleVzEco8x1ON2NivRRI+Twzkaa87WhPaqfiuRQ/I4y/P8o0dhOXWe91nTknwkzjafKFD+p8hh0s5F70Amp5mKyMgzeMXfOBVyVWofh57loZEHn+Ug6hiiIgqeQFcyIhNUDT0Dw6Nd7fiGrjAfRH7o0e4S89OsVNBUGlOAWpIhRyfQ9vZ0kGvhFQMd41wGEXb14FN3VTuJC1+XE+mm8rWbrzVP+wMmti0Wow5rTskORYyo8TlyEuZ/elJXw79IRV9rnpzpk8bc8bqY5WsUI4H2ecoBQqPhHKJvGllIAyPcRbVYvus6ffzO41mAlX+CUBHe8YqxB7rpQEOn47LH2KuSZnXuvFiFSad3w3CKrRkxoVmYVWK6CP3UKD0phI1gq/RAzVE9IkdxdrH9TyOW55+3r7WFqR5p4gZd36LRVsRkBX0njDe5+f0aeQmuezOD7aKqIXZ5nsRvo3K1lj/fBG7BsCCl2lHxcRSLbw55VlXU9XUrahs4knymnuDoLGvYomTzP5X+7/Dv6Yo1IuAIvdd46SQPhVx/DCQNnY7CwzDBLSvZZtSA+uyf/Vl+Ogv5VR09ryAu58Unh0fEEH7RDbh5cZPe/lyfj/lSamdI+2vn8JME6Io0/zq21GPzrr9sN0xearTPN0rrE7qqSuKqDx6OKkdhp/SlP+xemxt9SBfyRattZHAWR4VjEgKMWE2mk+t4YHBdQdjmCl0jTsccvOI2NddgUHz9FngslEGvBVHUMl67nSvjQAZKihYfj04GiWzi0v3DgddJeGt30F9Zw2TnOHDjUQMgQI0e3J2dM2ZMAFWNCK4XnlKODrFm+YH0+r4vI7Ohq5ieh4BYUZ2sRHpiam6Wst0Gr4D0GoKYQpK66lMp3WRc3ksHLmIgzOVwVjc3uRZ++
 UqhktBIP
 f0c8zTsg05JtAN/bH2DCnfryDi0Ezrw4BR3S+CMPnVZlXqdRYfbx4a6Qc7g5hfJFUGT6CAypUdSQpM/sOYjr1CrM4u6TNciBGctE1HdBUYJha2Itcv3NQbP/aOb87lyjTREfo7064o6q90aPXpLCA6Ycz0Ed+9kQQwk3ib5g0S3PE/XkOvuENPEs3BrvA4AlCiahQS9IMc8tRIr2BhLVpUWcoPQF8XGmU3IJYiG9qZAIq47Awlv0TRjCTJaBiEZ1lbrVT0o7ety9EveTzMXaxEzAYPGpVSz+0nhxUXOtPkewRhW85Z1v6l2vXmU6sVXek97k9/49kNfgIiU3cmHxRjwzgwdBTWlb5q2KBYEEJew9A24yo6ctipfj/ncVNk63k4Fx9gBc9kznbDwALE32BVgaLqQckc+b9RZQHTS2OWTLGwxYUtyUdYwLZeitdNQ7/pw4eUJLUkhsXiqXCfHWOM/RaWxNu1jrCXYYzJS1xHmlVs03e2bQisbpU9OLk3IX2fDrPi7wvzx64NyBKtTde2nuT1icHCSbULOITcUp7PYoniz78QzXSglb3hxln+keSevy38Sk/bbaGwEqJsxb7IlJaX1kQmJfSj4UVCTdsicOVw4KyUx4xRdhRAS6gtAiu7GQ/mdt0SLufDvCTwnRpKJjVAxRv6gKGVLtF42Ck+H8uva46RPpdGfhPHE+Ugc03/OzrjDpr7LLM0Mz8NNTM05P8JmOpLg8CrhP/FHUwpp0dSlsegWCyNcmEBuawZMgS94PO0hNztnYe3Ed3v2FTZ1Vm2zXYrt5WPf5ZnzZZ1eYFBu9hQHX1wyeogIy4qGJ1cDFJ9Ka/V55mbYmihbIUcLiVsQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 17 Dec 2026, at 4:28, David Hildenbrand (Arm) wrote:

>>
>> Again, this is really frustrating.
>>
>>>
>>> Why do you want hugetlb to get PG_folio?
>>
>> Just curious. Because as you said PG_folio is meant to rmappable memory, but
>> hugetlb is also rmappable.
>
> Yeah, if it's a folio, it should later have PG_folio.
>
> IIRC back when I discussed the rmappable thing with Willy, we agreed that it
> should also be set for hugetlb. But I think the added implementation effort made
> him not set it for now. But it's something that should be handled I think.

I discussed this with willy in today’s THP cabal meeting and confirmed
that hugetlb will get PG_folio.

My plan is to get this patchset merged then come up with a new series of
adding PG_folio to hugetlb. That probably would add folio_test_hugetlb()
in a few places in core-mm.

Best Regards,
Yan, Zi

