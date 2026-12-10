Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 02609606A33F
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 07:37:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=RBA2C7be
Received: by kanga.kvack.org (Postfix)
	id D37496B0729; Thu, 10 Dec 2026 02:37:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CC1226B072B; Thu, 10 Dec 2026 02:37:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B61A86B072C; Thu, 10 Dec 2026 02:37:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 818476B0729
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:37:24 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 0827C140336
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:37:24 +0000 (UTC)
X-FDA: 85527268008.15.DDBA987
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013023.outbound.protection.outlook.com [40.107.201.23])
	by imf10.hostedemail.com (Postfix) with ESMTP id 23B17C000C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:37:20 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=RBA2C7be;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf10.hostedemail.com: domain of arighi@nvidia.com designates 40.107.201.23 as permitted sender) smtp.mailfrom=arighi@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796888241;
	b=lx+CwSwUHgo0zHs1G/4bpM7DN1HcXchWK26JYQXKC8ytwqLQIOfjl2aCTjjwQ8YCGsgxor
	H5EkMXoTNIXMHhlCpSw44/Lk3K7oAU7mcAMk4R7LKqAgQgU9g95MY++S+67IqxAvufsN9j
	x/r+6roO5c253eY4Y6HJRde3zu9zivo=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796888241;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Xb4BHxjnRyPMKRVu1zj5hYZ0eW85gPFYWByvkW3nHII=;
	b=Ncl98oRKRGR6A2Ku6WD6kVIa/yjC0+fBJYBWDGviE5xi3dKv+eZJMQ99p+aoR+HX5m0ZnW
	GBXdtjAcISBIxl2JfmBKDjKMX1lCBqyJpDT2+A2NGJKwmdEbotpZsmoDbl56/bdKsobpf3
	SSuVZbBBN6ceas36QwWMDMjb4Z60QfI=
ARC-Authentication-Results: i=2;
	imf10.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=RBA2C7be;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf10.hostedemail.com: domain of arighi@nvidia.com designates 40.107.201.23 as permitted sender) smtp.mailfrom=arighi@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZJz+w/EkfJUWS7uQFQlboRVLPQmRQusXAd9ecA3BxbgQ/RZUDr6j3+AugMX1De9Vq3sE4EgF34jzD89tPYrkrnAETQbRPYkTsmvz6jKhNgAWrJsXlLZoklxOVy/uAFrHy+U0Iim1JGBPW4q5L24iDxY5K8sFvm1SnlAkhjYwgdzOSi7NdYsPlmw4OEOJAVlRYbw0J1muxCkSEBTQLighCvEclOu16KhmFs+d8vFKDzlkX+QSqQS6Rt+rEMLHaWR0cWaV50q9ZrbrII5RgsIcAYw7mgWHYmCPeR/Apt6j20+/Zu9ojTdV3LHNAS4Fab77ZuswqTHorDoe+Mg6pswk9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Xb4BHxjnRyPMKRVu1zj5hYZ0eW85gPFYWByvkW3nHII=;
 b=b4mZjcp4cpD68A1qL0TFhXWshUoIJV4HeEbx2z3HKRhGMcA0fq7TcfRVrVhQQJwil26faMFDDkmzosrxvKkM+b+UQKFGtCbvwr34Ug13dpImdB5cVvDeUq0X3cj6yy/pYPlPKVLqhdd69g9nVwiu7A11mfw8bHN/RES/OnAXiL87Ckfi7CIBJS0mLGMa5khMflFCBRXgl+TSouaCR7HBMyuCm6AbhycVSdv6swe4og1OJv5unLvHz7msKLfjhs+fG1UR7iZRW1z6sfuSHUKl0tUoGoz/rqHXyFKIgwDapYNWjjQ2mMiLk8JPfCzilzcjuv8hlQsp1W8Uc4z5pGBgaw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Xb4BHxjnRyPMKRVu1zj5hYZ0eW85gPFYWByvkW3nHII=;
 b=RBA2C7beYAWbyOYeFqhMqW7MWnY9ZVIsy9oKytoQprO0sAXv+xM1fv3iD81BEz71+yAkLaiwXupUcr0FWjeznGxteZuvKeR66NSjYfcNtD/l0tcfnfkve/7aXpZ8ahehuwGKjTguOQW1HfHHuJczGU4kS6sdlRWYNxsIPpwm7rjjikK7WkWNppR2DEpM71ycz7bhRpotGqXI+a8WpSa66uyvf4UCiIqTA27zi73WZJW5MGsGcuNbZGi0GU1np/B6WasFyryqLncXCAxARRnhdatDCJTUgM7NKJ/y32JIEft0/a2jlapekZvg9D2p3gmapfPfxYWTlDCrSDYLHzGSKA==
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by MW4PR12MB7285.namprd12.prod.outlook.com (2603:10b6:303:22e::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 07:37:15 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%5]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 07:37:15 +0000
Date: Thu, 10 Dec 2026 08:37:05 +0100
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
Message-ID: <axpWoaMu4f2TbPHV@gpd4>
References: <20261119160430.1113397-1-arighi@nvidia.com>
 <179519202192.412063.10960263756664574511.b4-reply@b4>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179519202192.412063.10960263756664574511.b4-reply@b4>
X-ClientProxiedBy: MI3PEPF00004EA5.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:298:1::45b) To BL1PR12MB5174.namprd12.prod.outlook.com
 (2603:10b6:208:31c::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL1PR12MB5174:EE_|MW4PR12MB7285:EE_
X-MS-Office365-Filtering-Correlation-Id: 690138c3-b71d-40e5-e8ec-08df56906991
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|1800799024|23010399003|366016|376014|4143699003|56012099006|11063799006|18002099003|22082099003|261026140227099003|10067099003|261102123227099003|261026121527099003|261028144727099003|261009223027099003|261022105027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	AjdD1VlUq26nwxlkpqmX0OlpiVdbQ0U0h9L/j58Da2mvjkR+uxvIPs3eUClc5xwLm7CpmWUg6VLAR4Me3laklUeTRMiWW2aV/FexqxaiXV+wnyH/OS6jOg5knnXnIh+dP9AtwupbakZ4Do16NU1vP6f5dg+VhnYRJp4k9Uu503pjAed3QJP6Pwpzd3+SliBZ+QQf9euqYnvHIWNF9UdPeG+obl/kGjoqT97Q9Khkccs/VM8W+8RbZpMK6BF/ViuVst8FeugQnNYpfCVUNxb0/SCG3Xf4TdMOpQ43C8TOhSJ2Rzp261p3pFbIBpnZxtQ4Mi/UL3nHfG7y1SZr0MdFR2GkNWfhmo+5AJiKv3m4hW41MBuy8As8Mf5nJ6xbfcpIwDttA9BUARTMIykf+U9h/NWRO/uiaU8Q9oLdLGlT7s0i2oYwT92wrL/ix+1E/H7glxrn2/cZWQ3GimrBs+Ydhk/4rGjUylmPMoTpPltm9lOc5CK43kuQawKMZ3aQmS4U+BR3nQKoap0Tn9lNxZRe37UdtUcVy6cA2mvvsKjyab/NWazwybn0g/kcZZbrhYLOh/MLFs0A2PLgX9NNgmm2M6XvOLhOT1Lxacx2vqFtBuMGh3hExQ3p3BXcaZwigjH8laC13EKIDh6fqz+8NwJEp60suAUKClF7fCm4KeLLklE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(1800799024)(23010399003)(366016)(376014)(4143699003)(56012099006)(11063799006)(18002099003)(22082099003)(261026140227099003)(10067099003)(261102123227099003)(261026121527099003)(261028144727099003)(261009223027099003)(261022105027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?otQN+gk731SSW3tWP+1zuFN1FU8SNBWTWzFn4ut1FB0PB83ni2xt4EfwYUPO?=
 =?us-ascii?Q?euBoXCkI4gaXcdCR8K5u9MEXTDr3oT9qw51GGccS6RvACEZISGq267R2Q9fo?=
 =?us-ascii?Q?tKiIRHlw1fIsVNtX7gP6d7oQ11UKTZ0eYAtmB0IwHomJLX6tUNxTIPBhr/tL?=
 =?us-ascii?Q?nMTVQztgCxCHbYTQR2T+wlKpJsYJ2M0Sfb+Ad9AoqqcHDEVvrRUhU99Idcpl?=
 =?us-ascii?Q?FLVkFeBfjpot9h5mcC7wfVqzygrnRLkxT+GVsvbYyX6oPJNxVPMduOp1awHb?=
 =?us-ascii?Q?JdGRANSty3CTxxnfBarxZT9jJ5TcAVR8mb1zuCy0xrlxHfoaX7o/f1vlChDZ?=
 =?us-ascii?Q?I2x8UKMfaZ6aq5b0wdSCJGQwZ+9uA9czms5XS/JDvQguVjQZYBW8+fPH/idR?=
 =?us-ascii?Q?SeeficTfoYi6VlXFKuiVRwLWat/6+Hecz7EXlu0cajYVTxc/BYg8axaD9HD8?=
 =?us-ascii?Q?Mku2umHWXq4/CLhfgezgaK2SDF37TbO3Vfh6mdU/rpIqYWbUhX7abtgYiBxY?=
 =?us-ascii?Q?QUrWU2UDw1XV1e5P1+JJ0AXXotTKfHukykrq2xUUAxY0erWfNEfFjch1mdfX?=
 =?us-ascii?Q?/Sv34XxnlwRhaF0jPuu6s3DJB0nRM9sPxk3SaDMWNbeUQKbdFXErF0hAIxVQ?=
 =?us-ascii?Q?odTVjvITKeZDjZjfIiCsXVxQlBYULnqw6wmYy0n5Qn5ejQ4AJFHL9lv1xBQV?=
 =?us-ascii?Q?V8GKUznETo0ofbUsE6rJfbVGtm/wJ7gHDQFbteUN31W3z75wYEcH3LgjaLne?=
 =?us-ascii?Q?hZtQj8TQYc0SKyAHzDjYlXP2oEO19TzXPbuo5eyLO7t18GT5dXnfhdRuvyYF?=
 =?us-ascii?Q?Aycsp4eEu/cod4Z2ZiQN3/wi5GWwIQLnvzG3S5K3PhRucgR0LZxN/qNBRlkQ?=
 =?us-ascii?Q?qRJDLv7MJLDqEx7ZpqVG7rXiVn+ZPN+lfx8Ri2VgupdgmHRc0O5ap3If4XqB?=
 =?us-ascii?Q?nKutAo8indsyg4u1I4+w4e3j99vV4vsSD+vFp9ke4KRVI1NMu97G+S7sudRC?=
 =?us-ascii?Q?bsLooFZ9J44jN9waEAdGofUbDLu+Zzl8Iq2qMSw3Di4DF97yIQ4vG8+WPx9B?=
 =?us-ascii?Q?KdwKI59ZS5sGzwrPG8UwfE3EmjBAw/gUiuRtahkE5tP3VcAAw+Ufnx0VLoGz?=
 =?us-ascii?Q?vjWg8gVwE0myGXHV80mukeYRLGQ0MFvWU5Q/0x9opQnT+fXYOAnOYQojkC1w?=
 =?us-ascii?Q?hrdVmWGNnKhrcJx56oVa+8KhoJUEsosWnRm8Lqf1wkn6STn7+sPLaj9fGx2P?=
 =?us-ascii?Q?D0J/v66oQfy2r1cRVRFWwpa2T+ZDaXWviIJVqsAhry3GlwlQtJGP2+9S0qNJ?=
 =?us-ascii?Q?93s4UvDCfLNibILyIskSKidabM3hqHTC4BVAHiUMD8ZODZQGBqb+HMlwQR6o?=
 =?us-ascii?Q?BdnP0bMaH/xLENpVWcRB3mLUxQYgQLqRAfdVRD09ZiIPT8xd1g598mWlTBCp?=
 =?us-ascii?Q?Ia7/6dc0+N6XJ5lFLMt3zUGeeDYoj9QVrx5V2zwCUN5I954P6121awSI7Ye1?=
 =?us-ascii?Q?nAK4OX+Fr6d+MXUh5j9nvMtopPZUybpZLk8s1iZUhNKc8a8lGlB4Ib8B2gAm?=
 =?us-ascii?Q?0RMxraXIeo/Mh9THoG3UXaIXV6+rl/Uh8D+/W+Azt4sCHdot/9sOKR8Wlck7?=
 =?us-ascii?Q?efJeSAeeVvapJIltOtesfJYVA04cmLXbI4LwPGr3O7d+/9vI+YaOlxp3J5bg?=
 =?us-ascii?Q?nOIBhIzFSiF5e3rd9E1SM7yCxWlPMP1Vi+wVE09yzezy5qiWdGDMZsGx/yDf?=
 =?us-ascii?Q?IDWR9INP+g=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 690138c3-b71d-40e5-e8ec-08df56906991
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 07:37:15.8612
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YsgpZych91oxQuZyaPH73mlXKmnJSJr4x1oT0+hMs/uNFKMosRimNo+wfqLPlx9zyS2s8Be3dRXe9W546JmL2g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB7285
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: ffmc6dbyixhrrai8owhcggo9jdq7s85z
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 23B17C000C
X-HE-Tag: 1796888240-461350
X-HE-Meta: U2FsdGVkX1/l9moCc2cw1v6qghqZqwFQEyn+UMYJI0SczdD6ySmwZqb+ZIO4pB7WR+eFC0gXU4hBVyU5TCeBKq1gPbv1+WrOQZStJSPBlrxZdOBXZtrEhYz4TDojwtU5DcAl7tNsp+u/LtSULA5uCurs0CGg1UuV4rarF01jGhsyK4dOjApcPcLqPbo1nLs+5BgTzCtjCpuHuYG8utFPVNgRiG+6wShJdvVqriJpIE3DpXFmK5kZyWxV1xM3+xD9OSsPODgUPaEubrLk6Gq0ndrLy3xBowFWV9JCds6HT+hpYYavzKKTdtmFbcUs246Ud286YhzjiubZwcU+YslLvr2aWQQi1XK//rP/lnf16RV3cekKBjp6McppZtkXAYZgY1RhaIjIQSeFA31oTfSQ79gYkAsxXYIOm357P+LNHtpJ/aEKueZAY6/12z2rdqjiJ30TfbIjxU9uuew9CT5LdHuR7TXLzGZ6Gez5sd3WqqKnECC7RPHJIuWmf3EyD/b5OKSxIZGC0M+cOSPRqII/R9hh+gCB9hpMwEsI4v4ev/+rv0JGL9n7D4B8XV8v1LztuewYiYBNRruxThY6qEVLvQ5taO6lqzJYze7vM93prFRV/lnezkU9byUS3UEmJqu41QqowuoFAaVj/EcSF23z8ekIPlyN0rsibGGRZBcv7XMennEoIqyf/+TupINr1jDTZUteQD8gLIJHLeQbAxf3zb8wFqdLzwISPccqxvNRUBks2yjm+FTn0xfw9XJ337xFTHRQuA5IUEea1ZExCDBhXKc+7TkldbksP6zzeKQt5xqwl7c2ItbiaiXshj6RkLMDLAToUTzMOOwqOfcSrPHIbzN3evrGO97XWvXlvQr910x3V5zmSM9Metvn0xaS7BD3Th9d6Lbxpq2aOSeaRP8teJy5E2B5eef072Q8ChZvtN/a5ZJoCY87kfvPRMfscwrVo4h5WNEjyq00/GKCD4N
 KzXfYWzt
 OZZYEUQiN7WclYkB8XzOZU+ceAE4NKE2kRvdkupp6HGK7OahghUq1/pPDsJbo4qnfzyTtw8/DqvYK61zdt9y6D0KmZhU65igIkXZdaSZ1ZensFvgMd4XRWaVGUTUKPB3rN66aqoW2G7rdQSToNzXfexDFLB9pgfhQv7Ky2Axy8te3/+yerk8e8x38QruRBPHsxAevwneXc36Oyfl9v2vft5lURKMlFbClU5mmX1vyD61o8zk1WQWz0IuSe1mzbAYAMix/HBtVpcPOqJqVOUaS2RXoS5bWybYjoIAlv2tSbLdMcFbT+PezRXtHYYBGypnhUU+83v1QR3AZDVTAS0z5GPW/oveCMhPJD/beEfokBCQcgtRiRsTFHN+Wltljg2DYjYUG8d9pGludIrVwn6E22LxGBz4q8mZMM3WBSTrM3uT0Z+9E1ik2CMkhBUZ6uE2cAO+9KZdqZyELLGHPNvXJfW3MDLWozFeESIb812PQjT0oICf6HtMpOmARJifY+M+7oozZSO9hsBjZiVUehqlfK/romIm8td60qkeOMVjEOHCAY7gKbwMIZqSujJ/2oCkAR+Rij/u0pCRefvdLBURdSIPlh5s6VD0GhM3bsaIA8AfvhnSRggHHyvTPfkNmkI/xFua6+LL/cYl5ndo9pWZ1ytH54LizntLx+C/OrviI5Wl4r4gWKefSYwGGdotFqpQxS9wK5lDwFflGVNYAufe4z6eerBpHmnrlEmpkV9BPkoihd0U2Lb+HeBnLc8e+zNN/eMrf9fpLCb6ClqiTskGoxfx8xS3hEtH0XOgcO1rPNGJTe0HwpOI+xQsY7T31/0sL22LHQrvGnnx+04ks/Re8rhjutepzpTjWxjEi
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Gregory,

On Fri, Nov 20, 2026 at 11:27:01AM -0500, Gregory Price (Meta) wrote:
> On 2026-11-19 17:04 +0100, Andrea Righi wrote:
> > +		nodemask = mempolicy_slab_nodemask(gfp | s->allocflags);
> > +		/* new slabs for the refill are allocated on the local node */
> 
> hm, is this true?  I think it prefers the local node, but with a null
> nodemask it would still fallback if memory is short.
> 
> Is that ok?

You're right, the comment is wrong. refill_objects() calls
new_slab(..., numa_mem_id()), which ends up in __alloc_frozen_pages()
with the local node as preferred and a NULL nodemask, so it falls back
to any node when the local one is short on memory.

And it's not just the comment, with the patch as is, a bound task can
skip usable remote partials and then get a fresh slab from that same
remote node anyway.

Would it make sense to change the order for MPOL_BIND tasks (with the
local node in the mask) instead of filtering the remote scan, i.e.:

 1) partial slabs from the local node
 2) a new slab on the local node (__GFP_THISNODE, no direct reclaim,
    allowed to fail, like alloc_pages_preferred_many() does)
 3) partial slabs from remote nodes
 4) a new slab with the normal fallback

This keeps objects local as long as the local node has free memory, and
never skips usable partials only to get a fresh remote slab or fail a
GFP_NOWAIT allocation. Everything else would keep the current behavior.

Whether this should be default for MPOL_BIND in general or only with
slab_strict_numa is the open question from Harry's reply, I'll follow
up there.

Thanks,
-Andrea

