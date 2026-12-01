Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2C2FC606A338
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 04:06:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cXEr2u4N
Received: by kanga.kvack.org (Postfix)
	id 328A86B05B1; Mon, 30 Nov 2026 23:06:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2D9276B05B2; Mon, 30 Nov 2026 23:06:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 17A976B05B3; Mon, 30 Nov 2026 23:06:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id DC5CD6B05B1
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 23:06:25 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 5AC64160D48
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:06:25 +0000 (UTC)
X-FDA: 85494077130.02.1396E0D
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010061.outbound.protection.outlook.com [52.101.46.61])
	by imf23.hostedemail.com (Postfix) with ESMTP id 5DF3C140003
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:06:22 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=cXEr2u4N;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf23.hostedemail.com: domain of ziy@nvidia.com designates 52.101.46.61 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796097982;
	b=1W6rSzWOWto1hZ4q6lWkXFKvifcnwmh4I/TBgXQ5jW/UgcMPFcJHv7qAMsTHFe0khsyQvY
	vy18EJbmvvmtPV+7t2/F7h8pXjk6ZYg8ZnDOdIvPqdihjuPMbtKNn0sQTsQfFsbmHw9PS3
	L8uZzyZtJjrCcragxcg5EesPTnH+8lQ=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796097982;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KLdYCg5UKkkZgtH0KA9zmFxp/9CIWDM+M/bbdTMHp80=;
	b=awbr0h464XTjWB2lkXHd15RqZNyGs72Ans+2vPOv8SitkbCzUVfSWvG5qPKE/nxEA3sjWS
	ygyTb3Vml4ft3knVJpZVwIhceeF1+a/JwqShFiavmkDLjHIZ1Qr6ytOz2yEHWqCKCxqKQm
	R/mkyMKdpYH3qj85UOy0cPp4YZ/RX2M=
ARC-Authentication-Results: i=2;
	imf23.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=cXEr2u4N;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf23.hostedemail.com: domain of ziy@nvidia.com designates 52.101.46.61 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bkcaut+xYYH8ws3a6gIj5YHLNXM/kd+ZeuXDIkY/uhWHnpaYdYS7HbG3RYWjflxOE0XyE93DjT14sCl/Lv2Skwo49Q0GiCWkjVpX8Q/bSsYKWmHdwgkGLwJO3F6D/o8GMX/bTvCJt3cgRYESAIdf93K9+cSj1/S3PkPju6riSTuBBkqtODBFfKyaJqoXK8WOg/hqy4kqDZUeMJsTZ59ESAUBgFFGYnAFfaseriiAVAA4oagFUXlrPHSGBoZytzikpBAau9XQWxh8is/eRdWXZBjqGA3RwSlxgW1U96CRroJ5bNWXN4a56ltqGHHlfFphm2sIfNJyhPm/K9y67HfFpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KLdYCg5UKkkZgtH0KA9zmFxp/9CIWDM+M/bbdTMHp80=;
 b=EreX/e6DaJZiHI0J/CW2kBwzJL1W96Y5TiOqFCN+cWtfiYkmOjyEd0SnUp0RBNchnO/7rO5Sf+EWqtmBcmDTjkeyU9Sp8y5xyAd1KlMQDB3NgHdnDit2h3vrIAusa83VRV46SDhNAJL3/Q+9I5p+CK8/+hvnBwr10SvSFDiHKnUVecs0psx81UTW/Fc5uM6rBT0m86GR/NxPziNitWDMNGSP5NUEZW+fsCS0+rKI+hAQlkjaeo3VojfLjMWXgcxTXVvr/7dGiZrhYNxLwx0QrIqcFbSz9TH5up9+SFtTFmqvIGgFLd4qUTatVCU49ba7BciFDRmrsDpY9S7snTHV4w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KLdYCg5UKkkZgtH0KA9zmFxp/9CIWDM+M/bbdTMHp80=;
 b=cXEr2u4NP2lVekSXJ+2oyKpXXU0xW+8ve9h0ysGql28wsI+PXolnJq3hlPhwBkTdat0bW14I6Fb8b0DvmpbN78qeb4sRxTnxwht1aEsnm+kU/jVkKWmJkHT/4JVqW/OsBi0o4Ynw2JCXPEnR+SL1WjTNTaLu/G3GqUHllKDivbIIVctyx9aZTRu+e9NTJz2nl3IUJUewyitiAFvw0dV9HSvkkZJp39iQsDtZJlyh46wvmUnupute5sv30sKyzlsUMifBXgS+HEi5S4WduAwu7to5NLXNda8kSM9bhIkl9nxEL2LGyl7nCH/E+ThXnhTCP/XsVyafdgTvqwcmBO5Zbw==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by DM4PR12MB6445.namprd12.prod.outlook.com (2603:10b6:8:bd::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Tue, 1 Dec 2026
 04:06:13 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 04:06:13 +0000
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
Date: Mon, 30 Nov 2026 23:06:11 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <6EB52D7C-F253-4698-9A4C-B649E87AC603@nvidia.com>
In-Reply-To: <0dcaca2f-7669-4b20-9204-68ed13d77ffb-agordeev@linux.ibm.com>
References: <20261015-anon_vma_uaf_fix-v1-0-7b977303b42b@nvidia.com>
 <20261015-anon_vma_uaf_fix-v1-4-7b977303b42b@nvidia.com>
 <0dcaca2f-7669-4b20-9204-68ed13d77ffb-agordeev@linux.ibm.com>
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable
X-MS-Reactions: disallow
X-ClientProxiedBy: BLAPR05CA0009.namprd05.prod.outlook.com
 (2603:10b6:208:36e::16) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|DM4PR12MB6445:EE_
X-MS-Office365-Filtering-Correlation-Id: 529485ab-c144-4c77-163e-08df4f6070a0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|7416014|23010399003|10067099003|4143699003|56012099006|261028144727099003|11063799006|261009223027099003|261021121427099003|261022105027099003|261021123027099003|261102123227099003|261026121527099003|261026140227099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	7ch3p0lHPRU2x9tSZVYQ/g62ozwfze21fCWFPLYGvSboHvxYZVfkHhlgTK8ncJZy9g08lgaPYNlTXTy5TxQ9isRfP6L4PVo1+lpZyyA1rGsjQQq2w0TYab6cSbSJwge+LnMBn2ziNihFL+YOxPXW08QByXXPSVhELGXSHYH647zKiarl1MpKCzRWzvJ81GN8jg0LBoZFmTt/fWNUcpFhdBdFP7qTnFYjpjLaYF1vTkeS9slVCvYP82KHtrA+cUy5ZMw9kcEcv+jrkhNpflXYMuxCww2yRdUvnIQS66O1v7HIEL1qsZfGp6nIph9BUszieK7dfoSm2N41mP6jLyx2WjCSowlpg/ilB30NClTJihEC9epcVaYsLa7h2gEFK3pB4VeSJf2VtqK/aaAbVsnxSUFxV1aKynzpMaMDqTD2zACAJPAk4S2+oOLaeSmlX2iMIS3loJk2vepiB4leyL58myR+DxV3GAs+Pm38AcxvcsRpCXsdamvk+7fgm4TJQXFHWg5SPY9s8xTOJcDISbtw3t0q5SZ+23ORfbdS8YzSsge8A5dsHQ1beXmEyQdE8+6aWG5EA4h0/rUuBq7qTOt4y/5Vp2LSLbE+t45HmzLOo9pOsWIV4hSrIX/bmpEcfCAeb8wG4IHvmr+iT0ms0tu3JLnc2B877kxMO7Lhn0nLHwE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(7416014)(23010399003)(10067099003)(4143699003)(56012099006)(261028144727099003)(11063799006)(261009223027099003)(261021121427099003)(261022105027099003)(261021123027099003)(261102123227099003)(261026121527099003)(261026140227099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?3tNfivU9WHoBnyEMM/adjSZ3P/7DR0grp1YGamdQndKlyxtIyVUzNAJKtm6h?=
 =?us-ascii?Q?+py8oCL/SIXjchHnhk6tvkRP/DgiXoa1evCeJXaV74UOhWqRU5CmxrEF7t6F?=
 =?us-ascii?Q?b5JM2f4Sl9vvWfaoypGcRoEtpBgA1G5d+AP9HlIoSsva9XWwOsjx6kWprto/?=
 =?us-ascii?Q?N5SQcsgfS/zgMphjFrIEoBuqR+IRZlkaQxQHjocjYZbQxGDdSphqCTfx39WK?=
 =?us-ascii?Q?h7lzxWAMrYCsQMeOzEw2fexO1TLRdDCKKTKVG8AI/xGnx99fnLqhiXx8sXww?=
 =?us-ascii?Q?tBmzVN5ovQ+6HpWI4dCZ4oRwsKdQFTLOnydG16qcIyHsjvbpKd5OqeUrX0BM?=
 =?us-ascii?Q?2o9ZyP2BSH3wwDz/9hvra28D0sQQz66X21ACa5aSfXghCGV/jwFWPwNSg8Il?=
 =?us-ascii?Q?rUaejXZsiq6cyBDJMXKKkxzRhIRGbofORs1LpBky69PUq/jN/LXcP87K087c?=
 =?us-ascii?Q?pLoKGpKvDu2ditk1N8JmRMTEZypWkXGKtC7Vv+KVEYhsGMrEwdb2ChKbQvn/?=
 =?us-ascii?Q?uqCO34/yQIDTs748VfESb1tV3xMcoVR8ASEWzVXi4LksNOtUJDvMa4wI5QEG?=
 =?us-ascii?Q?4gtufZyqmg+W2Qv8Zjy6PgHowVSsl5V8eg0NuxZN8REyxR3D8gutMNblwfNy?=
 =?us-ascii?Q?wPv4Nbfxg9R3jDj4cBfKqanZoNb315bSd7m7ZCEvapP9yS9QM9luDsA/RN4c?=
 =?us-ascii?Q?DBUI0VF9Dct4rd/fmB9CCtwT2nQEnY4Jnb9Nh6YEI+DyxVRnRMperQX9+Md+?=
 =?us-ascii?Q?c8y2mDycLFXniX0qM9BFxfX1rn83QLsx9YXPup48Ulq5vYdKqdTNTW1K5c1Q?=
 =?us-ascii?Q?TB5CxCeEsgMWqhEUDQogLCRC9Kzkv931cV+gPvpfOrJEcdiubJTFySOmFjG7?=
 =?us-ascii?Q?yUVdtJ1ouksebkZEFkNvMvJy1ESM4uuH4SuR1ApFRws4y2mK8adgvjnmertS?=
 =?us-ascii?Q?3lJJDyCUlQyDIp3p/m782r7u92m0zyqVY6WfkFMRg+Uq8Ui0mNQ6TJ6Q16Tj?=
 =?us-ascii?Q?fi0PX1im64UmsXxPydUNsbEyJ6oX9uU3qjQ1v/JqSjWnI8eCFZDK/ekxD/5/?=
 =?us-ascii?Q?VJS330rV9YnV5WiIxsu4krRGm1ZV2YSH2nLOJOVFQofVK+6zXrJQ31zGq4Bc?=
 =?us-ascii?Q?quWMeo+sL4E6Jc6+4ObRdSyYZIWaIs+T22cMVQXQCh20kGT7vOLWaRTz9Ko9?=
 =?us-ascii?Q?jmcwEBmAzWAb2uqhS6k/e6G8oov6hriPH6xeM6tzDxCFJ7q/QPR298xqk+Lp?=
 =?us-ascii?Q?iTjNiFIyGDYc6soDD74HZ6TnFp9bt8ukCoaX2J0Q8NXjpf6xFGfH1PJTaBa6?=
 =?us-ascii?Q?2szWGE/29AAtkti3ESX6ttZCfbVCh0YARIhmEndsALUeEf4gV69Pu4odK1Gh?=
 =?us-ascii?Q?VM/Tm8q34ylNxdh4ZWwsN6CD/Es5/gAS0iL0KitdDN2DpFTa8mQ6o9qZNCPk?=
 =?us-ascii?Q?f7b22GIJgZNu9CQO+bTVx3p+58JEKZsCKXrmk0YRsu2ZMf9bjFUgb/TTzwQ9?=
 =?us-ascii?Q?DnmJp6uwx0Y5PkqXVugUIoKqERBKTBPDwE3ZCxwnF340ZdIxCwgSLmhes5X0?=
 =?us-ascii?Q?+5uB6DNxWw9y2g46h6ecK4ov1GUzR7H0flIBHPoHfbOdUXZmyC7+sQCUf/f8?=
 =?us-ascii?Q?o0zpBHSEIwCWJpTtx/nA6diXmAFnP+XO52ihtg310JeVgewantyOMSYSNyb5?=
 =?us-ascii?Q?iwdyhaDL8ko1zKM6uN5sV6RFTeDqEy7ffzsIF1qeTP+ze+wBzP0qpy3SdSm3?=
 =?us-ascii?Q?/3Msz0XrvQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 529485ab-c144-4c77-163e-08df4f6070a0
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 04:06:13.6868
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: L3AV61y7pBT3VZKyPL5sw/2MpGrsJ/VNQ+fLrzJTSYWEYqpj/AO0rZ7o6kxTYMOE
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6445
X-Rspam-User:
X-Rspamd-Queue-Id: 5DF3C140003
X-Stat-Signature: 9bgjdyfxkrmkkumuqtifat1j8rmw8eos
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796097982-289755
X-HE-Meta: U2FsdGVkX19oCsfYzwm1qvjPV0vzmneYXeq045Pt0vITXsCv8uawxoptq4Ck/I0Yy6Rsg9KbsU5IAe8TK87nIlvKxydBkFt4QtUVm+iJtoZGrybq9fP2a7YOZW17+qtTwUaWASqBpH4kqtWSJd7MsOLLrPfIAVfPPeh7UCbiZ6ELhxMZqNy7wXnZkZ+Lu58HIwe7WdzqceB8Lg1N3BkUQMPqoM4BvrXXUB1gfbuBNVMfVS28GAuKOPk+AZL6RghxnB7epafULU6Ys6tyf9FvE3XI5lDhLBuckoCkis1q7zFkhuap3XgPyDUWgLnILmVJkSFc9VLJSIyfHHA9pBFzMxukhSyuQOy/uyWgArQtBAX/mkFNGfp/qjC3BgovOtr6sRegRy/LP5Y4DrN66oZAubPtQVp2f8/IyEQM90CiQfRkQB8Jjm34HS4NoHpKkBV6mFwlZ57wjK0gizU92Qi8HUISzBFj2nAUaPnTiPpiCx260947DDv90OKrkNU1xhuHDn+II+HsAjVtPDcK+zDxlzxj8Q+k6rIZH4YZluNIkGHGmMovWI5KeSwabcQu7cTRig70z5poEAvMv+aKKmy4oliWsIRltJeXDy4Vb7tGGxL1Dgz537SSlGLykFMfHp42XgpJxW0GGmVZ9AFjCLyTa/HKett/MR1QZYDLhHaltL7boiaQaglN3V0hWacnJk1JCtWTVScqEWz9hIOx/sQEYNjucxTv55W3b6iOAskVpcZuiYLrl8AbvG6j+tEWJGn+9kY8j0wKApHPwNia0sWKTvWi91plSxxmcxn5Q03kAlECfScctELq61PKEsZaL7a89BmuTcAhj3Z8faGzubrhXeWicPtuS00MEBA0tzv9e1zFMjt3l5fHW70L70JV2sWjKpBTeBf2ulu+93P9bn9QqQ/NWtwHglgPiauT1OEkh9lNBOCwT76E7Zt/i4x9BIqBEUusY4K8UqrbStJiFQL
 Y0gSiB6P
 s2yPfziDRBJBVkk9L6rce38S/oNC1pw3Q9Mn6epsjv/1zxzOn+7FtPxEc69dnYuPzbM8ovxmUoE8hh+Vi2ksxmZuLvroUdqP1s4hiMfLPl96nDlA3fbFnL74StrU1WnUX9WAg1eYD2eEJq9VmaulhxsonFwRT6EZqyRGP63pdVHDZ4B1OhZUcK90/xWSuSJEGV/TtN6n4eF+257Kfrs+W9X4nIppVO85vpF+S5WjClYOhua8F78LBM6HRKmwxxVJ5oun5YF6YXKT3GYTMdRqhfvnkCCsbQPQ4hrS9PKyFm/zjuOU3hbDDqsOeDJ+xPYF4i6krNmgc6iUVV5m8nbQ8BWcEzLFzqXlEruRQKXZwuNGqKk85Tb1T08S1ffY6nanwt2ZcotYURHo2ZGQUtADXID2o7oBqzWqcO1MNtilqnUrWJoDDRCLlSKGK5cEyViiZff+5lCgn43UYjKtlOCJE9MlJd8P+oiY2+2WAZAA9/vz/7o/Hn5tIoTBOSSpQBUiVL0id9YC/A/vir5lJmPEiteUEg4lLsQy68Ujph6iPpZiOMpE5edC/BMknZ4qp0DAs3kjKrjcfk5PKKzBXkKO+bZ25c5L5NVR7OiFvJ3kermt5OyPBFRRZ6c0MsLdt376BThLgSHXzM4Qdikk+v4AK5wbUsgi1hlTQFpqJpGxuM3WI8sELuZG6ueInzhTyVBr2LbxyCPjyi83+EIAXP/Qn5x7LsPdVO1SByCXNMk1ZWmPamCQoDU+mtWo47gJynxrJIYbQ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 16 Nov 2026, at 3:06, Alexander Gordeev wrote:

> On Thu, Oct 15, 2026 at 02:13:04PM -0400, Zi Yan wrote:
>> pmdp_invalidate() sets _SEGMENT_ENTRY_INVALID, but on s390 that bit
>> alone also marks an old (not young) PMD, which is still a valid mappin=
g
>> that GUP-fast follows. Without CONFIG_PAGE_TABLE_CHECK, an invalidated=

>> PMD is therefore not pmd_protnone(), so GUP-fast can grab a reference =
on
>> the folio and, as the PMD value doesn't change until the caller
>> finishes, the recheck after taking the reference passes too.
>
> I do not quite get how where pmd_young() (or whatever) participates in
> the scenarios you described. If you meant something else, then the
> wording is rather confusing.
>
> In my reading it is the notion of pmd_protnone() decisive for GUP, not
> old/young.

How about:

pmdp_invalidate() sets _SEGMENT_ENTRY_INVALID, but that bit alone does
not make the entry pmd_protnone(). Also clear the _SEGMENT_ENTRY_READ
bit to achieve it, so that GUP-fast can no longer grab a reference on the=

folio mapped by the invalidated pmd.

Code can invalidate a PMD and then based on folio refcount decides
whether it may drop the mapping. That relies on GUP-fast backing off
from an invalidated PMD, as it does on x86, arm64, and powerpc.
For example, lazyfree THP discard is about to use pmdp_invalidate() to
prevent GUP-fast before dropping a lazyfree folio.



>
>> Code that invalidates a PMD and then decides, from the folio refcount,=

>> whether it may drop the mapping relies on GUP-fast backing off from an=

>> invalidated PMD, like it does from a cleared one. x86, arm64 and power=
pc
>> already make GUP-fast reject invalidated PMDs.
>
> Why the code change itself looks fine, I would love the commit message
> to provide bit more details.

See the second paragraph above.

>
>> With CONFIG_PAGE_TABLE_CHECK, pmdp_invalidate() already clears
>> _SEGMENT_ENTRY_READ, which makes the entry pmd_protnone(), so GUP-fast=

>> does not follow it. Do that unconditionally. As noted in commit
>> 7b4dde5e40ad6 ("s390/pgtable: Add s390 support for page table check"),=

>> an invalidated PMD that is pmd_protnone() is fine for the remaining
>> pmd_protnone() users, which run under the page table lock or are
>> lockless walkers that should not follow it anyway.
>>
>> Assisted-by: LLM
>> Signed-off-by: Zi Yan <ziy@nvidia.com>
>> To: Alexander Gordeev <agordeev@linux.ibm.com>
>> To: Gerald Schaefer <gerald.schaefer@linux.ibm.com>
>> To: Heiko Carstens <hca@linux.ibm.com>
>> To: Vasily Gorbik <gor@linux.ibm.com>
>> Cc: Christian Borntraeger <borntraeger@linux.ibm.com>
>> Cc: Sven Schnelle <svens@linux.ibm.com>
>> Cc: Jason Gunthorpe <jgg@nvidia.com>
>> Cc: John Hubbard <jhubbard@nvidia.com>
>> Cc: Peter Xu <peterx@redhat.com>
>> Cc: linux-s390@vger.kernel.org
>> Cc: linux-kernel@vger.kernel.org
>> ---
>>  arch/s390/include/asm/pgtable.h | 8 ++++++--
>>  1 file changed, 6 insertions(+), 2 deletions(-)
>>
>> diff --git a/arch/s390/include/asm/pgtable.h b/arch/s390/include/asm/p=
gtable.h
>> index 2d5c2ab06de98..fe1ba746203ab 100644
>> --- a/arch/s390/include/asm/pgtable.h
>> +++ b/arch/s390/include/asm/pgtable.h
>> @@ -1781,10 +1781,14 @@ static inline pmd_t pmdp_invalidate(struct vm_=
area_struct *vma,
>>  	pmd_t pmd =3D *pmdp;
>>
>>  	VM_WARN_ON_ONCE(!pmd_present(pmd));
>> +	/*
>> +	 * _SEGMENT_ENTRY_INVALID alone also marks an old (not young) entry,=

>> +	 * which lockless walkers like GUP-fast may follow. Clear
>> +	 * _SEGMENT_ENTRY_READ too, so the invalidated entry is pmd_protnone=
()
>> +	 * and is not followed, and page table check does not count it.
>> +	 */
>
> Could you please remove this comment in favour of more descriptive
> commit message?

How about putting the comment below right above clear_pmd_bit()?
If you still does not like it, I can remove it.

Clearing _SEGMENT_ENTRY_READ makes the invalidated entry pmd_protnone(),
so GUP-fast rejects it.
>
>>  	pmd =3D set_pmd_bit(pmd, __pgprot(_SEGMENT_ENTRY_INVALID));
>> -#ifdef CONFIG_PAGE_TABLE_CHECK
>>  	pmd =3D clear_pmd_bit(pmd, __pgprot(_SEGMENT_ENTRY_READ));
>> -#endif
>>  	page_table_check_pmd_set(vma->vm_mm, addr, pmdp, pmd);
>>  	pmd =3D pmdp_xchg_direct(vma->vm_mm, addr, pmdp, pmd);
>>  	return pmd;
>
> Thanks!


Best Regards,
Yan, Zi

