Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8B09060A2621
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 21:39:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=a2oDpaTa
Received: by kanga.kvack.org (Postfix)
	id A687F6B05B3; Mon,  7 Dec 2026 16:38:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A3F906B05B4; Mon,  7 Dec 2026 16:38:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 906F86B05B5; Mon,  7 Dec 2026 16:38:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 317206B05B3
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 16:38:51 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 4448D1A09E6
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:38:50 +0000 (UTC)
X-FDA: 85518502020.07.397CFDB
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013004.outbound.protection.outlook.com [40.107.201.4])
	by imf15.hostedemail.com (Postfix) with ESMTP id 727D8A0012
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:38:47 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=a2oDpaTa;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf15.hostedemail.com: domain of ziy@nvidia.com designates 40.107.201.4 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796679527;
	b=Z6lcxYLeK7D4ZtTSzQP5k+3MLUgQrVPSmDflgxO0F/ohBfywjm4ctiymsucHTVqAp2bhLW
	KGya1XoDHx3lThUIpiImRCxzgwmfvEQqlEhMiYHJ+JJ8k3S54Qs4uRf9sBoMZzo2WI4E/f
	xTazEG9NZYxYZVQV4G+cRlZvH/v+UpM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796679527;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lti0Nn0uB9N6McuCuVSTOls4C31sGGPc/s9fl7bOmGI=;
	b=NqE0q7ctckEC9HwZSGxDJPTOXmrFTF9aC+6SBYlX+wndnk26H9hO7DAec8gG7wpE3O3a32
	ZRBSk+6tWvd+4OVu/I3ijq9y6LJK79YltRWI0+K/oIKLR96QTPCgsxn+KkFm27sacM308q
	4/BDBcfNU7AxOh4OCcJkyb6ftubon8w=
ARC-Authentication-Results: i=2;
	imf15.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=a2oDpaTa;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf15.hostedemail.com: domain of ziy@nvidia.com designates 40.107.201.4 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BYa5QTQ1vG5mMpwQoyYhBjJDTiihpdQnRoeJFRlCi+9Pxm6yeyn8TiFvrj/jIHlU4e5dJ9YtXlHw13g9gSwN7Fm6IP1CVbtoFc5kGiqxBD1gsYUFhBernCwEhs21bNZ4SKE8eu7j2INfXJnZEzWqsY9gHSsNXqsD7Uy63FBwtPGn0Qq6whtkIgVBL9lBUHhCIcm9VGHzlHYttgm+NeLvvAdusLcz2t7ZJX4Tqeu7aNbnugf6vmiAUIcYoe+mUHIwW84Gb6O3IfEn26ok7Q4ygFYL60FK8HukjIz4O08XR0z15Ydo8uDmkNjOmtY9fRcgE/E5R5LPpzk6F7u6ktC92A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lti0Nn0uB9N6McuCuVSTOls4C31sGGPc/s9fl7bOmGI=;
 b=OH4V4m12e8rs6P6mvuOT+jQCe8wiXzaFzm9eMjf3W9044dx9SiF3gNrwcBdFOX9/cSNKLg7J9zGpkbbfXYVWuz5lzTA7UW3RgOONqnPNutnI7AfURgUfQ7TjDeG9uo+H9vVw19SwxhXzFvTAYdLuiYVkxKwNeHZA7OBwKlz3DDGutD3x9nxuwF1OFr2lF/DYpfOON443Z8Cx9+U4gEKiGV4Z3JAip+mEQGgmVd/KxzbTxObMGUbcbnSM0vmt8TLWsU2FyDj18TsdN7j3V1P4BjejkyUDqe9nXkBRyXaeHva6DWDxtpMI3Au185CNCNX7DJtrW//hJUDPywFZulTPwg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lti0Nn0uB9N6McuCuVSTOls4C31sGGPc/s9fl7bOmGI=;
 b=a2oDpaTadV8YQ0eNY1dnaLryaTnGBqIQvm+ORE6DXOc9WEjumSlyT2FndMqwZcisC5JGHGUDLR7QnS3XvaUDPRRfX9Tfq9ch9dVqoMJTs6AsJu2DNwkQyAevQr386KggiigJHLl0Sx8xF/I4jmAXBgUrhR02SeUhuyU2EVkor1n6ySJpJJQeZ3GRKsQzcJ6LyM4Yfe7/eE8kj6Yf5kwfg1mVyk2lzEAyGtYaXIwX24EjAmmRGr95uBhlFNPD0Ft9gV/n9H5f4Kf4pcGzPhTuxZgqmuZ6J7WHUfvDKH0jOfWuXdwf41iWFkm9Be7AgVELeS/O+/RdBC/qrLKMc5MK/w==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by DM4PR12MB5844.namprd12.prod.outlook.com (2603:10b6:8:67::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Mon, 7 Dec
 2026 21:38:35 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 21:38:30 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Mon, 07 Dec 2026 16:38:03 -0500
Subject: [PATCH v3 02/10] powerpc/book3s64/mm: don't count invalidated PMDs
 in page table check
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-anon_vma_uaf_fix-v3-2-1f2bc85c5583@nvidia.com>
References: <20261207-anon_vma_uaf_fix-v3-0-1f2bc85c5583@nvidia.com>
In-Reply-To: <20261207-anon_vma_uaf_fix-v3-0-1f2bc85c5583@nvidia.com>
To: David Hildenbrand <david@kernel.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Kyle Zeng <kylebot@openai.com>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 Zi Yan <ziy@nvidia.com>, stable@vger.kernel.org, 
 Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Andrew Donnellan <andrew+kernel@donnellan.id.au>, 
 Rohan McLure <rmclure@linux.ibm.com>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Shrikanth Hegde <sshegde@linux.ibm.com>, linuxppc-dev@lists.ozlabs.org
X-Mailer: b4 0.16.0
X-ClientProxiedBy: MN0PR03CA0002.namprd03.prod.outlook.com
 (2603:10b6:208:52f::31) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|DM4PR12MB5844:EE_
X-MS-Office365-Filtering-Correlation-Id: 936a76a2-746e-4a68-ed6a-08df54aa6f32
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|1800799024|366016|11063799006|261009223027099003|921020|22082099003|18002099003|56012099006|261026121527099003|261021123027099003|261102123227099003|261021135927099003|261022105027099003|261021121427099003|261022075727099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	i3MoRncEsya8s+1SLTkUx0XsN1SVQTlu/WPfQ+eSBf42B2x9nJdh5fVihzsZMNMfPID4cs+1ek8E7i5QbMXwGTuqtJ8Tkc42YzvZL5P6pUP4PjpTlJwEEjKYJrHoY1wQsKFNn7OvdfmoTglzph9bbJSO0LxiNbfvTKN2MzDoO/Vfyr0YBH7X8aLJ6Qd5Jcjo2R8rRiZl8zPqVYlzyRfuNdXLSkuGYXv+nl4sWjRL8/R1F3qn0cWuzCD5Qd9BYBboNzg7smt0cl8h07KB+O2BlQ0IivULkrgCQ5FsU9jzpABMLjRHrAiXPKvHDvBvrVdExLBbTu0vx7lVBca1slItJSky87EWZk88Q5ni3Csj+HIQ43LZ/HTUhHxI1CHXd9b2GeunPywqVC88JBHVn5pbTKDBdknV8bgmOyYbpC2WZeQkRG6NIvvknMtqEb4Ko53b5yEPlMbJtyfwzgW0yRq+qXrIe7e/iB8rlYXC2CUHo8OaDgWyAWIrUXSslAZbm8QBzTzjYc9D1I0E4GDvIFXVZRC7y9yqunxLJGACqKqiMZWr9PbgBLv9BGTxAcPJyu4YHfNNHCR74mZVT95X4obYyqueBcWk7xuaggg7VRc4hvg9Rm+JxOCCZGgxzp4OFh0rQt3kXxmozUlb822h+olu3wnwnDjFeZ7+t69qGOCOYtT7WvwnRLh1VcEme+sGYNgQP7YDF4APipbvujlkhsRCzQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(1800799024)(366016)(11063799006)(261009223027099003)(921020)(22082099003)(18002099003)(56012099006)(261026121527099003)(261021123027099003)(261102123227099003)(261021135927099003)(261022105027099003)(261021121427099003)(261022075727099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cnYrblI3SzNqbnBBZDJjT1lURU1hdnV3cStrRkdOVHdXSXVUY3JXemhoWHJN?=
 =?utf-8?B?cTNJUVZFMzBpK2x0VXNvV0RvdTRoUS9CT2xBNXc3WUdXMnFqSUVVTVNlV0hN?=
 =?utf-8?B?Zlh6SHkyZDZ3dFFxenhQN1ZqZjR2SUs4UThOQmpCUTY0ZnB0NVNVMk5BdDUz?=
 =?utf-8?B?d2VLaVU5MERXcjlDbmlrSVdQRnl0akpSU3U5YmFFSFptYzNMdFZxc3VTaTlk?=
 =?utf-8?B?ZmxEMGtodG9uNFFpczhUT25TQnJ5RnN0MWZ1YzgrQmhsWVdQQTlYN3NQQTlH?=
 =?utf-8?B?UlFiWjRQT1JGblNHRE1kYUEvdkNoaE04NkdwdDRUazI1QXVId3lncDRRSm0r?=
 =?utf-8?B?THRjYzluZ2hsa2hvMzBHUFphMFFmcHpSVllheG1SWnZGdnhuU1JubjhUaVpv?=
 =?utf-8?B?bnpVUHVBYUJ4NEtWOXhQYXlNbjBUVVFwUURRNE9DeEQyNVEvK1ArL1h0UUdU?=
 =?utf-8?B?VUhxblFjNlhTRnYrUGtWMGgwdEJUeDdSRHZkQUFJWDRrZXhuZkJUSEdNQWNK?=
 =?utf-8?B?OEllS3BkbVU0eHczTExFd3ZpaFRKWmRBbHJYYzlwb2JLMVkvQXFyL0RMckN4?=
 =?utf-8?B?SThSdHVGdEhPY1lZc3lkQlpiK2sveU05MkVHWnUvNnU2RWdXZVpyamhBUDFG?=
 =?utf-8?B?OEE1TlVpTE9RNVdGZzB2YzhMaksrTlluakc4d3FZQ09EdW9IeTljTzVkT0h3?=
 =?utf-8?B?dDBoNlVOM01uVDN1cWlSNDh5MTh0RUpwTURqQU5ReDFjUVp4WWVPRzI3VXlt?=
 =?utf-8?B?WnFnMzJybVRKWkxVNEJJSlZKWWozODA1VEd2ZmxVeXk3dTdDaHhXd1JMUGs1?=
 =?utf-8?B?MmdxNE1JM0JHUHVuY2gwYkdTbjh1bE9VMVRpVXFuWmJybW4vY2xsVlNrWWR0?=
 =?utf-8?B?Wk9obk1UZTdWQnhsNjBIb1hnRGkxanhZQ1JBak5OaGRTdjZxRkRsQkgyOTRC?=
 =?utf-8?B?V3ViRUZ5UUtTSkpuT0xYYk1OODk3SHRvTjFINHVNaENabVpSemE1NjZyTkdY?=
 =?utf-8?B?RGphb0g5S3hRbFpXbWRvQ3lnWDRTWUMrckdLUmJPcy9DMUhhV29BZklIQkRF?=
 =?utf-8?B?Q05vd3orOXY5ZTc5bnNSOFE4S0s3cS9SUi9jbmY1TDg5TDB0UGR4TEw0dkdu?=
 =?utf-8?B?QTdwdzZMV1RYRmY4R0ZzY2RCMXVPbFZBbklDWGNQRWswTXlRMzErSWxGUE9U?=
 =?utf-8?B?WFFhdERzWmU3S2NucE9VUGorOEd6YTNoUjd0M090REVGYzNWNkR3Y1JiRXZE?=
 =?utf-8?B?Q1V6UEk3VTFGaERsdkRodnZXaGNlS09tWmRaWitkUHR4eTdYdkN3WXlSSHMy?=
 =?utf-8?B?VUM0OVY3ZFNhN0dLVkp1enZNb3dTbTduZjFPNis2NUFWeHFDK0hCOHpZWVVt?=
 =?utf-8?B?LzVrL2tvTnUvQ1k3Qjg1TkpneVdJU1FNK3hodFlLUC9pVkRIZEZuQ3ZTWWVK?=
 =?utf-8?B?QUIzR2dqbmtQQTVPalg5ZnVwcWtJUVZhNzlOTmhkY2ZhOTNTbXo1K0RKRFA5?=
 =?utf-8?B?cWs1N3Y1Smd2Vnc1NHpqSFY5TTdXaHZiZmJIR055aFR2NGJyTmVlb3BNRHps?=
 =?utf-8?B?ajIzUGxkeVc3Qy95VUJ5eXViRzc5bHRmMjhLNVB0OFp4b2JpdHlwU3RSL2gr?=
 =?utf-8?B?bzEyUkJHU2Z3dndyY0kveDFJWG94NkFJQ0Zlcmt4UlphbkFWUEl0bFUxSjQ3?=
 =?utf-8?B?RnVJWkRjR2d2WlF2RW5iZyt4ODBBK3gvOEJ2SCtsYXV1Z3NwWVBUVU80NW16?=
 =?utf-8?B?M0ZsbjJqcU5qUWk3OUN1OHR0S2xRVU9tWldNTXVnVEpVMkVaVEloMUpRaTgz?=
 =?utf-8?B?L1o5WWZHT2RyMEN2WDNsRjhpa2JldXg4TkRKeTVSTmp2aVhIRWkxdzJTcGJl?=
 =?utf-8?B?UHVrQTFyWENYRjdSWG4yQWNiYm96UEdIRkpkRktRR0x4Qm5Zcm1WL2xaWHZB?=
 =?utf-8?B?MVJMRnZCb0trM2sxbW5lVXNrOWJpZVVyWXcvL05GVDVmL1RKaDlBQ3QrMnNp?=
 =?utf-8?B?VDZQRldJRDVSNlV4aEE4cjZHdy8vcGZwRnFKc0tTREFuVWUwU1VpTTZCU3hL?=
 =?utf-8?B?SWNRaG1oNCt2R1pEZ0V3aEZvZU1LeWVIVmkwS3dXdGVGRFdSdkpGM1dSaExM?=
 =?utf-8?B?RS92ZUZmcHppK3Y0RmJiV2Q1WkR0TEFqMDVjMHJOSkpFZlZUY0l2MmNVM2tX?=
 =?utf-8?B?ZW5KNTNGMFNYWm92VmF1RC9uckZ3NElTZFFrb29GNG1ramhUVk40RjJ1WEo1?=
 =?utf-8?B?UURzUUNsRkZud3FEMVM1SHVQTE1wRjF6T3o1SzUxL3U0YzIySi9NMVhQeFgr?=
 =?utf-8?Q?/x7wsXn2GdLOXmG6Wa?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 936a76a2-746e-4a68-ed6a-08df54aa6f32
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 21:38:29.8047
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rGDHDi35iwxLlmWLqPt1QjSLqTo0hXlNKxSZBQmyaBVDifZHI7wO4cgnVGpHfe5J
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB5844
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 727D8A0012
X-Rspam-User:
X-Stat-Signature: tpc4ryaj5ri9hagb89b84yf8yed5h339
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796679527-656321
X-HE-Meta: U2FsdGVkX1/3sj1vMl3/1NmYrvsmXoWudJgfvtSITWAIjrqJmjDa4G5YRiJc77cpowgEh/tIUEpDQHuVGIQdy+ndrqYy3toWZh43VTs/Rr3MIRSunWa+eFBUjUNVibpazxjR6dX6P9iSMkVfKgeIeIp7guNpvLzQtEpmSYwt5DStUYGxwKPQSXo+YyGQn5wa8N03xzN2RzeoL2BSZ0PXQO021ZGXZkM2NjftQqPKU3hgZZ3iegKj5uMz0ek0LTBNwpbxnKC3Q5peXET7V9+6NEJqE4yqxuhGQ0ccgyDlKmAYCsb6PtnsQxSO6KH7tYHnU5hhDB9XrQDvOVh2fB6VY9dkn4r2bi/WjsDq03haSHG2rorI0wOe6GnBzPF4sY/fX0ccN9rWRucC4LE+utJZQm8fIgt/w++owXinYktgKq5bE8xQK6Lu9Bt0y5cmbS0tR4c/HFVA20TdytuoE2q1YcBVhSVE9iTVigfh7vhtS9XcTTZOsDHsfYbNW564ngvT0HC5inJ5S97hZIVjuqnPI9SdnQx4ITJWJybVebyUTuz6i6Mw6MZFNvol9eQqMI1XvM1A/Ouf/9CSJEzn7JYfo4awyv7ZdzVK3OO/w6phl/qfc6k9vBt5AngnIu5BuAGiQfs36B04vBPDfNYjK+A+yZGmhf4TWuDoHfekX2bP/2amNxRF0Tof556tUdYCwrIhugN2GTiBLm+d7yOGHIwoDPYG4RjSFhD9/v8WvwFQpQTlWqO2BUUqSd7zVj7jCyvxFFpC4YRqd7VXeG/MkKzfhSsTtImHTj1o1nf7F7oOBjDzaS3gxhF/tyrH+Qp4xbfyTvlOPlGtx9KesPpe3d6He+ytpT7wmVC8xix/maJJF1F9gmdF8TyfAGvBa48IH4ts1Eq3Xv14rBteSBxyk9TR3q1aipdB3tMa5wPVzfxiexn3OWyvuTff/hR44PBsIadbd7zLM728wqweEMVhn1T
 OupX0mgN
 95lN+9sSgxMay647J15mJ7JfbwjH4ezx+BDEcmtnx6sNRI22TY+9kd1SY/7K1GRWKidGrIGqM/rD+nUzWkqn+xP7kEkB5w/WZqEFVjnz6CXiowd4Ozr6kUqAwjtttH/V3grrdWiivrDkp7FmalVOYx4NHCVKtAJOd4pAxNWiCMchbqZW1Z4R0ZsGWEjQMv+TNQkDWYN0COFVw3dEcxDvyh88mBIp5OSGI2TB5/1ZG2hWTW8HVg5o01dx8t8TjjXgxwnP6nxAuVmLQjOhY6DQj30SVWLjXAsvpB0hkqsORjLtYsdOZ3YJ9Cj4EkzBQk5ymI9sa8t6M5mLK1UxRvgBk2w6aqy9cfn8l9JNsELD8lqLhOjI35ckuTHewO23bAlwcVJgHKvKechbHCCZBoYjFofSX54CvFJT8uIhY49sqC/p8qr+OHiSTBSuO4nEihz5CSHjLaaCd43eD68Wzi3TpciQFIFfBmke9XkAsfQyoqmmJcuR9j/Kic0ebG21xL0xoJUhgf0h7DTw0jTe0nLznaBSGz+KSAmkxnGWs4cPn8Mm0uCYraYKaQdExxwAXoVVw/NGa/qboqpcJ4eVOEt3DFEv1jw6PBg26WJJSIjq0whFQ3fwbI9GrHlCNQfjjLjUlXC7xGirYRtqvzHJJdchhzH27Kj/2RLhLw8Pe3qtdfwhJYC3N4VfCWS6Qabi44d9KF3bt9pd25DfIhfgGoz9jyV/K8dzBh66Oxt9fg8Guj66pT5SvjRke9S6GeBTa0qi82AkyIaEV648pH7ne4dc6kHYPFK3goo/QAeI9Yk0W40Id08BaRr4FFIRgtR/WrqptLJ2ZpKe7zxS1oTNJvxi3AygzyS5GzD8JhWuE2E+29TvRMPFi0MoE2QVpzNRbPebW84xpMjGYwjx7ARhBMNibtpr2gMT1RLWXa4TqehluwCiE9s+A3w/HPHxjbaEzOfBP3N0YNA9ssWVup/r1+nUqJB7spiAz
 A9ixjsPp
 XwmZ/cuNqVNDxZZAp9zhbC8yj+mMts6n
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pmdp_invalidate() replaces a huge PMD with an invalidated one
(_PAGE_PRESENT cleared and _PAGE_INVALID set) and calls
page_table_check_pmd_clear() on the old entry. This decreases the page
table check map count. When the invalidated entry is later replaced with
set_pmd_at(), page_table_check_pmds_set() in set_pmd_at() decreases the map
count again because pmd_user_accessible_page() still counts it as a live
user mapping. The same happens when it is cleared with
pmdp_huge_get_and_clear(). Then the map count underflows and hits BUG_ON()
in page_table_check_clear().

Found by code inspection and confirmed in QEMU (pseries, POWER9, 64K
pages, CONFIG_PAGE_TABLE_CHECK_ENFORCED=y): MADV_COLD (before v7.4) or
mprotect() on an anonymous THP hits the BUG_ON() with both the radix and
the hash MMU.

Fix it by only counting entries that are hardware valid, so an
invalidated entry is skipped, as commit bdda2887cbf39 ("riscv: mm: exclude
invalid THP PMDs from page table check") did for riscv.

While at it, update the comment in pmdp_huge_get_and_clear(): remove the
migrate_vma_collect_huge_pmd() item, since set_pmd_migration_entry() no
longer clears device private PMDs, and add move_huge_pmd(), which clears
a non-present PMD when mremap() moves it.

Fixes: 641d47d4c963 ("powerpc/mm: support page table check")
Cc: stable@vger.kernel.org
To: Madhavan Srinivasan <maddy@linux.ibm.com>
To: Andrew Donnellan <andrew+kernel@donnellan.id.au>
To: Rohan McLure <rmclure@linux.ibm.com>
To: Pasha Tatashin <pasha.tatashin@soleen.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Michael Ellerman <mpe@ellerman.id.au>
Cc: Nicholas Piggin <npiggin@gmail.com>
Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Cc: Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: linuxppc-dev@lists.ozlabs.org
Cc: linux-kernel@vger.kernel.org
Acked-by: Usama Arif <usama.arif@linux.dev>
Signed-off-by: Zi Yan <ziy@nvidia.com>
---
 arch/powerpc/include/asm/book3s/64/pgtable.h | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/powerpc/include/asm/book3s/64/pgtable.h b/arch/powerpc/include/asm/book3s/64/pgtable.h
index dff8790a047db..b1f0448362b99 100644
--- a/arch/powerpc/include/asm/book3s/64/pgtable.h
+++ b/arch/powerpc/include/asm/book3s/64/pgtable.h
@@ -1091,7 +1091,8 @@ static inline bool pmd_access_permitted(pmd_t pmd, bool write)
 #define pmd_user_accessible_page pmd_user_accessible_page
 static inline bool pmd_user_accessible_page(struct mm_struct *mm, unsigned long addr, pmd_t pmd)
 {
-	return pmd_leaf(pmd) && pte_user_accessible_page(mm, addr, pmd_pte(pmd));
+	return pmd_leaf(pmd) && pte_hw_valid(pmd_pte(pmd)) &&
+	       pte_user_accessible_page(mm, addr, pmd_pte(pmd));
 }
 
 #ifdef CONFIG_TRANSPARENT_HUGEPAGE
@@ -1334,8 +1335,7 @@ static inline pmd_t pmdp_huge_get_and_clear(struct mm_struct *mm,
 	 * entries. This can happen at 2 places:
 	 * - When the address space is being unmapped zap_huge_pmd(), and we
 	 *   encounter non-present pmds.
-	 * - migrate_vma_collect_huge_pmd() could calls this during migration
-	 *   of device-private pmd entries.
+	 * - When mremap() moves a non-present PMD in move_huge_pmd().
 	 */
 	if (!pmd_present(*pmdp)) {
 		old_pmd = READ_ONCE(*pmdp);

-- 
2.53.0


