Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 48512606A337
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 20:42:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=tG5NjuKm
Received: by kanga.kvack.org (Postfix)
	id 19B0F6B0621; Thu, 17 Dec 2026 15:42:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1729A6B0622; Thu, 17 Dec 2026 15:42:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 060876B0623; Thu, 17 Dec 2026 15:42:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id CCB606B0621
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 15:42:08 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 59DACC036B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:42:08 +0000 (UTC)
X-FDA: 85554647136.10.A665738
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013028.outbound.protection.outlook.com [40.107.201.28])
	by imf01.hostedemail.com (Postfix) with ESMTP id 43F344000F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 20:42:05 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=tG5NjuKm;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf01.hostedemail.com: domain of ziy@nvidia.com designates 40.107.201.28 as permitted sender) smtp.mailfrom=ziy@nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797540125;
	b=WQTrTzj7vAZ/truXlLTiCg0+HF0nz3FafjY9NXMrGP3rkptx9+0NnSq1R9KPeU6Vq65Epa
	3WaJIYFRbR/UUSfvCbKEVI09cTRK2NNPXVHJxE5PwDt62GfrF8aIdT5zRJP3QWziw5lu41
	hODrTmALaOAfkBnMguEFC9qiZdJ9sFk=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797540125;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XAwilQLLcC7QRc2/afM5cMWw/J3xSfp/sExpSNJw6Kg=;
	b=Hq5mQ9S4ozTMhX9Su6EzjPdhVNmXF2US+07Wyi5+lvhtB/2Pzjr64K8xmlQQbZbka+Oc6+
	ceOLR82qAigpnnBkbJXl0Z2psskvCJ6nR3FJbFprK8f/YcNzwGdXrtOaQyGW6bMbp9FZvQ
	eDniCbEFkMkqwBkoLeaIWsayh1IDKTY=
ARC-Authentication-Results: i=2;
	imf01.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=tG5NjuKm;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf01.hostedemail.com: domain of ziy@nvidia.com designates 40.107.201.28 as permitted sender) smtp.mailfrom=ziy@nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mKRCh+zv7nYbhYhxdNVDBqjkZmINr5qfIk9Na8FsUsrsSf9eR7tkfanKMbq9K/k8LXSVmMyM0nMqDlCGx7t8miV5mxffhx8TtcR/qcTImJsHjbWQXi1uDF5OTRSDxqxFtzTS/3DsURHyUZEuBqQlRiNHsgXkCe/eSaFKAtQymb90c0imCT16ie/+FLBam/JOhQ6fIH3vIj62Io6M8OJRCJfBsAi/gG0LeDHo51J7KUZFnZHNyCU418fH00Ontedv/JtC3wkOchQDEmUokXFD5A5Dk+x0Pa61r10Z9vASMzDsb2dSxdTMLKaR+RoJTvwze+2gOKq9nLSWGNjByTDCoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XAwilQLLcC7QRc2/afM5cMWw/J3xSfp/sExpSNJw6Kg=;
 b=rQN+M2iV0Yiitr3pW1IXcCXznE2sRJnvtBQ9yJQgtL8tJJNvNMr4F5JSXLTfICoOhHAL8MyAOb9NnijKKqPRBIuu2qbfwM3ugRwDIyDA/zCZrLnFhgenlb99NabMc1pYnOezBGjJQSaC1dyFgzemjWCpw+r5PLdCcjyfVJl14zdA2gqnUAkU+YVd/kWe261DCqERlnnr70qWFo1ped/QQd+cxiHlCQwsbOg1Sd8o23CGpB+Ur4c3ojFfIFr5plfrZUFmtcesuS8Jj7KBhM7/Ss//Bu6pg9+roE8hJsdIIQhv70gqnUwPnnTAaBSvY5mGIHw6M5n2u+UDeuGX/Rs6ww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XAwilQLLcC7QRc2/afM5cMWw/J3xSfp/sExpSNJw6Kg=;
 b=tG5NjuKmr8foS3QHo3Rg4JSaIcC4dz6fWJsACjp1NrEzwLhqm8WMJmcMTVmp0N9ZoX7eK6BJ+gkceT9bBK+y+soWF1nTySrhSqGMRDqO1iOwzoPV9OjOfd7cmCv97mWIcxTggixzBwlNdHhHxvrxRqmKXH1X7B8Wkd9XIDTEHxVhcRWJQI5ZbgcTE81pE6rtmWFjQpHM9JOS/fKvTKB8EyVYiUAOCCDMl7nd70vLOan6IIQLujeDfsWcz9smTJywzWsd0aZ++abdr0pf7ZmXidFToq2gr3Tgo7U+XmT6VgTHeqMDUF1by3kSr1tkmOhtYdKi/LahFjvsvCqfzVoc/g==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by SA0PR12MB4431.namprd12.prod.outlook.com (2603:10b6:806:95::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 20:41:57 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%4]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 20:41:57 +0000
From: Zi Yan <ziy@nvidia.com>
To: YinFengwei <fengwei_yin@linux.alibaba.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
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
Date: Thu, 17 Dec 2026 15:41:53 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <389047F8-BAF4-4C7C-8EA5-B9EEC1D6D5F1@nvidia.com>
In-Reply-To: <ayOno1uFQGmStsxV@U-V2QX163P-2032.local>
References: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
 <ayOno1uFQGmStsxV@U-V2QX163P-2032.local>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-MS-Reactions: disallow
X-ClientProxiedBy: LV3P220CA0031.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:408:2c7::18) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|SA0PR12MB4431:EE_
X-MS-Office365-Filtering-Correlation-Id: b8b62382-6640-4dee-0d14-08df5c7e3132
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|7416014|366016|23010399003|4143699003|56012099006|11063799006|22082099003|18002099003|261026121527099003|261026140227099003|261028144727099003|261021121427099003|261022105027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	ynqQcpIIiA0+u/NKljc2gwJqkRvYCcNXp2cTUpP3SkF3sBQsB9cqz1OiaXr4Olzt9BeijgOe4OAWWnH7+2MjrDyJyrdRdfLq6LzFG5aiOIeETGZoij7x00GQcDh2s1ScXlBkDIlCjiKUxkT/+AYAlIf54/gx2+vFOwVuYTfOHm8hcVBTaen/obYQjJ88/oKF1L85VnSjbWE+1Ek9EePU+hyy1ewxqwRI3sBDo8Z4uBPvv8PgF0mLxDuXIhmV4FfFGGbgRfSo8A3OUbkTMS7+9wP8MEBP0nxCo524dtnPkmLINC+tKT8JoPZpuC8LIon01ZCKeNzhjwpM8weqLoHSW5XKQVMNRar9AXE0Fn/gAqHUHUz3C4BVOgxR2EVapdbGPh7KpBM4weURaVFPa76+/cav1CjLcm/gth4fbdyHzlJS2gDxt2mI5UV3Mb0RK4ZvLBU1phoSSIrbP+aBLqfMAaGllUoAoRkMipvWFv7dODvw5YixajfvlEGE76pnTU012sIfPE3CXOmO9l8LJjSDnv+J4rcnDZPj6ggGTYNvgiCPNC8muAI64/Hftm5X/mRcgzIsQCxksouG6Z6iTpIPxOlBSpFy2gatGfclB2AZB3eeYzEn2z2vsjkDFCAWB+HPJv9ZAEiwe2RSAIPUcBJInb8Suyz5euifFUuq1IZSk/I=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(366016)(23010399003)(4143699003)(56012099006)(11063799006)(22082099003)(18002099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021121427099003)(261022105027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Uy8wazlXa2kwNEI2QmZBK3Z4VHJQNjBBSUpLTUVWVVlpb3R2ZE9hUkZLSUg2?=
 =?utf-8?B?OGV4bEx2aWhia2dWMUZkZEd3TEpoQjFsK1QvWmE1d0JrTXhkaXU1N0M1RVFZ?=
 =?utf-8?B?KzBEUWIrVFpDQitWTWhCTm1PK1Q4QjV0MWxMRVV0amxBUGZQcEUwdTcwdzBD?=
 =?utf-8?B?UGZYdE1YdlFmME0xcHZmT1VyOGE5REhUZ0MyUTlHTkVEZ0hsejRhR2NZdnZp?=
 =?utf-8?B?eTBrUXVac2gxTlFxRDliSW5NWjBMSDBYcis4RVhPR0ErcWZUS1RJVFdjL1dD?=
 =?utf-8?B?NEc4RmdsT2YrZHpqMGFnYXcwcVB5MlR6eW5jNW9UdkdKcGhrcGo4NFV5czh3?=
 =?utf-8?B?WlI0TXQvNVpZMi82c2t6ZmJmdTM2cy9Id3NqOWgxNFJaUkJCM0JRZ0tuaEh5?=
 =?utf-8?B?VXVKNitvWmFQdmVQeEp4R3IrZkJsQXdnTmFYSVU2dkJsNmhRdzV2V3Ric24v?=
 =?utf-8?B?dGQyMjNvN0FtZkxnUHRyTXByQUxncnZVZ25lMVNPVUpWZHJJTHordytkbWVF?=
 =?utf-8?B?OTZ5Y2tDUG9KcEE3MVBQeFNBRFBNK1JIdFYwWUZkQUxicDB2b3IrVGNMV1lS?=
 =?utf-8?B?bktrQ2o1TzkzSVUyMDUrT0dKcVdDRk03cmRDQ2RXa3RGSm50eW13WVBxUytS?=
 =?utf-8?B?eHlPSWU5OEVacDZkSEk3eWxOUkdmNmdGZFAwcUxRRXNUaUF5Q1c1N3hmTkRy?=
 =?utf-8?B?MzRKZ1Q2Z0x5NTFVQmVKdzBybTdvVllBelp2RnBPQXdSajFuT3hpbDdWQUNj?=
 =?utf-8?B?azc2MEZDY0s5Nkdqd1NiQWJpa1oxbEJHd2FCcVN5L1p6b2xBZkxxVytLSDNG?=
 =?utf-8?B?Z0hTNnRSQ1VnYmlCUWZQZCsxelRGQm1UMEM0THJ2Zk1SaFdTa3hxTDNmRFhW?=
 =?utf-8?B?NGw2MVJscWI3LzdpZE9pZUxNZnF3dVdDMk1zL1dJMFZPOHBnYVFUOHErUzJS?=
 =?utf-8?B?czBUL3VlR1ZCQzRIV2pVamwzWmJ4a00zS2dnZHJKSkhTUjBkYkdzT2xwNUds?=
 =?utf-8?B?R1NJT2hhY29LdUZQelQ1TmlvZjFvZ2pWeW9aQXBmYVlFUHJYVGxhemhMdDV4?=
 =?utf-8?B?U2hnRThFMnNSanppN3dIM0xFa1c1SHU4OFNlSE5jcEhaYVFYRVNqc2dNVXRN?=
 =?utf-8?B?NDdUTE8yd0E4U1laRGlPdmpIcGRhUlc3U2Fpa0lpNy9jSEUvR2daVTVtQWtU?=
 =?utf-8?B?TXdtT1NnTElxd1RQT2JVSnNVVGYyYlNhWDh2U2lWMnVWU1pObHV3MHFMZlY2?=
 =?utf-8?B?SlZBTnljRGpnYjlwalpSZlg0cnY1NjJ2T2QvZGhMaFFSY2hrUmJ4UmVyY0Vy?=
 =?utf-8?B?ZzFlV3h1YXViK2k4U0FjZ1Q3VWRia0VVN3JCN1VaVW9LeTdLbEVlYjJsNndY?=
 =?utf-8?B?YVdVaDJrZHJYR01XZVZUWkhDZVdtcVE3SWtwbDFZUzBYZmlDbFhnczdIYjZo?=
 =?utf-8?B?RXZYQlY3cVBibzI4NzRHRGZuWGZxSGNFN0tMTGdUZE5iNFJCVldBdUFqRVRO?=
 =?utf-8?B?UEV5SlB3dWtvb2pIc1pUUXVRTDZiaWNETGNyMW56ZGtBWHJQYTBWdm1xd1NW?=
 =?utf-8?B?d293TSsvdmFWYklCMUFTVWx3OGhvdjVabS83WGFCWEpXLzRFakw1UkJDQWNj?=
 =?utf-8?B?SjcvNE8yZzgwT0ZTdldYNytwbjFxQVZ1VDJSSmRYZTN5V3JaZVVvdnlFMk5v?=
 =?utf-8?B?ODM2ZmFxcjBpMERVMTNacTViaG5zVXM4SjFCSmpidFdVZ3ZUb3ZhMmJSQ2Ix?=
 =?utf-8?B?b2RQOTdlMVVCcWNacGY2M21jSVFaVFNDNTc1aThuTmJ1dU9ZZjlDQUpFT3pQ?=
 =?utf-8?B?ZmFlK2xTdG5ITmh6M3J4blMvbk9zR0FkTmY1NjBsQ3FHVndVWXgvMFNuWnEr?=
 =?utf-8?B?RFFWY0l2OUJRSjU0OHJONnBVWVkzRDNFQ0d0VlFMTk1kbTJ5YVBaMW82WmhQ?=
 =?utf-8?B?N3FtRm5NYVdOQnlKTzdsRjdIL1V1U3FkZFdKZHgyelhIdGR4dWJsSmRlREJM?=
 =?utf-8?B?OUw5b1IrUnY0RGFneHhzczRsMmxuMHBYdXltMDMvMU1wY3RTOE9xZVIzU0k2?=
 =?utf-8?B?OFJzYTFNcWRVTDduWlBFNkNKMjh4U3A2SFkzWis5MGRueEpzMHFNZ2hSbzFT?=
 =?utf-8?B?amQraGw3R3lMbU04UUZFR0dZNTFmYWpjdXoya0dmYmRlcnZKODZVUEpkZXZi?=
 =?utf-8?B?ZVQzMUxqMEk1Tyt2azFvMy9MY1dTLzVJekFqZFpWSW1zWVRHdjZHMUtkT3NL?=
 =?utf-8?B?MWx2RjdtYklRbG93TTFrcVRjUEE2Z2hvT1JDSm84VmVqYW9zeTB0ckxQbFkz?=
 =?utf-8?Q?xDGW96PbkKG35gvKAc?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b8b62382-6640-4dee-0d14-08df5c7e3132
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 20:41:57.2764
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: v2INQ0eEr8ThpJ2aPWuAbrkrWvl7m4egzDyxYT5usYTz8glMIXYPAYF5/3PYyPYo
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR12MB4431
X-Rspamd-Queue-Id: 43F344000F
X-Stat-Signature: bftsn5d83dp8y53nn4u8kcfe8d6kseyp
X-Rspam-User:
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797540125-650240
X-HE-Meta: U2FsdGVkX19l8gRSsV1E2JQKU268ZMHmcjmnyzqfSdISSU2pNnPIgHNGcsfMC3/lJVJGowv7cg8SiBViIPazHCqvH2mmyegoVkiQmXQLTyHjp7EuotRHKDcKQ9/NvEplWPkoXSf1guBxz2qy1VlFLrCpwdqHwUgmOI5y5mVZ7QfeuoQLS6RdfyGfrtvtbWGZUYqJelAzf6CCWcYrysMzbCauifrC3RzFuJmdb/l1EdLQecxT/OR4MgRmiW/abt7edN7qKYmAqA+JMehZr1HoHet3bNl95Q1J8V3R05auWdztx3CwPfHIP2/udejcVWxU/L8SPJiPVmV1KUcpQkbBdo+sanjiOk2cmQSj2NaXh3JEMdlcXJLtEDzMIQw9Zu/BDFR6fRbtzUE+9ZJD/d1auxt/F82MIWUexI0HNcaQEs53bZ9h4SH/jzzRcY2EvDwV/7znSew/UhL2TNGcVDyCaXQcM9r+QFlkfbCWBe/gxDZ9EcTbxaMU7+zud/V4bX5CY//W8mpg4018TLamuC9FF9J/4KZat8On1q25P64I7n6OOWhWqVv0ph4HbBHWjNqKYQbP5KqjT11hT9HbLLinJ1UIlVWZ0/c/TYZKmYmeYfw/qOISyBa+8uaxriB6GoiElGW79P6N1KylfbrxYoN+sbxvj1MvIejegIGp7T+BWWpUaGtja0VM04c8wHMjUL4R0r55Pknl86WfjsWshGdtpJOou543DLYpa89dgf/krShMBGutNysjUzitY0v4Bf5/UNmGlnkubo6jvIheKc3JrOXqyPVUKjfd/KAuPz4Wc4hVcpi3+Mu925fOYgzECYippWXc1FzLrO695i5ejRjB39fT4EKRbpyPwA419394rjMF5Rqi6zfWcNwookj+JCGaKTw1bEQ9e/C+8FwJBuJaiUP3CYrpFYMjpsMqu3eHJK7nPvLuAEIk32Tkb0J9wY6MRk5j2ic2+OYJGfLk7kf
 DDCAcBXy
 Gy7VRMZbZVwd2m9R6W4BkbEEuzahHIjAgsgFesh5u2zYRobT8RA/PsUCVjsngTkDLnga/O7fL5lYAUr67w9D3oUgpxoZdidlO16RATGLVIvUyZj+ahizhjUXAcVGzFrM/bJX9Kk/CQswnyGRK77q6A+MV+0BNurbyHlfcHnrAoQYAe1uNtCuvJDAA1pqB66epCniuGkV4Nj/znYZ9jWUA4Gn6C8Sp6C5uRST/Rw/AeuxK+1wSw2tqf3cy+N4quPVrMmeSdLfn4x5xTJaolQob3GMl2hoIeBXR5Uk/LJav42XiWOHSGCav9KJmnMz4g4NQx/zfdb7CpN2au0w9PfAQK7kuVUjXlbIjLg82mSXTydRJLO3rpgdaaF58iJvpo+6ZOcb7jqTzCPPNyRonPHZ+gcBrpf6wjxvyldbvZw9uKTxvp/mnXraRCNrFAiz5p1SlsOs3EQ/IizoFg6mhN8UP2Hzj+Rord10ZhHuf4aaZj8+Iy0FMhn1K7pQwm73eRWB1MClV730yIVm5yBJXMIRt4dvgIUDiRHVbvwWHztrB+UvGaW1WmyIHoS4M8yK4wmrtLjDeIh200rtB1lKOmDhL7xX7wlKyliNj6FwhaY1KnzE7MZQYXZVAVbYWTKLHQs8d6FVO7vEN6uJLZsc40lERo30GFHzK47JzRmWMyn9lVJnVJWke0O3WAZyfPb8QRDpPap5nD0QkW1yumXnSSnpbpJkoGL7yfGdJ2FDj43jWO8qfCSiRxUrUtgxpeLXdIiTALLguEEcovYhUTtehBi+iSCnJUhOX0I25MEpnxkW2tGIrOUmwYiE54+/eki2uTGOLGOSKoExi1/ElszXi9khNUuawSQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 17 Dec 2026, at 4:13, YinFengwei wrote:

> Hi,
>
> On Wed, Dec 16, 2026 at 03:02:51PM -0500, Zi Yan wrote:
>> This series uses the PG_folio page flag (reserved by commit b26c65bedbff4
>> "mm/page-flags: remove PG_private") to identify pages belonging to
>> non-hugetlb rmappable folios, and stops calling into rmap for user-mapped
>> non-folio pages (e.g., driver buffers mapped via vm_insert*(),
>> remap_vmalloc_range*(), or driver ->fault(), and vDSO).
>
> For pages inserted via vm_insert_page(), memory_failure() can locate the mapping
> task through rmap. Why are these pages being filtered out here? Thanks.

Only non-folio pages are filtered and these pages do not interact with
rmap in current code. memory_failure()’s functionality is not affected
by this patchset.


Best Regards,
Yan, Zi

