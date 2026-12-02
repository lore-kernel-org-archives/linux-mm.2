Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E798E606A32C
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 15:04:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=NRiByvYY
Received: by kanga.kvack.org (Postfix)
	id D87446B05F0; Wed,  2 Dec 2026 10:04:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D383E6B060B; Wed,  2 Dec 2026 10:04:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C00166B062C; Wed,  2 Dec 2026 10:04:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 842DD6B05F0
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:04:12 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id D9CB116015C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:04:11 +0000 (UTC)
X-FDA: 85499363502.17.9D619DB
Received: from CH1PR05CU001.outbound.protection.outlook.com (mail-northcentralusazon11010034.outbound.protection.outlook.com [52.101.193.34])
	by imf26.hostedemail.com (Postfix) with ESMTP id D3A0C14001C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:04:08 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=NRiByvYY;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf26.hostedemail.com: domain of ziy@nvidia.com designates 52.101.193.34 as permitted sender) smtp.mailfrom=ziy@nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796223849;
	b=N9KlnVV8GvUi+e4ypzzfr8UFUlbE0fBnxHBD5IFddHwora7V3+vRak640JpRizMkgVKBmt
	DiyspucqxBk0tl2VStr8aXt8kxh0/V1yrM0CqzOpK+L8XCIcq+8y+Skf7C+XgJhi4CPW6R
	Milebz8ycR83bm/4KdbbwzA+tqSD4/c=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796223849;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ybYUMjA0V9pwfK8UErDhK578g0U45+2iC/iA5ql09uE=;
	b=CfnlUzpOVjXxUEFrgRI7lh3ZnhjHTbWMT7mz8jb8btVe3DbS2bzpvhEMl416+WwStndbaS
	S5Hq3AH5WCD5cnawiOy9xXAZyfzOP+oMnq9uyVutf/1L5865oOvTKF3vIx8EC4wEERGkR8
	wecYjxBTycgPSAmYwfwUKQkV8zAzcXI=
ARC-Authentication-Results: i=2;
	imf26.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=NRiByvYY;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf26.hostedemail.com: domain of ziy@nvidia.com designates 52.101.193.34 as permitted sender) smtp.mailfrom=ziy@nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=m+wSFaOXIEfbqqN1PZzJrooh7ICDs9g1h1vBMmOFQpRmpRfAdW8l2gpRM55GtgBZ45Oif8EJHWZAkN7U/9zzqL0Qd+9/hGsOFovfO4TI3e59bLsPOnOCHLWElROzv0ZTZMIzioK1cP/1IFWHSlO3CQZvPlgZecTI+33KfvPSyxuxcgIbziAsZMOOWjkOlVAon6CGL4G0JQJZlYyGR54TlOWSaFD3pLIcUTTh9kbnlQ0C7E8x5Uonni5TVpXCm20NAU6oh3xeh37gB3YCdC3zan198gWSH1DUxKlnRzfIclIjBO/Ywr8LTf4dicPK1hKlWsWsq3L+YezwbxelYrwqEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ybYUMjA0V9pwfK8UErDhK578g0U45+2iC/iA5ql09uE=;
 b=g75OjPvs6K2SZPP6tQs8HACR/VxcC7fQk+iQHEKQ5/Qv4IptCHH+cw2j0O8Thi0x6Rbt+Fy6dI3VWksGiJLbOBBel2rP96Ky8+etvXICofsfBy3HJu0rXGFcw8FpEUxMmfXrTMbChW66Lk2HlMXpyUhCw6tT1hWLKtE+YguzsCGm2usLYDRd8SSd5gYPHgWkwz9SPd3kohWMHhJZVEoKoYUpE1XuytAQ3Tv2Tq76V+njd+RBOIoBV6WMWJ4wFXm/nbW2Z+LaibBc2Xxk98v8g0c5lFC5Pi/mOQjYSvOBU3uLdHm8h5Ijl3GIdfyby+KDWQ1kEzzq1N7Rui2XL7IUuw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ybYUMjA0V9pwfK8UErDhK578g0U45+2iC/iA5ql09uE=;
 b=NRiByvYYNI1XRbJmFlDd9+36+wVFQBpLggAKdfjAqlCGdHhSG16e39KRIrGa00ssEzJ4wAff/m8diUrty66/kla3OMWTfBzuMBr+ctpkPwNsFfs1V1APPJ2ZbFWmonY6i87go11rOguFOHBNlTu/6a2ijzLtgUITB5auSsWAprPw4zmuVUsNjoAB6LlXosRm5PzUy0mxmtGvWoqAyIDzz6GJV44U6CMUTen6DiaPtoLXEuxpWJNimpNagkEXYMNvYxhzJrmUqIRuYOLZD0L2f/H2dal6iU5CSluhMcFKJk6j9tOsEyhfOnKjHfAPJJ+rTMOavDtGwZFoKVn3xLrzlA==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by LV0PR12MB427133.namprd12.prod.outlook.com (2603:10b6:408:608::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 15:04:02 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 15:04:02 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 10:03:59 -0500
Message-Id: <DNAC7KC3R1HQ.3SAT54TD49G0W@nvidia.com>
Subject: Re: [PATCH 1/4] mm/migrate: preserve PG_dropbehind across folio
 migration
Cc: <stable@vger.kernel.org>
To: "Usama Arif" <usama.arif@linux.dev>, "Andrew Morton"
 <akpm@linux-foundation.org>, <willy@infradead.org>, <jack@suse.cz>,
 <david@kernel.org>, <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>,
 <hannes@cmpxchg.org>, <jlayton@kernel.org>, <brauner@kernel.org>,
 <tz2294@columbia.edu>, <ritesh.list@gmail.com>,
 <chentaotao@didiglobal.com>, <bigeasy@linutronix.de>, <liam@infradead.org>,
 <vbabka@kernel.org>, <rppt@kernel.org>, <mhocko@suse.com>,
 <apopple@nvidia.com>, <byungchul@sk.com>, <gourry@gourry.net>,
 <joshua.hahnjy@gmail.com>, <matthew.brost@intel.com>,
 <ying.huang@linux.alibaba.com>, <clrkwllms@kernel.org>,
 <rostedt@goodmis.org>, <linux-mm@kvack.org>,
 <linux-fsdevel@vger.kernel.org>, <linux-rt-devel@lists.linux.dev>,
 <kas@kernel.org>, <riel@surriel.com>, <shakeel.butt@linux.dev>,
 <kernel-team@meta.com>
From: "Zi Yan" <ziy@nvidia.com>
X-Mailer: aerc 0.22.0
References: <20261202142513.2951661-1-usama.arif@linux.dev>
 <20261202142513.2951661-2-usama.arif@linux.dev>
In-Reply-To: <20261202142513.2951661-2-usama.arif@linux.dev>
X-ClientProxiedBy: YQZPR01CA0154.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:8c::13) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|LV0PR12MB427133:EE_
X-MS-Office365-Filtering-Correlation-Id: c8216546-6484-41dd-1612-08df5085801f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|4143699003|11063799006|18002099003|261009223027099003|921020|22082099003|56012099006|10067099003|261026121527099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	qLWn7nwJNK2AoousVrenbyyotOT0DB2x3eXOj1He0iUMItmVjEexUbBv+hsGAB88JPCA2Om2bphOIJ67w+6zzL70qV7XclNNX2wT3KODwxqe9XpkGzIyhWbE33t+3zW0MjqdqSXgJ4J+WVDoVPCMLsjIzC50gRhdVqhoMVMmUuljyvb+R9iYdBLXW9yjCx0KCX9mP5KdoIEx33V9JT3cCD4NlBrnNxqmPuIML6ocUXHjYMOGLyrfY8tQnuXIXoNvLuAQceMBGLeIiJ/g0ieAgCURnD/8msmCCILnaV63CvXVrWfhsVMmmEXkKbRjoYOgCbSF7pWaC6ZuYkDE5nesi2rO9IEHc11iyz+rijJv6aDCAg+su9ccaP3f8K0G/cUHu0CckN53lBDpzIdW7aYZwm1rWDsoXAJbnxl6J1Gi4Sb0WzAi8xOjsNrg5gsN36WaCgohQ5P6zt9jH1M8kBdHXcpXMqECtBqq6KO+eY6GoUh6ny4oQ6U1MXqLNWocL+kPco3ZcAAP0/yl7OSxW/TJtgQsPasJxXoXv1HIBZiC4odtAibBuTql8EdB3awH7/MGKyjBAoeUh9yX7Ys0pAztMeUuEd9kHX5LaDxYX/SYPcqOijeOSqEHgxXSxkLc8DeCF/yZ2IYrwtg7DShxGYvNVxYacxEamHtkmoPTiw5xqNBna62UOxREiVvEJPAdprqOL2yfGfb8Cxhgh6jAfaIMVw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(4143699003)(11063799006)(18002099003)(261009223027099003)(921020)(22082099003)(56012099006)(10067099003)(261026121527099003)(261102123227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MGc3R09EWWRVUFFPUG5RcThyWG9ZSEdHZDA2YnJ5OElCczJ5R1YxbU1VZnFy?=
 =?utf-8?B?c2x0a05mZzlUNmxKVExaL0k5Wlg0MWxsSXBDTkhtU1RNWGR2ZW5yLytTakU3?=
 =?utf-8?B?bXpqL2tUdWNiS2xETU1BdXVUd1RnYzRQd1pQWWllUzQ1UGFkRzMxZUJBYXpM?=
 =?utf-8?B?Q2JGcUdPZWIyVmhkdzR4bVY1WWxlMUFnYXdOOUJpT2VBWG51Tm9BL0hqQkZ2?=
 =?utf-8?B?YSt5ejFaRldGR05uc0pFNmc3aTZVaVB1MDFyQ1d2cE9PdjVQd1lGdXZ1NzJl?=
 =?utf-8?B?clQzMGtCeGkvSGhGbk8ybjM1Z3FvUHk2ZktuRGVoZDlQMVJueERJdWRqS3hl?=
 =?utf-8?B?OTRScFVQUFNtS1RKamhCRjdreG9jNHpKaDlXY3VuUXQ5RnN2Z0VLY2w4U0lu?=
 =?utf-8?B?eEVkSDlHMmFva3ZyRFNyTHp4TktqZXdPQklldjJqWENJbk1qWUVkL3oxcVZ1?=
 =?utf-8?B?dGdBSGkvcGwreGd4OXFJTEZDelRQanAxOHJEZ1RHMS9xSmVJdWNUMXdyR1pS?=
 =?utf-8?B?d0VGWER4T0l4OU1DSFZpZWtkQXR2bVo1ODJra0t1N2RMeTg1MGFxUCtNb0Iz?=
 =?utf-8?B?bU1RRmdQSlFnTWRuNng2NjhJRGdTUHQ0L1lpMy94UmdzUk9QNWNIS2thTk1Q?=
 =?utf-8?B?UGpOaHJqeXNzUHhycWw0MFBhQTliZFptZFFLM2xmeTlUZUMyd2Q4QllocHJY?=
 =?utf-8?B?NG94Qzc0ZE1jaTVaa1U4dGo0cmdQMndzTmw0T0pUdGdIVjEwbFlGL0ZOd0pP?=
 =?utf-8?B?K1FHM0xMdFJrZmQycVJiY09WYzQwR3N3OXJCcnRDTkRtSVR3R21kMUhIakVo?=
 =?utf-8?B?NjJYNDNINDM1dTlkQ0tzeGFWRkdvUkdoOEEvcDY2by8vclYrWHZJY005RWx1?=
 =?utf-8?B?Z01oRk95Zjhpd0dKYkFUbCtyNHVnZWo2bXNTTGptSUJCMTM1NE9IRWIrTlpU?=
 =?utf-8?B?NndhWWQ1UjVBY2tJanF3cFE0NVIvN1dFZzlyT3Z3VTlwd1hTbkdOQnZmMjRV?=
 =?utf-8?B?ZHh3QmZKZFpCSEFSRVVjMm0yU0s4c0l6dTc2cmNQeVp2K1Jid3FwYzE0YVgw?=
 =?utf-8?B?WEdxc3NHUXlxWFdUWExPWW4relZlRzJnVVlaMjdNM2k5QkZDL0ZXVUlTdWlV?=
 =?utf-8?B?RTVMNy9MUlBaY1Z6eS9meHYzc1lBdHZqWjZJL1N6MHNVN1ZJaDdYSDNFMnRz?=
 =?utf-8?B?Ri92azhtVWsyODhyUWY1MWNwSFhWWDYwNXFJWldDMVpweTdzTVlNRmlERVRq?=
 =?utf-8?B?aloyckUzcUNNVk5PemlLT2N6OUVNVlZYV21mUEpWWVRFaExYZzhVM29yUmRl?=
 =?utf-8?B?TEF6WkVTY0YzaUFrY3JLbVU4RnBmWkwzZmEzQ0pYZ0ZZT3djYU42OVRTZG9l?=
 =?utf-8?B?cHZBZ1l2TFpFVklMcjgvcnArSndtYTRsaE5Vb3RhaW5HdmFaUWw0Y2VGa3Vp?=
 =?utf-8?B?OTFweGJHV3o3WVYzbkp0TFlGaUFMMUQ0U3dXQ29LNHNOaGJCVEdaaUJOTnRK?=
 =?utf-8?B?eGNZTVB2L3ZUek5VV3lONEJ0VE1INzk0ZFVYS3JXQnpUMDg1L0piZHpuaTJi?=
 =?utf-8?B?eFVGdkloaENsNkU3a0NLMnhFS2tJYm9ycFlIVzFVaU4yTG1sTFdQT05MSUxM?=
 =?utf-8?B?RXhVTlBtdFVSL0hiUTV0TnB1TWdHZ3NtOGFQUzlpRyt5akFNL0JoZk1Wa3pu?=
 =?utf-8?B?anQ0eWtBYUtlenZBYS9tR1pMQzNJZXovYU84S3JkMmVYdjZtdHlmUjVzOHdK?=
 =?utf-8?B?dXZnU3NXdXBDeDRyalB3S1B1cHlGNjZ6dFZPLzhwL0k4TUp3WWRCOW8rS09R?=
 =?utf-8?B?aTFwK3d1RVprRFo3ZzY3YkdmbGJtYWZncCtxNkpaOEhKd0tYdWgrNVZqcDBa?=
 =?utf-8?B?M2VZbTkxZXVpZFlEVXFYc2gzZ011ZkhKUWYrd2FpdHJEcnQyR3VDV1JLVU5y?=
 =?utf-8?B?RU9TUk5zSm15L3FMTFdFMDMwZ3RZRVBEeFVVNE80dHA1bmdTaEU4YVkyVy9w?=
 =?utf-8?B?UXF5QndFaU1jNkhBMUgxaHNNZTBYUlYvQW1YSGw5SGJrODhNeEpCSXJZaFU2?=
 =?utf-8?B?U3MwQUpVcTBwUW5HMnA1dXFVNi9iUHZtOUkvUHZnMFRiSUV4eS9MYnNNa0py?=
 =?utf-8?B?dGw3WWRSN1JrZWErTWRLeG1PL1VOTGg2Y1RCekJXVG9ZQUxzSlRGamJYOVIr?=
 =?utf-8?B?RVU0dGtqVHZvQVIrRU1IMjdtZlUwYmRpbDRoUmFDN2xwMmZmMGx0d0tIMHZW?=
 =?utf-8?B?YldtU2dzbThXdGZlOC81cTBJK0t3N1JsOGFtOG1HTCtoSmlqQ3JNcFY2SjRo?=
 =?utf-8?Q?4kZig2zYS+HqrD4/5b?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c8216546-6484-41dd-1612-08df5085801f
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:04:02.1678
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RFTUZ482oBSQty4A77WpfPSUdRm6wmuJ2KuN4Vpp0koyz9Mkhva1CWXgYSaETSVl
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR12MB427133
X-Stat-Signature: 4q5hkgpynsbyn16h3u6ugsmd3dukbugi
X-Rspamd-Queue-Id: D3A0C14001C
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796223848-711071
X-HE-Meta: U2FsdGVkX1/+PGU+x23cpch61hAyybNiaTuJDcISCHMzSEv4DrqoJmjQCC185y8uzaK3dg/1qh1mfoagB3DklaRkquEu+xmvvRIdPheRklG3u/BmN7eAR1pjo+YTq3fnpbymSrThxBq+XBLKGLvrBxwpVvTKf8t5uynPqWvCwkiqe02gz5eUBpo4VR88pRLQqrZgt6rnSmsPwHV4dzYpRdX/FmymYLpFoC8D6GABgInASynIx0Z0ekCFvtsCOkNcBhVUsZyq/oJTG+GY+4exkwG4snQNpl8kYLdqlGPf6fbOJLD2OxpR3A2D3hx6RKH2SGDw4TR7zLQpmx0vQ5eiNj0ewi68jt1vIRkdG2+l+CGWFzE2r5Y0mwLzD6Wl/3u+pq3/nf6J2W4vTGe4PP0Ry7n8hdCzgx9JKFObox97gYWBerMsbxpzXNB0b8glKExv80EAJu1HSaPr/NjdtmZ0hn4oUSpC9viUNAqIucF5Ju3SyT9nJOHeKczJND9NWH4dgsh+NFEK1YxPwZtb5wGo0P25ZWEtvhT5U06LzGbw9PPanL9fv0Cy+MNkREUmfp5AfE6Ztz4UB+e4hEubibKk0+dX0ZZM2m9aPX9xPjhqxCGj4+IENfX3+rtQxSU0NxXlcBq9gAI/1PCpMFsTayQm/Nh306ViQvhRZY7TZEda6Ms0rpDyiMHIgVhwJQXZO88ByYkEKk2U2mHdTzatYYJXyQ78HBTR3i7txizG/H/JUUPsUljN55X6IHHjCxzrQ5ztwwNCD8Kms5rB1PlJgByp74FEj+0LFr0HzjBDaR57HGNKhJAjxlPtlBLUZHLbltNPb2vUk6AwydcxUll7N2I6cSaOOCzU6JBRl3NO41XoNj1mbmrg/lwKaqCbVFhOAUFFqIIMNI1IxvB+RWy2qlYUIWBYZ1wIMPGAgwigfQwiQiZWNe5XMS++2cW18PMIpydTFKkg+nTE0EyuKrCAfqd
 i4TZHbhk
 jXICJcKbiS4Dh6aMYQ8kz6zz/ULnQSmg/xsluJY4JP7GJPYH8bQek13LJWtQisfEgqfQdTO6K0+DIfbym4sAPeVbiCnCZ87t8ys6Q9YVloMqt3J2Z+SD48Vx0T/LbREwsZqIpmjXTRlDeWOgFSkPF+IfmF62Bi8NutfnrLgL+281TJFUY3vNEn7bPAj2ihcFYVRHeQlHoXADHxVcqiyWjDq2/QEMZcoYDij0J+mSy/1irhDjOATtEIEbDES1tud0JIEZD7H3lMJKYsGVaodFWlQM//T43fPyI0UWRD4+JX+jYpSgWZjnzvfxKN4zim1iCiiiYCvtCBMsAsfAqygyRV5t40bEKqewWA5vnzdFPxqRL6100T60W7+WpyBwnCA/Dcph7gf7F2NpLioO+hX6K0yk+iPQt0WwtMWkfwvoSp3+ZHhaC9WBSZ5s3Jn6tCPSx1Yn7BZqVqUaNvs/EgbPLEO0+hmAB7+1IYq3nX0qARQx89VLP+/TlGOJDHUjALc/OaG4xv/vgq9gTFtugeEwFELBdxJhxqVWKR7rShSsqbXWeLFgouqXR6HP1r1fp8hOTC6SUwkeJpoduFBuoIO8ufx7/VV7dOg82l5ale1sinGsjkOZI8AA4W6pHGPeOodtSUGTuXZuejrShdPv3LIOgPkacHgI4wE2m5Z/s839Qf0WwawEsi7TPB4xtKkYkJWsKgAWk8Y3CqibH4xbv1CJqGJNTOlGZBZmPdcm0QSCZWhKlcf1zt/DB6cporRAYCAPwrbL3ATkwceZOIv5lgeVq1vmChb/OOFfEfxXqOCpCdrq9KAawqtgz/8nxpOCCP5M8qZEX5tTuqKb86nxHnyVgjHifEGSudL8qxBGFOsVM4p9WyYQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed Dec 2, 2026 at 9:24 AM EST, Usama Arif wrote:
> Migration moves PG_dirty to the new folio but not PG_dropbehind, so a
> migrated dirty dropbehind folio is cleaned without decrementing
> WB_DONTCACHE_DIRTY. The counter leaks, and every later RWF_DONTCACHE
> kick asks the flusher for that many more pages. Copy the flag along with
> PG_dirty, before the new folio becomes visible.
>
> With RWF_DONTCACHE writes and compaction running for five minutes, 1313
> to 1709 pages leaked, all of them migrated.
>
> Fixes: 88d6f128d06d ("mm: track DONTCACHE dirty pages per bdi_writeback")
> Cc: stable@vger.kernel.org
> Signed-off-by: Usama Arif <usama.arif@linux.dev>
> ---
>  mm/migrate.c | 3 +++
>  1 file changed, 3 insertions(+)

Makes sense to me. Thanks.

Reviewed-by: Zi Yan <ziy@nvidia.com>

>
> diff --git a/mm/migrate.c b/mm/migrate.c
> index 96b66a272379f9..81a8e46778610f 100644
> --- a/mm/migrate.c
> +++ b/mm/migrate.c
> @@ -663,6 +663,9 @@ static int __folio_migrate_mapping(struct address_spa=
ce *mapping,
>  		folio_clear_dirty(folio);
>  		folio_set_dirty(newfolio);
>  	}
> +	/* WB_DONTCACHE_DIRTY counts pages that are both dirty and dropbehind *=
/
> +	if (folio_test_dropbehind(folio))
> +		folio_set_dropbehind(newfolio);
> =20
>  	if (folio_test_swapcache(folio))
>  		__swap_cache_replace_folio(ci, folio, newfolio);

This "test then set" pattern fills the most of
__folio_migrate_mapping(), I wonder if we can do that in bulk in a
follow-up cleanup.


--=20
Best Regards,
Yan, Zi


