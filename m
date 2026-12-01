Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A8D61606A32E
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 16:43:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=i54QMEvT
Received: by kanga.kvack.org (Postfix)
	id AEC0D6B05C3; Tue,  1 Dec 2026 11:43:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A9C826B062E; Tue,  1 Dec 2026 11:43:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 98AA26B0630; Tue,  1 Dec 2026 11:43:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 23F4D6B05C3
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:43:41 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 9CC1EA8F2F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:43:40 +0000 (UTC)
X-FDA: 85495985400.05.6BC1597
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010013.outbound.protection.outlook.com [52.101.56.13])
	by imf30.hostedemail.com (Postfix) with ESMTP id 982B98000D
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:43:37 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=i54QMEvT;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf30.hostedemail.com: domain of csoto@nvidia.com designates 52.101.56.13 as permitted sender) smtp.mailfrom=csoto@nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796143417;
	b=DG6TTNKXr0sBb9OlP4KC0riiXuoKd7o4srEIYyDJs2eQXSze5qqa3SUBLujlQvDsMWnrJ5
	by8xQ/sD4rMqvAhnE161VJdlGS1VN59Qn3sFRotnbfo+pB0FEUdinGlQAIQN7XOp1Fb0MW
	/VwB/A3M3SyxTFvCHrpkugb8csV4K3U=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796143417;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aRfUhXPWtQchN4ZhPl5gAexWupkvNx2hzjXoVkCsCr4=;
	b=Hw14MdDZWONgk6GOZSv8vYE+3J/dh/NKqg/9fpFiW2OS1LidBd1E9KN7QsImB82jr4WD2Y
	WKo2hyWg3TPh6HoQFbKvoqzEVwVL++BdLitmh6QIppAqM/UZEhuz28MXn6XCePn1KDMdpH
	3LstYfHCrTRxUtkx3JP5v5wAWsmJwOU=
ARC-Authentication-Results: i=2;
	imf30.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=i54QMEvT;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf30.hostedemail.com: domain of csoto@nvidia.com designates 52.101.56.13 as permitted sender) smtp.mailfrom=csoto@nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KR45MCUh6ACrcPnbMNKHom2SnIoSODRTBpLj5tLpCBW1InRj/ebMst5Mv/qjlu7JPkOw809t+4YSokuTb9gUNfy0h6Ohq24fnnrSen6Co7ZBW9gxMBQOD7FyB4wtiyTH51UG3AXRG5mNjWIjG4pE+BLYs4dvmC73YX9/Z//xSa1GwNJTKzBq2sd11/EfmoqfZo3+oPdqhXzBZN+NQpEi2aC6MWIpOD+CsFrApaBqUCRvtjXPNyT/ZIjdDtOXLecceZmCUb93xVNo4ScEYBl9LoFcQP36+APDe+lytya/o5uCGxWNgfekh2mWenqYY8942CtcxdJwFRJeQMdT+ab4jA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aRfUhXPWtQchN4ZhPl5gAexWupkvNx2hzjXoVkCsCr4=;
 b=UDTQjdZFcBJBevc59z/iJnWNZCAzGMaxQt4kGAYVrB4uhCzKWrDMMr/qxqJ3FBgZWWOeDNHAevVGN0RuSXvrR4pijTdlf83wrArIbdAaTxl9YnF5wbwNeas1MTElVOWH2RE3PdQV4THNPegrl+UbymVf0Y8/2fFVUgrxr4j6BoSzdzBiAL0dqUe2cXLZMqR0+0Z6orlw7V3FwSuL9wTWPPt52ZshtTWH14MaMLbtNpCtr/G51UQeJedVcr8d2vg2Ji1G2giV/R0QvGLAd2Pw7gac5z9ihANMXIjhcCtRt4fiZhflc65/d588P8RRX9xm+osgrChlzTgCl0J5g6X9fw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aRfUhXPWtQchN4ZhPl5gAexWupkvNx2hzjXoVkCsCr4=;
 b=i54QMEvThbi+7w8h05ZRzvUEfptOps7hoADjmyCXTxuj62ui3Gqzhhs48tF4+FZsmRPORcmfjRu8P2FD5FZ61SwW5GT+U35PNB1Igfjs4Vbx9Omvj7Qnt9aq6nsJIk2zO/xc0lCxuwfs1fAlyarlMyLg+AwDm1EQ4xnKWbAbXJCfcMkroYCBWo2kM31ehdmRlZdWBvG/TJ/L7y6CtVzy/lNS0KejJ92YWE8Ghh7mP9vw/xytBmmlL4c8WebXWTgb/l4dpCXLQCQQFgoxyfB0qxRZLWE/Cpc8nyFnoEaoFYlJxjxVRRD2tzKBhQw+5RpgeM4HwBWPVVVRWHTQNrhfag==
Received: from IA3PR12MB246477.namprd12.prod.outlook.com
 (2603:10b6:208:70e::7) by SA0PR12MB4350.namprd12.prod.outlook.com
 (2603:10b6:806:92::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 16:43:34 +0000
Received: from IA3PR12MB246477.namprd12.prod.outlook.com
 ([fe80::624e:d5ed:7112:bd07]) by IA3PR12MB246477.namprd12.prod.outlook.com
 ([fe80::624e:d5ed:7112:bd07%6]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 16:43:34 +0000
From: Carol L Soto <csoto@nvidia.com>
To: willy@infradead.org,
	jack@suse.cz
Cc: akpm@linux-foundation.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Carol L Soto <csoto@nvidia.com>,
	John Hubbard <jhubbard@nvidia.com>
Subject: [PATCH v2] mm/filemap: bring a folio uptodate if all blocks below EOF are uptodate
Date: Tue,  1 Dec 2026 08:43:32 -0800
Message-Id: <20261201164332.1108544-1-csoto@nvidia.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261130181703.836051-1-csoto@nvidia.com>
References: <20261130181703.836051-1-csoto@nvidia.com>
X-NVConfidentiality: public
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY5PR03CA0014.namprd03.prod.outlook.com
 (2603:10b6:a03:1e0::24) To IA3PR12MB246477.namprd12.prod.outlook.com
 (2603:10b6:208:70e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA3PR12MB246477:EE_|SA0PR12MB4350:EE_
X-MS-Office365-Filtering-Correlation-Id: 1f1c912e-124d-4046-e849-08df4fca3d42
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|18002099003|261009223027099003|22082099003|56012099006|10067099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	knj4ofpTmQaI7FkcN0Eewmk5XD/T1D2PthIq6gJwTb7G6OPzYvPaZSA6sukDEA8m1IFKTmIY6aamzSHRc2VQCz5F/08jILTZ2qzr4ERduRVvFbwqBeVSqthtbGoOueMHr5NvLDHvkXzoJyVT8BYGthQn00Bc61/qj5cI7QvRWapWbbPurxshULTo0qJuze3kvPx0Zldi0qWU5g3S542cEQiyT6QFMtW8cn5ShSDckUSiPqubu7pnm9+8o1Kry1RBtD6m5SjNmYXgkyGXI9i/3LMnf8/1hJl0YR9rXXBABEWmbNPjf8M6YPg6KiunTPhU1tLQlwZxpBhkfboE4zTi+MBo4BM/ZF2c2VKgSi20hYFmo/YcYwZ46OiIis+oHsNSZsJug4yxmm1+da49cTz8sFhPbuI2Wf1EkZNtwFY/P4SMUnEr85/WFa69J4PCmON/bl3RfezL377RPw+Yn7ibxQwFcyum5dyI7eFi6skuaE0+tVMXyJHO/IEf6RhHxdgw47Dp/P/QE33oLI+T6psXUSLKDQRTfhSjCJ9RGGzUceiXWvdYmNfN88zPanPc3tJPNTrc03+ed4Oz0jvpMf7/JluG20X2Nk8v8TCaCNPwfI9f3N/VlG2YDog+p+2DYLEXNjqCtPtb03w6XlOERO7IfuBXBhVBfCtbHOlWl1LSrzE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR12MB246477.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(18002099003)(261009223027099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ZI1L5k4c5fcpt4La758saMYh+naP6iFQjXpNGOT9kAhv8IZG3spPMqa/qZy2?=
 =?us-ascii?Q?4ZtEIhOr2pYWe2ovP4pqS+hxzqBVa9G2HzyPvvTB6dykR9ST5/3X+Gu/YPh8?=
 =?us-ascii?Q?EI9nWkSjIl6OrLS6WqP6qmYRVpxvOX+TGa273se621Q84lOe48ObgwwBLgum?=
 =?us-ascii?Q?UVGN0nvXzR/XMrymRd3TcKM31XngyFLiRG8xlpmWFyGJkP6feE1jwQF3XgjL?=
 =?us-ascii?Q?mOsgsdoZWvpLJWYuoWRM3j5A8PNhaOwggnOoSEYFQiznyAbOL4fYVzXsDB14?=
 =?us-ascii?Q?GTMH/cTi7VAK774abLfASsuBJjqRXmR9W+wTeKHQooZlvCgWgma01irjjuiT?=
 =?us-ascii?Q?HFXMvvB6lf7jcc8ivtqJjbq2BYq8cmY8Cbfo6CsdR6MW6ezF16bpYd9Jtj4a?=
 =?us-ascii?Q?Pbuuko9wZDgKRYt7twY7yI3NQf0HyYA0Q8sukuDPei+skEqxqZIYjua27dow?=
 =?us-ascii?Q?b+SAVaxpkXZiQSUji7pTtsxCQogjuf5uHRnVGWlZeYcHQmqJ/Gz3K85PSVG4?=
 =?us-ascii?Q?Q2wwKmGQdd4wQa4FEjR3B3D6SBcTXh+Kxd2Z1amMMCKghGDer/tpAcN2dCg0?=
 =?us-ascii?Q?3DaiqHNhaqF+y3CaZFopjav0WZX/p2ut0uWvMuRBo8MVUPp3vFbGRcWMy6fS?=
 =?us-ascii?Q?kBVFgOaKg+MR/bkbPpT6PX9GkVH3RzFnl4PtskVN3UmCSWZAt4GHLIoVvST3?=
 =?us-ascii?Q?e3bzjVW3W8XwJXI71P5hqfGtrq+CnVipioHnwgvJXOogNGFT6kbEEAaIftc+?=
 =?us-ascii?Q?lavMSof/GD5Zu2Z1C+ILPT1qIJjGDDTXAVUXphZC6YvPuC6tte5yOfom0QOA?=
 =?us-ascii?Q?SmLNmBkM95HNR/iTRrk/AV8v+I6NqfEufP1hMHmKizZESB2xdvIjWtj7t0Js?=
 =?us-ascii?Q?5MlADNK1v/IfeA6e0x3wbI7mcguyJ8dOgKQ8z+fZ16/d690l8qdXg/veYtQD?=
 =?us-ascii?Q?1JE7MMPUYccx8ppERoUY8XGrYvKaZMBGOdSqabdo1zMYPOt9lmOklGMDUa8D?=
 =?us-ascii?Q?w+zfxhyW6fwchkyLFrdGv8I6MxCsTJIObpy9mqAzFY3AdoRHvaBUD1nnC3QT?=
 =?us-ascii?Q?Igky2Imat3WaXRppz6BBAXIX0FzqC7kFrJgAt9p0XsU2T1s0NX2jKtt32JZp?=
 =?us-ascii?Q?UGDatj85/NFDKPnq7GvQrXXjtyh/POrECmgCoe01yoqF5PhMrTYdrQAuOxpY?=
 =?us-ascii?Q?6LGLzHj1fX6GTzvI4rcD/V7PYSsn4UdYIKzdyCQVMEgUBapkjPcF2i+Y8QQz?=
 =?us-ascii?Q?+BN5nkDK2172+E37M5ZzYvzL+S+dQkyd2xETie88OGNNA09h6KycQJesnv46?=
 =?us-ascii?Q?XyhlbuoiR8NDOezpUe9cSs4xhqK7NSCK15OJ1mgPCzfDwqO3ncElC0XtC3Ej?=
 =?us-ascii?Q?xQEMZj7bAqToDFbRXE4T3Vw2ZcE+JFrcd7oPCE5d2vRsexpNhqjmyiFb4JP6?=
 =?us-ascii?Q?JqKjkHOLCfN4Eqd5sMMg+JDjtBKVxUiuxE+ipF3BmtM5sKVuRI5pDVDX/f3h?=
 =?us-ascii?Q?/9GTLbBSAHPePMQo8AHxFP8sfIACHJGIdiF7m6Bm69LXOPOqJElt8VVlgSxB?=
 =?us-ascii?Q?QNTGrzDVeGi32/PSptq08bnJPkQPSUlFELfPWXh0/b0xhmJz+hOXVr+MAWmj?=
 =?us-ascii?Q?3ptCuDWfM4CPFSAkfM8YmHLBaTBKDEapAO1WHoawu8KV/exNiWONy5qWzbwi?=
 =?us-ascii?Q?C5hazUoZD1X5MfS3oNF98a7fObwVCBeNvwxuviFeSOFAkv9A1GKD2L7zGeGZ?=
 =?us-ascii?Q?nGaov+Xt2A=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1f1c912e-124d-4046-e849-08df4fca3d42
X-MS-Exchange-CrossTenant-AuthSource: IA3PR12MB246477.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 16:43:34.0893
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Sy/OHfOH4133QObkBWGcvjXVE8NFCHH/1mzsed9+kz4k2tiIyHODQggWO3bmN7qPnR0fTcbxwOtWzXhgin8AsQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR12MB4350
X-Stat-Signature: rbps9qb6i6t8pbre8w8r4m4793my5mxy
X-Rspam-User:
X-Rspamd-Queue-Id: 982B98000D
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796143417-208168
X-HE-Meta: U2FsdGVkX185ZVHzDmMFtpE/gKOCmIWVNsiK/lQ9BcVL0twVtzNaUpvHF63GEprN0BbUznZe/OsmAFVNUWpIIwsODNkxMtqkjAwGMyRFhI3FMRZbuOKWgNDJUEHlZK8rDV5PecUXvJBXNwhKSDPIKFAksHjGFZJvQg7ml68/+pIP8LrVVzLudpW6WJDaUMRllojPBZUJ63ugs16ky9vfReuIqh99E0T5W0XMFlhLuRvW3ZvOfBlCGD6BAA1ksPGOxN4LGJTsjFbHlele6XSnVLGC6ZRBWizcKRrhjSbhWdhe/RJ79FKAoTPH4kKDkt35k1VJd8kowER+aFodNCijLzw0sMoMq8OhA7FuZdNGFbvjpDZAWszyZzd8hHZLTelVFgodbQF6pXR515Jzk/6nNMGDpoeeHTWtM1if03naFkP8xkJ7OpfhxGeUs1+bGWRDog0f+7bHco+OaG1EM9eXn1OVG3keyOI1J6LLxI/Wrj4Ikr1lXY8eKt4UVBmr68EAms/+aH9I2HcyUNRmFyy0GR8ymlj6wolWsU66tWsnuMyNs4aEy56cEuG/VWt8oZDbudZjjvdLWBEsQLrGXAvEo1UCPgWCCSEm8KWqHMC0v6QBAzJ0AGoot258+YH53+eu2R6DDIQzoUuxJnJPg1/9RNwL4ILqTrL3ZHafHdOtRszr63n+afhixtDWQs1xeoS0NPyVh8GirYAH3tSTxL+I3m+hRN3nswXFAfuX7G+wMqzQjsmZYlNhSp8PxWqiP4LsfYwS5X9250oClMBKzGtsBYiaiCY6cLe+qWy53LMTbisuK6wWBHuukj67pZxowNY6lNLoXBzCG9Gd6HB6J0mrxn2gX/JYSOKcScA9hwKnxNawKkBcBMrTkne6BRueir2ToSQHGb6Yu8li8nVPxLOAMPhKn5I9EwszwdWLhWn5kpzhBzEt3ZQI6f1VeUwlTS1mevh9DKnZEpKaoZbtBOK
 LIOcvevg
 uyHo/Psj1F1w11RphB9G6NBwIYRUqd/54CGB9HspYS531OtMDw9kYnz9Lce/8/hmAudHfQfy5vkBcx7XQ5RBfwSsbsIvB5SPGUrZLXHrnHpM+1QdOauGo0XihoTa3k7tg6OwWNuz+vBGXARyHR5pTgVSoSCep0BGlcSIWRQGE6jnNKOYABwwfPu+hNMlRJnqibOfMarZDwVuVnPW1LGEUP+7SapIJdojN78dWXL1JOn/oBnC7fGSuAFmohpsur6Y4zeC9PtZX8AMzZb9Xewvowf6FzA79ci+2NI5+horx2+2WLx7/QRklFAQcWfsqv9LyQBbE8NdO4NcTt+XHrekIPOk0tU2s6J1aQ69Kdzqimsd9f6ZqGMXzrc8zLeWPdznd0ZC+4sIWB15nh7w7O9nbbi61zHOGdF/y7BKt8AzmCPpyvkIdTU02TZZhUnXGhWHn3pFxfPsNQseULLSZMy6chzEyK7clOReQm2zn2KaLADVbyHXOIaYqV0GR9EeSLbTp5O2/CQyWpDKAN75JuLCcqR2Y34VfXN8O/Xs6LfKDDcpMIqE7CAXTwIOU1r7l171wjl4SfVFrILnzws2XwC7kPvLCVHPLOFiz0oFgkCmPXd0LRIINsxG+qETH1lgMru1co8fGoLSKttsOtS/F4rtyb+1u8A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a filesystem block is smaller than a folio, a write that ends
before the last block of a new folio leaves the folio partially
uptodate. The write marks its own blocks uptodate and leaves PG_uptodate
clear. With 64 KiB pages and 4 KiB blocks, a 1280-byte write to a new
file is such a write.

A read of that folio takes the folio lock and checks the blocks in the
range that the caller asked for. If one of those blocks is not uptodate,
the read calls ->read_folio(), which brings the whole folio uptodate.
If, on the other hand, all of those blocks are uptodate, then the read
copies its data and leaves PG_uptodate clear. For the 1280-byte file, an
8 KiB request is the first case and a 1280-byte request is the second.

A reader whose requests are all in the second case never brings the
folio uptodate, so every one of its reads takes the folio lock.
Concurrent readers of a small, newly written file therefore end up being
serialized on the folio lock.

Fix this by making a blocking read bring the folio uptodate in the
second case as well. If every block of the folio below EOF is uptodate,
the read calls ->read_folio(), as in the first case. The call does not
issue any I/O for the blocks below EOF, because they are already
uptodate. The filesystem zeroes each block beyond EOF, or reads a block
that holds fsverity metadata, and sets PG_uptodate. Every later read
then finds PG_uptodate set, so it does not take the folio lock.

The read path calls ->read_folio() and does not zero the folio itself,
because only the filesystem knows whether a block beyond EOF is zero.
The filesystem also keeps an uptodate state for each block, and iomap
requires that state to agree with PG_uptodate.

A read with IOCB_NOWAIT, IOCB_NOIO or IOCB_WAITQ set is not allowed to
start I/O and wait for it to complete. A ->read_folio() call may do
both, so the read path never makes that call for such a read. The fix
keeps that rule, so such a read still takes the folio lock, as before.

The fix provides a 4.32x speed-up for the test case, which runs 48 nginx
workers on one 1280-byte file. The test ran on v7.4-rc1, on arm64 with
64 KiB pages and ext4 with 4 KiB blocks: three nginx instances of 16
workers each served the file over HTTPS to 16 wrk threads per instance.
Each figure is the median of three 90-second runs, in million requests
per second:

    How the file was created                Before    After
    1280-byte write                          1.255    5.417
    1280-byte write, fsync, FADV_DONTNEED    5.041    5.169
    64 KiB write, truncate to 1280 bytes     5.369    4.949

In the last two rows, the reads never find a partially uptodate folio,
so the fix does not apply.

Co-developed-by: John Hubbard <jhubbard@nvidia.com>
Signed-off-by: John Hubbard <jhubbard@nvidia.com>
Signed-off-by: Carol L Soto <csoto@nvidia.com>
---
Changes since v1:
- Simplify the EOF-folio completion comment as suggested in review.
- Separate the can_read declaration and assignment as suggested in review.
- No functional changes; retain the v7.4-rc1 measurements.

v1: https://lore.kernel.org/all/20261130181703.836051-1-csoto@nvidia.com/

 mm/filemap.c | 22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/mm/filemap.c b/mm/filemap.c
index b74bc1e..b0d93a6 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -2553,8 +2553,10 @@ static int filemap_read_folio(struct file *file, filler_t filler,
 
 static bool filemap_range_uptodate(struct address_space *mapping,
 		loff_t pos, size_t count, struct folio *folio,
-		bool need_uptodate)
+		bool need_uptodate, bool can_read)
 {
+	loff_t isize;
+
 	if (folio_test_uptodate(folio))
 		return true;
 	/* pipes can't handle partially uptodate pages */
@@ -2575,6 +2577,17 @@ static bool filemap_range_uptodate(struct address_space *mapping,
 	if (pos == 0 && count >= folio_size(folio))
 		return false;
 
+	/*
+	 * If all blocks below i_size are uptodate, complete the folio now
+	 * so later reads need not take the folio lock.
+	 */
+	isize = i_size_read(mapping->host);
+	if (can_read && isize > folio_pos(folio) &&
+	    isize < folio_next_pos(folio) &&
+	    mapping->a_ops->is_partially_uptodate(folio, 0,
+						  isize - folio_pos(folio)))
+		return false;
+
 	return mapping->a_ops->is_partially_uptodate(folio, pos, count);
 }
 
@@ -2582,8 +2595,11 @@ static int filemap_update_page(struct kiocb *iocb,
 		struct address_space *mapping, size_t count,
 		struct folio *folio, bool need_uptodate)
 {
+	bool can_read;
 	int error;
 
+	can_read = !(iocb->ki_flags & (IOCB_NOIO | IOCB_NOWAIT | IOCB_WAITQ));
+
 	if (iocb->ki_flags & IOCB_NOWAIT) {
 		if (!filemap_invalidate_trylock_shared(mapping))
 			return -EAGAIN;
@@ -2615,11 +2631,11 @@ static int filemap_update_page(struct kiocb *iocb,
 
 	error = 0;
 	if (filemap_range_uptodate(mapping, iocb->ki_pos, count, folio,
-				   need_uptodate))
+				   need_uptodate, can_read))
 		goto unlock;
 
 	error = -EAGAIN;
-	if (iocb->ki_flags & (IOCB_NOIO | IOCB_NOWAIT | IOCB_WAITQ))
+	if (!can_read)
 		goto unlock;
 
 	error = filemap_read_folio(iocb->ki_filp, mapping->a_ops->read_folio,
-- 
2.25.1


