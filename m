Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B2765606A33B
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 02:39:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=VjXuVjYn
Received: by kanga.kvack.org (Postfix)
	id 9F09E6B05B4; Mon,  7 Dec 2026 21:39:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9C7CA6B05BC; Mon,  7 Dec 2026 21:39:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8B6C36B05BD; Mon,  7 Dec 2026 21:39:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 2EF796B05B4
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:39:57 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 84641120B4C
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:39:56 +0000 (UTC)
X-FDA: 85519260792.19.112F23E
Received: from CH1PR05CU001.outbound.protection.outlook.com (mail-northcentralusazon11010037.outbound.protection.outlook.com [52.101.193.37])
	by imf03.hostedemail.com (Postfix) with ESMTP id 914CC20003
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:39:53 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=VjXuVjYn;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf03.hostedemail.com: domain of balbirs@nvidia.com designates 52.101.193.37 as permitted sender) smtp.mailfrom=balbirs@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796697593;
	b=8VtCCVpKz8z0P8yUaKb+h8hqozNsmg+yMAmI2orEzur3aHdZJBl1kZoLH5E6cu2Fkqoxtn
	ZdQOUHfn/pfjXp6IgpGlExXhcAffBYbU47TmPMAqfLkWPisQM1g3Y8pROr2Q8BZ8cPAXN9
	EdRiUllAQ7w85cN9c+QzvUK/w0lAfM4=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796697593;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9LeWbEyt6KMWYrJ5B0HJD1x02KJu0MfNILQlyWDRPoc=;
	b=zeHdXuO7I8+xZWJ4rISbIUjKYtnPRU95K4PyqtF19FqpcPmGnTmicD/N8XGAhXPs5gMw7k
	12OrHxJKmbibejv8SAnF7aZacoluw7N0Ju98Erl1jt6pQQg2FRDA0pkwaftm3KcNct6OsG
	hnFTWuLhvv58S+6/bGhUm0zcvb1wj6o=
ARC-Authentication-Results: i=2;
	imf03.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=VjXuVjYn;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf03.hostedemail.com: domain of balbirs@nvidia.com designates 52.101.193.37 as permitted sender) smtp.mailfrom=balbirs@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XXizGst99FZzq+/SuDNNcG9TpxNWmlSX2Ssc90CXC2lqBlCt1RR618jG6dbdPtDU2YS3UoYfKSxCLsutDG+ryvvUSfX7jM56BlVS1N/EHD4gK0sQ60zEP4eoWcVjsVTUjwcDtqjuyF+UWWWsjmKnm96nC5ms3ZrV8bI3iZNWUFyL/swoQyfrbAiFt0Wn5ddl5pXhbnYBG7kyiku361bpwNZ+mVR444zeBWA9NyvCn918udpYXrScnUq4Q/NMy7FeSSaFTrxlFG35pQ0P/zeFeqQif7NC/Cuc1y4BSAgOEMCkGf2QNWQidGEi38s1ZgHYWVKsMJR+6Uf+lUFbPfYHaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9LeWbEyt6KMWYrJ5B0HJD1x02KJu0MfNILQlyWDRPoc=;
 b=K6rwII3OLW72IjvMVZy+W7eV6DzyQY8pTo+htzeJYPz8bKP5Pkd3YKjUPu0LzHYbCfuJ+ZnomCIPHiF/9/SOdHiu4GcLr8LW6qsNz2NHsrHzMw4Hv71awsHqnD0XxuAOI0dGal3iALTN1AEfYHmon9I2zRhccZfjcVl4Ua7yLFSi8AgOelYPx1WfWdZ2uP6jhhOlLMDP7nQwNIIYO8EIw4IJxl+aeieFWWBBJNdCoeV4QXQP0NoYiLk8of7HYiGI951jh3XDsnJX/kakLf7C++cl9YDFZgQNwJanC5kRkM5km1xGjQgE7T73FEYuKl7WKqcQP0omWf+uCjOc8h6nKw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9LeWbEyt6KMWYrJ5B0HJD1x02KJu0MfNILQlyWDRPoc=;
 b=VjXuVjYnaRJWuPj+LI9aZbVIjrekFeekZFLwO1HT/DxQ+hi2MrOfF/DcKj/07Q+8t/Kc9RVAG+LFxZJCLcB09IGTxVDznNFDVjlD4kGvMHM6k8LTp7m5BPNoEJLM3UoVN7PpIdxJGT74w/2hsXOu50Y10dfnaRvZA203ITEYWlpAtt5dqoQBebQpz+Ko0mAUR75s+PSKzpqKUqDLdVl+OHs8uBNtveFi5kCl1Jak0mQeWgnpOvIksj72j/tff6wvXFmBICOuX9ugolsBK0PKGpyQQnirrXhXJeIzYdUN4dNJSU2qDPD9E3hqaez8V+HHzK5c7OMcEHywHFXFlBkXlw==
Received: from CH3PR12MB9730.namprd12.prod.outlook.com (2603:10b6:610:253::9)
 by IA4PR12MB9785.namprd12.prod.outlook.com (2603:10b6:208:55b::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 02:39:50 +0000
Received: from CH3PR12MB9730.namprd12.prod.outlook.com
 ([fe80::843d:c1f0:b2ed:4128]) by CH3PR12MB9730.namprd12.prod.outlook.com
 ([fe80::843d:c1f0:b2ed:4128%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 02:39:50 +0000
Message-ID: <d9d77375-f025-45fb-89cc-c172b5cfb285@nvidia.com>
Date: Tue, 8 Dec 2026 13:39:38 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] mm: Generalize page fault trace points
To: Nam Cao <namcao@linutronix.de>, Steven Rostedt <rostedt@goodmis.org>,
 Masami Hiramatsu <mhiramat@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>, James Clark
 <james.clark@linaro.org>, linux-perf-users@vger.kernel.org,
 David Hildenbrand <david@kernel.org>, "Liam R . Howlett"
 <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Justinien Bouron <jbouron@amazon.com>
References: <cover.1796634200.git.namcao@linutronix.de>
 <456802cc128c99acf6520de7c445e32bebbb6377.1796634200.git.namcao@linutronix.de>
Content-Language: en-US
From: Balbir Singh <balbirs@nvidia.com>
In-Reply-To: <456802cc128c99acf6520de7c445e32bebbb6377.1796634200.git.namcao@linutronix.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ME3P282CA0170.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:220:1cb::6) To CH3PR12MB9730.namprd12.prod.outlook.com
 (2603:10b6:610:253::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3PR12MB9730:EE_|IA4PR12MB9785:EE_
X-MS-Office365-Filtering-Correlation-Id: 0ca9de94-5ec6-4997-2b7e-08df54d487d6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|23010399003|366016|1800799024|4143699003|11063799006|921020|18002099003|22082099003|56012099006|261021123027099003|261102123227099003|261028144727099003|261022105027099003|261021121427099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	t6xXgOId8+BbYLeHjErw6zoAe0BcLr1ekLOXgoE4RaUXjSNWazj8F9GpTdroNbXAG1VlgM3C7/H9RafjJIkVSxvnA7QPMzGUwd/1W8ja+syctDvufwn8+ivRk2aam0mp5XBfvTQ8oj6Ar8P9ub3BCBrBzL4HCobQX28+zDQQ/y232moa/a+xptLhDjjojsqLU632xqB3yImlJR5b6V3cjZhfU72QvhakQ72XBDjiSlCJ1Sr0bBkzF98FWUxNuH+rRcAHvJe6EEqQXUhmOpqMGOi7n0egWbb4OvSf2DMvUhVm7SUJD/QVfQ+NFfffd2X3uuPEw6OFl1+ZQNRuiAHjBOMHUam0NhiwnRD344NzIgHUHtJCDbhXHTwUN6VP8h0Ukn/OBQAYqswoila7R9cv+nnk++tnJw1tyfaPfKTqvAQkEBc/Qk9QRv0P+JVpre9dbeBB5uSNbI4+OXImyNHggSvx6TDYp0v9qPLsoMT3tEQiTyNyeAaSDlwPfaD7XNX3sd+I2eANqRKL2659H4bAH2mMpSUVoa3MiuifCIO3DGQI3/zKNEan+5+Yw1CMECjNDCU0GRrt7ynefYnG6bac481uGLG3lA7WdrpXx2C6ox9Mu8ejNaovrEEL6RCBhlUfqKDwIrXxPh+lzwIUR7n3ML/cQxnq4X5ymXsXdgpZ5oYQU/XaBPdyFoYGuNnh/fh9h2KMp+AIW2Q7yzTNU5MVBA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR12MB9730.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(366016)(1800799024)(4143699003)(11063799006)(921020)(18002099003)(22082099003)(56012099006)(261021123027099003)(261102123227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MkgrWGh2WHQ0YWRBTFZyMDE3dWliTUpGSlNGaEdobE9TenE4MVYvbWg5bFFq?=
 =?utf-8?B?UC9iYVV3Z0krS0VJQWhjQzdYVitVeTlBWWFvUDE4U3FKcnRTajFsMFRMU3JV?=
 =?utf-8?B?NDBIN2hzSXkrbzBpWVBUSjZRTEhRcFVXaG4wY0ZZNlRuQnROQkplc2NnTVJi?=
 =?utf-8?B?SDd1NFludE4zbDVDa2NJcHFsTWNXd2lLS2MvZlNwTHJhdW9FRDZuT0dTc3gr?=
 =?utf-8?B?TUdhUUd3TG9zbWxyOEtrK0t1MHA3TGJlZGNYTkZPNXE1Y0NOVXZlbSsrTjg3?=
 =?utf-8?B?ZEpMdDlWbm1FbmJaeDdWcm5NRDU2RHVnSVpGa2hUeHFjbEh5OEk5MEJSbW13?=
 =?utf-8?B?Z2RvbEtSTG1WYTJtRTUvVzlzaWkwMGFMUnF0YkRiUENiZnRzU3lodUQwa04w?=
 =?utf-8?B?c2hMM1hkMUhTNVVJQnRsZldvdjVmd0JpU0Qvb2xwNk0yREJ2YlMyTmZPT0p1?=
 =?utf-8?B?RUFNSEhpbWFBcjNXVk1tOGtMeHFsNEJ0S2k2aFllT2laVzZncVZWLzdEVkpY?=
 =?utf-8?B?YVBXK1lRTU1wQXdjVlpEWGNWWXhSUXpXdXNMVDhNM0c5ckdKbmEraHVTSWdZ?=
 =?utf-8?B?cDhZY0pGcXlVbGFQaFZwUm11YWprc3E5eDdJTmcycTI0RW14cTBQYS8rczhr?=
 =?utf-8?B?Q3N5N0xSamw1ZTM2bTE2K2dxbnE2MjBUMEh5bjJ1Tm1pRzI4Qk5tTXNzVmt2?=
 =?utf-8?B?SlVTSVZERFZlRURJb1ZUUWI5K2xUR1N6cEtlaXo0emVWRVdrU3AweTQ4OTNm?=
 =?utf-8?B?TVQyOTNpTFhMaS9xbWVyQUxOSlB5b1BOSFlkbElXTTJQSisvMnM4aEFhMjVM?=
 =?utf-8?B?cHB4bkt0QWkwQk9SZGtVN2FnaU9WYTBxb0JCRGRqalJDcEdSTEdlQmFkVml2?=
 =?utf-8?B?M3FaUWxJSkI1V2dBMGJEWXhob0hIKzBzRkJ3T0E5YURWdG4zUGxoOEMvZ0Ja?=
 =?utf-8?B?TUk3Nm5lbld0dXdySUhsY3JBRTRCaFVWOVp0VytKQ2E0c2pqUHMwaWU1cUF4?=
 =?utf-8?B?b2FhcVlEQnlVZkwvRFVFeGhkbGRTSFd3T0M4bVlPRFdPL25DN1V3Ym84ZHMv?=
 =?utf-8?B?ZlpydnJUTXovUnpsU3lrVHNXcFZSdE84V0NjOUVIZEdreVkyaVRkRnZ2M3dh?=
 =?utf-8?B?WmlQR0FCVVVXMkxPamJXZTBsQzM2ZkwrVzg5Wm8zZzhPY014ZFlkQm9iMXN1?=
 =?utf-8?B?T2hoL0ViVW50L1dVcSs0b2lvKzF6K2FwVG8weUNKQmxtNW93NFYybWRsengw?=
 =?utf-8?B?MWR0M2Zsalo1NFVaYTZTckdqeTEvdWNnaVZld2RvSmsrM3lMQUdvV3g0S1Ar?=
 =?utf-8?B?YUJrY1o4SFZmWWgzNTNkVUtCcmlRbnVUVzlFOU5obFoyNzF5dDBVczFkRU9K?=
 =?utf-8?B?dStEQ3JONVlxdmsxbk5hSGZ6Z3l4aGc0cTNTcTVDdHZxZnh2NSt3NHhiUmhw?=
 =?utf-8?B?NTQ1M0RPZUNHMVNwT1dZU2RaTVgxMDg3ZTVBRHl5RHNKY2MvQXR3cVJFM0lh?=
 =?utf-8?B?QllnV09aeWk0ZEkreWFpOEQvWStIZjdaOTNTb05pbVMwenBtd2xIdGhrczBX?=
 =?utf-8?B?MThaVEdMZlpwUUxnUUEwdXRwL0lCK1BDWkp4RHNDNVJGZ1lJd0FsM1hLeS94?=
 =?utf-8?B?R2FoK1cxNndxQ0dLRGJmdmVnSmdpSlhvUTQ5V3NjUWpmRGl1UU8wN1c2VTIz?=
 =?utf-8?B?TzAwbGwxNHNNUlRSc1B6VUpsRk5oZysrYTNSNXdDTzdnT0M5V3ZBZlo3MWgx?=
 =?utf-8?B?TVROejBGdFJBaEYwc0JvcldHWlRpRGFPWFJIZ2NBa2dXeGdkYmUxMEtuSWhs?=
 =?utf-8?B?ZDhhZGxySlJvZ2RTUzdrM2pWVUFFU2NKbEt2QnJxNVZ1MmhnMEdaeFhKVFAr?=
 =?utf-8?B?SFNxK1kvcVF2VzY1d1c3L3dKbC9nY3BxYm50OWxiZjJnL1V3ZTJUNWFyMk0z?=
 =?utf-8?B?eGwvYzNxaGk3UkpGdHpxaEdGbyt6aUJlS1pJNkRxMmhNUGVDRlRsU2tSd2Rp?=
 =?utf-8?B?VVQ5VzV0c1ZoYmkrK0c3ZDRKTG4wM0xiMzlYV3M0U0RFREk1OUVlUGZjMmNH?=
 =?utf-8?B?dkRDZ3VqZWN0Ty9kNXB6enI0dG5zdGFnRWErUEhSNkU3VXA0RkR3MWJjVVBS?=
 =?utf-8?B?MG4rUjdINkFwWXFRVTNWT0ZEd2gyL2NjUFhFTkZjWWtGTUlIZzZxOUQ3VElv?=
 =?utf-8?B?T2xqemNiN1E5WUxXOE5hbjN5cEtkUTlqais4T2YrRnlJOUxBRk1oR09pRmxR?=
 =?utf-8?B?NFIwTDBwRmpuc1ZyU1hSM0RLeVVQN3pyQThJWUFuYXlhUEh3L0d5c3JHODBQ?=
 =?utf-8?B?MnlIUDJQVmZ4QUdOR2M3ZDRSYlV1OHRHZHVQWEpmWFFPQ2ZZVHEwdz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0ca9de94-5ec6-4997-2b7e-08df54d487d6
X-MS-Exchange-CrossTenant-AuthSource: CH3PR12MB9730.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 02:39:50.1309
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QWkrdAxcMt6EIdKN9oihPlN8JF10X3Yw9g6o/ErNL3T8EY3zVju14bR3+e9gjK9SGmgF6V63iNgwHtHPWJL+4Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR12MB9785
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 914CC20003
X-Stat-Signature: nkns3jix6ozn4ef1jihgccftd7nj36ho
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796697593-27472
X-HE-Meta: U2FsdGVkX1/iNndrls9/RyTqN1VZLTw+vRTg2XGW8LTXhfSirG08QZ1TQhFS70wia9xTIjB+kKf3qXd58RvTa67Si2JeQU9GT9gqs8h5dDJemBNHpiiyGwidG9DqF/JkHBsiNiwpuVRUBjbDrCmId005uX6LaSlYUJCvpdo4oH/pA6NparyLYwzwWvETx/9uTln3TlX/1O6pRSc7m3HsHgB+Zp9XJ0+M7ecM0g1gf58AjrT2nDhbRG0bk3Vw5VBAMiXK926V8cGLunLPu1K/YydhpPJnGK2vrb5fLzs+wRFz/HYbVzBpFNmcCC1LkT/ojNIc7Qqq9YaBE3dk9rNhYeoXFw4UtvnKROpGNtQg+NwuAIyIfvY9siRpatcXBN6Vobby5YYuXf7hIGNX2BWxqBEtPeKF4Rr+e18/4AlslidcUzzQs8C+tL9L195+MsHTA7t+4x6hKqoBt28jsjjuFTgx+BKVdtmNinmFLpkoZQd0NlaC3CyKlG4jee58afRKhBz51BpzTZQ6mPRyM+kWEaKu4DA2h7Rzjf3wL8NE80UWjetVhHP6ug+VTSnYoeTt0PU9KBLVtZRwnl7fd3vFU965Y9AIWh6QqrSOHurK2hLaT8WSBkBpvLrqwLRYgU1PyGPPpZftdjyvq0dHI/rvVnRhf3/v5e/gylo6BJzK0BFCIET+RDCoaIacMhlMN9WCvyC5jznaWoAjT9EMuLiV97qqafxzuWfsdnPlI/DcgShneipvs4EaTw8UwpcuOEQdvSBEmunDB2GJSKT7/Y2a/2Jxkooy/9Vp5tkdfe8yYQBCtHlQlVbTAqg0f/yAavpegPVW5IeOlufmwfseqWL4JUffSHzCaCv0Hq7Osvmg2jKn+rHGY2EIafwgGr5XqruK0DTuiMakHyQmdCBN31nBlKFEmYHLlqG+9khCPqANU5H3vMMH5CRpqlmyjA+oZakEe7vX7DV/rRKiGswJpWE
 /fgNLE8R
 TxvhVs9HyghilRQQfV1NpOimVvWHULPVBiYvAaTJSVWN6gkjfrhbW7ge5wKpwVZkhZerJkjjVI/Y0dWaPZpTxB5HI9ouKE3xTvP+CceqoQGee3v3Wvw77mUrGS1LKmfHe464GBu47p1Wg08bbSxQZUiOUx1H7hSja9+EojdpjGEMHhsvq8eB09R49uZKQDq7y4QoBabTImilwVj9ns8zSP2CQ7NOvfqlJmASBJ8TIfliZuqBo1tVNoIubvsei1PyKY8C7s4ZqiXmhZ62C8FD1Qju+kGTgvrI84ZNidj+bRUvsudTctmvMjdAm9y4JC5YNwu8NAManXr4eddWIfv5wGj92opRE33e+jTi7pMK5Ymdh6/f8C8hLEFxZ8cDhWLIRi9lhg5mwUrSrs/ij4d/MQB6R8qvOyT2eE7tT/IJGW+COzPukNlQosWo6yU/Dqv3XGF4P79UgY479XBbW6jEHk1geAxqaxfN9i1V3dSxJDTHooz5v8TTVtId/g6hoEM/zag9+nR52l3iz15sMOTFnl/JypkcB2DEYpBmefWesSGvpMaCDii3DerfuQqdBJa1c0EbZa0iBcbW0IeHYdm2Ua7yYh5OU6IrgHtZyo4OnX5H/VoGx5840o6I7Ka9bc9tf0V2hXGbqbNWtL1tGNeJSH+oQ/okxzWo2xGxALG71uPTPFDv1QEu76BcpyV7bU/V/lgUEVJxHwltaHXcpu49NPlz1ZgySIhcObVNdOpI/mLxLEd2WBwVMYS+uNJviwaH677ixRYeVk9g6ZhgV63es0ZfoyYyETNYGPVWU4rY9pPDdyaU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 9:01 PM, Nam Cao wrote:
> The page fault trace points are only implemented for x86 and riscv.
> However, there is some interest in adding this for arm64 as well.
> 
> Instead of repeating the same code for each architectures, move these trace
> points into mm_account_fault() and make them available for all
> architectures.
> 
> Link: https://lore.kernel.org/lkml/20251013035532.1793181-1-balbirs@nvidia.com/
> Link: https://lore.kernel.org/lkml/20260902115216.49158-1-jbouron@amazon.com/
> Signed-off-by: Nam Cao <namcao@linutronix.de>
> ---
>  arch/riscv/mm/fault.c |  8 --------
>  arch/x86/mm/fault.c   | 15 ---------------
>  mm/memory.c           |  9 +++++++++
>  3 files changed, 9 insertions(+), 23 deletions(-)
> 
Acked-by: Balbir Singh <balbirs@nvidia.com>

