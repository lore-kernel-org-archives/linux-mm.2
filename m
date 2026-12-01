Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E4142606A32E
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 15:06:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=SlhqFMKk
Received: by kanga.kvack.org (Postfix)
	id ECAD06B05E6; Tue,  1 Dec 2026 10:06:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E7B366B05E7; Tue,  1 Dec 2026 10:06:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D427A6B05E8; Tue,  1 Dec 2026 10:06:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9C4D16B05E6
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:06:26 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 299131C48AA
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:06:26 +0000 (UTC)
X-FDA: 85495740372.10.E89B233
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012051.outbound.protection.outlook.com [40.107.200.51])
	by imf16.hostedemail.com (Postfix) with ESMTP id 2FB12180006
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:06:23 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=SlhqFMKk;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf16.hostedemail.com: domain of ziy@nvidia.com designates 40.107.200.51 as permitted sender) smtp.mailfrom=ziy@nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796137583;
	b=Sp/eK39/QKgh8gllTJTRdE6A1nu+liEjJmF4sYQ9zxUs09SfJEWTDyTP/WED+yABiat10p
	XetE25LPNlyATsdGW9uK4rhX5M18Mj0jHTEWD+elvMCk0QS5ViKoy+/sPQx60vKctVt4Z7
	eOOlhNiBLG038EuXdAUS7nk/bq2Q1/U=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796137583;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xUdCEoXO1GHs9R1HkH1+3VedJmswNcQfgfAGxzcnfzs=;
	b=qV0tsI2a+JyBdzXDoeS/xGAdObpMv+Z5SWtFL3RDXmFkQMSFffklhFe81wsVR6Wx4E/I3z
	4pwCc9YZWotHJtJv0W3jREssop9tVf3AWlEL72g1QC8HTghWHzxfvXGOhCnX70dtoM/gky
	S3BJwZ0GUCYbSw0T6tmoFPeva/Wcmjk=
ARC-Authentication-Results: i=2;
	imf16.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=SlhqFMKk;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf16.hostedemail.com: domain of ziy@nvidia.com designates 40.107.200.51 as permitted sender) smtp.mailfrom=ziy@nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uupZmY0gffuaDy/BHs706S9HHjyB7NnNF2xX9N0gDtC1lzQfQK+8mhINFqwmXfp7rEG2NFk0a3ZxHfnzle3r5B6uDIrhrJkd+TC/Ncp0Jd1bCnu2D9tijjtdDAkABHQogXGrmqEWz/QvLr6Ug70l/qNdS28sAX66TM3ZoHN/vkp4YpDYCPTlODQHBNeCXtU+0hrUGNq8ROBpcZC5SAQRvbKqlDHC9Kckdu22Ksj1TYYwtjZ3bx588PzGv5W9WY88OE7mf0g32VltHxkZaxqgB3XB3+PV+0kVeTl44CCNfnxio2ytaYvepYGcFrNDjYAHsUkzEh978AD/90r3egFRoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xUdCEoXO1GHs9R1HkH1+3VedJmswNcQfgfAGxzcnfzs=;
 b=snTwr1r1OF2svtr2KHWWmV3GMFrk6u99BTWbtNzmRuQmF9n2xtP7DHGHeymMzS3N6/znvUb7LlfkxDcbwtao0O1MbWYWBbikeNXvJvbOPCvbOlkRg0AbdpoXeKfwS6dTtMB5sSPnXmB7OWhxNjZJEt4IghI4uM55FVJXzOYjmuUXG4AYSwqTbbhWkzgXTfJjI01F8vR9vDAvgoiY3PZ0NHYk97vI/So3tH9fIk0ODZUAwsf2mfjvkiCGnXw+fsSnzdS3R3nsZks7EK1q2UKrwq6K+lBBkOqbMdFLNEXGso5j+7q9VIT+CaQaX7qBH3BxCqnO+r1oWzzNnFmR02dBhg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xUdCEoXO1GHs9R1HkH1+3VedJmswNcQfgfAGxzcnfzs=;
 b=SlhqFMKkdF+hmes3MfAW627wSl8OnzaqMUs46RSCDu3tmFzFvFxHQZ/SeVycUJjxCOloZxVAW7SDutAEsEGrrVJCx5E8TJW5hQeJRw8yfYFgYK8cs6UOJ25kWxjvrg0I5yKmwNGN12/bFxOsEuuauJ8Y6gjw+Cj3y6dNhm4AoRH1FcrMOaJfQ/xxOwG6EwlndVIvXGH5lqVlUkml76vUadcd8DrDtOSTwV+rPFOzeuxgHT8u/r18RjinLJUPfkCxStJaG/plGP9tgWeIDHDbXmpQkv2kYa8I+lMMEkvumXkqY0qa799XQJmxHq7r6eNhUFoOOKIcpa/uJZPlSPRRTg==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by DS0PR12MB8018.namprd12.prod.outlook.com (2603:10b6:8:149::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 15:06:14 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 15:06:14 +0000
From: Zi Yan <ziy@nvidia.com>
To: Alexander Gordeev <agordeev@linux.ibm.com>
Cc: David Hildenbrand <david@kernel.org>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>, Kyle Zeng <kylebot@openai.com>,
 Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>, John Hubbard <jhubbard@nvidia.com>,
 Peter Xu <peterx@redhat.com>, linux-s390@vger.kernel.org,
 Jason Gunthorpe <jgg@ziepe.ca>
Subject: Re: [PATCH for 7.4-rc2+ 4/7] s390/mm: always clear
 _SEGMENT_ENTRY_READ in pmdp_invalidate()
Date: Tue, 01 Dec 2026 10:06:11 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <6FC6CDE1-3A57-4546-8C1C-6E68352D3499@nvidia.com>
In-Reply-To: <ecaafbe5-f02f-4dba-8200-c66c26e5710c-agordeev@linux.ibm.com>
References: <20261015-anon_vma_uaf_fix-v1-0-7b977303b42b@nvidia.com>
 <20261015-anon_vma_uaf_fix-v1-4-7b977303b42b@nvidia.com>
 <0dcaca2f-7669-4b20-9204-68ed13d77ffb-agordeev@linux.ibm.com>
 <6EB52D7C-F253-4698-9A4C-B649E87AC603@nvidia.com>
 <ecaafbe5-f02f-4dba-8200-c66c26e5710c-agordeev@linux.ibm.com>
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable
X-MS-Reactions: disallow
X-ClientProxiedBy: BN9PR03CA0567.namprd03.prod.outlook.com
 (2603:10b6:408:138::32) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|DS0PR12MB8018:EE_
X-MS-Office365-Filtering-Correlation-Id: 0b47da32-1c65-465f-3661-08df4fbca460
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|7416014|376014|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261021123027099003|261022105027099003|261021121427099003|261009223027099003|18002099003|22082099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	yhV2r/vY+4UVz4G2IOy56OubyBDbvEsgue7R8LQX/0EdDP8gw+HiD72Qm24mmhisfzEr2ivS87qssjNN4zVjpkI566SUMTkvmAK5sLZQc9Op9wnCYSWQfcwQ73gWrAiAzKWrMl+z0bLq0nRnc9R02P2vs0sSMzgD+76ipbUZq+j5Hy1sdcUXbcPLtdzsIINJUcLITiyVrACeihlFjlaxDzK2ArDhiy2neWCzG11ZpQG5bwAq6PtNG9nXaclptrurgTW9inoZPdsbO4zQB2gZJV/FX5LIw+Sp0qa8QlomJ+sN2+eOVuCb7omCVaonJbFcjR27fMgW7otWYcy+jJ7xRqgILwb6QLmmnLQJ7s4/ZeZknWklS9Ztf+25sguRuw+EBK9fh6DWYAi9h58RX0ObT9Okd/7Njp18QGCVU/J71JVD7bOTj+MJjXregunzxY4Opn35kgwB/TEhnJvIMZ1btuQodksNzZRO8ruWB+gypGv25xcDMiIkjOC6wJaXC/cjLpjh1eZeGjCWavI+FhwyCGb+YwqAmgoH3LNBA6yru59r+YUS/S2Qxs2xQadxz+U5LsCqDCJXS2yNe5KAAcztOLieBmUK0qBwcS6bmV1bxWRaOVshP/isULBNCcJXi/799jY7OkrQK0TDQPte3YBKrSXwE4FoKPkVvd/DaDZzIgA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021123027099003)(261022105027099003)(261021121427099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?FMf++OBa2Df80OwslJdUHTwC4RuntLTcxY9+iVOFBWJ28fwHwwivGnZgDJIU?=
 =?us-ascii?Q?QDfihbfQViHIbjhyQL7u3QedlPhSvpyrMe7Tmtwva0kj7dWhnmNFgFOgtze3?=
 =?us-ascii?Q?m1LRv3X2XPNKTrhrs6EtoUq8/NjYcSxmxJ7B8fZHmb11mCIxk7zBWadmnVQX?=
 =?us-ascii?Q?IiRDVW6Jvmhb37Ys7YNPcUmtCMbctHs8jscfH48rPWPnsaXXrnTbRlUgjNsz?=
 =?us-ascii?Q?EI3togm3M8KKRUYMHXh6I8/VJQkA5TCgWqV4kZLoUlZsEnxnkY5EOgGS2o2j?=
 =?us-ascii?Q?aHaYT3GMR5eOlQkL4mpnYSc5j4hCSf8fabRPhXzgszYWxvH+GmLefyPOlf4l?=
 =?us-ascii?Q?7mRHSw2ICTLloGRLy2YQli1OIbk3iT7Kjso+rhAMPLQ05c/R0KsQES/k0XNL?=
 =?us-ascii?Q?6T51+vuvus45WzgfPSkgEd4S9epr/L1jnRh4Ia6jNCx/ti/fDbSOxpacyhuH?=
 =?us-ascii?Q?9J8qKmD6Bjw2FqrmgYLVoZotJdqwPtM6T1RBTpkBB2b4YlPAyMKOdTTPHdBC?=
 =?us-ascii?Q?Dr87gISlU4wB7nbFSNWZybz1bv5RdkQOmCuJfLGzPbMGVx0Ajsxj6wOAWHnt?=
 =?us-ascii?Q?5ShCK9r9eqiYtRw3PtVshj5Zi1Rn8gAMRDyCmvv5z+DU5K9RY5KkswBZE8H0?=
 =?us-ascii?Q?zdZatMddA1RGGnDmHPdz/5tVv7rVsWj9TV2A1Dq0QG3QUkK7C8qKf16KvlDt?=
 =?us-ascii?Q?W/Pcxo9+6Eh/bin0qREOzI4RqfcR5Q/c4uWuUnYEKs/rxlDrY13eGMwtO9cZ?=
 =?us-ascii?Q?9k03SkGkLzFZWkioEHfqaKxS9nYH3Ai1EAFwG+jY2TN2KDNOJDrkkBWMkYq+?=
 =?us-ascii?Q?NwEj+7Q0xjJjJvgYMTc23zpSe5gdxokl9i+2UiPRcy8FDaSF8wm4xWWmvIcH?=
 =?us-ascii?Q?DL//brJTcP4Dejzbym0IabJLqNzZs+7r5gsrRoNJqLJJXhuHjFr+w1eC6q+/?=
 =?us-ascii?Q?T4GXTV9xQmtzsBebGEPpuq/i/CdCsGHARMnyOOaMoeEsuXHN8fa3J5d0FiS4?=
 =?us-ascii?Q?2ZhBQFVD0qpFPWJU6kAdYmUb9CUD+crU7/dIUnK4waUhT9VhBJA3GVWEuVAv?=
 =?us-ascii?Q?2V6Po8ADWB9euXXLr57BnYZt1UBHmuVFP8gE7tGXpS3kRScD+oJ3FllUivMb?=
 =?us-ascii?Q?SYBHQtyJLCuU88mcdFcvqqIX/5wBryqeMjqH0DFK8o9uVuk8iYmMbpiouQW/?=
 =?us-ascii?Q?X0em9M0I6OKYy+bpL/Gw1jNbwk5uevEgrnXgOwf6bSsB9rEad1EYz4SqVVaL?=
 =?us-ascii?Q?Fp9G/Tm1dssjqpldTYhQvN3XowCEwdNyVby1MHcAWNO3WAAdDj6DUcjrqEiR?=
 =?us-ascii?Q?wQPUFIsJ2RaUs7TKIw2zXRX8Rw4FJtnp0Tsnjp2GcfFjbGcixleefU3176yg?=
 =?us-ascii?Q?CEno+D8Whm9TnHymxjtBs1b4SARLt3jlVUISNTJyBllZblQZqNWSc9MLpA+m?=
 =?us-ascii?Q?SxCTGDIrG/wIteqdO1yleudHk3zupUqW5hedfgJI12Tq1qkbRzBXIBMElObN?=
 =?us-ascii?Q?z9Zziw+1ilNZqL8bw1humqtkyceoKylMgW6hln7uJ/Nkg4QGWles6UMfjcYg?=
 =?us-ascii?Q?Yd17Llbq9pg6430GycNQ7d5w6NNjIC2jdACGLjrQ1fczGr/fABEqEHEBMWdg?=
 =?us-ascii?Q?MHODo0esRnh79LtR34ccdgwUrWBvH/7SY+Ou1skeJXXHfvuwf9sKxFAOp+12?=
 =?us-ascii?Q?zgEElQpcKwOXtT5D42SoRm7vECD4gEfXcPGsQxW8ctsw/aUR/59D6TA1eBrp?=
 =?us-ascii?Q?zyVMH71ekQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0b47da32-1c65-465f-3661-08df4fbca460
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 15:06:14.1688
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZSodNrm2RV64Gn4OzsagoTKzaQaVXmo8QVeoZN29APgcOzDycWz65/11AjCMlAL5
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8018
X-Stat-Signature: i6u8bpi6ya6maq3u8od4o69mhmrsweon
X-Rspamd-Queue-Id: 2FB12180006
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796137583-247343
X-HE-Meta: U2FsdGVkX18pZKeyHG+XkoTHdHm6vLtLbTqtGkf1TABEI7G12vW1jwmQERwx73k7DC9mMRpR5pk9CrDQrVc1VzbwWbqWTiEpDwyaV+HWfSdBjn7LVXTnL09VhAwR0L42hkNCQ47whyyD6W2Tj6wbw+5T85nAXWjuRJXHDFBP5W7TGq0EUxc2t6G4Kvqrtod3N/RMLqaJU+5TcBx8hvxOjwDk3lg508CnamTFnCooAhtpdvnBF0bZXuN5VcDqHI4GikG/a9Gy1ySBKXgQ5JQODfw9G+UKuTUbqN7rzOPpYgG1HhIAA9mxm49JHgLiMhe3lQp6TNyRydiy3VoWiIadRfwz6N/GTvLp70UFFXhLplf3L/FF/xTP6YoWNYEPSsWPjLZk45LltD5HU8uOunMGzYkzg71ZHlRpTrEw3aDL0KPY3RTWbG8H1h6tTTjr8v3J2pCS3hNyfFceRya2GkAiINqkcysp/HiYHBC4DSk4qCZzxJ+fLiqtHrdPKkSQNxEMaNGSiBG0QpEV+HXmjbq6n6+aqHJSdBidH1e85kpf359oKLutnL4zse+D9XS+e49mWkfa02avtE/tZ0ulLcdW11ovMFBVJCx6SHA4eMFzd+zvjcXroa5KjRZ1xvxA4ubHCUTu7ySrMAFWcFxnEY6tk4Ac563fPT+fxmphGqp8k54A53Xz3RQ+hQhSboV49HuOJts9V7Eed99SbFSpQtE/YKHduSg/5gPYrDanPBitdzTT/sVpeQQxwzETB2XJPXxE0i8LM6TCRYOLIeDn23f7v6NUcUlzWIIT9l2nmqmg0Hg1KDRLe/UGZpWpmOMrYxcxhzzsfPOQfHUj75y39YXMILJSdX87mAF8mV79iwJC8cdYn3tSsb1Q1GacvCpGc8NiIpBOSEyAfZvJGDn8OSNYvcM1LIiMHMVTua0T5OPfloE4Sn2uAaawpr/bCzxqbgoMyEhea1rjrhjkEIxDn1i
 B5ggFy9q
 iHLgGjikFmxvPxPWGD35ZoMzBcLaBOfHhLKOd1fSVSRpvwo+n9L8pJAhfUomIhBmaHByl7mfUBvp2GoHxGaAhTqXXHvBlSn740Lnisbbxq693gezx66vYUfu4UkyT3+nOm4hkNO2ZC9k4x4JILM+zhCNe7usU6B2JhNC4ywAILJ+Wso5dCLlULq+2v0NU90PJ6omL12z3Je0HMLlV7/Ger4F4eMaftQhkLeFH6FzPs1bTH+KRlYHtzdWHY8U4XyEyZhaGvJmyRO++nmNo+sWYhSeAa/E+yTBcN2Te3n2321Cd3xwVdCo/LednebQ0aGdc77dJ8SMpDlqiX4ShKQ6blMiYWjNJwOIRYEtBKW7u5qC/RtCcQqh+LPPwclfexUPqrM8gELt2y1wrwrv7pT7ld8rvCW0V2AGFucLx5DF+4GrT6AGcExkWVt3q3PIsAiDIdKOyCe9O41IruiJPcxK1a4xpNQpjyOQ/x+zunopNLjkymk2TAUGnASCXaCh8rbI4DP9bX6f/8q+Z6i8YLah9IBMOrgC9x6VCclqkLPq2xXpfk50kMHJ1+hBGDMDN+rsSlrFuDlzHYSrQJoSdDbbSWtrfKUps8E7z1m56kwPbOFfeTtsDUU0jYoHdOoR6fOSWNFkxtYy60FKRSPG4Wr0ML6JZ164w9iHGltoW0dBrHVd3BRBy8p4eChb9jwzK6hFlEtVWJy1ACr7/IMnjnaTettNfVdjvf3IRe7xjOP/w2k2aWTe4h0bH1Iz8rx/b+jma2DBR
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 1 Dec 2026, at 4:20, Alexander Gordeev wrote:

> On Mon, Nov 30, 2026 at 11:06:11PM -0500, Zi Yan wrote:
>> On 16 Nov 2026, at 3:06, Alexander Gordeev wrote:
>>
>>> On Thu, Oct 15, 2026 at 02:13:04PM -0400, Zi Yan wrote:
>>>> pmdp_invalidate() sets _SEGMENT_ENTRY_INVALID, but on s390 that bit
>>>> alone also marks an old (not young) PMD, which is still a valid mapp=
ing
>>>> that GUP-fast follows. Without CONFIG_PAGE_TABLE_CHECK, an invalidat=
ed
>>>> PMD is therefore not pmd_protnone(), so GUP-fast can grab a referenc=
e on
>>>> the folio and, as the PMD value doesn't change until the caller
>>>> finishes, the recheck after taking the reference passes too.
>>>
>>> I do not quite get how where pmd_young() (or whatever) participates i=
n
>>> the scenarios you described. If you meant something else, then the
>>> wording is rather confusing.
>>>
>>> In my reading it is the notion of pmd_protnone() decisive for GUP, no=
t
>>> old/young.
>>
>> How about:
>>
>> pmdp_invalidate() sets _SEGMENT_ENTRY_INVALID, but that bit alone does=

>> not make the entry pmd_protnone(). Also clear the _SEGMENT_ENTRY_READ
>> bit to achieve it, so that GUP-fast can no longer grab a reference on =
the
>> folio mapped by the invalidated pmd.
>>
>> Code can invalidate a PMD and then based on folio refcount decides
>> whether it may drop the mapping. That relies on GUP-fast backing off
>> from an invalidated PMD, as it does on x86, arm64, and powerpc.
>> For example, lazyfree THP discard is about to use pmdp_invalidate() to=

>> prevent GUP-fast before dropping a lazyfree folio.
>>
>>
>>
>>>
>>>> Code that invalidates a PMD and then decides, from the folio refcoun=
t,
>>>> whether it may drop the mapping relies on GUP-fast backing off from =
an
>>>> invalidated PMD, like it does from a cleared one. x86, arm64 and pow=
erpc
>>>> already make GUP-fast reject invalidated PMDs.
>>>
>>> Why the code change itself looks fine, I would love the commit messag=
e
>>> to provide bit more details.
>>
>> See the second paragraph above.
>>
>>>
>>>> With CONFIG_PAGE_TABLE_CHECK, pmdp_invalidate() already clears
>>>> _SEGMENT_ENTRY_READ, which makes the entry pmd_protnone(), so GUP-fa=
st
>>>> does not follow it. Do that unconditionally. As noted in commit
>>>> 7b4dde5e40ad6 ("s390/pgtable: Add s390 support for page table check"=
),
>>>> an invalidated PMD that is pmd_protnone() is fine for the remaining
>>>> pmd_protnone() users, which run under the page table lock or are
>>>> lockless walkers that should not follow it anyway.
>>>>
>>>> Assisted-by: LLM
>>>> Signed-off-by: Zi Yan <ziy@nvidia.com>
>>>> To: Alexander Gordeev <agordeev@linux.ibm.com>
>>>> To: Gerald Schaefer <gerald.schaefer@linux.ibm.com>
>>>> To: Heiko Carstens <hca@linux.ibm.com>
>>>> To: Vasily Gorbik <gor@linux.ibm.com>
>>>> Cc: Christian Borntraeger <borntraeger@linux.ibm.com>
>>>> Cc: Sven Schnelle <svens@linux.ibm.com>
>>>> Cc: Jason Gunthorpe <jgg@nvidia.com>
>>>> Cc: John Hubbard <jhubbard@nvidia.com>
>>>> Cc: Peter Xu <peterx@redhat.com>
>>>> Cc: linux-s390@vger.kernel.org
>>>> Cc: linux-kernel@vger.kernel.org
>>>> ---
>>>>  arch/s390/include/asm/pgtable.h | 8 ++++++--
>>>>  1 file changed, 6 insertions(+), 2 deletions(-)
>>>>
>>>> diff --git a/arch/s390/include/asm/pgtable.h b/arch/s390/include/asm=
/pgtable.h
>>>> index 2d5c2ab06de98..fe1ba746203ab 100644
>>>> --- a/arch/s390/include/asm/pgtable.h
>>>> +++ b/arch/s390/include/asm/pgtable.h
>>>> @@ -1781,10 +1781,14 @@ static inline pmd_t pmdp_invalidate(struct v=
m_area_struct *vma,
>>>>  	pmd_t pmd =3D *pmdp;
>>>>
>>>>  	VM_WARN_ON_ONCE(!pmd_present(pmd));
>>>> +	/*
>>>> +	 * _SEGMENT_ENTRY_INVALID alone also marks an old (not young) entr=
y,
>>>> +	 * which lockless walkers like GUP-fast may follow. Clear
>>>> +	 * _SEGMENT_ENTRY_READ too, so the invalidated entry is pmd_protno=
ne()
>>>> +	 * and is not followed, and page table check does not count it.
>>>> +	 */
>>>
>>> Could you please remove this comment in favour of more descriptive
>>> commit message?
>>
>> How about putting the comment below right above clear_pmd_bit()?
>> If you still does not like it, I can remove it.
>
> No worries, please ignore this request.
> I am going to pick this patch for in a couple of days.
> I will adjust the commit message.

Thanks. What is the plan for upstreaming this? 7.4-rcX or 7.5-rcX?
I would like to keep track of it for V2, since Patch 6 and 7 depend
on it. In addition, I will need to convert 3 more places in V2 to
use pmdp_invalidate(), so V2 will take a while.

>
>> Clearing _SEGMENT_ENTRY_READ makes the invalidated entry pmd_protnone(=
),
>> so GUP-fast rejects it.
>>>
>>>>  	pmd =3D set_pmd_bit(pmd, __pgprot(_SEGMENT_ENTRY_INVALID));
>>>> -#ifdef CONFIG_PAGE_TABLE_CHECK
>>>>  	pmd =3D clear_pmd_bit(pmd, __pgprot(_SEGMENT_ENTRY_READ));
>>>> -#endif
>>>>  	page_table_check_pmd_set(vma->vm_mm, addr, pmdp, pmd);
>>>>  	pmd =3D pmdp_xchg_direct(vma->vm_mm, addr, pmdp, pmd);
>>>>  	return pmd;
>>>
>>> Thanks!
>
> Thank you!
>
>> Best Regards,
>> Yan, Zi


Best Regards,
Yan, Zi

