Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 10135606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 14:39:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=licsF37/
Received: by kanga.kvack.org (Postfix)
	id 306856B086D; Thu, 10 Dec 2026 09:39:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2905A6B086F; Thu, 10 Dec 2026 09:39:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1575A6B0870; Thu, 10 Dec 2026 09:39:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9EB8C6B086D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:39:06 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 3F752140676
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:39:06 +0000 (UTC)
X-FDA: 85528330692.04.05E657C
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011043.outbound.protection.outlook.com [52.101.57.43])
	by imf01.hostedemail.com (Postfix) with ESMTP id 3F68140003
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:39:03 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b="licsF37/";
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf01.hostedemail.com: domain of arighi@nvidia.com designates 52.101.57.43 as permitted sender) smtp.mailfrom=arighi@nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796913543;
	b=TaKLFqgtHotCNp+9EZ6aIcBIAYL2a4T6pIJbGmE5bRhrdahGiP3huvtYNfZgb1Bj5GRtTG
	BZ1wcDdCsbVUgjJY9wPmwaNqhS60ShJHvc89TbLacS2WuzZtgb2etveRB7UQG/Y09OcXKr
	S0i81fdIKXKebCcQhcoPUZjOacVPMcA=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796913543;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EdeQI6lzmrbAhXzD1NLy3/BlGq2bGQXD3hdiwjfxzAY=;
	b=7zZF2xVP3rsNPZf+auGF26J67yj/MN0mM6F1w/qhWvar8S4g2m5DV3wHhfIS2nYRlgHKMq
	6RK4Ekee38LVV8Oi8+m5IU69FqzbT0NxJdHN1jKwLEdyQVFXAOfyz932HnJ52a25vQKtLf
	2mCjTkZT5IelZEb4jl7EILytT7MR0WM=
ARC-Authentication-Results: i=2;
	imf01.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b="licsF37/";
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf01.hostedemail.com: domain of arighi@nvidia.com designates 52.101.57.43 as permitted sender) smtp.mailfrom=arighi@nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QpQoyaGow4B2EZZ6BSIXKTg+m8HQMIUAFJryXUlqdQBky5klfGwmivYXSX2ldzjYtbDKUgWSt6SxUitHZ0EYjZyv8CV+oxp9f5RtG6c13u4ldxKPEqO5Wi3oo+oII4mSq26xx6CfH6kAsfwvCLhR6B0ePizQsSaFnVemSbwuiPgLY3OfiRm58Ef+WK53ptptTJW97HUxRrooPfYpy/Dn7b8kXLcNiAgOdG52lyRyZgut6AyflbN8JK+rr7cf88+CFpurK3Do19JNC5P1ZBEM4ju4PnY9q/Zt3FX+saEb8euKQuP8tb8ddjSS5LCGjm03+EjdbohKTkIg9OW5V0iAxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EdeQI6lzmrbAhXzD1NLy3/BlGq2bGQXD3hdiwjfxzAY=;
 b=CLE/c9pcVLCNbZmyo2ihKgyQ0pYXta7qFSuntcIG30KbF3b1faBgHQ/KIUq3mWB0jf9YBRcGwLZUXcupL1pTlUJwB9sMEsLvWMVJPCaZMJv8JIuigIIEdzpSzDHAUtJXZ6z1E5AHGn2a4iOg6lp7nVgPabVg/OCfm1vG/AShUHCEWonKimc3l/M8aIipBNHk6HeBMu45Jq5RTAYAeaNuzcXCsU+G/dPqEP1ySXq7M0SU86Yi24ANpbOkCN82XGukDILwj+ECxOQha/9SgSXJGlSZpo5SWDuZImCaQ+Gs4trSI9m2ehcl2ClUqSq602Di6yOFaz7SaIpM0NoyO/H4GA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EdeQI6lzmrbAhXzD1NLy3/BlGq2bGQXD3hdiwjfxzAY=;
 b=licsF37/Z1vjhhsB7oAsHdW0vLa0tSlvtZqMk+c3QDIINfx5U9nlPyY1zbt3Vc0UB+qhefUmgM5Z4tHcP5GXdMyd+9gUDCcFTpnrEoSUUNfns2E8hST9Uaxsu+tpSjSk83wX8I36lcZ1iyZXrhOhW7sJRct/gmpXv7jEamcozcMwSQLdZcc2k5bxGJb1rD2gY/bid7EiDI8la8YY+iLULCcUIrngVil6pJfqE/6ISlWmUakXETfr99XCJXuuC50+kIlFVTG2W6z60I4IhQ2lKMdEs/Xujl+PQUSwtkGwTz1RFISIvOXAQgwcDAJltWZHW37Hgkcth9XKzeCcIXN+Kg==
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by DM4PR12MB6134.namprd12.prod.outlook.com (2603:10b6:8:ad::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 14:38:58 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%5]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 14:38:57 +0000
Date: Thu, 10 Dec 2026 15:38:47 +0100
From: Andrea Righi <arighi@nvidia.com>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: Vlastimil Babka <vbabka@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>,
	Christoph Lameter <cl@gentwo.org>,
	David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>,
	Ying Huang <ying.huang@linux.alibaba.com>, Jan Kara <jack@suse.cz>,
	Quan Liu <qualiu@nvidia.com>, Lee Trager <ltrager@nvidia.com>,
	Seth Forshee <sforshee@nvidia.com>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] mm/slub: Respect MPOL_BIND when taking remote partial
 slabs
Message-ID: <axq5d65aEZqFoiWs@gpd4>
References: <20261119160430.1113397-1-arighi@nvidia.com>
 <179519202192.412063.10960263756664574511.b4-reply@b4>
 <axpWoaMu4f2TbPHV@gpd4>
 <179689504791.3270528.16745644462893659237.b4-reply@b4>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179689504791.3270528.16745644462893659237.b4-reply@b4>
X-ClientProxiedBy: FR4P281CA0207.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e5::16) To BL1PR12MB5174.namprd12.prod.outlook.com
 (2603:10b6:208:31c::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL1PR12MB5174:EE_|DM4PR12MB6134:EE_
X-MS-Office365-Filtering-Correlation-Id: d8078089-641f-4c8b-79bb-08df56cb5283
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|376014|23010399003|366016|22082099003|10067099003|18002099003|261102123227099003|56012099006|261022105027099003|261026140227099003|261028144727099003|261026121527099003|261009223027099003|261021121427099003|261021135927099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	0KTPqyihbdXb/MWsFjQPBjZFxm9iy31eHqiSJfeFHUmNOsEQCYJL9m8lt52m1vm3WHv/rBjivAzhp9XprgmNXhzrYO2DKCMX3XVPXlWdN+QrwOAwg2xX+2jcD9ha4bPHWrxsJhNsXdqVLPKYweQtOqEm7UvX0bD1jbr8z+RDJrLpT6sJbGzJuzXYSBXsENeATcBJ52nBqA2JR4me2ZxiO5wY2ZP/2VViDyEkKzOY0ZQikRGMqUe2BJIMQcXLpJIE2dysQ03gkUMs8LzfHsjHxExT0JNzmORqGgb4u+kFEnJc5cdc52T7Qzpv48l2lt2bS3EPVHrNIxBblnyfftKeFU1hDFRWQxNXmLqFm/VE7zyVwhynWXp22JmC7oiDqHZAN61tGN4wfZkS9ylc86ygscA8SgEdCNJQbe+/Vi+xefvrHfb27DoZ782JOz6yUGCpvVDmwpO7g2LbBWYUVBlr0eL7x5YEizAyX36LLTdhar+/E2XO4IKg3nAu/YIKGTMc9ikV/7qYou8bMt1i2dpcC8X8o73bdAix1i1YFOZoAXnxU4prafpvmKEf3s7b2aNsm+shLDcnBdly+rzHd/JsdZlsIduGYq2rNn2T2/PdfTv2BMQUjOhwahO/S2tN9cMPykFwxdYg0Vv+ODh+gEc4VVzWoor4YMveiKdKta2gQQc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(23010399003)(366016)(22082099003)(10067099003)(18002099003)(261102123227099003)(56012099006)(261022105027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261009223027099003)(261021121427099003)(261021135927099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?KtZrw3TSy92K1CBnJnAuaQ4eQJqluGP4sRuDBeiFEGl9njP52KgwvgRnvd80?=
 =?us-ascii?Q?4UWxQHickYxVccEOTbPAEJ2/wkGK5HJAmhXhkhpZBj+uXyKNGs1z5XDR97gY?=
 =?us-ascii?Q?cw5nC+8Ig6yqlGSFQ6yeCBsIbi0Y59s2N2b67yTd6zDPbpVq/QJ304GmONRo?=
 =?us-ascii?Q?jV9qa2hsbDgyxhHYJK0SM03a5MIAJqKz2dBprQsGhOP3JL5Du6YEpTNqmNWN?=
 =?us-ascii?Q?p/jQAzp7rTzy2gsltv0nvVWuusa4su06h2wiWmEMbz3hh6QQGSv8qWvgY7Gu?=
 =?us-ascii?Q?goEOLz4SfAeHYtaKW3gEPdKploaL3XQov+IeyKpZs4kKJl4I5RGAHdSt8Jic?=
 =?us-ascii?Q?IFqIzLnoMawnrFmnOoWixUzdFvwnptPwyYfzPXGVNRRalJjHJEYZLRgZahSO?=
 =?us-ascii?Q?NujDSY0KzctDpX8bTBFWaXDYlOPssStchZ2pp7ojaOWGY9cj7jS55T+4aHTr?=
 =?us-ascii?Q?su2xzFsHKLbUkDuXoB+/GUmjpQOkpVayT0gPkatOyYafIMnxP/f40ymhRZPl?=
 =?us-ascii?Q?4PV+OQparkHGq61SP0QVX1wrfEqbed9ah50JWLs4bvwdflF4gAErMZOa1JMZ?=
 =?us-ascii?Q?Fm4RfvvrU+yFNLVF7CM3Fya25QYXojA/fwVfa6nl9OILDMeqnuoorcNVDPSb?=
 =?us-ascii?Q?f89TitGh2hhAI4TIgXs75C2zY9GL+7hbbkKKWjqx5/ACP3LEeNH0mZrCZln5?=
 =?us-ascii?Q?3eajQiy8kN1ExgtWZI7frX3PbRH8BKf2v55JAkpdxFoQjEYLnH/7vndCtUfP?=
 =?us-ascii?Q?7gqvH38ehSLCtzJ8zI/u2OdfdhUpIWmM8wE/RHSdqJdHurgSugkaMu37aI2n?=
 =?us-ascii?Q?vk5lEdak3MKXn+IOEk+xd/bNZ9LATbmsOwRTd+DcXeA7qgoZ7u/rIEy7ghSX?=
 =?us-ascii?Q?sfOcuJAaqqseayAUt2KtDgdlGehgbyL7bU+fLItUOYUNYBiLjW9zRSgR6Kot?=
 =?us-ascii?Q?yI8lmRKokKJxjfJ4/4lbd90rZ7aHm8tPVStncNlQTCGRJHJwNtiIXUQINUyM?=
 =?us-ascii?Q?1NPWbVfTPWUVY8xvVCpbGa15MBJ9QcMNCiQlr3+Ivo/5vpMkzarz17m8MBSr?=
 =?us-ascii?Q?FYZjA+dZIRsXf8N8IRvxrCcf0ey912wzP+zBwfGeHbcRNXw2378SeQB5h2/5?=
 =?us-ascii?Q?SZ0dHb1bGKmsHJXHNEe/27B4yr3V1x0hORqq2JKxAg0Q6j3/ppEFd28bMJIf?=
 =?us-ascii?Q?ICzA9f8s6xMpv1wly9sE5rHp9pQSF5JORllgrLhEW6rsY+3WCmqMykHJYm4z?=
 =?us-ascii?Q?wwKt880d6YAgbBRh90BWacFDiWTd2Ia/oDj3WhSpmOzPEwWjytDg0LQrahie?=
 =?us-ascii?Q?SgPlqS9290uw1TlsbqoUBoCQuTUZhUpngM/MiTEuuiSCcrwPMPeeMmPMNVyH?=
 =?us-ascii?Q?PoilnfyaHngUNxy573jhPpVBm101dzN7eOuWAQnwweM2yVUyj4MpEpR0/+mE?=
 =?us-ascii?Q?XxAzjbEn9Wv+d/60J00hL1+1ky+AZ7nKWFvuRA0sNMG6d4l7yaD81OtMibr0?=
 =?us-ascii?Q?SEC8hOQkmVdv8zqGdIO6vTIZotxPVXiY2DBLjIZHdBxM1VcSG7oRmPVf38Tc?=
 =?us-ascii?Q?8kXm3ZQL2qeFCrhK/c1FCH7BsnINXJvNWrJHfBGT51+w8xoI31Rsh/MuS+NR?=
 =?us-ascii?Q?S3Onaosflb7HJflIv7dLXwTs/DtIisLpAJDHcA0OLGolWJMnmCRXo02GFBcz?=
 =?us-ascii?Q?kRnwSmnBcktGoRaEGmf/tZ8SkrKVu3CMvOIAwkqtstjcZ350sRaFWzRPDGVa?=
 =?us-ascii?Q?Y1mb57vAUA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d8078089-641f-4c8b-79bb-08df56cb5283
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 14:38:57.6686
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0jEa6n0eEbN5j8SBlttPLF3mdZ79jXS3zEK8bAHQd7E1ZP0NUmtNtq5R1leSS8jqcPPP3kAVZwjHvewKEJWZEQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6134
X-Stat-Signature: 5stxu9zy4ek4n5wy9wqzhguz4ypndmpf
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 3F68140003
X-Rspamd-Server: rspam07
X-HE-Tag: 1796913543-863403
X-HE-Meta: U2FsdGVkX1+JP1PDdFczUFrvnxuQFmQHg7Obnq6Jgto7hpg2JpC8p3MlrNcpEat9I1nPBd/wJ3iC2c1V0NNCP+IEsELsqChdohwZAXnPvyAMGu9b0HNwFRZ4ylWwYjZzY5cbcc2yfHqse1EggH0B7ceeb0hSsX7OyvChaSsItat3jUFJvwxZg4nMwRh0Z0QSubf4F6yicIsKxUbiPuqrZFUQW783dYtz6OAHlF9rLaqSolEdpRO1w14+Ed+K/1OaqaHbWR81a2BV32YGhfctVj+kfVReAwMfxc8DKc18dKzCube+Qcl1tDPWDbC1ZgOaf02w/sUZAC3dHxzyUqog+BPdT+dfRv5cXhl6YmfkpUDDunBldb8Fjwq1OUkqTcRAmffGG8hZ3gWGXnV6ryXefgezi3xHRvXXz8BuB7W5YcoKCaIfheXZYofxoF2HrkE/kbV/INqMx7nMBwqW2/7OKfTiE/tNoaHjygY5jAcZ7Qcf+sRMtMHhHHf/9bSXi429g1dvbDlCPSh7nrY8FIfNI5OJ+oFWTjmhvgysC/RcEEncUhLz2rexGJjK3CFiWTWOokbs5Fr0DWq0uttpqZRK5k94wowt+1Me9Y91LjGOdT4CckTxNnbhE6JXTIOlOrKnyDc32/caNuMe7fuA5j9VFZDSWwsHK8JkxUlNHq54vcKMmOeFm30S2mdc8zGkUEW0SfIXxZPjloOix3msnVvBH3irRn0+fFexNfOKDxpgXRHfXL32ZFOXLUj/8qc986Id0EwNtpMCbz8lVIbEs0ls9Bb0pkijlV+1Y3Ubj8fcEor5HNWd77Jem4r+aepuvAgIzUk0I6LtSRoFF9j1yn92DxfoLLqti5U6dnZNRJwudHuebB6nZcB7hzgmNztm9ESHx9gdEPcbHQju0Uu/ZyyUjV1ilplNJOJB0XCUeiYU677tyIlsOP3/45vz2ldEAny9LfVUQzEugzMCjWoQLMA
 +R/G4NKC
 8HbH0EBZe+J2UjeGYQ5+ETTgd3UQ3/8/ILgJbbIaPMXORROHgg660GOx4+ltPyJcR2xDAZhD3us/GIT811oSGXdOGvm1G68yCgAkRuMzu7NWUpEOiEQinzcrhMgm1wUuAJZ8W8r/cuM8150wAXw0qMy36K5QCMFbyJv+Uc2cdgsJlk6GPAfLbIH2lTAE1R8Ln8r501k0Z/SAA8XLDKKBa8rRBrwXxbGNj6zBMCv5Vm7i+D01idqh1Pxq8JX27vXLpa3iIHJoRiuqfZNXpo5Dv0g5IRXBha8Ew0YN/Jlncgz/yVDTX5BCzyrNIncc+GCl0bXiKEtufS4hxnMIfiDQSkBLOLCaFxPizRIt7ZBYaY7pq2K9DWfH8pm9CAWm7Wp4n6F+iTQgwWfVCFEWorweKHBepQhuKsrxKU+UmejGovoooFbsQwkscF0iGJCJS+eoObMF9xtcdydHx+9G8pzkJM+kDAEwhKlVsXH6MWjyYXSnrGRCRICqyJrCukC8d2TeJU4DpFaIM3v8IFFNkkZbMwwAxH3vA85bN/daHTm0CluPb7JKJatwb397PF0WkBEj2C1rmpYgZmVzkGk+GGO6rKUtiSOXtjbUSdSyWoOEdYgPNhorcLTBJIp+76H7KuGnrbpgoXr15IYl2rChHGO4TEcubZMsaAb0UDZX8Nup6S+hW9KqzaSlzf0FLD/o2ompZBtS6ufJK/g/tZ8XlwM0ETZJYP3hoaR5gg8eu1MVTawz6C+uJbFc1sQx78pHo+vekdnAlFOdO2/Ft1vLCl52L5gtmoFsOpA15QDqXxVocEfFEb6akaqnz783RZEodpUoifZ7/p4sPwHK5Linpdv5NuwHfCA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 04:30:47AM -0500, Gregory Price (Meta) wrote:
> On 2026-12-10 08:37 +0100, Andrea Righi wrote:
> > Hi Gregory,
> > 
> > On Fri, Nov 20, 2026 at 11:27:01AM -0500, Gregory Price (Meta) wrote:
> > > On 2026-11-19 17:04 +0100, Andrea Righi wrote:
> > > > +		nodemask = mempolicy_slab_nodemask(gfp | s->allocflags);
> > > > +		/* new slabs for the refill are allocated on the local node */
> > > 
> > > hm, is this true?  I think it prefers the local node, but with a null
> > > nodemask it would still fallback if memory is short.
> > > 
> > > Is that ok?
> > 
> > You're right, the comment is wrong. refill_objects() calls
> > new_slab(..., numa_mem_id()), which ends up in __alloc_frozen_pages()
> > with the local node as preferred and a NULL nodemask, so it falls back
> > to any node when the local one is short on memory.
> > 
> > And it's not just the comment, with the patch as is, a bound task can
> > skip usable remote partials and then get a fresh slab from that same
> > remote node anyway.
> > 
> > Would it make sense to change the order for MPOL_BIND tasks (with the
> > local node in the mask) instead of filtering the remote scan, i.e.:
> > 
> >  1) partial slabs from the local node
> >  2) a new slab on the local node (__GFP_THISNODE, no direct reclaim,
> >     allowed to fail, like alloc_pages_preferred_many() does)
> >  3) partial slabs from remote nodes
> >  4) a new slab with the normal fallback
> > 
> > This keeps objects local as long as the local node has free memory, and
> > never skips usable partials only to get a fresh remote slab or fail a
> > GFP_NOWAIT allocation. Everything else would keep the current behavior.
> > 
> > Whether this should be default for MPOL_BIND in general or only with
> > slab_strict_numa is the open question from Harry's reply, I'll follow
> > up there.
> > 
> 
> this all seems reasonable to me, but i sort of hate the interaction
> set_mempolicy() creates here.  At the very least we're externalizing
> fallback logic from the page allocator to now slub.

The ordering between partial slabs and new slabs can only be decided in
slub, since the page allocator doesn't know anything about partials. But
the "try the preferred nodes without reclaim, then fall back" part could
live in mempolicy.c, next to alloc_pages_preferred_many(), and slub
would just call it. That would keep the policy/fallback logic in one
place. Do you think this could be a reasonable compromise?

> 
> it's making me question whether the mempolicy is the right tool here
> or if it should be done through cpuset (or maybe home_node if local !=
> preferred).

I don't think cpuset can help here, with cgroup v2
cpuset_current_node_allowed() allows any node unless the allocation is
__GFP_HARDWALL, which GFP_KERNEL allocations are not (like the pipe
buffers in this case). The remote partial scan already checks
cpuset_zone_allowed(), but it never filters anything for these
allocations.

home_node is only set on VMA policies via set_mempolicy_home_node(), so
it doesn't apply to kernel allocations in task context.

Also, this was reported using numactl --membind, which is what most
users rely on to keep a workload local, so it'd be nice if that worked
for kernel objects too (when possible).

Thanks,
-Andrea

