Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B80E960A2604
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 20:04:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Kmjc4+2a
Received: by kanga.kvack.org (Postfix)
	id D2F826B05EF; Wed, 16 Dec 2026 15:03:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D07A86B05F0; Wed, 16 Dec 2026 15:03:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BF5E56B05F1; Wed, 16 Dec 2026 15:03:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9733B6B05EF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:03:45 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 1ECD3140B01
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:03:45 +0000 (UTC)
X-FDA: 85550921610.21.A8D8953
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012040.outbound.protection.outlook.com [40.107.200.40])
	by imf12.hostedemail.com (Postfix) with ESMTP id 494F34000A
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:03:42 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=Kmjc4+2a;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf12.hostedemail.com: domain of ziy@nvidia.com designates 40.107.200.40 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797451422;
	b=NMD8ZYIvKJm9f6L7WemFKENk4zWyudCpVrdzzFskPWt7m1+8JT+ME8BF9r/PnDhfDXTaHe
	NB/jo2nc7uSadh22dOlbJ5tvSkkC12vxS2/QtTe+KvaB2IpKxQ/FIpWjZJONn05fUa6L4J
	aT8MGJ5QhgHAu3k1MMiCFMy9OdaL05w=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797451422;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=X6wnijaU/EBl+QE8CZ7y5wNrjm+4Wtsp1j9r/T8AVDE=;
	b=I8i4K5r9NMU7rVOnmIrhyYoa1n5GsY3qdYUX/MtDBEpddGpAZ6UCkWDCA4XT4R5tkUNTZ+
	NOn1Pouo+sqX6esjTRKCWWAhqNbxmdu4bBmpVBtjudQdyDbHmIQA3AW2SHxxivN6z5Fe1M
	xhz/oQUQdqkMaJXXHg6QWVwPWUjG6lo=
ARC-Authentication-Results: i=2;
	imf12.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=Kmjc4+2a;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf12.hostedemail.com: domain of ziy@nvidia.com designates 40.107.200.40 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oN7Dy1WSC/TB6MCgNtZaoX89kpN0XLIbwuZ39r7JIIfOHxR8iHZiVq3d3Fbzg5upev9G6byQUssDxW+gB2puArRZQiZpjc07DNR7dJlfmrF6soPBdRGkZbnY7uj/zMkuvOm+TBJYysRqRMxK6upRFvc+pxxeOW7mphlh4SitUU4NYV2E3lu6uRqJjx+yMx3zEb98u8xQ2xhdEsGpYoVVsRDIjrUEX19UytpjUlZYpwJe29gvIuZehSs4vPAQnjaNvzzMIy4TLKQ50uuYHFHcQGQ4JSb50lOe8TpoaODR0TNNNMgwhiW4D0Fcp3U7qujRnpXgDSoEqznv4K/5DBdcvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=X6wnijaU/EBl+QE8CZ7y5wNrjm+4Wtsp1j9r/T8AVDE=;
 b=c3XyEjZvPBXoBMiZCYZ5DEh6fpjROdE/LskN0xoZs5XAWSBkGGZccyXWRkDvUa02mKvrerUupLobVBRX8C6d/ETIOOSJFqhvLD2gmc2VEaAgJhQtspZZ/bdKrEWh4QQgI3VuyCXn0J+DiBbsQa+oe90EDAI7QNPGlI10/DkQWLNNheHCB7LTnNCHAQgTqvo5dHDrRVDjFaprUWeQtBf37m649+VHtZCaaygxORjnpzWzynCyG2993FqEA/bzI0L/82WWwJYMoj1MiOiA0yGxfQRJHIMzzV9tG2YNgTAiZp6B5b28VT4bxIsNwz5Lg/n3CQD9PHsM4pBN1wFraonQvg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=X6wnijaU/EBl+QE8CZ7y5wNrjm+4Wtsp1j9r/T8AVDE=;
 b=Kmjc4+2a3oTxxkb5uejMA24qYH/KssnFumbp8ISANhxNYa9Q98MqrtY0rwH5MveOIbUWgR6gTr3WdvO3IhwDvdajYiZ5yaKYhNI6zAb7m+Hsh7qofB/7u5MKNmVyp9Y9hPOIdFgP9jBoI4hP6S8C/4JQ+yZRtCQ3PiovSh5ySNB0O2p2pAzEhdqg9Bu3frWZVUO+WjSSaYaj4Pr7VmHYlyooxayBt03D5RsmVAhuHtQOAfDXYHKS5It6M6ZaA8iOm/0mxsMwul6GwYxkrK2PwM5gvh2jzVWp4tEhra4iWgwPrNEFi3nSDr+ZErJOFYSeQM1Fegjgh1YXGC8ZBlPP8g==
Received: from DS7PR12MB8371.namprd12.prod.outlook.com (2603:10b6:8:e9::18) by
 DS7PR12MB5982.namprd12.prod.outlook.com (2603:10b6:8:7d::12) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.9; Wed, 16 Dec 2026 20:03:16 +0000
Received: from DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a]) by DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 20:03:14 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Wed, 16 Dec 2026 15:02:56 -0500
Subject: [PATCH for 7.6 05/26] mm/memfd_luo: mark restored memfd folio
 rmappable
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-add_pg_folio-v1-5-ee31b3b253a3@nvidia.com>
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
 Zi Yan <ziy@nvidia.com>, Pratyush Yadav <pratyush@kernel.org>, 
 Pasha Tatashin <tatashin@kernel.org>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: YQBPR0101CA0301.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:6d::10) To DS7PR12MB8371.namprd12.prod.outlook.com
 (2603:10b6:8:e9::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR12MB8371:EE_|DS7PR12MB5982:EE_
X-MS-Office365-Filtering-Correlation-Id: 3338b0e9-318e-488a-a6ec-08df5baf9e04
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|18002099003|22082099003|10067099003|261102123227099003|261021121427099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	Sd5dDD6HaDl3/FGvmSNVBd51+KY9+W0ZBP1NtNvsU3ldGr4NBDRyktYIuxAilewfAhZ+V595TZX/wYV4WzI6HjlELI7129ko9MSzLm+/5ax4W7PXS9IhF7OKl0oh3hLTec3+ZIbLUVNtvw8UPnW5pzRylLf0sYuj1W+TAH7ZZ6E5jRro1sn9PjB2BpiSrsn1OuM+Lqr1TNH6RDDVU8YcavVc7+Rf/eVVUgK3lBYHJFgQe7ft6fIhJMkNXSb8jBKV3StPMPnMCwX7dlEE6/oVEcaTxgfRYQWVeeLujeCIEUrILShOIj9pvwcCkrbjbk4mHyPxZZdZYzDXO/BWXRu455BKYyRdZE+vxlj0tVzgd3wy1EMfsHT3TcC0Ru6XAlTBZi1y5eppFRJdmdUJ851Ir5qPkE5AmMu7fEW7PmcUnhDVXPK+3KCXPMam03W9CpmqaIbi6zS3LnsWfXWR5S5InkWRphOBmJ/QaIoaHgtwbuifrA0N6RS+lBQxC3hkYiCUjEIstLkVKUdvn3oVW/A0k3/eEs+9qMN3nLwTzQKKQjFnrgK94BxD6pAHDSrsCA2dAdUrAvrPGkFjuqKcTTHG034G3Ed3HdNnWxj8aLBa0nf2eJky9x8+DdAzCW7xsZXk1Hl8H9GZ+JbWHcoLnnDuyHC2JZeTM6+Qs2Xu701XLCA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB8371.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(261102123227099003)(261021121427099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RlN3L2hFMy8rUWwzUkx6UGZQQVV5RnVSaVo0UUdkNWQ4WTNSaEQ3dml4azhQ?=
 =?utf-8?B?Q3A2ZEZSOU5QOXQ2KzBmMDZMWC9TUEcrcTVDTkgrVTc1RThLRmtnRGRnZTgr?=
 =?utf-8?B?RFBRWWEwaVdreVpVZXhQQUNTc20yZUhtYmJjcys5M2VHV3RRcEpKcHp2VmxS?=
 =?utf-8?B?UVRsc0V0d0plemJhYjZIZU16dDRhNElvRWx3ZURiY0ljVXI3SVU0b2RrQjB2?=
 =?utf-8?B?Rm1IVTJJUW40SjBFSGE2OEhhazBkTEFCQkd5UGI5cnhpN0Nub1lkK0lsYlBx?=
 =?utf-8?B?NFJnSlpZNmZDOVR2VEVQYjh2VEpTMWVWVWpQQXNKOU5QcFZMVE5heUY4RlFS?=
 =?utf-8?B?alNtV2NvZk5LVGQ1d2RoaytBS3pzeDN5ZDhUWTM0VnhvU2phditxb0MvcjFC?=
 =?utf-8?B?UFhXSVZQeDQvVUs1KysrNVE0NGlBdUttNk1XZjF2TWZqa2Q0aUlXRWJkeSsx?=
 =?utf-8?B?eWVEZEZHTnorNU51bFB4US9kVU1KUDB3dWNvNFJjQ1Q0bEZERE5lSG8wZzhK?=
 =?utf-8?B?MXpVazdVMzc4ZHdBYmhmMzd2QjNiWGk4NktCemIvbmF3N1ZtMm9HYmZIaFBR?=
 =?utf-8?B?RFh5SnYzckZYeGZFaHZiNEt2NkZ6V1JFL05NRVg1Nnl6d2FWN1BQcGpjYUVt?=
 =?utf-8?B?L2tOaVhZWUFrSndnZEVsdHIxUGNCZ1lIQ0xnYnJjSWNJRTBDZ2VNcXI1eTl3?=
 =?utf-8?B?OGtEVlhyOUZSUFFFaVAzL3N1RnBiTFIrY3g4a0V5aGVrMHN3SXhWVThoNmpm?=
 =?utf-8?B?ZmN2M2Q4N0VEd05VZVdRTGxGdHV4aGxOZWRhVG4rVTJPbDBGWDd5OVRWSHJH?=
 =?utf-8?B?dmwzWFJpWHd6SXQ5U1B5SG5pU3IybGhuNVhWNzNabXcycmdpVnpsbFZNUG1C?=
 =?utf-8?B?blJDSC9MZlRaR2hWQ1p0cVFyT3F1MWhXV0NXRlEyc1IvdG9EOW5oeTc1azJF?=
 =?utf-8?B?cHdCWm9VZHUwbDkyZDJtM2FrS0JGUmkxM3d5NDlMN0Z1QU15aVFTMGJHNzF4?=
 =?utf-8?B?MU51UGFPWUVlNGZRbEtpZGQ2YnB2VFRDbncxbkIrZ1JFV2ZzYitPOFFPeUhV?=
 =?utf-8?B?SDdPWDJ5Q1ZzTGFlN0psSk9OQVp3RlcxdlE3bEQ5TUkvUzFXVlVXZlliTkR3?=
 =?utf-8?B?M0d5MHpHMnRYMHZVeEdJUHcyd2p4NnM5d0Z2Q2t5amxvZ2tnVld6NUVvaW5W?=
 =?utf-8?B?U0trK21UTTFieGdNeU91QTEwSDdXcWFaUGFicDBNcFNhcUtiemt4K0crYWhV?=
 =?utf-8?B?YkI0ZDJ0WHQ4cGRoY2cxRXcvQktmaXRiZFhmOUN2T0Qrc3hja2VYSjU2RW1Y?=
 =?utf-8?B?VkE2bUVZQ3ozV2twZDJLU0pZQ1NzaDIzVmZtc3h5ODRZT2Fqb3VPQ21jWnNP?=
 =?utf-8?B?T0YyNFRKeWt1dUl1enBkakh6WHk0YURnczBEZUR6T2RVMU9NbTl2NmNBSzlN?=
 =?utf-8?B?OFg4c25weWxlS2dHelNMRW9lbWg0RFVlUnhGOENrbU1Wb2V5RFFld1N1bTZx?=
 =?utf-8?B?TnQwcTFSRDRQeWVIWXMxRXYrN2tOMlpURTRNNkwxaXg4S2wvMkp2M1NhZDdk?=
 =?utf-8?B?djNoVkQrSDZoSEtxbU8xZ3dyK2VMSUxTdktUR1Vja2NaVmxPTUNrY1JHd0Vh?=
 =?utf-8?B?eEhseXRhdXA4amZsSVkwNEVaYm9XT0ZENnpEY0pHVkxPQ0NmdG9hQUxKWDJx?=
 =?utf-8?B?NFp6Ukhlb2JGY2tjZThZYVVxNEtzZ3d2OFVFcW1oTUoxNGRuKy92S0swK1VH?=
 =?utf-8?B?cWpFZEJlbW9rTTVYOFdrelNuQlhkMkRjdldiZXNqYjlKWmllT20vbmg2QUxJ?=
 =?utf-8?B?OFpibjJMNnJta0c2WWNaSk1wYjY3T21aQzBQRmh6T2xBOC90QlF1SjVkc0li?=
 =?utf-8?B?anVmZFRqNk9hQ2NhMTBtNStiTm45ekpRN2YxZ3pndjROQ1V2Ly8yelI4dldn?=
 =?utf-8?B?RFBVeHg0TDZEa0xFbzRRT3EzSUUvQ3MvUVZkQytWYVFhTFJraUhjeUc3bURN?=
 =?utf-8?B?UlFFZll4L09xVktqNU1FWGJra3JFd1JlVXVjUUs4SU9HMVltWFd0czF4NlMv?=
 =?utf-8?B?NDM3dHRrcXJpUHZqN1RnUFd0aHVFV29HTmlMblUrS1FDc3lUQythaHNqM3dY?=
 =?utf-8?B?VGdmbmVueHRKZzZIUVlSRG5kZ1hrRmlPRE44ZTFmMVVTcmtId3BRZ3Q4Y0JL?=
 =?utf-8?B?SXByZnlYd1R1SFo4bjA0TGhqNlRBdk8rdHdlaG5odEF5R0kwR01QVW5FQS9x?=
 =?utf-8?B?MkowamhIbkY4RkJjNU5aeVF1UlJSc1cyWlViRlVVWExFKzdta0JjenQybHlY?=
 =?utf-8?Q?OgCdmkHpBsnRqjW4Kz?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3338b0e9-318e-488a-a6ec-08df5baf9e04
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB8371.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 20:03:14.1429
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uig8eJMSGQ6luFg/IIqntwTCTYDPGgB2rFmnsb/4fCvJioab0cOvCkbgZY7+f7lz
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB5982
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: qz15rdkgswcsrtf8nof6toacwzhqb6dn
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 494F34000A
X-HE-Tag: 1797451422-251953
X-HE-Meta: U2FsdGVkX1+vRkf9/fo9Crl9VOIVp3yH3ZQJYq94Z83Ue2ku2InBRmKnTEd4BWJEHCPlIKJfUypC/eqdC9zivJ/BuVGgidBiVaPCrr6vja9k+PYNOFX3ukLRoljRaopiw1qT2wudX20TBEbdOM3/U6xPM8rGSwBLGItA1dnbNhlxJsNGRYWMXFASi9C6cVkABkOiDdshVWqWj9ikgUSFlGGe0SIH2uhJ7SrGIvX3YbtRatnKd4PeGjcNoayndWvqTOopqrJEZKh27rJ0idNQ2qo0iRkgCpOV7nyKKtdxeDqndWb/pO0+w4alA04T8uPl6R+PVei4MznKO4kJ2K/4TjfpdPRp4djORJfsAonAsZ5ZCgC777phExx8t5fiBRqyHKo4kEvVYBIoKdSjsaEqh1CpJiIOR4ssO2JW33YU/Q+yTsEbCo6m6aqzE2Zx38esAUIZ/ApwLLpb8TIngp8beoh4XtjVGsePf4LVwN67GR1IECIfdXJ2SDR7qbOozcuxr9BfkNxGFZYVmAHydkyWJlZdEttxH7GtP6RWKwY7YRgQphRrPttWCbpw09OcLqLslu1dDoZJnHB7dJOeDsnSZo7IQssxprnQUanDOcV+eQIJIBv6zgs9edKWfNN3DrbSdBg9/ww9nUUDCfKPnPWPjXVpAWNv5ugNQEJUrp5z2EmuKisL1bVcH44X1MwLhM2nOmJZZii0H+UVJMvWcbN+io/y3XKIQiszpJCQrKrHGPE9cITz+2UTZ1ICe3rIXnVqa6ODjq/aoID9UHUaUzCeTzL2Qp1HLM1rV5ER5WIjeFrTB6nfn+dNtJrzTqln2ZrTlCoPS4iVsXz285GtXY+mU0jSsYu+9UphqIqAeJ+Etdd4OhkKiMs/I3MKiQtgzb1i04K0rNaWJsERWL2yNzYJaF4QwPjHzg9e86Zov0aZxulHtNJRduyOKu+7qxPvIrloO2IaPgOQ4/VtR5S64Cx
 Xrr+VAkc
 bfpQUCBmXJbc5beFEw+BjOTMM5OYxteOZPO6ICicMxqHMLZ2ztHc31f9aT2cX3qYpAodZh1r0Btm4Azr35Qq2cKqdxqRstMl6ok920bMCB7BFGz9o3ag7LQ/vE+9ECxKebXl7l9jiekv6OxOPF8HP5S7VnuPeynKvqqQDz323Zmad9crB44A7xuZATE9umV1TVKx5UNSBUuZV18yEKAAke7t5UhQfa1RSU072TFwjad29lZz2eB1I1HlEk1r0kSmfU3a/IYqxnbWI2L/YCQ5uJ5uAHZyFExjM7PPPEISEaSr9PQcSeH5V5SB7FQ7DgKTQit/zSnsIsk4nvcSzcjh78jgI5TdxAc0w/E9P0EW0KrBQnmm3f4RCBhOQ6okFtQqEnTEmiWYBbIPHqMm92Vo6RU8TpKV33hSbKw01blpvSE5fU2TD4emAhEdKLaMxoA5cih4RIy2UZGUFFc0ZFUDw/u1XmEuTO0xovNRGIu8HvByroQfdiSPQ9duzmwjjaJFWsJxKmUaOERTL82fzcBLNFeH62JSye4iMC2PpgACA/RwcISX2GYKJ54rSMZgaDq/s9lEJs5MA5cP58xi3tDj9y+Itju0Y5XfBL1BfyCFF1/P/AF+6/aFp5T3l/iS9fiv5hpo3m+6kYpx247I+xZ5YtQV+faEEIVcfIKyUClr+TAsohHudliX3wXuzo0t++x9S0JFeEoOP18VZbGxVWUn+72jPettsAO1NZkBPK99EnaTz3OpSKn/0K6nz42O7lr2mJRyRu2M9sl1lkROUz7PgPpldSwU7tB0PjqDEIpQ76nP9pMoPIDh2KaMQtXuRfDwb0TZlUMbEhloz9kXEgBtxbXvPL6phC71prNI2OmBONv1ImGoocsydFC6fTOBuprMC4BYvG2SVNFvAP+qhh6/weLt6FDHzuk/wrcPCcok6yuUjBzlwXJCxGE6A1FTWGR8iDWQ1/Yk9ibNCcwGfMLoHX2wkVMap
 VF8zixBM
 Kvhz2ZMhklQ3fqNTYPeRkeGpph1b8fL/d903Uhd6AA5+3r/p588Ng5DTc7JuqJWmQCtBoNuh+O742+bOrVzJZzu5EYbGPzPQU1j/CmnSXZ818Z8IJ0DqDg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kho_init_folio() only rebuilds the compound page, so large shmem folios
restored by memfd_luo_retrieve_folios() lack PG_large_rmappable (e.g.,
missing KPF_THP in /proc/kpageflags and skipped by
is_transparent_hugepage()).

Call page_rmappable_folio() on restored folios before inserting them
into the shmem page cache so they match fresh shmem allocations and are
properly marked as rmappable folios.

Fixes: b3749f174d686 ("mm: memfd_luo: allow preserving memfd")
Signed-off-by: Zi Yan <ziy@nvidia.com>
To: Pasha Tatashin <pasha.tatashin@soleen.com>
To: Mike Rapoport <rppt@kernel.org>
To: Pratyush Yadav <pratyush@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: kexec@lists.infradead.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-mm@kvack.org
---
 mm/memfd_luo.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/mm/memfd_luo.c b/mm/memfd_luo.c
index 6b68220275ebe..52051dfb5d53e 100644
--- a/mm/memfd_luo.c
+++ b/mm/memfd_luo.c
@@ -441,6 +441,7 @@ static int memfd_luo_retrieve_folios(struct file *file,
 			err = -EIO;
 			goto put_folios;
 		}
+		folio = page_rmappable_folio(&folio->page);
 		index = pfolio->index;
 		flags = pfolio->flags;
 

-- 
2.53.0


