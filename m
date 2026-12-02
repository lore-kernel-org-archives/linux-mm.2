Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 86D81606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 04:27:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=VglSbDnf
Received: by kanga.kvack.org (Postfix)
	id 6B6646B05C5; Tue,  1 Dec 2026 23:27:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 68DC16B05EC; Tue,  1 Dec 2026 23:27:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5A2F86B0622; Tue,  1 Dec 2026 23:27:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 260106B05C5
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 23:27:57 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 02FE3A01AC
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:27:55 +0000 (UTC)
X-FDA: 85497760152.24.44C0C60
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012051.outbound.protection.outlook.com [52.101.43.51])
	by imf30.hostedemail.com (Postfix) with ESMTP id ADFC880005
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:27:52 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=VglSbDnf;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf30.hostedemail.com: domain of apopple@nvidia.com designates 52.101.43.51 as permitted sender) smtp.mailfrom=apopple@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796185673;
	b=R3hMxv75fusfz+Fq8r6gejWuIIizi3K2dzqMRvxngLVxUqwkdlvuJIIDi5N6eVpippnsQ9
	cfQ+hqpi1Xb9MBuNu1SlLRkLWlaYvxx6Jrht3N+C1lIPxwCRHGnQBWVsri45Ecb+MOxGhz
	SzdST/GBm3v5aYM7rGh7oScw4yampVA=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796185673;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=45BkG5+1sfW5jqTqtxgWw78tBzDAE1fqwlD+BCrpLpk=;
	b=JzPclNktIGfXmv8ctH4RAOO2GqoRSuaRE1+HtO9dv0rdCmxl9MfIAxzgQD/8oY+iUlMhBC
	E5rR/eWHVBE+lRJw7loBI+05gkO5BRnENqsLcaQ+w0bSTcmUsKKYsdnNxjeESa3nXz3G9h
	ybyjGJJRj/JoH/8ZL5l4fkF++5QCqJI=
ARC-Authentication-Results: i=2;
	imf30.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=VglSbDnf;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf30.hostedemail.com: domain of apopple@nvidia.com designates 52.101.43.51 as permitted sender) smtp.mailfrom=apopple@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=S64C5YaEr+7F/60TQ07ZNVG+MMkzvaT+C6L2BYSEDNATOCVyjszKr7tWFo1qg3etlL89xo7iXBv6GtUAk8sCt1wlPD6/llANoReo8KpP1R8rZy1tz1Heq35GHi4NGpWcDOXK9bcBC0MimwWSZxnQT/ZNls4xKFzSow8MrAhLvZGWud03kR7NW6elnRYTGUgAabl7Iiv8x5E4pt8VnIIgFCjjepMKuV0jFEbGIvOd7s5vsVTUF/XMUlHXqEJs6SDlDNrXDNyFdZTkcytfh8PyCdMEcM37pZkBqhO3UBwToLal5bTSQs4ssh5Csz8ml6G3QJx6x4Kee5Qaz7P8RNgdQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=45BkG5+1sfW5jqTqtxgWw78tBzDAE1fqwlD+BCrpLpk=;
 b=E4Gauc/gXTdyMLNzACG0IkVrqDBQai2nDT0DI6kCIi0YXOHf1xRroMSBLQf/fk9AZc7AFZutdfVHFpcDEQQohXuwhvydg/nh0KuvrW7VsozYC10bmJA0/QMebiChMdmdhoE2oN781o0aoHfuY2Aes1tRO06YbtHZE7D84qZFATMYvdFgBWgZwVRzorAOiWL+QfanKZUhU087rC+BY7+8T0wYfgbwhSQU/hq4J7uEHLUVR0wR6zo/M6qtaUBBzC3Fcu8nfGtVGnzUlhjDMrzvAQiEkgBXvE0DuCYfuAVY8bCr/6Av25w69NM0iNE5eQgmhruldyXG4pCMcgBGMcxJFA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=45BkG5+1sfW5jqTqtxgWw78tBzDAE1fqwlD+BCrpLpk=;
 b=VglSbDnfam5XOtpEAwNigFmDuubmHhIo4ihgqR6Qsa02UWUTeDr3/D196xAN/FMohyu4MfZomy7vnALOn1VGI7SG/DF12+CCgpjX1P2x5R0N0s33vIY0GbAr54JDfTyl4aYk8mdLURg0A+zPUddHP/C7M7IL/Wt5QvrAgIZ9j0fouCVXmp4rR1SZsWXMlN1J/cYM+K/ohmGih3mlRFvHm+187unpEutfuVqUxn5jqRI3A2a8pOb6CvAZbzT5gwopUw3kB9FdnUvkNRaFCLWju5mCAk1mpVVt/je5S6Td82NPShHedrD/j1suY5sw7yCMeFnbwsl/M+gxWRNfSVOiaQ==
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14) by CHBPR12MB435029.namprd12.prod.outlook.com
 (2603:10b6:610:33e::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Wed, 2 Dec
 2026 04:27:46 +0000
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777]) by SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 04:27:46 +0000
Date: Wed, 2 Dec 2026 15:27:41 +1100
From: Alistair Popple <apopple@nvidia.com>
To: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Nitin Gote <nitin.r.gote@intel.com>, intel-xe@lists.freedesktop.org, 
	Stanislav Kinsburskii <skinsburskii@gmail.com>, Leon Romanovsky <leon@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Matthew Brost <matthew.brost@intel.com>, 
	Thomas Hellstrom <thomas.hellstrom@linux.intel.com>, linux-mm@kvack.org, dri-devel@lists.freedesktop.org
Subject: Re: [PATCH] mm/hmm: fix premature -EBUSY in
 hmm_range_fault_unlocked_timeout()
Message-ID: <aw-dmlDp5pPdoMeT@nvdebian.thelocal>
References: <20261130143148.2164561-2-nitin.r.gote@intel.com>
 <20261201140715.GG1856591@ziepe.ca>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201140715.GG1856591@ziepe.ca>
X-ClientProxiedBy: SY5P282CA0078.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:201::18) To SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA3PR12MB598757:EE_|CHBPR12MB435029:EE_
X-MS-Office365-Filtering-Correlation-Id: a365a722-750a-4ae9-1392-08df502c9d5d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|366016|1800799024|23010399003|5023799004|4143699003|11063799006|261009223027099003|18002099003|22082099003|261021121427099003|10067099003|56012099006|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261102123227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	gX8mvTI2XIiG/VeMaglkaL5IQdMLwp9FCQenh3KolLz/GfqvuAR9+Aj/pPeqLLGX4fsGXZq3ks5x2v7NFQ1Av4KnAWLi0jZF1efZLN1qTYo0L1RMdTkzY9e4Oy2aojrfKs/gjih0P1PEwrXmBY6BjKQaIUfrFvaehGQB6el9gm3a/B91SqmI3ZHS3sA+jMPnWyuboTupEsEzgl6HL9rBXCmG5tj9T97Yz7lLkVL7FZVXyymMUCTbFDd2r3aIChM1VfsPJryewM3inKS66vOFGS8wUmBtz9MkSI/UAzbz9ZvxpDEBPw9Vko1q/D00RG/ZOL3K+FD9qBsoSuV7N48YNvJDmlVwUe5cMVcjuyUXGLKpeNCjdgXaDSw066SPzWG7qCc3Me8BlUOOVvVl5oiNFrD4oBJHkWBHS61Ub/6XZmjJkzpog+dPxZkNJtNwb8zQkq8kbJGxncGQRyRJWCqQ/UOGkHXwnsjMpfQFrKZgy7Ss59N9ntVuaeek5P9xazQlONgXHRKuU41nV9TjXAU77i128b9dEe3kQFL9NZhsRW3PI01nVQH7MpwS8MOkvkT2pJksyXi187yhhUuW7SPKh7SUUfDSDfCUcI1aUmrQo4qCZx7wCnqyeBV8Hpl8FL5AODqqRoa3oere5vA0vh/97S3XKs3ulJ7NE06jwGf8R9s=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR12MB598757.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(1800799024)(23010399003)(5023799004)(4143699003)(11063799006)(261009223027099003)(18002099003)(22082099003)(261021121427099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261102123227099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?hcIbFUaoWj1LbXlqQ7QWsBljvAUXl3BU60jokgE7DL3sfHpcZT2a29vfqSA9?=
 =?us-ascii?Q?N98L/unJGAL+4Uq0IomJivPieI2hooD3c7AhCUjuYLSnH5qYdNO3VnlTEPu4?=
 =?us-ascii?Q?oenTfSCPNPocmXrMFN56rxqhDgxUXtio6Xu3+jb7yzZAwjinyHrkuk/226Gf?=
 =?us-ascii?Q?U29LacF+4QZf9OfUY9OkSgXY8sgKBViAKyeiQZgdFUEOrm5DIDcSalfp4Nzh?=
 =?us-ascii?Q?YAP+FnQoAYhnSDv+g1auYN1Flb9KE0WQXE3cDhevGRFZr2UyxxB+FwObZmTX?=
 =?us-ascii?Q?5mouyC9dpOV4TXJJFYK+eRU6P8S9l+M289aaTQ6pg9qbdreMeEFFb+wawjAE?=
 =?us-ascii?Q?pBm8kj4fc0mPU5kd2riUEDB7IvydLfWedGsZA5UEk3VLmugt2I4Csq9bX6Q9?=
 =?us-ascii?Q?G2G2UKBXSnKVj7tplBT+cHt5nsUc5UfUPitw+sz9g465kNHbEOZejFUCzOJS?=
 =?us-ascii?Q?BmMdYIkpPqTlE6yEt8TdqSp4B2B5osvRt2aDphaVdXciT4atGMtEggY91MGy?=
 =?us-ascii?Q?DeNCXaSlW2Oj3GmJgAqbwP6OVOiUQwAA38vheYkOZkoDQ6LmuiaV5yBW94Uh?=
 =?us-ascii?Q?kf2Z84+Rk1+9EedwLtlSOLp+WJmIIusXtJzcHKbAg7NGGS2x4a7NyPtV+NUw?=
 =?us-ascii?Q?5kWg++ump92q1B3RkZA9UXa63jESBejT44/KufvgtSC+OwJbB43K3cv2OvZH?=
 =?us-ascii?Q?UiZHUzwrpyE//fMd04D3lgJoskzJxI3p7a58OY0siZdnsVFI+P0XTal/+r1k?=
 =?us-ascii?Q?fcxyUBTSglu3XB3DK9/q7y28yxgjXTTBO+oyo+gmbVT0tgJeZ4+QEn9BOxCz?=
 =?us-ascii?Q?e8SZVrEa9BP/NrqcOhY0zwU7nPK+gBBtFfxPWxTUp1wEZAVhdovBgwpLtXnO?=
 =?us-ascii?Q?+S946YfXu+AD1Ivx4kcVms6LflkQiV/b4sOS0y32m+d2BP4IYK49focvvoOO?=
 =?us-ascii?Q?BmEh2XDfyMdxO5bif8IXY/EGq2eMyvdqMQuyin4MxYKYEXG2U3gYU6974YBy?=
 =?us-ascii?Q?O2XnOcDF+4sOcp1sXP6+44Lul/Egx3DXIv8D7vEU62bx0CIWLYPj7AhrOhX7?=
 =?us-ascii?Q?uDOHb9LoynpTw7K7urJp1zmWi1pH9+7BxQny1o5uewwIYTzIHamhNtJhNw8P?=
 =?us-ascii?Q?D5claHW1mF+vfpLnvP1oFvnYKd81MR5jGeorP8RiZtrnGpRuPvIOElVFr7/v?=
 =?us-ascii?Q?PsIKx9SvRJ7UN3tWaOAwu2mIgSo0gxmWlal9M8cfEMMg1vQXsU4ifm4EN0Qs?=
 =?us-ascii?Q?Vf9eKayxW6x09PP6jr5qlPMsNu0BPIs4hXEI/IiyBEwW7RxxIwiHd4l+0CVM?=
 =?us-ascii?Q?fW0gmASq9EC0AjcE0i17bHlSy8ijkXSrnWwSFVd9dFhRn6ew1Qq+HMRrmVKs?=
 =?us-ascii?Q?q9LSWVjxahO5r6dTxmO6UUnvOwfojIskuZ/FUH+GG4trWHs/dEMk6KCBGCua?=
 =?us-ascii?Q?QCuiDdwRdgQaQ05xJNfxxuFoxqZs7Zgca9uj7C61lE94wGkyUtQ868IwGdlI?=
 =?us-ascii?Q?9m4ADz4ClS1th99lgdoxtGm+FrdKh6KHeAvX5KTYFdJLFxKNqUbR63EUh5K4?=
 =?us-ascii?Q?aMwUbLnzedzq5y0bn2qEJpfsZyYj4/07+yXaAchgo+iDC044/MqmacQ4RnJn?=
 =?us-ascii?Q?lij8vvjCxAl+PbcnQghxRAbOs4xaLHjzh4b5grUgaP2IXe/Q3ookzNC8c5Cv?=
 =?us-ascii?Q?K7nkXSQpj4HWf+nL7Ez6ZwOX0wUxYzIYJZMj13mXbfRWb+uXPnfCt5Xm4cRf?=
 =?us-ascii?Q?5vHaf9Bpvw=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a365a722-750a-4ae9-1392-08df502c9d5d
X-MS-Exchange-CrossTenant-AuthSource: SA3PR12MB598757.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 04:27:45.9511
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: p1AJNb6qd1avyJjeJXKGItbw3Rm14utpqfAQ7TJyHKB8vlm32LjkHKZvMq+mChiGMHEs+lzLGwRltZdqYljFBA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHBPR12MB435029
X-Rspam-User:
X-Rspamd-Queue-Id: ADFC880005
X-Stat-Signature: 1hg48c85dmkttit7w18xrrqewfnp4hkh
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796185672-466946
X-HE-Meta: U2FsdGVkX1/S7iNWlV+0OI3YrcO+8rKEV3zhLD/3M5CwLU2BFSmgavxyLRqhZgtX0ACg0Mj3DXdItISMCdtNaoRDnnedQLc/Be5UQnX9GNQRGpeD6f8ui2myDuUBDgQOYZoWBRWZmGgYlmBKb/zWQy9zqiK7pGGh+wpJJZ6YabDmrAzqL9A2wb5PQCxE8RkOyYyhNZMXS5sp6gidRzbzaCn/Y6D71VfOcPhqE94PmF/YuRJ7Bu0pirlFrDwQ+RbeJbIR/eJFVCLAoUJJfAMV1lQO909fzjAB23I+JKE9uzXx0ZaiIBHDcZtTsj7FMkuiKgINaESWU/d5V1BZNpdb63gwxmMS6H/fvha9hUk1sp3Mhqsg5fBxfE3bfbpPl5Hr+xVv92mAB4rb6nDgUWOCCfYHUPQgRy4qAroO9n49SM09vnzClrS+itUTDc0eUHEAlN5W4/APsUzs3jecXCsJIACYuuzR1fRx1j3RhQdhKsV2QmbYM4AWn4RIiOkzJJYef2sSWEYf/8BeIw4iAgixBXxGOjA3DR7QGHf+LBWMrB8qnQh0Sj/Jx+9mTnfozw+g7HDk37o7MCHngbBCpMJNz8Psqh7NEjvwfvhyNdV5QIbalG6QHpMCrk0g2p1OjiAAIRVb/47nYx6j85WNM6N6Uv/R57c9USjZDQqKyWcIzDPOkmM9l1mjnrmVvJ/y4Gnm5sV3qyszKr7lhaMaqubueBF7c8WOmw7uB9RRjbcVGZKgDVD3SooQhvf6Bk0s51HSrS0djUYuw9E+TP4ZiuIW/lCPHtiFE7R9rssLJU65ZePR3dv5oh5+yN1q4CKDODj8e67xaf/DU9lc2ZOhFI03mWi7X3semt7jfJwlv3omnyKP9dcfRsPm/dJm7OUwVEcpDC/+/ixLE3zWnb+MuYhxMKgvj4k1vIyLx1t/Vrenjh9u7BkfW2vCUp1H2J09bBegl9cxulQMiQLRd8pMmXy
 VtTS1N9n
 ugRF1AHqxARA3b0wTa7u5GlZTmCIbOoV2jXsgcN4dV8X7neq7jj4IcE8jXiVFarbALUgfFHSfOr5JYnlq5tihkTiUG6JMVPpoUWI4ObIU7bBPEpxDODMqCI2+zldyfc571mJZp1XkPJzvenenbdAzJGCpM00ek327Ki5bVAFO0IKe2fC9oUvgJYVp4PKxDEzBMCseB2O+uHa765z1KX7k0QyeUcVOXOXNtC+8nKE7QLqYCmX+VDVRQE8ocFM1wq+D6t5NBsVaQclT3W5/km8cH6qjLZFp+ICzBnMu0lSa8e3zjrx+bVloih1B70FDz6fZQDdx1Y6/nVRIj3GCsWeWAabww6ioOd+q1yfu+qF9LxUgPzCqhsW4WaIo4pg4kyq8i4lrRnYh+Nl+/lciG2+rG/0WsAU7MmvG4usVqFm3E73NYy6QfpfWI60JPVhNBV/ufdMSUbysm5VcHRDteIYBWqMDqoUtD1NtqlA7nA1/5TRgJzkrnUUSYqiJHiWyeikVEpfEIfjFJFNQr+VCAwBA0i0AkXeu+x9YsTDqd2gW299sVA1d4no0Y39nim/0FpJJ55qPwUkUiUd2+KCDgvKI1R1p5IotZHaO2NWZgKF5X/50UzHificV9MP7BqOnhb0nWlhE4f3tsGR72aNj/VD2SAUoq4anqOYLUzA9apRBuELKOzm8IM0jpJcDNGq55Vcwb8hh5DZO8wJwCIQxtBkLFPOlc+WoU4WJVy7dCxsdkLanIc7GoVmmomV6Z3dK8YmBkoGY2S7OoeZ1o4TqOjeQbmSgkV671QHPPCE/bIWe5ZbM6GO7dd5J2ZTF+Skp8L205BRGFMIV0e7lfBjwvS3omilUipKaeLX+1n5V4t/JUIV19G0gle2x2i4/uBQ2mfnwGK4fRF+fBlxlegU9KAqVrOsw6No2KVoavtc6sSxuKOi1+OOfpvxlg6SHqwDtls9AC/aN+zVDLXPHXLs3RwI+8GpbMNM/
 uDnoRl7Q
 JwWfRsq3r0gdgEsibhCm0WM1meb/nRoP+Y2z8dgQG+3mXbswH4I9kHM3hpg7tM/ewXgCmm5JZTxTkr4LvH8r1dy1zlDQYzP021Z9ZC1P8GE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-02 at 01:07 +1100, Jason Gunthorpe <jgg@ziepe.ca> wrote...
> On Mon, Nov 30, 2026 at 08:01:49PM +0530, Nitin Gote wrote:
> > hmm_range_fault_unlocked_timeout() starts its retry deadline before
> > mmu_interval_read_begin() and mmap_read_lock_killable(), and checks it
> > before calling hmm_range_fault_locked(). Both calls can sleep for a
> > long time if another thread is invalidating or holds mmap_lock for
> > write. Today, if that sleep is longer than the timeout, we return
> > -EBUSY without even trying the fault, although nothing invalidated
> > our range.
> > 
> > The open-coded loops that the helper replaced only checked the
> > deadline after hmm_range_fault() had actually returned -EBUSY,
> > so lock waits never consumed the retry budget.
> > 
> > This is seen with igt@xe_exec_threads@threads-hang-*userptr-invalidate*:
> > one thread's mmap(MAP_FIXED) holds mmap_lock for write while the xe
> > notifier waits for a hung job to time out. Another thread repinning
> > its own userptr waits behind it for more than
> > HMM_RANGE_DEFAULT_TIMEOUT, and DRM_IOCTL_XE_EXEC fails with -EBUSY:
> > 
> >   xe/xe_ioctl-CRITICAL: Failed assertion: __xe_exec(fd, exec) == 0
> >   xe/xe_ioctl-CRITICAL: error: -16 != 0
> > 
> > Keep the retry timeout, but check it only when hmm_range_fault_locked()
> > returns -EBUSY with mmap_lock still held, i.e. on a real invalidation
> > collision. This restores the behaviour callers had before the
> > conversion, and keeps the deadline reset when a fault drops mmap_lock.
> > 
> > Assisted-by: LLM

I don't think these are required anymore but I guess Andrew will remove it.
Otherwise seems reasonable:

Reviewed-by: Alistair Popple <apopple@nvidia.com>

> > Closes: https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9096
> > Fixes: 121170831228 ("mm/hmm: add hmm_range_fault_unlocked_timeout() for mmap lock-drop support")
> > Cc: Stanislav Kinsburskii <skinsburskii@gmail.com>
> > Cc: Jason Gunthorpe <jgg@ziepe.ca>
> > Cc: Leon Romanovsky <leon@kernel.org>
> > Cc: Andrew Morton <akpm@linux-foundation.org>
> > Cc: Matthew Brost <matthew.brost@intel.com>
> > Cc: Thomas Hellstrom <thomas.hellstrom@linux.intel.com>
> > Cc: linux-mm@kvack.org
> > Cc: dri-devel@lists.freedesktop.org
> > Signed-off-by: Nitin Gote <nitin.r.gote@intel.com>
> > ---
> >  mm/hmm.c | 12 ++++++------
> >  1 file changed, 6 insertions(+), 6 deletions(-)
> 
> Reviewed-by: Jason Gunthorpe <jgg@nvidia.com>
> 
> Jason
> 

