Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 06679606A324
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:04:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=oykYzvkT
Received: by kanga.kvack.org (Postfix)
	id 630756B05F5; Wed, 16 Dec 2026 15:03:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5DAD46B05F6; Wed, 16 Dec 2026 15:03:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4A85A6B05F7; Wed, 16 Dec 2026 15:03:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id BB6BD6B05F5
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:03:49 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 52DC3160B24
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:03:49 +0000 (UTC)
X-FDA: 85550921778.08.6D99131
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012040.outbound.protection.outlook.com [40.107.200.40])
	by imf12.hostedemail.com (Postfix) with ESMTP id 6A6AE40014
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:03:46 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=oykYzvkT;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf12.hostedemail.com: domain of ziy@nvidia.com designates 40.107.200.40 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797451426;
	b=248kvIWALGIpmVzyGoJ7DV7ki8ADfHnD1a1FTVQd8QW1x0vUa61teVkZXyoC6fZBOX8AOT
	CCbY9atwxyS9sSicaE6A8xbDnuX7kWnkXoiZjrhXDOsTA/7IJUe73JZIwV8g7oYEnDY3qH
	bObQUbJmXBqwfofJXJfyHz5dJKDMV5g=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797451426;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Kd5/32R7papKRCHaS8BxRv4DPDKgb0dQ4fb7gHtDBfY=;
	b=8pp3bQoMlPxTmdMaS9/bws5HkQ1YyDX0JD2fSRBz+6As+5XRp89rHIaZsDVjZWkEwlPI2G
	z2e9VDyeIW2uKvOCQbtd/hYSH83UQDMB5jZjcnEvDFUfGtu87Aqz9klPiEKt8nqu9ei0v3
	dOxSTw3yOqG7revc0ugWRBrPvjoEaVY=
ARC-Authentication-Results: i=2;
	imf12.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=oykYzvkT;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf12.hostedemail.com: domain of ziy@nvidia.com designates 40.107.200.40 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Lv0XeqTOjev9SZqQuxhsd9HGF36kiEPGf+EjAPqtqpxbfhErPAa2AYzjw0WvHfrFnyLKedm5H7iqwPt1ntwXd4SNAGWDd/4Lhz70whZTyHS1oCKYkfjVpVw6hSiuncBYT2US1U6STU3Va5NDfO6HjmkA7ZAc/3fN+0yGrYGQxogX2t+1+5Z7KCASH8De1wmR1Pl4Vge1uX7rJJTSPpHznAYtVLBpg1gaW52ZKZ9UYXN9+ZfLPe+aYjs8+kCLd+HprtKGhC2ln8foTWC2/D0FeS4MKUhFvIQi+72W2+qfvlTTqVODMrOkjIPR3lrYZZQC/VLcHBJzRJCxX5+YlmcbmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Kd5/32R7papKRCHaS8BxRv4DPDKgb0dQ4fb7gHtDBfY=;
 b=CrgICh5PzDvbsv3yfdRLFKiOqYOJk0kkij0VMvfJuXhIbTPbA/rbY+ZTe3bEEVat8a2Sxe8u36bG2HsbjxfH/kd8ONYeoV5KxRrRZkeYUQ5v8TPxPvi70HGV3p124e+2w4nxmNoDAXouVQSsmj4TWsBhR7Q1tU0F4c8FF0ncel1RCjQBhkSO37JpF72/GZKPImcaTiqb69E6WEWCaF9oYQL7klxQnIoV7lfO7QgeK2Am94iVW1Z2ILvUXLCV6uUivZ9DphXmSlWATPLAhNTNFQlg8qfkKHraSbuZ25IRKEIsyRaHQsZ6aL98lDbJQEg1RkoGLMLLj18DnPVGLo4/+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Kd5/32R7papKRCHaS8BxRv4DPDKgb0dQ4fb7gHtDBfY=;
 b=oykYzvkTacQ60++ySQTdvwhDRNO7x/0X9UV5W8Ml8ZsY/KpnshR2Pdy0iyK8gJdz26uLwqSfq9K2zqFZvSG1St2amMraNIFG8Nb3IjvyUdpJSWs6l9rVN8qIGWzipFCE95UuS38otc5a11ZsWd2Nj8CVLxf/qiEkaGjS+XOOC8knbkcDMB+qO/DVAc90Xy++aPu43y112kZNx7x46S6BBjypN8geLMgWTQe3RqgPz1qN4XWX2by31xvzOjpGYYPZduDDJtF+GXL4346Mk7mDv9WSkimTITUN45XiDF7u1EIpcfwqM/oG42Vhkb9AEmXfcnSyw+uQh86jfmpto50MuQ==
Received: from DS7PR12MB8371.namprd12.prod.outlook.com (2603:10b6:8:e9::18) by
 DS7PR12MB5982.namprd12.prod.outlook.com (2603:10b6:8:7d::12) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.9; Wed, 16 Dec 2026 20:03:17 +0000
Received: from DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a]) by DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 20:03:17 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Wed, 16 Dec 2026 15:02:57 -0500
Subject: [PATCH for 7.6 06/26] drm/nouveau: allocate folio instead of page
 when order is 0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-add_pg_folio-v1-6-ee31b3b253a3@nvidia.com>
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
 Zi Yan <ziy@nvidia.com>, Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Lyude Paul <lyude.paul@maintainer.cc>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: BN9PR03CA0412.namprd03.prod.outlook.com
 (2603:10b6:408:111::27) To DS7PR12MB8371.namprd12.prod.outlook.com
 (2603:10b6:8:e9::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR12MB8371:EE_|DS7PR12MB5982:EE_
X-MS-Office365-Filtering-Correlation-Id: d8189fc4-94c5-4bea-8cfb-08df5baf9f1a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|18002099003|22082099003|261026121527099003|10067099003|261021123027099003|261102123227099003|261021121427099003|261022105027099003|261009221727099003|261009223027099003|261009221227099003|261009223327099003|261009220027099003|261026140227099003|261028144727099003|56012099006|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info:
	wtatxzAjXMU5LpZ5WFSF2Y9HPd7StNlWSmaP4foet3GcyvJMNWUiZsYlShtnggTO8boAe6W2YcJVNAC8dyRpUbfqf88UyHekMD3OMSVk4O1fCpBU0JJj6CkLDcy89hUULqB0UwMJ/pgLtcB5F9PoBHRKoSgQTbGlh2cEUyDKg+D3Y+QPuvKzm93cBa9JaImHHjaeLa2Ffp3GwmlYey2DFxUz5Clgpo47EuH3ZqMqfKlVfebjNxJuR3BJeLLE+Dq49D9mOpphaYItDl8KLUFL4qL905NldZ3sR9pdMvlYMo7NGZFiXgNoy01SNRJc+k5+OOEn7a8hDUSYTmngPsZZs33TR682PO+/xnDrnrSYGcF92F03EroRQjzQ3fggqOEWyXszI/OQS7/pGVxY3FzgBA9a4FTbQ2m1Oez9ltiS4QG5Mm6FzHvTbYHsfmCqwi/b5KAgo+btWReG3KQZaS+NMttPv+FTOLQYqUK929DmC175LbBvQbkigwDHnskapBQwylFDuXTXojWSxcw/5FLygJKzj3SW7yr8czOrbRJpPmfiTc5MpctMRWBXfbwwzdmlyd46KxF0Wkm6smVKt0zc+0tNv/tMOoy8SQmoS4Ia96Cwp7ffIokUjNvsg8zCLgRy7hCJjHgIJ/q74JMHAHidtIvpKgrlasuS31WcU+Zu1RE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB8371.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(261026121527099003)(10067099003)(261021123027099003)(261102123227099003)(261021121427099003)(261022105027099003)(261009221727099003)(261009223027099003)(261009221227099003)(261009223327099003)(261009220027099003)(261026140227099003)(261028144727099003)(56012099006)(5023799004)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QXNkckpmM1QrYTMrWnNkc2gySnFuelVuQTFxSll6NHZCRUg2LzJUa1ZXWEE5?=
 =?utf-8?B?RjZkSk42TlhRd09kM3diMTBtTUlpYlBuZUV2eXRsbW1Cc1ZlSS9VV1g5YWZk?=
 =?utf-8?B?bS9ONWJndlhBZC9ZQWo0d2U3eDNETHZyU2F2eFBwM3VwQWQ1ZXcxaUs2K0l5?=
 =?utf-8?B?bUR2WWlDVVZHTGhFOWg4RlMycElmV29ZalU4WUw5M0ppT1pZWTVVSy9zdUJJ?=
 =?utf-8?B?UzVJTEdsUXVBdVpxMTFGN01Qd1NIVHdqemRQWDJMKzhNOStjL3N2RVFWbitv?=
 =?utf-8?B?UTF1a0JnRmUrUzcxMFJNNUZBUlR4Q0hXS1o0Tm5lY0hkVkl0NVpDSVRPUjNG?=
 =?utf-8?B?L0pRWmtkSEV3UTFvRWFRdXZab1JHYm10UnZLY2F1L1ZEUStZQWVXN1VxWkYw?=
 =?utf-8?B?RDdaZXUwdUE3R1dzY3daQ2FET0hzUmtUNDFtbUw3cjNQT1pDZ28wQU82VG9h?=
 =?utf-8?B?ODAwWGdhdi9IOFBjcnZ4dHo5ZFBaS0U2QlNBTmJITklQL0VYYzFJdEkrYVVy?=
 =?utf-8?B?aDVnZEoza0syQTFOQm5lYlRGaVdTVXdpRlhNSE03ZmhhLzUwcTRLVklZamVR?=
 =?utf-8?B?NXloUmJzSUpvTllzNlNPeXE4MThmWWhOd2ZBTkV3WHJua2hlYTNFMllEdCtm?=
 =?utf-8?B?Z0lPY0ExZmprWDQxK1ZyQ2FjWjdsTEFPYVJ5UXVBTnZaMytCbTRyaExKWXFk?=
 =?utf-8?B?OFU1dHpBK1FIRmsxLzQ2WjRDQSs4UnJRMURPVFF6RUtjVkZXajRsdDhDL0xC?=
 =?utf-8?B?allMYnRrNk9KSU10MlFXUEREQVcyU1hoOHdGb2hWZ2ZLZnVNekdqa2ZFakFX?=
 =?utf-8?B?MXowZXNPaDNLRnVXcFY1eWQzMlA4a2orRkREQktNMEU5eW5iU0xmN092bFZN?=
 =?utf-8?B?cm1Ia3pqZHZ3bGhFa2pwUFBqUFJscTB1dTFEVFl1RUc5YjhIaVRaNUJ2OHlU?=
 =?utf-8?B?YmRENmZTektrMWhSdURRbmZtbExOQnVFaEZNT2JoV3AzWU5wTzJhWm14dTJK?=
 =?utf-8?B?a2I3TmlwNGZ4dVY3VHRKeVh3NjNQdVRVWmwveUVKdEVZekl6dFJtdnhtWktO?=
 =?utf-8?B?V2dOalc0RnkxdHRDR2d0WmppVEs1OGU1eVY5MXE0M09FbkxNTVh4VmJySEpJ?=
 =?utf-8?B?WmMxNUZMeE5hSUh6VDNGMnMvYzVEdHoyYjRxOHRYSWdEMDJNczVrRWhWUnJ0?=
 =?utf-8?B?a0I3UitRdmpyakFJQlF4alJjbGxlTHUrazAyZXlkZmJPUkpnaXBwYnNzUmtw?=
 =?utf-8?B?YU1HdnJiUXh2NSt0T2d5U3I5T0YyZnVneEhLbmdhN0VmYUJ3TC93US9EL2tY?=
 =?utf-8?B?aHFlNXpVTS9zTUcwQWdXM2piTjhGRXI5VjB0TmllUWxEaXRDWnU0dVQ1TmJx?=
 =?utf-8?B?L1NMNjRJSVVBMXFJMVJxSDVxS25xR3owbmw4VVZqWW54L3ZFc2JFeEg0UDlE?=
 =?utf-8?B?ZWpVS3pSbmZVbTUwc0dJZW5SbzdQcmpBbFloaitLZEoyRUFvVk9YSDVrZjhq?=
 =?utf-8?B?MGNkRUhJeStHVmRBckhhbFpoaFB1Nzk1NmlwMlVnUVdZVnlXUVR2Q2VISnNK?=
 =?utf-8?B?bDhXRUx5R1JhRzN2U0lZTFBBZllPWGZCVEhmTHhMMTg1NHhVYm93MUNqMVNK?=
 =?utf-8?B?ZWRmdjFaRktkd1hmcFdDRkgrb2diZnlHOFdaQWorWi8zU0hGWjUyWlI4YkE5?=
 =?utf-8?B?VFFmQy85TDIxYWs2MXBuSUNjRmNjZXJGaHI2VnlmNVN3b3NGNEU5Z205Y1ZV?=
 =?utf-8?B?WDlJUWJqcTZiNCtlS09VTXdGQmJVMXJBUlVQN0I5TVpHTUd5dGN4Z1JKQmRC?=
 =?utf-8?B?VlZ0SUdIRW53TXBSTWJVdmRibWZJbnl1WStQSkgvUXJPczhVWGlBWEFOWWpI?=
 =?utf-8?B?aUdGRTBDblozZFZxMFBUUFRLOWxWbzlWMGQxOG54VUNSWFpSSWMxaVU1MjIw?=
 =?utf-8?B?NFV2YjhENUYyTW5GQ3JyRHZrcDhVanBiWmM3ZlZncTlFWGdYWTEzTmpGK1JD?=
 =?utf-8?B?YzY5WHZwQmFFNUtaOUNjV3d1SUhSUGlWOEYyeHYyMFdyQ2ZkeU5jT2w0a3VZ?=
 =?utf-8?B?bG10dlU0ZHROaXI2V0l5VWJQbHc3OGhnMzUyOHJqTTN6UTI2aUo1eDVrTDN0?=
 =?utf-8?B?SjhkMnJTeER1N0dDUFEzNDdjNThISHZuVEF1STVpY0FWOGd4YndBQVRSbDMw?=
 =?utf-8?B?bkpiQmtrcGwzbDZvMlQxM1VFTVdiT2EwV2FYQkN0MlkyRHRqaVhaaGdTek5Q?=
 =?utf-8?B?enFEbUxuQk9Ea3IvOWtIMHJzeUtldUJKbUFJS2ZZc1NkN1NoZFlwdUYybW9B?=
 =?utf-8?Q?TXQsnqrk3UkUiaGOw1?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d8189fc4-94c5-4bea-8cfb-08df5baf9f1a
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB8371.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 20:03:16.0269
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lZuy2aLc23pELXHCFJaTIy7SLPFAMWz1N4KYV6kfBBe6IMkYz+S/yUI89gamOK8c
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB5982
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 9bc1un5c5q6yhdthmgbwjp9f3ujiuy9r
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 6A6AE40014
X-HE-Tag: 1797451426-245696
X-HE-Meta: U2FsdGVkX1/U9XUWsoM7V/wYN78lCz4HLsK5h7LAKj80CVYBbENp+hv9a3PZmlp/6Ziga03GpVo3CMwYa0UA/g2smXWqCb5IJKSczrwQyZYD1y2V55u97vqNnz6ZeWZb9xMmQS4kMPkhghDVwBZF2NoxKydoXbJPLbjIST9eQTHFfMu+X/N9jnu/vISKB8JFqFODzhgXqqi0VyZyhN31dX3mJzQ8i4A3yBTGlSIsgcpmKdSMHBbq8eqaa052Z0dMvbisGaXek4vCF05yvtGqVWrip6WngwxC8zk9yYMi9PNn17wSpLOml+PnWxh44gHp6DCDIh4cUDGXDoR6SYenXvsHJCDQEjgy9uK/j3eUPdIiQs/lUXJm1qkE1NYqcbRDX+ME2YEUZl2aq1467RJf/H8MYAaPZv+Dw+XyHpt0L9GDh77epwkIzNUXymUVOTNBlW4dbMyCfZSYuM/of05oUot3vQDzRSkCMTJmNn9MWehNlw/sr6GIw1vetrqPs3QVlIeEhf0vGQRWrL8/fK53JhEAXSvtfs+eR3DWzmZvrwpeGMYxF8TFUYH28eZyJSuQF4gcqErCONj3/SkkhZynoSwF85jmnDWGWikcIZw3uvpywkJON0in9dMuQgWYLQiCyEX+kfq2Q0zG/AB+RiDkrzuoMcDJRmq4gzeg31TbcQxDqrYDewLgvD+TJ6zCimHZnopo6S8Zgs9Ee6z5XvFJ/1r7N+5TJXSu1FxHRIowlTiNbJS0wGxf6NFJ3hCcaEWTjsJ0J+l48EdnV0D4nDK1qEcp7ELcSnP035kmBCGtxhs1Ko28R9lHdofH5U0tWLLMIwLDOhHipNRArf0GkkGaJYtc6vy5SL2AcHGv+EMhTckYwcp/ERqbmfZ7qZOj7dEP7T1x7NZBHwSc09ImhiSZ38yUMDTbecrlt0RvDPYbNeCERJeuS4xVYXgH7hoxXc6KcoDJ6j4BmEmnTuLaxAM
 pkDgXnwZ
 i8mPqtU3rjDCu+teHn7zmN/CmgHWYFBaoKkc5bDyIGxu6fng0C7Mc1UtdqzDM84O5udjxTbHoyqrE/6fLk8s5lXyi3E/Hh1R3ITixVoLfcBVJIgg+x6ZZML13IoGJbHY+ICLYRMBJ1BITWXdy8WKjJMYtTXVVEM/oueUF4EuEfdkOnZ5oNr4TK7N7ZjRhm+9tcFg0njJyKO/U9RmYss0xZ9CpKNby6sJ/4DzcOtr8CVFkhm1oJ7QTpP6gNPUtEZPCD2gRJCMjpqJ9c/BDIAv3V63C9wESkm7IBUWkBkfQoeyZITqHnz0DmuYVZ5KRkmwgwGrYg79eQDdYZrbj9BLjdy5AxhMsVWpXdcNaZ6CEzAMlosdV4i1/tGboz2m1XSSRl3lVzJBE5Fg3keL7ZPo/IB0DnzkWGnnVMgCa7gn4zgaJBPw/JB+2z9BogyOW9q2xv6/d8Az1Vc5qf5N7uedCH9gIT5u8rLet9F9YOd59VzECRRz4QO5FPL+n5Gje/78n13uxojZ0blzMBAPDpOC909PgD+x0i/vDX8jxA+19ziJUHnCifkbaL0/P3bWb84Qz0nOz2Py2esNEmfpvDdrMa/s6UlQ4dnkvOr7QlEMdJa0IGLkZjE0YKdmtULLDsd9p8KG4WIJE3oJ1bUsM3yU+WqJ5/Y2sy6PLfqeGLcty347wD8VpVMRErr0ej1eUV4JQYUuenUXErCMwMra1xyW/3qS0yQUQvP+Xpjmud0xMm/bQOwp9Vve8+bE40n47hfLh7ZRMdbR7dzFzM6ZChjP7LmbxKBfsFfM2U/37uK4jeYRhD4xAfJZU4f6UTCNOVThWeW1KrQ8pDwqwTjbsmBrYlS6AL+C9k2fgybXNDYzlFrRCG6Km6aBka0i4Chgo+ETd5h/F+TXhH9WH7bGYU7G+aIsu+khYDY6W7ng7xdqLhU5sGOYjsEU1e1PnKgH1Xkd17jdJ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Match high order allocations.

Signed-off-by: Zi Yan <ziy@nvidia.com>
To: Lyude Paul <lyude@redhat.com>
To: Danilo Krummrich <dakr@kernel.org>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
To: Maxime Ripard <mripard@kernel.org>
To: Thomas Zimmermann <tzimmermann@suse.de>
To: David Airlie <airlied@gmail.com>
To: Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org
Cc: nouveau@lists.freedesktop.org
Cc: linux-kernel@vger.kernel.org
---
 drivers/gpu/drm/nouveau/nouveau_dmem.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_dmem.c b/drivers/gpu/drm/nouveau/nouveau_dmem.c
index eacac80558344..9d57143d27e5a 100644
--- a/drivers/gpu/drm/nouveau/nouveau_dmem.c
+++ b/drivers/gpu/drm/nouveau/nouveau_dmem.c
@@ -517,7 +517,7 @@ nouveau_dmem_evict_chunk(struct nouveau_dmem_chunk *chunk)
 				 * is nothing sensible we can do if we can't copy the
 				 * data back.
 				 */
-				dpage = alloc_page(GFP_HIGHUSER | __GFP_NOFAIL);
+				dpage = folio_page(folio_alloc(GFP_HIGHUSER | __GFP_NOFAIL, 0), 0);
 			}
 
 			dst_pfns[i] = migrate_pfn(page_to_pfn(dpage));

-- 
2.53.0


