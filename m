Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6FBB7606A32E
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 16:28:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=GcXo46WJ
Received: by kanga.kvack.org (Postfix)
	id 9230E6B05B1; Mon, 14 Dec 2026 11:28:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8D5336B05B2; Mon, 14 Dec 2026 11:28:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7C3B46B05B3; Mon, 14 Dec 2026 11:28:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 50DB56B05B1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 11:28:02 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id E26011C4637
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:28:01 +0000 (UTC)
X-FDA: 85543120362.10.1C3E8E5
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011051.outbound.protection.outlook.com [40.93.194.51])
	by imf26.hostedemail.com (Postfix) with ESMTP id EB56A140016
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:27:58 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=GcXo46WJ;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf26.hostedemail.com: domain of ziy@nvidia.com designates 40.93.194.51 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797265679;
	b=2hBsrx5XIDMOFZ8i68oYu0XiNM+th5h9XzfDhkkCqhjvV9yQXxeHQnFtiz/OGVrPTWBzQK
	8PeYq4caXYsI6tYip433yMD13aZ0cL6yLCBGh7w2mxY7dM1V0FC0sl4lwcx+D0ZUwDDVTh
	r8EV5Xrl8+ZB2qiUiNb31yI+SnwX9aE=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797265679;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Pn24W/sAmPXt4PdS2pXRUnqZpsSkj1T8+bn/9QEAt/k=;
	b=fxXVpCmWrELj6nCWt9wnDi2/iYBoW95wokvA72Wt5cX6+9e8YM/1vG49id7OUQqavPgXWH
	e12xrpeESUBAXXbcWNssiPPEKwkWHcETWBZB8ENSUePe6vzwVZTRbClbW7j4hk/QYw2DjH
	u1VJZzhWObAVX2HAZaupzwZmBFiNbf8=
ARC-Authentication-Results: i=2;
	imf26.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=GcXo46WJ;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf26.hostedemail.com: domain of ziy@nvidia.com designates 40.93.194.51 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LdtCHPC59qOkLE9z7PiLcd4qIWvIoFvblA20u2UcS3Jan3j0UO9hKQGBoT0DagLot7KCw2S7cG9ns5mqr5Ul596w2lT7lIPtNNTCHaCvJliVnsxBJiCRq4vBoHA9cc3wi88kPOEsOJzEibLjay7rZPGKjAX/+UA3K+fVYAmsuSBlKQISRokQ9Dqzmx1RJEQsfxy0gZfaWI93LeaH9QMvLhxgmAC3rvHm2af913r72wxAhl1RsesQgjAr5zECPbyywltUwa0Ps7x0ZyOPPa+H6EYs1JjbNWhKYrIBz/UkqNpKLJbKv0fc4v1n9jD5OS9jglIuVU9c6AsUks/tG1v72Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Pn24W/sAmPXt4PdS2pXRUnqZpsSkj1T8+bn/9QEAt/k=;
 b=hcKavpvq0TlHjfh2uiibHRJTYus7j6TvHPZ/1p66DK04WWEwUevCx33yz8MDdc7dpqZ10lReyB95lzhOtnRavKM8nb5ZDY90B07+McLj0XmsAc14Mbk1S0nB2O3gYtDd2cVhtzIl7z2WTd3MeT/ITgULtrcBBsRzs8ehUhLFYSE5hSmVHXqJHTs2SNqZsP98KTmDWY39nSoa1i+mR9l9vElsFoymGMJPVXkAdkmHN0U8ssawsvaMGcoitvEFje9G1MQjZlYCNswuPN+gFMeZylJKW8sH1ZM8q+ilEIRaar0zAeCFrKSVnK8sWd3gY+9EvzjDY5x7Na0twaFSsbWH6g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Pn24W/sAmPXt4PdS2pXRUnqZpsSkj1T8+bn/9QEAt/k=;
 b=GcXo46WJxyIh/QOm+f3lUqI+hWNHa3PY97gd7c8fOg2d0X+Uj4ZnyJgaMQPw4IMZefabrS1kHQMtGJoNrIruxOicVWt0KMbbE9mKgE5nCtQueT77ub3fBmzC632h64vjc/Xl1N+9jsK0opFnWkqOoPkPOSDAesXkDoEdJjxdXFOzdumA/fjqumgqmrEFMkX6w4IzkXk4eyjjBOV3DRzjwpazLm9e20YlrboWunt51Hn0n7m87mPyQC2aPX2c9qzHe0Eijser0nDsLpqaInRH6Hos3yVUfjkA25jD8eXYp77w8emIrCZdUnp6XJibttmrRP+Lk/eAuInuebE/oBwF+A==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by PH8PR12MB7157.namprd12.prod.outlook.com (2603:10b6:510:22b::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 16:27:52 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%4]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 16:27:51 +0000
From: Zi Yan <ziy@nvidia.com>
To: Kurt Lin <lylin1023@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Shuah Khan <shuah@kernel.org>,
 Mina Almasry <almasrymina@google.com>, Sayali Patil <sayalip@linux.ibm.com>,
 Song Hu <husong@kylinos.cn>, linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org,
 Li Wang <li.wang@linux.dev>
Subject: Re: [PATCH 1/4] selftests/mm: don't wait for a hugetlb reservation
 that is expected to fail
Date: Mon, 14 Dec 2026 11:27:47 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <05D9E525-6FDA-4F7B-9507-7A8C8BF54D08@nvidia.com>
In-Reply-To:
 <20261205-hugetlb-charge-multi-cgroup-v1-1-e88105afc12a@gmail.com>
References: <20261205-hugetlb-charge-multi-cgroup-v1-0-e88105afc12a@gmail.com>
 <20261205-hugetlb-charge-multi-cgroup-v1-1-e88105afc12a@gmail.com>
Content-Type: text/plain
X-MS-Reactions: disallow
X-ClientProxiedBy: MN2PR16CA0054.namprd16.prod.outlook.com
 (2603:10b6:208:234::23) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|PH8PR12MB7157:EE_
X-MS-Office365-Filtering-Correlation-Id: caa06e38-330e-448f-35e2-08df59ff321b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|22082099003|18002099003|10067099003|56012099006|261021123027099003|261028144727099003|261022105027099003|261021121427099003|261102123227099003|261026140227099003|261009223027099003|6133799003|5023799004|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	XSMCzFp6aSxuGQex5XRxmxAKTwshCYDG/8gRjrZfUfeRmmHJ88r1Sxy9TnHW5WQCIHxahjcxekHwBqv8b/2VHfaZQ00Oagm+4Ohe/VZEyzSLln62v0TMpJYA/Jo6xHjH+HO/COV4A2/7lzHJ7aS5IRQfCSjjdC6XH2eP76FWLGVZjuy8d3w+ltyIz5luzbUAp7+rc1L0BgZIO9O+tIdoGdOdJ1LvAwpEOaKnFzwONo1rxYkzaL6xyb1V1jZ1xFKTPjORd+v9RrJI73PFX3NAs4Skwuh9ioZE1cD+RmuB6FntyuYDAZsEu+JhQ6GFffF7HiAF/9irjibTaHJEKScsD7tIIgSSx9iFOB0tplpeBwnB1aJNXroD60D5Gn5U5l86MlhIaCouXgCBgUPijFM3hzPhJzE/zM75QENOGS+Wg8uI8qd9rMdO8dWodd3jM/Lt21cUL3EuZy6HMqMugS6M3dv7swgAgGgtuq88uNmAVu+407uHTJ0/kLUtcKseak4/bQn/JHHPtSwoYpeYP86AYfpE2n91kbxbAGhcgJMp2oTIl2Gs3g7cjHZiipO/g3Ut0f4tMpfguBj+D7/e20eYZzsGzQYmeCw44rrLxcbTIR4UR6/xSlEdfxYWcVVdCpeAZBK9MHGKx2SwKLyf7gxkMiuLfxkA39pZ4gfd1Mgk8kY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(22082099003)(18002099003)(10067099003)(56012099006)(261021123027099003)(261028144727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261026140227099003)(261009223027099003)(6133799003)(5023799004)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?4nxKxqCdvkqnkXgiyQmimGh1ReF5aei3tDrM5MwhImVnGe4S7Xs4Gc1CJ/xo?=
 =?us-ascii?Q?0sqrfRwftHHH2y1xIy6I6Ir9Mo+GgPxFp29v+vXVtv1RLHrcUi5A0Tt0tqiy?=
 =?us-ascii?Q?vXpSA2L0jJw/0EWPtM3HFPF50OIupwY8l1kYQOxNkz0eLVypieUZjRxAFT4e?=
 =?us-ascii?Q?WO9nYxSbif6xyUbjLfghyepakORPgeG+BEhTCMltTNlhDjeyML0b8zim4IGY?=
 =?us-ascii?Q?oVKnPLTH9PwTZBPXh6mh8EUiEMZf1cmi+CrOR8Kgn62nLPRo98LEjloloPhm?=
 =?us-ascii?Q?M3SlxWun/xOd58emXlemkZQej/fHELNhxAnY7dXdd03ybq6AajKsl2Z/snRX?=
 =?us-ascii?Q?7oCLsY6l/JcI0Y7mtphtNdtdR4KrNQNG9jMUnxK0oDzrERkTI6ViwRUMToqM?=
 =?us-ascii?Q?+5JlJPYjAsd8FpmnJKuy2fbY87WeIjrf7pa1odpMVQrP2lkoltz+ZoPWoItu?=
 =?us-ascii?Q?/3udi4vjlPGZxyAovRLEhzQIjjxDdaqpAHsOO0IIv9yetbVCMB/NdEB9sFu/?=
 =?us-ascii?Q?AsQl4SggK2xpeDGKc8LG9TSdtuUGH5lD16OIQLZi4MMp9dW+YPYrermOWOJ0?=
 =?us-ascii?Q?jMvA5ExFUzPe662O8xzHtr6KKhC2ldVKLlJPSll8Uz5QfzuzF8g8ASG/L3k1?=
 =?us-ascii?Q?N5vvVwX67Cpt2ROzhn2WleiZYelz4tIKLFJOBWLyJDDF713kHLH2/WM52lrd?=
 =?us-ascii?Q?MdzPESEqQ5oJDnYTCKbG16RCRPDbsl5NDttkV2lnqV/etR3QV/sraesszYYK?=
 =?us-ascii?Q?UF9ymp9vwluGUYSlN/iJ+71d9cMvPu9US96fq+lxi7lCjOZmpZowFrmiH02t?=
 =?us-ascii?Q?mcvElkQw5ussjqz9h3qMFsgDmnojrNWwWapHawG3EUOHJuSOfGIVIrxYQmhL?=
 =?us-ascii?Q?+BSANxFSI9mEaB9+RCxA+M+oQNLNTPt23YFOhpMzt+ZLci1bPgFWGd1rLP0G?=
 =?us-ascii?Q?iNbar3+glKCDm/9Qa4VAobjglSIEBhUbWCJ4YDdgFLp9iXUkzd9D4p6krKfv?=
 =?us-ascii?Q?fQpWnysIgu4KOHFfAMRi1BTfJUFhsYhOcgWtggzU/TSxyfYT8ObkcbQmDZ7v?=
 =?us-ascii?Q?t3F2X8pENgr+FaKw3K+DNx6SVFEdNhkA4BwUCaq3AYSRy2OwM8Km5q5rvnRh?=
 =?us-ascii?Q?WmAPUxfhlC19NSa2IjnuEnpx8nFpj/lQuH4+0df/T3QivareWbl5zgx9HHpR?=
 =?us-ascii?Q?46C9UUnCJAhHh0SFFaMKof8EcXg3r8a6CbHbxW2+bZ4imsowDfWQbMPGUCUT?=
 =?us-ascii?Q?kSCV9kWV+82nFDHsgxrmF4UCkpPNp5ir7vKuJVC7o8Irz7wfbrzYfzcvrrgK?=
 =?us-ascii?Q?U1lZxPJp1BKTiOaadDUq7t63mJzNemAMhgXXsqAUwPv4TNQpFmJ/wOgYslaL?=
 =?us-ascii?Q?yeqLWUHWOU89R0Hv/ihWWm15s3rPjYLXNlvguh1LkSKw7iwTQRg1Rt67pKsg?=
 =?us-ascii?Q?Kxsg8IFfiuPw5OkjzpuN9xSMfQk2ix8cRg/ZnT76gUPVSN5i3vYVV5Y3L9hF?=
 =?us-ascii?Q?iGK54NJ2SkOTIWDN2M3Nvd6J+fftwaTYXO/nfh9oOkvHXMPmamLjUNmOlSVh?=
 =?us-ascii?Q?y3iE0YUg+KDsGIysq755HXxWEwYceTCTM7VceJMEWYJ/wdC+eUBkg5Wolt1x?=
 =?us-ascii?Q?7MF+ykvcak7Kf6ImqEiHpBd1eet2DI4q0Nj9wAS4pWB21RdFMegTr8L6vkfJ?=
 =?us-ascii?Q?QrT1kzw6MUNBmsb6Iv7CyoVVebMj2LhoRKvoWw9jjLpQAsAs?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: caa06e38-330e-448f-35e2-08df59ff321b
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 16:27:51.0469
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YaEGvqxtR/pzGtGdrmPGv77gJ+AFGnmK+MLiELZRzx4U4r4Fqh60ZfKG8RD1YGKT
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB7157
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: EB56A140016
X-Stat-Signature: xegs9wr56898c3c79pby5bi8nb7znp1e
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797265678-934131
X-HE-Meta: U2FsdGVkX19XIwzJCgtsI0PCm7Hx0lQ/OaDEwMbvnFX5R2hsUl89tbbK+V1BMAyfW7dNjj2CCo69Y+cXgX9XBUzdDmq+0t9u8rD4g1s6fk/fgG6/lrAJkiM3hH0Q8iE6KS2pU2sPQha7JR8HyQERbEZEq/hXjCGc4cEGhsvEEwV1Y7BWdabvuxP7aF+TU8jHJHdLNSaSfCHcWC4EvgaOSsO39fY5+I8bB2kAwM1hTQZ/S7bDSYiGcHND1i4ZFllrf8/uR6d3K47dhPVGqmB1HOi5hfZlmln+8k2FUOcozUr77ZUW/6b5D/JY1RFHB1EQ49vDZtJxfQjHjxKP7zXnSwsl5x+/Kmb+xx9R817cIYgjhxRlTKFHplCAhazlLRs80cHw29KzcYUEEmgv/rH83sr1u9mNWIZ8A9xuJ5Z63MphGbV/NqcnzQxpTainoR11BJ+mV+5jOOcyVKLfnLJGYc1LSc/Bxt7TUTzi+m+X2rmrwOQptuzBN4dcWf38U89LZ7k49w8Ie7t/gp2dKdCsR17kI7z9ykIJUgUWDvmbSYN4zZAH4mnT+dklWmPBxk8TI4VBlo2YPb29jjbgFMAeHVXCbqLJOIAgYQFrSSmm5VEEMM55Nvi695SZHZhSW0KZFSR08L8BRr/xjwxB1SEIaHTsKagkolSDQlk/qChpNsTREZRDKsIZ6xi9y2X+bWX9o6VmRo41LEXLpbPhL77wd1H/01mXqXDlNENy6hQ5KV/7vqCw9GNW1oc5cycVwWL7J3q414oTAopJ+80ULOFpTNW/KaOLC7Vqw48eEATpze8i9Z9XBrWm8ZS7a6elaNS8Xp0O8bGoAgXv58IbyvDNO1IO+AMxdhqfOLnTZecyGx6/i/+aTVi4BJM+sbhbcRwcqnQrOwO6TQPG6Yy2gquAeOs2PVxe4LRfiSbOtEIq2MbV6IsEvnDSDFAnMQiyYY8aR5aNf+ze+LhB5ZqmGmx
 /lylTCpo
 anelgd8H5ELroy9o3vCbT8w3KTnzKmLJZGsnQ98iprMlRJUFrN1f+ig6VD0Um75/zhDJwQYhSES6Skjxg0y7f4BfqCoCjJiOslt79itEWcfAPpba1qmc9fpzHbdU7PehIbKuvP7bIQbmpAMbNq9tqGxy/+amc3R9q6s5B85JJfVsSH6rDzWbvsRAfqeREZaWbrg/9/Cx+KB+k1Z7/agfZOgfEb4tIj62mfOShlBxoU9K/ykew0WEz+iv3sb8NWefx8ud3Ld+TzQlw0mjXtGeACqY9/JlSUiiQLCvbbs5c5tQ2+5B3RL7813SkO9iJ0GEe/P7XSnBgi6qE/dc8ow66FwfoAN3H6h3QVcTp0K642ssIyGlJJUuNh8m/8Ho0VvbYGsTWB3NJfrXGBjZSlTg2C94XlGniyx2oAgAE55xOLX9LhZeIFoK/HBwGrBDLeOt2R9L8Vv4HB/0QiZKGp70grin5Mm2/VbB8w7DGI2GANPkn9VKlBaDPL8nCSo7f2S3DReOtfNbSIKRZwZ9Tk0ldf0+6PCk4LKTVBhSu2v+G6VnLHCTRCuulucaDeUmG1u5QUexshvcga0hWZbh30wbC+6obp62S9vXgm7s7uiDr6COWTWrbpl8pDH3Eu2dBbemMeCViCr3q7hCsAlZPWHw2W10iUxR4V2ttPPEMgeMG8l9yY9J1lmTzZL1zOhKb2vEHotevSRuxvz3dI2we0JbtGvjg5WANmb64rSWeHMx5gEYVEbe0eHLT3enRLFesVRwrvj1xfJp2I8a6raKikDoKsRl1t+PTltGEWfS+
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 4 Dec 2026, at 12:31, Kurt Lin wrote:

> After a synchronous write, write_hugetlbfs_and_get_usage() waits for
> the reservation usage to reach the requested size, even when the
> reservation is expected to fail. That wait then times out after 60
> seconds.
>
> The "more than reservation" and "more than cgroup limit" cases, hidden
> by a stray 'continue' today, take this path. When they were restored,
> the hugetlb category of the linux-mm CI hit its 300 second timeout
> after three such waits.
>
> Only wait when the reservation is expected to succeed.
>
> Signed-off-by: Kurt Lin <lylin1023@gmail.com>
> ---
>  tools/testing/selftests/mm/charge_reserved_hugetlb.sh | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
LGTM.

Reviewed-by: Zi Yan <ziy@nvidia.com>


Best Regards,
Yan, Zi

