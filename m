Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 41022606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 17:02:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=windriver.com header.i=@windriver.com header.a=rsa-sha256 header.s=PPS06212021 header.b=Zw0sDbuk
Received: by kanga.kvack.org (Postfix)
	id 51C096B05B0; Tue, 22 Dec 2026 12:02:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4CC3D6B05B1; Tue, 22 Dec 2026 12:02:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 394CC6B05B2; Tue, 22 Dec 2026 12:02:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 0CB486B05B0
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 12:02:23 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 73A4712189B
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 17:02:22 +0000 (UTC)
X-FDA: 85572237324.19.D5E5B10
Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
	by imf30.hostedemail.com (Postfix) with ESMTP id EA6888000F
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 17:02:17 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=windriver.com header.s=PPS06212021 header.b=Zw0sDbuk;
	spf=pass (imf30.hostedemail.com: domain of "prvs=6816f7a886=ionut.nechita@windriver.com" designates 205.220.166.238 as permitted sender) smtp.mailfrom="prvs=6816f7a886=ionut.nechita@windriver.com";
	dmarc=pass (policy=reject) header.from=windriver.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797958939;
	b=bDde8g835FvByLTuUxGhD9DnN8R8S1fLF9lRo9qNALwnjQsJ0D0LKebDqv4/UBb3ACQWTq
	zJu351ZU+FizP/y8VZKKBZg1OTLaALq9cNrU9Bdky7vQwX64mEk0fZkjyF2yl8wcETz/46
	N4yXD7IdFqWbgPwSFNd/nh48eu9mXvo=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797958939;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=Qdo+Ee6Ad4CVdPnNyI6CF5tt0wxyAvkESJY0i0SoMi4=;
	b=I4ZLrnYkB/BNr0gsPQtWCJRpyTaPJWUA1SWgPzj4JbCPTXhO/eh65O7/LGLpdNj1pAM8q+
	zhfmXWs/Uy1HXX82m3rrUmFl2GDKh6U1mG84dgvwyJOS0Bi++VkPaA20vW15FfH8Y3NnOH
	4gJc/CJ5yQrH1HIkK+MBXrw7guwjDQ8=
ARC-Authentication-Results: i=2;
	imf30.hostedemail.com;
	dkim=pass header.d=windriver.com header.s=PPS06212021 header.b=Zw0sDbuk;
	spf=pass (imf30.hostedemail.com: domain of "prvs=6816f7a886=ionut.nechita@windriver.com" designates 205.220.166.238 as permitted sender) smtp.mailfrom="prvs=6816f7a886=ionut.nechita@windriver.com";
	dmarc=pass (policy=reject) header.from=windriver.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
Received: from pps.filterd (m0250810.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMENJQ8920839;
	Tue, 22 Dec 2026 09:01:43 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=PPS06212021; bh=Qdo+Ee6Ad
	4CVdPnNyI6CF5tt0wxyAvkESJY0i0SoMi4=; b=Zw0sDbuk7b5gZEViAcBl1Na+k
	0jLdVyLdGag57yYPkIfIuO/N4rMKvrthHbBhLuDXuTGdMtIrVSFYp+uB30wrRmxp
	XJy38TtYxPBBfmn+bpn470T2ComUDFVb1QcTzieg1LD4P6kaVPCHf256zE8jmbxx
	FHynNnK2i6rkM2wAYtmsTMlrP6lq5qR8PPNAjRHwPeT5DL7BEh3SY/haZQfiOSEA
	Dgki3guhoqNUdtvmfhatEMwX7y4AdlqOHroWDWSXo5aKYuN6OJOYTXBmabF7Q0v/
	JV1aY432UzkGzaLwtcSADvydbH52LmJS9POz/XFwT0SWZlI7APwmsazfnUBSw==
Received: from mw6pr02cu001.outbound.protection.outlook.com (mail-westus2azon11022087.outbound.protection.outlook.com [52.101.48.87])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jnp35bcyh-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 09:01:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EKxzb5zFx12urpay2vrUUtE2FGrtUFNNswBRESaqtO/tX/7ajlBchz1ZmcOTqvfkaVLHQAr6H0R32RFSW29MZ9MtjIf8bGs/0FAC+jr7if1UeF/taqzTdsdL/5RJEAAAF69ZAAn6JVJHpKvEtRLHppK7FYExZZb1n/NH7E+WfiYTf1UQ8I+a+vFAUfM44l8TdUpJ9WMWnEoq52ofCXKX8jkEf9cZtuRi6HR0CKSkG50OJekT4bZzhvPrVHT1B2BKHe6eUwsU10COvmF0lRGFunhU5q4AyimJQTNDgzpZKfvl91PkxoxoMp4DEbPPTelL5OmgJQwCT3+Q496wFG7CAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Qdo+Ee6Ad4CVdPnNyI6CF5tt0wxyAvkESJY0i0SoMi4=;
 b=V/BBJTaESjBVh3otDDx3kjhdeQfEEi+HZKnWOLfR5AmcC7bj5RLNW2fmf0swuw7F33Di4cA6H2M2cowqJlo5LzHNtQBXXDKKHe760vhKf9yxSdSppNqfUm9C815yecIXaXhRTXOkG7Nl6Q/visS7mn3SMXgdNYafsWqgXfcOmwBDdlZgf6OfvFI603mXaLm6Jwl1Xk6K+egwk91S74iGu1DyRRPRV0r5UmXS7V/TNssw4dB2+p7VzehXNV5WPsX04lbH/95E500fAiWlMf2+zZY8Ngk7EaMRhbiKeDcWNoGv/ODm+fgIGyab53v4WwPnPzi9QdaLNmewjl4eUp2SMg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Received: from SJ2PR11MB7546.namprd11.prod.outlook.com (2603:10b6:a03:4cc::8)
 by CY8PR11MB7267.namprd11.prod.outlook.com (2603:10b6:930:9a::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 17:01:38 +0000
Received: from SJ2PR11MB7546.namprd11.prod.outlook.com
 ([fe80::ca9b:dcf:8881:bced]) by SJ2PR11MB7546.namprd11.prod.outlook.com
 ([fe80::ca9b:dcf:8881:bced%4]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 17:01:38 +0000
From: "Ionut Nechita (Wind River)" <ionut.nechita@windriver.com>
To: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org
Cc: Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
        Johannes Weiner <hannes@cmpxchg.org>,
        Suren Baghdasaryan <surenb@google.com>,
        Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
        Harry Yoo <harry@kernel.org>, David Hildenbrand <david@kernel.org>,
        "Liam R . Howlett" <liam@infradead.org>,
        Mike Rapoport <rppt@kernel.org>,
        Huang Ying <ying.huang@linux.alibaba.com>,
        Marcelo Tosatti <mtosatti@redhat.com>,
        Frederic Weisbecker <frederic@kernel.org>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>, linux-rt-devel@lists.linux.dev,
        linux-kernel@vger.kernel.org, ionut_n2001@yahoo.com,
        sunlightlinux@gmail.com, Ionut Nechita <ionut.nechita@windriver.com>
Subject: [PATCH v3 0/1] mm: pcp->high is never decayed on isolated CPUs
Date: Tue, 22 Dec 2026 19:01:11 +0200
Message-ID: <20261222170112.32786-1-ionut.nechita@windriver.com>
X-Mailer: git-send-email 2.55.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: VI1PR04CA0107.eurprd04.prod.outlook.com
 (2603:10a6:803:64::42) To SJ2PR11MB7546.namprd11.prod.outlook.com
 (2603:10b6:a03:4cc::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR11MB7546:EE_|CY8PR11MB7267:EE_
X-MS-Office365-Filtering-Correlation-Id: 922f8c68-ebe8-4e88-d57d-08df604d3e20
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|7416014|52116014|23010399003|11063799006|5023799004|56012099006|261009223027099003|18002099003|260925022911599003|260925021911599003|260925021311599003|261021121427099003|261028144727099003|261022075727099003|261022105027099003|261102123227099003|261021123027099003|261026140227099003|261026121527099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info:
	6ugVYuNO5diccW/Q/nlXD07cjKzRYy0XPRscnxfddZsnv5+g4k9a/QCbDrpN7bpw4llf06ayzytfCUvLqwZoEtj0kfI41UDbIsxF1B9uOL8uQeqBazvDjJfGKM+sdsqetCNDF8qXHeWpcNWntGuN5fw8647894Qnapk5llrY7O75ayrztvFekV9Z09PMiWJwbQT1Ij8iVyFivrkbRrzlO6HMn3troo0eHcVcaJ2SV5pqGtcMJzoTgBYd82jdVHVBZm7JWffti+tOELTd/1ffsOcC/shB7XdZ5M+AMpejNwxUr0mvbiMCyhmDQDD5WluR3H9iUJcVaqxM5I4mWX/cD83Q0WWoCAOkZmm9boFQudgiuL8Y6Wo9+pWK/K35ACX969ZAYq+Y+TaHKCbScEB9kD1BMNqjTuko5YWXlfMRC1ak8SwuFwbDGQ722CIezMH+4ymwR/odGmvkUEJr/pkg9sex46IZpfvrJZTrCMWYRVWf1M0cuG0Aa1Gd09sbs5x64ubHFedoqswqCfUMEUsyf5fAwAlP4nKlUTxdsHYqEtEvw+5jMnseGU9YBjNwN/5Ng3ENG1Q/DD1wPfO0R76GgyIU7ZFo7AlX3Fj/onGi4UjewlVlsP3m/ltSqrIU+fwiPyUPn/3eRmSVjgk44UuFylaO/Xans8gf+/nJcTAe3GE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB7546.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(52116014)(23010399003)(11063799006)(5023799004)(56012099006)(261009223027099003)(18002099003)(260925022911599003)(260925021911599003)(260925021311599003)(261021121427099003)(261028144727099003)(261022075727099003)(261022105027099003)(261102123227099003)(261021123027099003)(261026140227099003)(261026121527099003)(38350700014)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?gtJsyA6Hb9hG/RlWxrZf+8xPZ7Xd/L4+q2LXe4/eKt23OoLy4RjZmK7dgnLX?=
 =?us-ascii?Q?6OFNAOmMoAEELXWpNi2lILwkgKQbvc5y2kq2La+/SVynAwpaI5XO4k6LXHVb?=
 =?us-ascii?Q?Jzv1yydQ18OOCAUZAJM120tiouLcH3d5oWIv78l3W4ITZk8f9MlEkJBcUTsU?=
 =?us-ascii?Q?2WgGWVQkXrHjLK6WhjM4U/xKFkB6junQ5h9z8ZLFLu1aqa1KcMBvXRfdOxdp?=
 =?us-ascii?Q?40GrheGDtG/72g4YFRCHwpkA3eIMKILSgVLOYY+WvMsxD8USfuvE5V7tqiQn?=
 =?us-ascii?Q?sXF/OnYztdI5ZWQ/ehAalx6tGxDemhrET6dxiAMJZOeI9eBJbWuSdKNOKHw9?=
 =?us-ascii?Q?aqmkBswU2tJxpW/kkvyvNE2JCXBsT8JrLpD/21KdMzaR3lJli+KL+nGLvjaK?=
 =?us-ascii?Q?dcbEAr/7/RASoISKcVLdDhbealxEvJtZIW6lBcgRtYSVqeG+8ZDzFSygwQh7?=
 =?us-ascii?Q?9tVbPu7uzXc1ERwP1zcTcCq/98eFB8m077tolBPliUWZRFt934MriPrMshV7?=
 =?us-ascii?Q?2PNpeG+LA28rN1x2wIa3VNVmYfyuaBbcp3eXi+NVFqARL6SUlEoC5BKbuDk6?=
 =?us-ascii?Q?NzgdQSwkQCVGxxBoDJPApoJlxx7vuZnlCCGeLXFi7wDVEezOTCvrJFJzykDc?=
 =?us-ascii?Q?rhMZzsTpo38a8pyNZ16SWhHgfYVMOTmtpFxDeCNxJe1E6Au1toY6DKEx+CTX?=
 =?us-ascii?Q?zK82Zbrz6MN4I5iIPUnh9+2o/274zfgRqFGEQQ3Ssw+Oo4Imn4ThW33hdo1b?=
 =?us-ascii?Q?iJ1oQUZaOwBGNYSK58GUOO2p0WcEvPV44NTFArKydtwa2LLsU66BEN2n1UvI?=
 =?us-ascii?Q?iAU2YZ5JjfEEIpab9cM2yqVk5av7XkJsZgXfXXsLJiD8hD80JozkA3CdrifG?=
 =?us-ascii?Q?lYzsxGnK61o+pXaGo9TUIh+o5G7F36KNQJDTXrFozMQ3ISrnxfJTiovqb67V?=
 =?us-ascii?Q?yENTeBUg8ekdJthmsQXGPSbGsSaBJ6InZkBD5cosxNxSykVN8b3boMICqVl+?=
 =?us-ascii?Q?JbL+22IE+ejz8JIzOMlmfxVzLTd7wDKPh8Q4sijkJ+8y09ppFuoIgyo4L41q?=
 =?us-ascii?Q?RVa8FlMpLx0IgPaQDuvYaWDI7E2nte4+OotKJSTFwLwhw37QGPtYCWMT8yCz?=
 =?us-ascii?Q?uhaLOIl+SAVyrPRGxbWGdiDI3LcfaOQ98k1rchgGF1ooWVwPiIBg5iuOwzDn?=
 =?us-ascii?Q?PthjLGUceSiUYMAU8agm0OAhsf3gzTFJLPGRTXvdm5lRcg+EORmz6SaWPOwG?=
 =?us-ascii?Q?s2iOY6WgbcbabavvTfb2kZDlckXILZlEq0WNKjNGroD1lr2OnThUajBY7sge?=
 =?us-ascii?Q?defpMt6ye439nYnodaq8w3c3j0XzryoGIrwMWIPEErtTfsWhUmGbS4tfDZwk?=
 =?us-ascii?Q?vbQxoixHrKmiHwDW+sacGliMKI5BX8ll+znqB2D2+4J39IYRoJkp7fvyHRuN?=
 =?us-ascii?Q?9l0FdQE2hLcdM6zMnx5uH+vo+s/gV2KThrHXGSWiAOk4ZyFT0oSK2uyrjvb2?=
 =?us-ascii?Q?Q1+Aej/XELuvJsyMYV7tXbj41c2VFbCnl0TYnDUctY7TLmn8IJgMso64POE0?=
 =?us-ascii?Q?ZAT1NpZ08TmGrkFqsGRdeDruW+DEB5g+p1e+ljDBw+jIUXe2S5cuVEKMRF5i?=
 =?us-ascii?Q?9zyrAPT83JbScBs+vpOhpeCK/zFRbGleDf/tY3DLhKtDOFiuZXSq9hM1rzRM?=
 =?us-ascii?Q?g0wj0ba8ez2eJbCWgR97xHAcjbvqQcl9k7WvVDtyO167cN6/BCqvspu3ne1W?=
 =?us-ascii?Q?obuWbvqJj2+eSjHjito/QsgbOYV+bEE=3D?=
X-Exchange-RoutingPolicyChecked:
	awru69/kELkufSi/cxEKoSwjJtWcm15bbE/+4jfYZEAW/yg7eo15YH/J4t5u4WUqIUAZWUTK3KLbq7OOgopHMEKadmtSynbEIwDelWFXC4cHcmxx5OJldjhkFsjeOtlQJILOoEjBUahecd81b2B+9LF83mtDWQRR9KjWlyCQByszK++fwV8f2+i5sodHkMeh5WnSro1Zbb22L/ZCaTAdS3O0ZDPKY5q9mjbq/Ax5cEWsTZHeTSHNQHrMG3KgJk6J07mpmElIzn6MFZ+DGERknhZCrpvfT6RejUbFSzB7VkFgnkB5YX8KmvB5Yri+XGuFv85tK6e9vjsovr+/PZwZOg==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 922f8c68-ebe8-4e88-d57d-08df604d3e20
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB7546.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 17:01:38.3953
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GhA0buSQtUUH7Q8yb4/dHI1+YqXwabjPnFW6E29HIC3pfRfcRO4daEOSqZeDzTRiuIsXBzGCB4MblkjevYSQH3ihk4VUpRGbHFTv5spGP8c=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR11MB7267
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA1MSBTYWx0ZWRfX3YUKX0O+c8BG
 6uK7KRq/R25P/aAn6b4SfPA21LFqBPX4AN/+gzCdIJKfvvKMAlcPdKDlu8LT7ihpYtBuINBlDyI
 Xl8XFIT+Z1HNiTTnCGz16jxFnNl7vubVqPLiqlQ2CkXrRUjZvq1BICwGLKZxJWJ8tpPTxhxtWqq
 881ijY0H3H9QVzYNO52luHAS5ulLgbA8VlZ8hknhxQFkhnhM76PbsTmesno33BxWhkrA9Bm78dr
 c527IOkAlAhisrlaLwGpEmsEJcb0RLfN/neFcHfSEU08PSQySBygsuAaJ+XC5wQP0mNLK5x3TE7
 DQfQO7oBdXAAb9O2MjMZ4P9PapJ5tO8WyKBzgf51EeUTtFbMvhN7sZU+NrZ1KBIXMTOffDUGjY3
 sMGyGmzsUvBbWze3GHNGUOeL2Y6p1CeySIWozYXBxOiodfo2fKKacR2UyMWDWMQunLAO9McjKUz
 bBmb/q9HfgWJU9Kdg/Q==
X-Proofpoint-GUID: elvFo--qD8mPkqSZeS5MbpeUijAPvfYY
X-Authority-Analysis: v=2.4 cv=QO/91QLL c=1 sm=1 tr=0 ts=6b2aacf7 cx=c_pps
 a=uG80++rjBOzHqXi85Z+aBw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=HK-ge7EqtdluswH-FwHe:22 a=VwQbUJbxAAAA:8
 a=t7CeM3EgAAAA:8 a=9tWb1nHKs03Fr5V_cyUA:9 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-ORIG-GUID: elvFo--qD8mPkqSZeS5MbpeUijAPvfYY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA1MSBTYWx0ZWRfX82PX9Cdp80e2
 9Jwmq7W7JWMILsq3jt5UgnBE2XSud9rC63GHrSocKanX8uLJaBaYmZc0W4PupvnKnimir2RUq1E
 /ycR1zGgnh2VvdEMhglAF1p1PEJzZ64qJd0wOVSuwqQcnBitvs9V
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 suspectscore=0 lowpriorityscore=0 spamscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 phishscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220051
X-Stat-Signature: wc7rbaxjqpi7m938x4brw4yhu8i4r69g
X-Rspam-User:
X-Rspamd-Queue-Id: EA6888000F
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797958937-986275
X-HE-Meta: U2FsdGVkX19u7c1TJeVv7CT6JarxOJx43kNGjL7h3qaZW+0fhpolAyp/60wOsSCRuDRsgNoYrl+QOx7XWtaAgLmStWbkQZyEk/rGMkw77QVWiGqScTef5vOb9WdpkpD+ey1jB9gmISSmVOT2RphwTitWvnEPyuZu8dFCa+GEW4aPo4b5CJXb7WS42Vx6knfsak2oNmjAEXPM1EhINPX9+PCARIavG7ffUldFjgQXN6kKdbfTiEZfxRdNDHylF9jQEFqenanZiGvW+s5my0EXwWcRGwNOD5XgitAKfO9uTf+q85R9iVvjQbw0MYy5laHH9L6vrpPg6vu9gXFmQ67ILq4623U9qp8rqsMD0OYAaUnlJ/fbwxVdkrlmPQLza903IHjexYsd4wXKh9aiqCn35YdWHc4F+Svg1I+FR4NSjmEVWiFP8aFkbj3T8De0Ay7KUapcPWkHua8uKQgMoMb++MJDE9FgrJZLZJYqwBy3gMLmj7yVIbmvODOHh8SvCGzOXSP3xxY5JtQR3CQDbGSFSaTRX6t0pOtqAJ6a3HCHeuDThF2AWaEi1UTb0VnDaIaqI/0wg5aEw2g40nyGIxIa22xWOzt8uAT9kf1EaCit+wEzSNLJrMRnlzv3ctd+SUnyYoGXFhD85QtCHxX8Cf5VnRUYA6Hl5mbhU1s/snnR1gj7Rd7hA3NB8jIdiKpIYwKzxDbCrEfPGdzo2E4sZG9hL0is3z9F91s7ny5Mzk13e8DPNnLXGmuOFeFcyb7Xm5iTqRStWpfVk673BRSuISn0o2o55wNL6lJX5zk7YA5Vg6oH7fhLt3gVjrUBtkwkxdkdlYLYWAbK//C1vmOLS9RNCHStBMd7HFU6y4mqoPdfHsUvnzQtBIkZebdBzU7FaiDsHXfX2XKQxmdgIm0ozpM32wKWMlAfxAM1O857wgRVGXNUTNQl4pfhgmePr0LQLo9NrqfAGChiJJW3zdGll0K
 13LrqjlT
 /lu3udeYFP+b7wUSZitfWVWLU7B+Mb9+MpSXYq6aQUDMm0oEZz9uG2mTVQDbDy7eDsUDeLOq8CjF+gOMHiMw9QTdXVHGrCyfU3ci9smP7NRhsx9DNJbixThbnM00AlyYBidsFpLlJKxPXqP3jzx/D8TyCVgxnOPwqahH3tZM3vLVZ/dkiS7PgpDff/fOdLOAzzdaAr+SvuBnyo1sV+GNYwTulhV2F82PDHe2m97jUa2t8J1wYKuKzY0NP6EQHikGALMmCXI127AqZ5OrFvxQ/nZ+hwaF6XGaCTtKlKxWYmWx8zmjcEYdXStANGmtHW8mEVc83Ma+r+cC77PrMR9yft6sP4c3SsQQegw57OmQ5AxFkGThRep0jvk8uJcg0bOwF/5QKUXQyJ52d5mVLZydX+x8poxPurmNsw4vd+NcL32o2PXuabp7lGdvJryz0afqy+NqEPdQPWv9ma/MTnAhGCBSHksAIePuxa+b+iE3+N9O7+zbVYk9Dpfuq5kAIOrMuHTQQhhyq+x4E4K0XGsW5tpMJ37STs11ig076AEfes9EcXUly0k4f+BF4brBmIL1/90dwHvm+3MexHBo+QnPOpG964fwnATTeWob8o54I20z4cA9SIUM5O22X2TIHTwlX3Rd8zhZuJEJXcvTyyzZyhrB/Nb2zyC5Tyo0VDgh40sfvIC7GWYcQR7YPWZ+QNX3nwseUr/JzEgyk2F2aS79qzICLDESkCcCEGeGgKLm4lC9eqCRDGTkiMZGF/pDeLGZ0zuPm9LE4CFxfV/AzrTr25ge+ccYk2MYMvDgD8g/jx1axiJE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ionut Nechita <ionut.nechita@windriver.com>

Hi,

On isolated CPUs, pcp->high can be raised by PCP auto-tuning but is
never lowered again, and the pages cached on those pcp lists are never
given back: vmstat_shepherd() skips isolated CPUs since commit
be5e015d107d, and decay_pcp_high() is only called from their
vmstat_update(). On a 64-CPU telco system (6.18-rt,
isolcpus=domain,nohz) this left about 28 GiB on the pcp lists after 8
days. The patch lets vmstat_shepherd() run decay_pcp_high() remotely for
isolated CPUs, under pcp->lock, only when there is something to decay.

RFC v2 got no comments. This version drops RFC and adds results on
hardware; the code is unchanged.

Changes in v3:
- Drop RFC. No code change since RFC v2; rebased on next-20261221
  (only the context in mm/page_alloc.h moved).
- Commit message: lowering vm.percpu_pagelist_high_fraction does not
  give the pages back either; an allocation on the isolated CPU that
  races with the decay falls back to zone->lock through
  pcp_spin_trylock() instead of spinning; state the decay rate; add the
  results on hardware. The QEMU reproduction from RFC v2 is left out of
  the commit message.

Testing on hardware (the patch backported to 6.18.70-rt, where it
applies with the same code): AMD EPYC 9745, 128 CPUs, 8 nodes,
PREEMPT_RT with lockdep (PROVE_LOCKING), nohz_full=8-63,72-127
isolcpus=domain,managed_irq,8-63,72-127, vm.stat_interval=1, auto-tuning
on (vm.percpu_pagelist_high_fraction=0). Same .config with and without
the patch, fresh boot for each run, stress-ng --vm pinned with taskset.

T1: one 8G burst on isolated CPU 20, then idle; node 2 Normal pageset

                    pcp->count at +0/10/20/30/40/50/300 s after the burst
  without the patch  64446 after 300 s (high stays at high_max, 64503)
  with the patch     62475 41816 21656 6132 1616 643 643 (high_min 643)

T2: 2G bursts on isolated CPUs 16-23 at the same time, then 300 s idle;
    pages on the pcp lists of all 112 isolated CPUs

  without the patch  2343 MiB
  with the patch      113 MiB

T3: lists raised on CPUs 16-23, then vm.percpu_pagelist_high_fraction=128
    at run time (high = 4031 pages on these CPUs), 60 s idle

  without the patch  2345 MiB (unchanged, nothing trims the lists)
  with the patch      220 MiB (4031 pages per CPU)

T4: 5 minutes of bursts on CPUs 16-23 while switching the sysctl between
    0 and 128 every 7 s (remote decay racing with local alloc/free and
    with pageset_update()), then 300 s idle with the sysctl at 0

  without the patch  CPU 16 count 63343, high 64503
  with the patch     CPU 16 count 643,   high 643 (high_min)

lockdep: no reports on either kernel, debug_locks still 1 after all
runs.

Latency on another isolated CPU during T1-T4: memlat (a memory access
loop that reports every gap above its threshold) on isolated CPU 40,
SCHED_FIFO, 4G, normal pages. The rate of gaps outside the periodic
platform events was the same with and without the patch (0.0092/s and
0.0094/s); every gap above 100 us on both kernels fell on the 327.68 s
grid of MCE polling, except one cluster of five 125-161 us gaps with
the patch, about 110 s after CPU 20 was back at high_min, with nothing
left to decay. The latency of the CPU that is being decayed itself was
measured in RFC v2 (allocation latency, QEMU/KVM): no difference.

On next-20261221 the patch is build-tested (W=1, PREEMPT_RT +
NO_HZ_FULL + PROVE_LOCKING + NUMA, and !PREEMPT_RT without NUMA).

Open questions from the RFC, still open:

  1. Is remote decay from vmstat_shepherd() acceptable for isolated
     CPUs? It sends no IPI and takes the remote pcp->lock only when
     pcp->high is above high_min or pcp->count above pcp->high.

  2. decay_pcp_high() now takes pcp->lock for the pcp->high update on
     the local vmstat_update() path too. Taking it only for remote
     pagesets would leave a window when a CPU becomes isolated at run
     time (cpuset) while its own vmstat_update() is still queued.

  3. The NUMA remote pageset expiry in refresh_cpu_vm_stats() has the
     same problem on isolated CPUs. It is not addressed here.

RFC v2: https://lore.kernel.org/r/20261201135542.44452-1-ionut.nechita@windriver.com
RFC v1: https://lore.kernel.org/r/20261126134410.17447-1-ionut.nechita@windriver.com

Thanks,
Ionut

Ionut Nechita (1):
  mm/vmstat: decay pcp->high of isolated CPUs from vmstat_shepherd

 mm/page_alloc.c | 64 ++++++++++++++++++++++++++++++++++++++++++-------
 mm/page_alloc.h |  1 +
 mm/vmstat.c     | 14 +++++++----
 3 files changed, 66 insertions(+), 13 deletions(-)


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.55.0


