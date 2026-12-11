Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2D033606A335
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 15:48:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=hNZ7czfu
Received: by kanga.kvack.org (Postfix)
	id 17E8D6B05B7; Fri, 11 Dec 2026 10:48:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 12ECD6B05B8; Fri, 11 Dec 2026 10:48:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F387B6B05B9; Fri, 11 Dec 2026 10:48:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id C7BED6B05B7
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 10:48:56 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 5FD3EA0720
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 15:48:54 +0000 (UTC)
X-FDA: 85532135388.07.15F1BE0
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012071.outbound.protection.outlook.com [40.107.200.71])
	by imf18.hostedemail.com (Postfix) with ESMTP id 59A621C000F
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 15:48:51 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=hNZ7czfu;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf18.hostedemail.com: domain of ziy@nvidia.com designates 40.107.200.71 as permitted sender) smtp.mailfrom=ziy@nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797004131;
	b=ncD91e6OjZUkodYS4/b9HQvVjhgsH7bKHh4cEZkcMjJ95EfDrrbJEmPrrLdY6UmABtK+S8
	rWpUAltLBuJ+HcwaV6EjBu442dFzJM9+OY0XPy+q09k6cK2c4DzkAlmljUHYmoLGZ+qRKg
	bvvcw3gQ2Iu26JdVvx2f1lj8gUYJ/F4=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797004131;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RUtbd9N/70aT4nNH7/a9IMjL5AhZw1ek2wyTm8wn0tA=;
	b=pt3S7EuuTz8Zf7x8k8aKFw92j963xBVBuzGG7O7Ba9/WlXDuAXjrWYVK+tVF9qCJ367d2z
	WDpddhDRqVINSDt1kNBzZYe+jQDYieUZgHT1qIGs3/Vyecwgq8gGrDd8/ExstP71rXbVQI
	OWHEqt9449YwnBFuZ+0ut+V4lnKCvAQ=
ARC-Authentication-Results: i=2;
	imf18.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=hNZ7czfu;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf18.hostedemail.com: domain of ziy@nvidia.com designates 40.107.200.71 as permitted sender) smtp.mailfrom=ziy@nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xGp4uQhuphK1fwh5GIp8wzuZYsl70XQDOdQDOUInwXw1gwi83ncK3pgY6L+fqfYhnVqRz5fEOgLwuI4SfG26Pz7K9WI7cIzdPiaVEKzEovgrQUr3Zlili9aTXjwp9AAvvSNJUTarnW7Jc/N+TxCWdMIWxyMl5jl9TlbdPHoct0+huTpibCs0D/a2tue2uce4I2/s9O7SNNPlx5Ee3zO82CW73W2K0hh4eOe0EkIv4FPVCY45rVyIj1eOgHzisfWn4p/WznTB65w0UnP5QFMKaXlZJQMaXYjitRkSy+dVuXDeaEHGoJuAFe7ngdlM6mgP8z/E4RzhjcH8ahr6ak0ePQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RUtbd9N/70aT4nNH7/a9IMjL5AhZw1ek2wyTm8wn0tA=;
 b=JeORWIRa3JeNBUwCy3OTclYNo3RZIbb35QIhzOSit1bfQPv18TqJoMwg0kxDy9zPjyv6GugWsr3FSlpH42eB+AGkWmb4jo4FTpbHRqlS5+jko7uwFS4EfSSxpJ5byrobuYpEZKt+blt8jOadfPXdsBWMakJ4q+IKHP9ZFUpbGyvVzKkos4mTspCcOpRFoJxVjF55get1Vri0Ff3+XUvRg7nufQPbMgY1QToLDCO3K5K1x5oAXxVldmtRw8ByR7j06/u0gyL2QKLwDfWqmZGZMPnds/gPHFAvDTsLj5SfYcS+OLjsgK8Fe1Fxp3+sjRveV8ayWpE0kZ2VjrHYRvfLnw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RUtbd9N/70aT4nNH7/a9IMjL5AhZw1ek2wyTm8wn0tA=;
 b=hNZ7czfubPl+Tpcv/ijhToReuU3N4XHBhp0ixrEJhgozjTSx3WWw7Kcm2b2K2XdkaITUV0OLyjjuRw/iAqiKFtblRJD2xLoinVPyIaqLjhLUxPo/VWzGxF7WiActbzOXj1wg1/AxkPjOnVFxVvyUFdTvsjNvCrslBorh/sDxaNFp71i1PsBLdHC774AeCvtYzNzasQ0h7+x+Y7E5yeqWL7Uw2N+uj93rhAhLzNORITrjag9hsG1v4HY/3Gg0cyR13oHaXrn4q4fE/Ha2+1cAns9lIc9/ppHYbrmv8URhDe7JmM0RRP09YpgojNmlBTTUNns5urlzxKf9JmSEoKf89g==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by PH7PR12MB5594.namprd12.prod.outlook.com (2603:10b6:510:134::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 15:48:43 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%4]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 15:48:43 +0000
From: Zi Yan <ziy@nvidia.com>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, kernel-team@meta.com,
 david@kernel.org, liam@infradead.org, vbabka@kernel.org, rppt@kernel.org,
 mhocko@suse.com, mingo@redhat.com, peterz@infradead.org,
 juri.lelli@redhat.com, vincent.guittot@linaro.org, dietmar.eggemann@arm.com,
 rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de,
 vschneid@redhat.com, kprateek.nayak@amd.com, baolin.wang@linux.alibaba.com,
 nico.pache@linux.dev, ryan.roberts@arm.com, dev.jain@arm.com,
 baohua@kernel.org, lance.yang@linux.dev, usama.arif@linux.dev,
 kas@kernel.org, akpm@linux-foundation.org, joshua.hahnjy@gmail.com,
 rakie.kim@sk.com, ying.huang@linux.alibaba.com, matthew.brost@intel.com,
 byungchul@sk.com, apopple@nvidia.com, ljs@kernel.org, surenb@google.com,
 shakeel.butt@linux.dev, pfalcato@suse.de, jannh@google.com,
 shy828301@gmail.com, hannes@cmpxchg.org, yu.c.chen@intel.com,
 yujie.liu@intel.com, raghavendra.kt@amd.com, stable@vger.kernel.org,
 Bharata B Rao <bharata@amd.com>
Subject: Re: [PATCH v6 2/8] mm: allow shared folios to be promoted to a fast
 tier
Date: Fri, 11 Dec 2026 10:48:39 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <9E809DAA-D3E6-492B-8A7F-BBCBCFD0FE19@nvidia.com>
In-Reply-To: <20261210022805.3519876-3-gourry@gourry.net>
References: <20261210022805.3519876-1-gourry@gourry.net>
 <20261210022805.3519876-3-gourry@gourry.net>
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable
X-MS-Reactions: disallow
X-ClientProxiedBy: BN0PR08CA0004.namprd08.prod.outlook.com
 (2603:10b6:408:142::22) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|PH7PR12MB5594:EE_
X-MS-Office365-Filtering-Correlation-Id: 573e7a6c-1057-4e7b-2ef2-08df579e3baa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|7416014|23010399003|1800799024|11063799006|4143699003|3023799007|22082099003|10067099003|261028144727099003|18002099003|56012099006|261102123227099003|261022105027099003|261026140227099003|261021123027099003|261021121427099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	UYm22r6tTpn0xPeqKoP+IgOa1+a24B2NKXuuEY8mqmHSO29d5DUBQMOyZgMxEIQyV9yKrKq/rVWsTpkjGmiRzP1UtA6qmnCbbjjRgLIWPMA8N9wDxsNtzkwblGYEnV87RTMXWwouP5t2FBxmwwXN+DcP8oVX3maJMHlxZP5ewvugTGRKKF3UtbdDh9PstRHKyWP91Uyg9EidPKxbE7FIQzYJhjxOknN1oPnvcIgq6A1PR3sdRj2bXjR9ddYl2JdgA4SYaXLZIx7fMT8XMT5kYQInm+mBpV15BNxLTYn+ax4psxtSz7D0UAmzJlKb7bQ5zShFh/jinBnj1xEjP9xJXkToHhG18jp8sMZPKv6c4fp86CATgNXZYNXYBN5HtwH6AhTOk8egpRXB9E+eLNJWSO78U1r9WzxtUsGQOHVOpPUipRJDS8oDHjTPKm3h0meNmn+bN3rzxdv265D1JE98IUa0LQGqDU6n+pH5vD26lUyzblV0I8u1Wzmi8+ftAsB9OfiCbAqas1NSbUoXYY5V14DPSSzEXk5Q8cx8waS5p4wv9HYyvNGIcYHzAu3hZ+fdmrClyUQAP1Y26UXVsSAMZfPJ4evM4jnpbYDdB9XzRGf9j9QmSh12R4gM/fEhI0hswNzIbZ0H+r+NEQKimZQBG4xfNm0tkx0npW9JBVVwxvQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(7416014)(23010399003)(1800799024)(11063799006)(4143699003)(3023799007)(22082099003)(10067099003)(261028144727099003)(18002099003)(56012099006)(261102123227099003)(261022105027099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?mUcn6mttCW9Oi8CqzLFXZfcN60O6j33DIWfiXgCfja0xxRktRrLtskDzy+oi?=
 =?us-ascii?Q?mL6Jpe5nSivnJ0v2Ds/0DSZYlZbZa3ihRsc5WhBjbocc5Q8U6fvqjqeIfS+D?=
 =?us-ascii?Q?/RC2rva0LX/egKnpYTxdKuuviEQIHb+8YSK9Y5pMdaWxAlHZ6hX0gaIVtU1S?=
 =?us-ascii?Q?Jn3CcRNb2tJo63jVXDRXyfzDm9RQy+hMR0KNQHyMO/TqgN8YVhIDXcAzEdf3?=
 =?us-ascii?Q?wKcVBPG3jFMYJfkM/oypg/ne1hiA4Qavs/mM1kAH6dF2GV4xanYH1sX2MQNW?=
 =?us-ascii?Q?If7IJpn7hlsMx7Bl+7AyCXg5j+it84PhHAJ0SsvCJxHPr0Dwv9NuyMcK3VSZ?=
 =?us-ascii?Q?oIhrFBMZBl3xkFMalyzbIzZsTewrgwqzmzmcheH2ArfyBlNn7lxAbBLXZRGU?=
 =?us-ascii?Q?6oBeIdXp3gYCFr+cQe1XvedUieuwA1Nei4QVexSELIpkdReuAaxb46iIBznh?=
 =?us-ascii?Q?5VzQXa0zkQ+9KNPZlJOQZNDMxThhuXxar2CEcM8RYhIQ3cWduq5Mqu9uq9TF?=
 =?us-ascii?Q?FWOArlOjjXZ1u3PUuIufCDvjpK+LyT+Xaaug7z6OYcwT7das3fG7J29z2XVQ?=
 =?us-ascii?Q?2sG57McdemPVB52OpmsLzMvbOZC4QbqTJEk7aZ6HZcXMqrvB2A5FAkIMztuD?=
 =?us-ascii?Q?pWvMbuNVMc4cxxROvJUetUzodJdEnuyA93hQyt7EcDGnm30MkyXTvb8ZPro6?=
 =?us-ascii?Q?xrdkqMjKr+GStXD+nG0IraX2raSq2VepNNLd5Pd7yAmNQMAwDNcuu42JkUNy?=
 =?us-ascii?Q?Fxr4FtLuwTMZer8keuNqNDHynFPz4LHVaD1I+R0qkpf3txHHcUbKMQ0R7+E5?=
 =?us-ascii?Q?dgrTQODK2FUtNwF7MDKnRYRt0nNturukwprNaeA4CTBkRIj7tT4QPDqL5l1b?=
 =?us-ascii?Q?d2w6uEqp0xca5LIFHep+iL+ODyCdITonzRxAxz6CS3v1y2cB92SiirpAY0WH?=
 =?us-ascii?Q?XkQG3+87QCxzVsinJkMDA9+VG7xgSDRgM5bggieS0/EbqiDdGhHZ9aI8NSUr?=
 =?us-ascii?Q?Dd9WqvADzEpqegpnePtR1BwSu07+Dfum9vTn1mzy1xSRnzHEROPHt1YpVBNj?=
 =?us-ascii?Q?8qH/RC+9yEOoOO7W5assoxRUr2FJJSsgxKb6Vafqf1wibj9lyU0z9i0ssCUc?=
 =?us-ascii?Q?g48mxUBUOZsX15y//XGRL88vN7mwB7J+5EbnOGCcvMqYxu8lZ4/L+ZL3fEdT?=
 =?us-ascii?Q?aENUdSq04rxF4/EJ22J2Nt200kXHF99wQdYtnD849SpoFXXEXrpkqNRhbXue?=
 =?us-ascii?Q?nOrI84+CafpKyVVIe1TCWcycXiYWMFWxbAwtC9KG1/8VGORs1A6cD7XgbMEL?=
 =?us-ascii?Q?UE+EdOiJFNKn6xS1Z82N0ALoHtBeqZcO6nccS0a3aqeuV9/K9r3MDBwAavaL?=
 =?us-ascii?Q?D8Mr0kNHzjZ3XAVPIus/YURnYQ2Zo+YxWh6no8OLBcyrL1qrGtjtLcXqnghq?=
 =?us-ascii?Q?oAtZNUyEm92ksoyWqqNyjUAVCme6YoCeKMvCy2rJiDrXZkOv6ylnWj7eqTAX?=
 =?us-ascii?Q?u9Zo/wheQazTXYfv/zd2J5UYNV3lHDPNDYmqTvrXlJ+HJhVWXN9nxZKnG3Mu?=
 =?us-ascii?Q?/pqqvn6dSKt4rE/9blDUzQCwjGBsgwKZT1pCov9Ho3FC9Vfs2TFi8Q7R60Tv?=
 =?us-ascii?Q?gYZrhoQALL9pGDRTkeumHc8xNWeBGrhcsLLYMaGKUEdmItGOy/clBoGYwBVV?=
 =?us-ascii?Q?hf+QVPkfL5LYkhvZ3YpoE3crLuJsQy4cBM9JFRl+nRrsi0SJ?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 573e7a6c-1057-4e7b-2ef2-08df579e3baa
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 15:48:43.0209
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dY/Zrc1i6CjCOnBB2+rTBVB0OUVaq937eEvGcFkrZ3oxuCUuD0V0nZaCe0DVL9mW
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB5594
X-Rspamd-Queue-Id: 59A621C000F
X-Stat-Signature: pwq3mw737rn8db98sf1g3uufcc9m7xet
X-Rspam-User:
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797004131-932251
X-HE-Meta: U2FsdGVkX1/OLDmEdQbqZOdQZL0dG5JTs3d6h0sDUK8VrLOBtHDoQPfa963F3Da1n4lmFE0ZQZK+qmugHyc+e5qBEc4dGNenDebpd0TWTkXl+mbfA9vhEoDxLmqYsiNM7G/B06xoG7b3duc2Aghvn4n32n+YibPtTnY22CR7d99LvGROiMdv3NrMZb22RkT5AzpDxEwtVhKMg62iiP5lSXQA4uNqY/jUTsi5BtiSR7Sdzk+YeBZ4rY36Wa0YXRfqEYgrMWX87kpdYH60JikPtkKfVAjMdk+Nzo7va8YdfQ4o68XVJlbWKHK4z2Pki/gSYCICrqLFkiBYkTOmN5wbeSgHRQ+z5clqMibpPoCITpTXADD0qW7TKAwgt761grkiA5NCT7O/JCmBZeRLxwVAYEdSC/dweSDA6bG11wgOk/yxJzE9J19HrTRYyWMgsEvg3CHMdMRJn9C5eDQTFDwRW05/+ImMGopWjT9zeRtAFrVf3GJeDfUsGhmwWKGTjUgZCa7Oen5OAO8qzE7UAsprNQTgiVLK548xA4S2YbeTvSbaPmKTxyeWLEs0mZa69Bau+ZpWmH3XklbuHEf97aFsXCkFEBOpTq9QxQltIn82c/ZZeiiHPCPULPm/KQq878ciVFvGq6lvvfvYOHgEf0YxllS4cXounHEg4Cs/A2AWYF67L9s3ROb52jfL34UZLE2ffIA3k6DJJs83k/4QUoSyR1Rl9YWmKurUZdnTHp5fsKhyR5FdIOHhYLmYy27AOOnoFvEFyqE0qOoKMUzMCP62qkrInYsDJQGskkRloFuFSJkY549s6JzrNfMPgZZ46rrHUt8HozS9L1FJxcLR0OURrMS7O0Tq5E40E1421eTyF9IT0tJtFtIFjHvXqtyh2ipOHD9NEyV3djWAJXifWQumNu3vrx9T7Y85v7qTpnAzWw+uOawm4lS4lh2IC0652nI5+YJwS/2VzcmUPuQweSo
 JJtgvtqk
 49FKMkXCpGmXVzL0jw4sVaPKSLOp2dUWES/H3UzclG/Pg0p7ymLWfoRbkt8sxqpkDT1LD4sufQNhVvULeGlGOnw6r+n/oyCQQe3UmurncANScGs1Wq7ufn+/+TCauIgFMDzU1438fn33zrz67vUuFBrmjv0X85ij797l4Fdq0anJxhAlOpZ6M2jMTsM2E/LFaYtAITAgQ0+oY/qK77U1Ic+jscg5+TmLM3fwXv3+e26uoUWnvOY7ECMiEvGGBroQXW2cf2A40PIFu9Ze4SxIVucFAq/nW3ymCQdF7XHpg8uvTbu1gyFHTxgG/fpJ6Lry2xh0FrWvTq3rR5ucMHh1Y8Hrlu1namVnPfW+JBNpDx0/6YgbwgcV6xDPHT6bpXMbHxJa9/9xCmerihG7/+p2KUgvlSDM6wgnKcSKTcJzxqODBU5Wgh8VrkFCysdAEVNnryDAht3Ix8zr8jdFNREwS0lmI2HrlNcmrvAxAhfUuuSncv7ZJkzBogbvUyjokfm8bVQ6tX0LQVOFqtbewFVor48AvncLP0YKoScbFFKq32ndC/1ftFCCLufIWmUUirx/TREWW3X1pSvuFfPr3ipcHdzSH6U49EqlCDQSM6HKOC7IFIBY/yUZ7ccWhkTKr8Z8e3mE3NCcrSkl8QGXbQcsUMGBez3TqwvOBonEfEFgtOV4ZJnO3wPxVh4A7STEIPPW8z4kRI3TgWJyKDoyvok1+iBkc05xdytiMRkG+J9uRNWtcZbKRzeNhaUkH+bJrRKog9BJwiv2R1IeaubFlc5RmYhU+B8tlTroW0raqrSiE/KM20496y2D+xw+2vaLzdUr2NIkEqVmb3TFPGDh8jEb4ecIfUEyRJ7jnV6VYIdZLcMtHnvyxUsZ/bMZWccVQk5Q89DgX
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 9 Dec 2026, at 21:27, Gregory Price (Meta) wrote:

> NUMA balancing rejects shared copy-on-write folios and executable
> file folios mapped by multiple processes to avoid east-west
> migration bouncing. These checks break promotion from slow memory.
>
> Allow such folios to participate when the folio being migrated is
> a low-tier folio and the destination is top-tier (south->north).
> This allows promotion, but prevents east-west or north->south
> migrations (north->south is handled by reclaim demotion).
>
> Keep the existing restrictions for ordinary placement and for
> migrations that are not slow-to-top-tier promotions.
>
> Rename folio_use_access_time() to folio_numab_promotable() so the name
> captures the combined memory-tiering and source-tier test. The helper
> retains its existing behavior.
>
> Fixes: c574bbe91703 ("NUMA balancing: optimize page placement for memor=
y tiering system")
> Cc: stable@vger.kernel.org
> Suggested-by: Zi Yan <ziy@nvidia.com>
> Link: https://lore.kernel.org/r/DLHS4KFPQ86I.1J4LN3352RI71@nvidia.com
> Acked-by: David Hildenbrand (Arm) <david@kernel.org>
> Reviewed-by: Bharata B Rao <bharata@amd.com>
> Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
> ---
>  include/linux/mm.h  |  5 +++--
>  kernel/sched/fair.c |  2 +-
>  mm/memory-tiers.c   |  9 ++++++---
>  mm/memory.c         |  2 +-
>  mm/mempolicy.c      | 11 ++++++++---
>  mm/migrate.c        | 13 +++++++++----
>  6 files changed, 28 insertions(+), 14 deletions(-)
>
LGTM. Thanks.

Reviewed-by: Zi Yan <ziy@nvidia.com>

Best Regards,
Yan, Zi

