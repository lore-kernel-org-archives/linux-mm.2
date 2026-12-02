Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7E9E5606A32E
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 15:58:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=czGZLpB9
Received: by kanga.kvack.org (Postfix)
	id A088B6B05F0; Wed,  2 Dec 2026 10:58:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9B9826B0602; Wed,  2 Dec 2026 10:58:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 882546B0603; Wed,  2 Dec 2026 10:58:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 1D1D56B05F0
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:58:36 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id A3B071C3A1F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:58:35 +0000 (UTC)
X-FDA: 85499500590.21.FC9FB27
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012013.outbound.protection.outlook.com [52.101.43.13])
	by imf07.hostedemail.com (Postfix) with ESMTP id AF5004000F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:58:32 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=czGZLpB9;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf07.hostedemail.com: domain of ziy@nvidia.com designates 52.101.43.13 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796227113;
	b=iMg6PDQb9AxXQPbXf7Ko+T21F/YY5xa+z7jYUpqSu/CKIb5qB/XIqpbjwncvo76KOGWPqQ
	hc4NVbw2i2hKUttUFqlnlPsbcQydSM0GObN1tbaCqCOYavM8a20OfXbGr/mT0Q4h1+xD9K
	0nxwLOYFJryE61uq2aya1FY+6gULu8Y=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796227113;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eY69TxTwjgj5UbvzW4+ThBR8XMPHMr9pBoaXbEc3zXE=;
	b=sFrWHrzMKG4b2olR/wA5iKwFKfkr6gpabeFSw0DuUvOao7AgFc1Abpo9AmIrhcQ4kiMt/p
	JKq+jSvER32zE9xwGZJUSWa39N0N3wj9Rfobfbkfh1hBnMsT2QqWcs21vC3Gr/Ckzel3Kk
	+hFY6TXX9stC4T/i/Ix12m2z1bRKwYk=
ARC-Authentication-Results: i=2;
	imf07.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=czGZLpB9;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf07.hostedemail.com: domain of ziy@nvidia.com designates 52.101.43.13 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jxLiQMUyfdJ480OuGAkdk09jwbigO6fHlyjdmb+IT/BEcWqFXcvjv+8nQOz2nPEMh71QCQJpJlDkfE1oWKHH128u1x/0pB8I4os+50O34GjHnOUTUykggGyMZcYhEWHFolfBFO7geBs0wYw7b+h434yBaijBeL4s5AFggNmhSdotNoZhQnM5gvFp3gOF0NXCcaiPfn12vPlrKe+QFtkEgYf7T6BqLyVoKX0sMP1jnxmWrPeske/NpgiZgULo6LE5QoGIrf2Ro4UwwyFOAAcdcMU6rtWMLFVa6+ZWsHinZxsefzH8y0RF5IO0L2rcnP0cuOOrX2Pltcn8K/ivzhk4QA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eY69TxTwjgj5UbvzW4+ThBR8XMPHMr9pBoaXbEc3zXE=;
 b=j26aLAbBOu7FAvUafF56/0wurqHVh6luAep1fJ5IQBnhHPPDp/d6N0l3Cmrgb1QueNq95mUlovNCmO4PShmnKLDfdTET7nKLLOVZ7GgKkar7/lWtPeAbA+e9BCyLn8F3NbIsOWZYwA6cFDPdcmfepHz0FWRZda8B+k9yGveidn7hOowfcHjPoFSFOrcXgdG18MHwT4pwvDAD+dRb7EN4NhCFypP/TUitfuxIH/3q6/v9DbjvyabqwXLmRAS9Y02Wlj3D+ABH3UtFReE9ppUbeOb3qgVSSl2HZjnMv1kwiuhBSHHhn0sJn3NtebYgIaSb4JVBGe4SqezhZXro8A9FCw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eY69TxTwjgj5UbvzW4+ThBR8XMPHMr9pBoaXbEc3zXE=;
 b=czGZLpB93qIGsBFBWaojhgQOrZpNkdNbcfySu/FquJ3xFNNQY8RfO7XO6gAyVjpRZEgl9WrXQq61mkZ4zkhYrVS3xl45X5sLe4OLZ/Q7me+gZ+1K9GYW9W0h+iRifMBHAJ/xic1rvfuzJblHoJ4UPt68ZGLepgWqQRG5K4zx68fpuHDWrJO+jBI4PBMmJR7vck38Da9DQcIhpc0UhpiHXgRfU+hXjzQSRLmuLZ/56Cktq3MRU/ZUjADRw4h2HUryQVjrCJiFXYmGJp1V/NZ9s4Sd6BcLJtJBgjytqfiVCuwfa6+Ht/4zbag4QSHU7PyNQqKG8JH7q0qeMCYR6G41Hw==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by DS6PR12MB422600.namprd12.prod.outlook.com (2603:10b6:8:46b::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 15:58:23 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 15:58:23 +0000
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
Date: Wed, 02 Dec 2026 10:58:20 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <8CB6B03B-F3D2-42B1-B26C-DD01E81B2A37@nvidia.com>
In-Reply-To: <a3ff1975-8348-4be5-8979-dd8ffb427d59-agordeev@linux.ibm.com>
References: <20261015-anon_vma_uaf_fix-v1-0-7b977303b42b@nvidia.com>
 <20261015-anon_vma_uaf_fix-v1-4-7b977303b42b@nvidia.com>
 <0dcaca2f-7669-4b20-9204-68ed13d77ffb-agordeev@linux.ibm.com>
 <6EB52D7C-F253-4698-9A4C-B649E87AC603@nvidia.com>
 <ecaafbe5-f02f-4dba-8200-c66c26e5710c-agordeev@linux.ibm.com>
 <6FC6CDE1-3A57-4546-8C1C-6E68352D3499@nvidia.com>
 <2e9cff95-87ed-4896-9ef2-ce712aa3c79c-agordeev@linux.ibm.com>
 <382AD8E8-026E-4FB2-8A19-76EA0DC5285F@nvidia.com>
 <a3ff1975-8348-4be5-8979-dd8ffb427d59-agordeev@linux.ibm.com>
Content-Type: text/plain
X-MS-Reactions: disallow
X-ClientProxiedBy: MN2PR12CA0019.namprd12.prod.outlook.com
 (2603:10b6:208:a8::24) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|DS6PR12MB422600:EE_
X-MS-Office365-Filtering-Correlation-Id: e8e03f30-41bd-411c-8935-08df508d17f1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|376014|7416014|366016|18002099003|22082099003|10067099003|56012099006|261028144727099003|261026121527099003|261022105027099003|261026140227099003|15056099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	JePjaQBSZVJNnswGGNT/ii27x12A4aFfuw43gMqYXilDL7lQ/0uD9BZmCq4Kvz6ZegbrgH6MmQWh73DL5E5tlaFGRxrVwmHIEB0BiHnOxgzbcLFuMtYDbQpHRVaB8u26Mv7WXjcxuBQleHf9c4QoaqmeFqJbghD5hfPwv0ldk1sEhG9dCt28Lq09SsJT3SIq0oEfhyW2jzVQfc2W28EGOkqCIw6ViuuQU5z395YlqhDvz8MlxYRSLtthpruT1xDtcK8PQ7cPc12jnAMV2Ca8oxDWnjNSAhi/TU6wrLZEefHytw0w7Y1ss0y3XV2xhu6TH3uJsBDs0jdhJGx3/zfnY4T4b5qJpDCTnnzDCzV/pT2EIbV6vu4PrxErgJwVKGBolTa8HMgfivXxw/Ci7kPsaeIAgZJ/bVWi0lFWAxKO/51LzqJWSCqXh/mWuytBQLQP9iQVMAnX1pPZgSoH85sMpvhSEekgloOjkAAdOmugAEa4wKALq3/xjTmsWZ1HsY5nNWMVtuaqTne3n/1+DjX9dwile/O6nE69jOMugQrD33HA3QSJM+5yu0icYNTXN0KPpuJO50qh7NfCPPjWYOp07A0a50NmWOBR6gJ1ui3w9l1BguDXq/ZCQCwhicCHhezyx1HbBPRc4Lm3Da6g6jPH0vTrS2JnxXfgT41EA94LXD8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(7416014)(366016)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261022105027099003)(261026140227099003)(15056099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?NL/A6omEhfGV5w4w8yGEyDDpjHz+GIsU96yON0C7NvM/rgNOFEAB+6IPqngW?=
 =?us-ascii?Q?9NigW1PFc6RkLmTN6T438HrFM6JUnGBB5VCzcqtIK3VEHJSB7PdbC4AgPGRh?=
 =?us-ascii?Q?IKVHyCtZgj2RPHKLpXXx1JuTMDd5dBotzAwW8UrEGyJTcNL7i00KNECi+rIQ?=
 =?us-ascii?Q?XFHpBiDSl0H0IS7sM+9xRVykwP09OxVRnJRdqymZffyV83JAiwWnzORyAgOB?=
 =?us-ascii?Q?A1+SmNN2RuMKi1SyYlyzdlzqUtOjSrAxPgnoaSE9a2HRelDOEOKWdieNUCr9?=
 =?us-ascii?Q?sQVJZhE4srcyp7jSL6zIhg6V1xHViIbjgjJKkrhXLqu15Kv3vwOgZmfjj9Ct?=
 =?us-ascii?Q?TzzkvV5JCRkp1fl3e+uJUxD1NoIVnOrglx00Oi2srXZeViJBvYjRDWYcKCiz?=
 =?us-ascii?Q?XzbY/HKcgWW8PYRpne4jVDnA5v9Q7lJFrqkRcss2q7m+wW1sM6lF6RYp1CPJ?=
 =?us-ascii?Q?3DN4wLFmwVBeEEBoGtd0rXCKjvSCT5S3YxekLOPFPcd8R+EehLBp/qSmxfV1?=
 =?us-ascii?Q?pXeyfqB94ycLMrYk01n82hLXWbLmwH9pryzwP4giKKbVx8WB/pczp3YZHyC6?=
 =?us-ascii?Q?jqjGrzKCE+OQ/inuwlGPbyw/woY6vcV5H4MWPbPiye1R40YvrgrsV0leYp4s?=
 =?us-ascii?Q?KJDgUj8Wsuz0R3CPkXuM8Y/r/HfIexIsOkU2xGTS1ipodygYXBtmE0mD9rkb?=
 =?us-ascii?Q?YI7iEyQpzbJhk87bem6Xr/BartOPUaqoChUqH2TDPLxd5/4JGtHzgAwT3hNZ?=
 =?us-ascii?Q?TtgbSuY3qeOF5e7VnN2a0HEUMDKCuOAlqkloCIDDs0d9hx94Sw1GA+t86xv9?=
 =?us-ascii?Q?xEX7jU1Acum4UJghjuQ7PbtJGZIa7IpwsU01pvCxKslOPsQJQn5oqIk5TsT7?=
 =?us-ascii?Q?TeE2jOKQucfB8WwjxfZ+lmXW5jOby3/Y+OY8wLJ9AegVEADgNzM3NDslKUdp?=
 =?us-ascii?Q?f9EB77SrxUxCuSsNG+TVHyQhky7bq34vFcji5sKafHzcCgaLxkCrLCR2nUm0?=
 =?us-ascii?Q?RzHWv6557+Nk3qF0KKWstnmPGmhhUl26hMIHEj3gNe0BDr3O2mPU5oPMPnX8?=
 =?us-ascii?Q?vJYkaAdSxdc8ALP8CZcJSS26q+NdeZ6TXpfcUs6ABywboH68WdXAyhuQKgtw?=
 =?us-ascii?Q?X1kJq/EEDpptkWYvZLGTjSw5k8SgFFf/8a4aD5gs0VTXTypiNyQXqpPilacF?=
 =?us-ascii?Q?eEBjL6b+NinVT1lcA3laAPwdbROY6Q/upvVH51IZ24Z7yfgKg6t+5XeD/qPL?=
 =?us-ascii?Q?7WIrxREV8k2avrcheX02ndHOPjzbE3gucyvugh/f53hcYOhSQP4XtPMg3kjU?=
 =?us-ascii?Q?tYDdyMIZ0ZJUhlhjfN5kwKPvTs8wUjq3QEdxApftjOJ+5swUGDOwMyLyZw2l?=
 =?us-ascii?Q?wqyd/fT7iuQUoeZeJa/cR1PtHLvI/AiQLb1bVNxEez9BSg4uMlyL7e8VQYub?=
 =?us-ascii?Q?Z/djcweYArTjkkGDAOGYek+alCCP8BkJQkk2HPiA1ryXJFejRqA6PB95X0FY?=
 =?us-ascii?Q?y5nJgAyvA2wdIA2D31bT53yPgRs+W9OLdB+OxlRp2zgkkhuaira/RbJEFhKC?=
 =?us-ascii?Q?gX20dBNCkXgGOT0W1yU8lihQOLF8ONv3BCkgRxOTZppoRGUOu607ohmvsUjT?=
 =?us-ascii?Q?zZj31y3P3kzDkGGRySaCgvTXgWOu6yB8+fBX6UPp3Brdrzj3F19+seLew/Vj?=
 =?us-ascii?Q?HpoiRuMa/O6aVgNjDcQmj3JkfhZXiL925577qP4hWlW7TIew?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e8e03f30-41bd-411c-8935-08df508d17f1
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:58:23.3341
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: k+U4L9UxsfGX1sEEYWuHTLIqDXDFpgQYcFOOKRN+zZw6sVtt81Af/iNP5HpHjm4L
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR12MB422600
X-Stat-Signature: cwxpf87eowfrbctk76suy14ohqu56f5j
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: AF5004000F
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796227112-84411
X-HE-Meta: U2FsdGVkX19clVbHBn8Y83Cut3N7ndsrVnRkDMxhS46uMAHTTo9oR42D3U/17unpE7GH+QPfNldSiqD/eDJ/b1oMgXBHtFP57ERopKftt+Icu/mcw4GUz+1SP7zuZIM1ikgF+DxwzibHBNDRNDZCT3CYQpRoChngzObY706+tMsBjGhvpCZNgNlgfHUmF5moXgsZoyOtchZramWMK54XkqyelSDiIxSYqX4efc21r1TubHkzJAJnHN2Icu1jj36r/CQHzvKAxi7buZEU2+DzCo4u6wnYnALTwTxDUdBvWeL0TVLga4C8n9ivH1h1lCO+rCWtVZXAr64vSRfSfyol9GFOoAqLy58KyQWsS1lfLRKjaURKxsSDidM+bSf9aKK4YuIw9YLFZbKWVqecedrOjKNIV54uFj2V2kV1G9TVt0b0TGCNiaMK6IK7PDarff5JqXgvwacj2vXwbxrCU5wRalOoFExfWoUVkDj/rI9RCqE5D11R5vomQNdDsQGgOAg473WlGgOHUGGf5Q6th9q6bGdYtwFN1lPIpw1Kzx4Y8QwsRQQFbcdrvoZvlCAYNPdXFyVld5G0hM7QtSaJqP3Y6pldbYN3HSIhHAUyxAMw0UnCQ/Jr6PAwtK2QGo90BFoFIIyOxJNAlKiM+ZNPCl0O0ui7m8tYJwSMxZqHt34sDc/J8qEXlu3W0G3kjPMLCMoqONwC9IWrkqfbIPeNZKBZQUE6fC4Z9PZkO7qAtu+jt9KWi4T2ll18RxVPePzI3dF7kx0HTPxnw9Ig7v0Jv+6+apq4crb5HEUS0Tj1tDZoDLw220EE3G/jGT2+MYJIhUT5t80QMsHXuZfMtMSZcIS6h6rcuKrFIu2qKYPxvsYmpuOY3ABn9miH4VugsIrePJoTDOjLCuh5CKy5bFe1am0lGag60rFaznbiT52ezgWKJLHBmnyBPZitnxgcwFV8ayIfMksmcQh9XwezFc+5sI4
 uti3gwI7
 hKHmJUDCLOaLRkV8nx/aUPycKNn0cjI2nGKPW/Ln7p1tNTB1lcsQ4ItdGzvT3ILczmTkr6mlIWk20IAm6IJXd+xlyGAdfQ2XOm4SrchElMewetyZtYdgPz5WP33n5pFpOQYmnDbzVMjdDt9/uG9V2obi0IBuyGJlrrM3YLHm6bNfxFwJ96lojJGtApDe9H7HR8jFZHPC/DHyO1s7QuiqNppzQuqNmClxHkom5kNl9xQ20BS2pPkWAUNo0ONiDKgpm8yh9zVcSPF8AFQVORcg9mzpy4sDP0/QfOOl76ET6+1sExRKkMpLFrqR7n7/0DSlILkREc5uxRS/hPKq84Fg8GbRwL508O3F7FDQ1rU13u4NxDkQZtBZPOvUNgVr+7abqwqFngP3EvDGJYZFvWfiL97p7i7y7FbyMQ9cKkzFaxQdk1g3DWE148wc7+gzUoCNqLSzdbVhw+CmhDcPJUXUN5Ydlo3y+M4BkGg19H882BiXWOXBecdFotUAit9PvV253hppbP8QZo+kb/YrohD0JLjXNFaCrG2rP5h1423XrIptdj2EkBTwgOmuYBJiU6F/4e8Z2ZAfUptpf7NLbC1e+t2lTEOIDdiywIRMHaCqBG0utTa/fIC048fg9F4rIdCHa8KagBVfZm6B0ZFVYtbprmiGaP3B2CiGjy1tTnAjRoiE3auw3+cPUZtX3hLpyNDWzq81eeM6TUnyUD6IhsctT2NEQXL52GXLpB9U0vAnYjSrua/+pb/w3gpu378H99KpKmBBT
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2 Dec 2026, at 5:20, Alexander Gordeev wrote:

> On Tue, Dec 01, 2026 at 04:47:16PM -0500, Zi Yan wrote:
>> On 1 Dec 2026, at 10:41, Alexander Gordeev wrote:
>>
>>> On Tue, Dec 01, 2026 at 10:06:11AM -0500, Zi Yan wrote:
>>>> Thanks. What is the plan for upstreaming this? 7.4-rcX or 7.5-rcX?
>>>> I would like to keep track of it for V2, since Patch 6 and 7 depend
>>>> on it. In addition, I will need to convert 3 more places in V2 to
>>>> use pmdp_invalidate(), so V2 will take a while.
>>>
>>> This is 7.5-rc1 material. Do you expect v2 could make it into 7.5?
>>> If so, I would rather get it as a whole via the mm tree.
>>
>> Yes, I am working on it.
>
> Great! With your original message slightly reworded:
>
>     pmdp_invalidate() sets _SEGMENT_ENTRY_INVALID, but that bit alone does
>     not make the entry pmd_protnone(). Clear the _SEGMENT_ENTRY_READ as
>     well, so that GUP-fast backs off and no longer grabs a reference to a
>     folio mapped by the invalidated PMD.
>
>     Code can invalidate a PMD and then based on folio refcount decides
>     whether it may drop the mapping. That relies on GUP-fast backing off
>     from an invalidated PMD, as it does on x86, arm64, and powerpc.
>
>     With CONFIG_PAGE_TABLE_CHECK, pmdp_invalidate() already clears
>     _SEGMENT_ENTRY_READ, which makes the entry pmd_protnone(), so GUP-fast
>     does not follow it. Do that unconditionally. As noted in commit
>     7b4dde5e40ad6 ("s390/pgtable: Add s390 support for page table check"),
>     an invalidated PMD that is pmd_protnone() is fine for the remaining
>     pmd_protnone() users, which run under the page table lock or are
>     lockless walkers that should not follow it anyway.
>
> Reviewed-by: Alexander Gordeev <agordeev@linux.ibm.com>

Thank you for the commit message and Rb.

Best Regards,
Yan, Zi

