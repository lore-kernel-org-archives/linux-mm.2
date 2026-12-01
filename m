Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A2F4D606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 13:56:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=windriver.com header.i=@windriver.com header.a=rsa-sha256 header.s=PPS06212021 header.b=PRGzTlBS
Received: by kanga.kvack.org (Postfix)
	id 380246B05B7; Tue,  1 Dec 2026 08:56:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 358176B05B8; Tue,  1 Dec 2026 08:56:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1F8106B05B9; Tue,  1 Dec 2026 08:56:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id E224B6B05B7
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 08:56:31 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 79C93C0EBD
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:56:31 +0000 (UTC)
X-FDA: 85495564182.09.76C8980
Received: from mx0b-0064b401.pphosted.com (mx0b-0064b401.pphosted.com [205.220.178.238])
	by imf03.hostedemail.com (Postfix) with ESMTP id D80FA20004
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:56:27 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=windriver.com header.s=PPS06212021 header.b=PRGzTlBS;
	dmarc=pass (policy=reject) header.from=windriver.com;
	spf=pass (imf03.hostedemail.com: domain of "prvs=6795d41918=ionut.nechita@windriver.com" designates 205.220.178.238 as permitted sender) smtp.mailfrom="prvs=6795d41918=ionut.nechita@windriver.com";
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796133388;
	b=YkpBV6r10WTEJSzilFsW1Xebl3FKlVEUl52kFvqHVLzz0ehUwlZmzN3LAbrr1EAUWNh/a1
	kFmIoXiEU9htXyT59z/xxoiLoP4ppz6QCwpy8WEA0eFSwWvFnUIXArviX0f/SdvT+l6w5H
	eLqBLniuxJofQzRsQRg5BXs1oJ1X9Z4=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796133388;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=TtlwJUvpUQ0U1mIlFSt6SXZsT4atEq/IF7K0+GI5l9E=;
	b=NPLXUHgSMlrDBvCeNCvxnkLdM62mPulrH9l3NXtYE5mZdgJ4Am9W7G4P8jmyuj56KdO/ls
	XYTSHtPgdJEFUxkxqIM31tlOlSl1on2VNyGBidHSW6QnX5wl4i5Pa1XEDETXHRpqpzAN/F
	RnsPlyB23g8RwseXcigSsHiV/DsXVTY=
ARC-Authentication-Results: i=2;
	imf03.hostedemail.com;
	dkim=pass header.d=windriver.com header.s=PPS06212021 header.b=PRGzTlBS;
	dmarc=pass (policy=reject) header.from=windriver.com;
	spf=pass (imf03.hostedemail.com: domain of "prvs=6795d41918=ionut.nechita@windriver.com" designates 205.220.178.238 as permitted sender) smtp.mailfrom="prvs=6795d41918=ionut.nechita@windriver.com";
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
Received: from pps.filterd (m0250811.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D2imC2578589;
	Tue, 1 Dec 2026 13:56:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=PPS06212021; bh=TtlwJUvpU
	Q0U1mIlFSt6SXZsT4atEq/IF7K0+GI5l9E=; b=PRGzTlBSiPNfXtbNbEiMUTYOx
	M6bzMDj0q/qUg4kkPbVjxlkqPwu84psve+1EfZn4WNRmARkwtcvWXEpHvhN3/Zwl
	PblWiSnVDF2eSfsUS3yd4jBcFpoPywYjvr1IMVWnHOqYblETlHWZbxWqSfcRBFgK
	lhRIYG7Kx0S3vhtujkLa3IFQe6yUSow0PiaqZvQpCgbh602CTEQW3lRrRGkIZXyP
	qZWPLeHKZhroEqro6u4QCUgmmzr6+C07QBw5vmKO9YLWUrIGiSOMIhPTK++ZEZB8
	Pv7YTn08YLyRpJ1wBLpleYbXT+UkT2C5SQen1VAZHrsKJRpW4Tw64XIbmLVjA==
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11022105.outbound.protection.outlook.com [52.101.53.105])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4j7m5uvsv9-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 13:56:03 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BUA96VcZhC7joiFrYkoRiBfhsy0sa7palFGwJqwb8cws+63vzbJNs3DhSTHSssqJr/1Z96VFKOIn8IdODJQlYB45iAtar7DyHuvr2FZLaaQ0tcXet2KXS6jyVd6Nl4r+jVyiAxgqH5SVBxQXRgUTZYICu0x1nDPJx1HpOS59OOlNMZMuNFC/X9Eao1vvyAQKDxRZDV4zxNKzaRQoyD0pYlZjSqvxwVcF1ZLF2eBh2tgDyoG2pQhQJD/Gb3qN+m/h7Z1kw+ef4sfE5EBvH+cRPzaTQHFuzCp4eKs4m6lXkDFO9ED5cOCIyW4eHQSnK9ykdFacOxahA4Rm8gyR3ULcnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TtlwJUvpUQ0U1mIlFSt6SXZsT4atEq/IF7K0+GI5l9E=;
 b=ct7qfUuBrUZhP1nLw8o92FR5pW6gbgrgz12rfEo5nMsDbBj6kl7P6WkNy/dY3d2jtYglzFU2d0mS/O7WtHqc3j2AqQV4kJRuQ5Y3pgyvpnlHPl82RuqOm6V8LY8TunKlKvFyV0im7wMDwqKRUgnithtEEoayHpC+EEfBYZTCduVj6PR0eK8+RqBQ0ahOxw/l6sEV72fSbOtyRVot1/aVokU+RlpxrOyYTw8Nie31MKVzwdkp/GbCL73rUhgLM+U8uTMcisGAzv0ebF1YbV90FIF+FJRFUnlDaqauC6RdO6oWbk3kWnP5Uxcbeiqjp0vk1923FibRdmUDSyxirvY+OA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Received: from SJ2PR11MB7546.namprd11.prod.outlook.com (2603:10b6:a03:4cc::8)
 by DS4PR11MB081265.namprd11.prod.outlook.com (2603:10b6:8:507::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 13:56:00 +0000
Received: from SJ2PR11MB7546.namprd11.prod.outlook.com
 ([fe80::ca9b:dcf:8881:bced]) by SJ2PR11MB7546.namprd11.prod.outlook.com
 ([fe80::ca9b:dcf:8881:bced%4]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 13:56:00 +0000
From: Ionut Nechita <ionut.nechita@windriver.com>
To: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org
Cc: Ionut Nechita <ionut.nechita@windriver.com>,
        Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
        Johannes Weiner <hannes@cmpxchg.org>,
        Suren Baghdasaryan <surenb@google.com>,
        Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
        David Hildenbrand <david@kernel.org>,
        "Liam R . Howlett" <liam@infradead.org>,
        Mike Rapoport <rppt@kernel.org>,
        Huang Ying <ying.huang@linux.alibaba.com>,
        Marcelo Tosatti <mtosatti@redhat.com>,
        Frederic Weisbecker <frederic@kernel.org>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>, linux-rt-devel@lists.linux.dev,
        linux-kernel@vger.kernel.org, ionut_n2001@yahoo.com,
        sunlightlinux@gmail.com
Subject: [RFC PATCH v2 0/1] mm: pcp->high is never decayed on isolated CPUs
Date: Tue,  1 Dec 2026 15:55:39 +0200
Message-ID: <20261201135542.44452-1-ionut.nechita@windriver.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: VI1P190CA0040.EURP190.PROD.OUTLOOK.COM
 (2603:10a6:800:1bb::17) To SJ2PR11MB7546.namprd11.prod.outlook.com
 (2603:10b6:a03:4cc::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR11MB7546:EE_|DS4PR11MB081265:EE_
X-MS-Office365-Filtering-Correlation-Id: 5a320207-082a-480a-449b-08df4fb2d46a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|52116014|7416014|376014|1800799024|10070799003|366016|23010399003|10067099003|56012099006|261028144727099003|261102123227099003|261026121527099003|261021123027099003|261021121427099003|261026140227099003|261022105027099003|261022075727099003|261009223027099003|5023799004|11063799006|18002099003;
X-Microsoft-Antispam-Message-Info:
	8AGiKCbyu1ULrP0Q+LgxG0b2SE0yrO0TiKwIID/UR6y5Z/vQJqIMef87m4A4mCZBjIMN7ctZ6yrAB7+OzBH3pxUTHlySeNKPOFcNAe24Bu3HuwB/c5UImTiACko/CVz3bYnvYIQ6ytb7jdsztEX0H3w85tU8SmtcQG6lEXV4BmX6TUywifYy0A4dqVDD1ZI19gu1C1CHz8h4JrOYHozwcZElj/nVMGmhqXVNe3b/Gv2A0GJ6igtz/ZcSY+6T5opmlWX+hixGi5SItgrym8YNZbsieDvQQyYIZD9LoR7mSRuDRjyiE3lK7NmAEQsxJHzO+QuDt03EhR94nyaZhAY4FlTO58F6I3HNPZOCelep0hN15MHM5dM2qov5tkbru6HTzz7p02PckG8PhaY1OPxrLMqTKtiPlfVwbYLJRd2cXYvOmcZaK1KzuJiUnmokPCRTUoYtg8SkTCE7Nff7KU3j0JcwadFENeUbkXDpSotaRk4tsXN31SMuort4R3P6kyDtmWoI+1sCwH2cHTnw96G39jMvTbHo/ncmpzaLOUE4y8sG96VwhclFmZWbZUZk/Jh+lYSmOHkBZ08NMAg+xB3ggbnbnbXkFRElmD7NrHTpegsBcHhLUactG1SoX1tOKltC
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB7546.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(52116014)(7416014)(376014)(1800799024)(10070799003)(366016)(23010399003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261026140227099003)(261022105027099003)(261022075727099003)(261009223027099003)(5023799004)(11063799006)(18002099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?d9IxtU7o+S90X6lBG4onMYhiM4PkWRzIZNZLarNr4jnny0YfNgnx6Rxtti5i?=
 =?us-ascii?Q?CsFIvpcRE2RhpFYR3rDPnszx1euI/QvI/v0EIj/2Oq4bz6hf5J29vBb16B/M?=
 =?us-ascii?Q?xwmq1pzhUqG1dAKMmLFFWryFCjaQ6eWpsicm8zzPkQ/nUqf9Lpvyf1hgQFWI?=
 =?us-ascii?Q?X6Wq64kUkbYq4a0LOzNjZF1e0CjVEuIbVY3WoiqEoFr/g1N1VHW5QOMZmFes?=
 =?us-ascii?Q?8Kq382Cba/W0CVwf6D3H1dFlQmuGyxl9H2lyp7FsVed9JLeXeR6k3d1gEQH2?=
 =?us-ascii?Q?0rwfWurAfoTga1BiUHW5TBhSWcc0tHbb0YPp/YzG3oA2MVvlimqJBE6FPMbc?=
 =?us-ascii?Q?BY6W6wARSviL7A6NaaGSZvMsL7Rz+ZV51m0U5PmRPPIERa0RMK0ATzPkaNEV?=
 =?us-ascii?Q?1qCHi/lnV2zTjspblsvwn5+IeGwWh7/mqkG6fA8V6Xbh9Uy+IFnMkrnhWJok?=
 =?us-ascii?Q?hsLs2l1erm/6DSpweCRSAuAKuCXDx7pC/4FGgduVvsuXoQQrTVVeI/GLJjtV?=
 =?us-ascii?Q?XyzMPZBIwANSaZ6HEWRlxsodjZdKyfT1g33rbxg7Ts08lSK8/vqOcI800DyI?=
 =?us-ascii?Q?eJsDE3TXDHGPzOzNK/FRp92EdBsf8LoLpUEXIolC/nWy2HjLGD9dtoHAr715?=
 =?us-ascii?Q?0053yqDxg+5xNVj8SyvQF20Q09Jk9MpH5Vr+rkifbSm6ZTuO6Zher8Y4MoSZ?=
 =?us-ascii?Q?DtRy84JHTUalj+LEXRNrI/cYVCrgh3/LHuCHsvXGbfaai/qP9UmM59BuS8gH?=
 =?us-ascii?Q?/R7ACZgdxRTDsCiQ1AjI+/+nu6IwuZmRy4CzqjsmYvZtiS8o6a2lUPkcSs19?=
 =?us-ascii?Q?WPXjL5bWyajicUo8hIpLEaKwH8nyQm4wfoXHqIRIsuCoRCTPru2/X6rYNoFx?=
 =?us-ascii?Q?G3gUrl5TfZK7F/W5d4kTpd9g4j04ObIth0Uy/OVRMY6Wu4utCnmVlVUGbTTl?=
 =?us-ascii?Q?UxOn+Wf7YR9HJ+4uWlybhCca1QAe6zqL7As6i6ZRpqoAIHEZ6nO+ZSL59HZh?=
 =?us-ascii?Q?Y8QCoryhzXqIHkGnD5bZ0NIfYuJQC2C+1gYSFFb8GMqkP9jdS9CIL7X3w/5F?=
 =?us-ascii?Q?biG1FFn12bdK1WIdsY99P4TeZXVTS6t9KcG3+d72+veP2IHPaLTxRBU/ZDbX?=
 =?us-ascii?Q?YklEGTfNwTBc8Q2qZTUn+K2fMaezPNSdh06w/eGl+VUr5ZZPmUffquUbt6dQ?=
 =?us-ascii?Q?pgUiZWNPI06xPXy/IHc7jF6RANGOayU0X3GVhbqjGPw3v5AR6nVxFBXjcNoa?=
 =?us-ascii?Q?aBgnRM1RQtNU//bXN8OBfgrAaXoM1Y4XUsRWz0uyfDCg2AUVnuB4UTrLIbY+?=
 =?us-ascii?Q?lgLu2gdRLpEhiv6hWluOP2wc+wA9eadAaiXeWIL7Jtq8Rn6oymnC+qTD8Oj+?=
 =?us-ascii?Q?lKIPPEkQgiUn8CiNFnMIADtLH1PVOXs9jkHeNyjNjBfsBW7Nx64FnG8gJpQT?=
 =?us-ascii?Q?TsvfDTpRzo0N2MVuL4aLp05qe3mnysyOAauABNlXs69JFc0zspbGWHUXzg3A?=
 =?us-ascii?Q?a2nWJncncZIZR8MT7FF8oqR7RdRAnr1MKvLh1P9QXooHPxKifOMImMlTsIiP?=
 =?us-ascii?Q?fgQmkZ7/IiSsbhwZPVCpZ344Uq7Mz7zTsD39s3YTHDgNTIHPob4XyT+B8SxY?=
 =?us-ascii?Q?G5GqsC20cEWneTBdcPmsOt44xdkrh47QPOJwEBGIGO6TpTrO4Ti7R3TQqroE?=
 =?us-ascii?Q?2F62RpaTwYgyQmIA9Al4gm2CcOKC8IFD74ImzmAEBtNKbIy5SDTOwFbvxOZz?=
 =?us-ascii?Q?g1+NCAOBzeBZKC/XPgIXArG/2tLdvYmiNLX5gRR9s6393TMKZ5YsoOMS1hza?=
X-MS-Exchange-AntiSpam-MessageData-1: x7mBN3zjoMAiBLWHVP0kMlqN6IlO9PS3Ucg=
X-Exchange-RoutingPolicyChecked:
	lGFM5p/1ChGwrTnZ6hmAabAZkMFrnZHbQnZH4BKqsjNhMs5W8IP+wp5LKnXKw6cHVjcZujmeAVH3bTDVaUk+Y2xagkwUSesswvLa8eqdhkdxEZcA4lBhb2sAxYG9+MpMd8iwCD1EYShPsq4YB0r04KdauSjmUlKrkuIqdsCVyqPgmz2qX9KDvm32/IeS7hgNEVgiKHKGREPB20WjuOfs4vtoH1eDi0Z7icFKhDaVFQ19UcXk+qaWcK2bhaZA4uOZTnkKcHUSOG+H3kyovCbBr+vLEFtIpQdxaLO4otSQ0wgX69qBNdtkrkD8MIuNAVVkcxJ6MFdKpTIOXRRZrlEezw==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5a320207-082a-480a-449b-08df4fb2d46a
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB7546.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 13:56:00.0147
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bn2qFw5fV+56yzOpk4wOLvJ9nrOKWklPDUkCJjkSVCzqmTj7P9fDkHJRQ6yjc7TyRBtUh1h7ply+Bs18Lp6Im2OH9IxUT8jbC94NZby3Rqs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR11MB081265
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1NSBTYWx0ZWRfX49GnpKAlU8w6
 TxsG/mn3s/CMZ/c6MA6aR2+08dxASB4wofcQxRcjYAVNxPeWPhhSYrjwGeuAS2C4rS2B+pmHHw4
 ZDOhbFbBq/1wnY5PdXEQ6BFSWBRcjElHTKRx/VYmiu7i3n997tjs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1NSBTYWx0ZWRfX6nRzJZRoiCsK
 TCDbCz8Fvhi9yjYeV4hg6aZ5QlIcuPLpZMMmoFIfFPAozC5iEHgMp0WmMkfYcrBLvN2YWP/Vnsm
 nh/w8EWbXsWqjQESQuScUKzOa6gaVWOh7TIrIdlR91VaUNG8wub7O3dKgUglTpJmBpIHKQ7ozYJ
 XZafw+f31/Y9RiH6sedPhZph+PlKm8IbM8L+TlVPSb541yppyUT61T64Tl7c+xtQCXxFzCeO/TC
 XZ+BepvPkHyBVtgF/5rWNBIhNFc//l0qFhbUCI+EOwWJ4787R24APPM0jn3HOOpVKpvgIYCEzL6
 QQBCQlUxQ+3Yl2o/Uv8XfMiAetXeJWqx3N4ucVYh5pVMc7iOJ0dmj+SKn34kH68jiSAWuwA4W0Y
 sRE+DnAuULVYOtgm8emv9nkfAnGUua8/3WZGx7PVVaxo9t9NvEkPNHcI/UPn8X14/reKqWJsbA0
 JyjWQe3Wof4QxmlC2og==
X-Authority-Analysis: v=2.4 cv=b5YncdGx c=1 sm=1 tr=0 ts=6b0ed1f3 cx=c_pps
 a=+zE/vu+0lv1VjxPw05mSug==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=klDOsUkWDRETUCZYPvoE:22 a=VwQbUJbxAAAA:8
 a=t7CeM3EgAAAA:8 a=OGOpaBVSvkQjZLDUTTMA:9 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-ORIG-GUID: bqOXWfSpPjK6V-q7WKoBQKB96jqmLoY6
X-Proofpoint-GUID: bqOXWfSpPjK6V-q7WKoBQKB96jqmLoY6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 clxscore=1015 priorityscore=1501 spamscore=0 bulkscore=0 adultscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010055
X-Stat-Signature: rdffu8hui8w394aqfxfx6atyqwqdrtq7
X-Rspamd-Queue-Id: D80FA20004
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796133387-227942
X-HE-Meta: U2FsdGVkX1/YdV/pKqF/Cqs2kBAahk7TSlwym69J4UiD+mPgAH8F2UdT0W/DsbBT9t6CZmZcR/JLUp23JE05G2NXxMQHcwvwNCnvnYU/x2Hxtta5Ov3pFquBhQ3VMJQXigYMJ+QP9exC7QuOdJXE8AncrVogQV6YGSyxmui373/G56qyH+DfsUR1gs5F/pBQShLpu/lsXPyqXZyqUcN7tj+lEBDXh52netJG1BdFsSjdFw+eST82187ILSNXsea4J/8pOZHveuisKZ3v8p05+v1BqAv1riV1vSBGurlyVeaZXTb+x8NDNpj/5iRrHFCeytk2OuJDX1Tg4AXvBV/QAQ0/ucBIL/SPtFXFamlbWky3AnT6ndvfMa3qIIa5z5ZW0dhrzEYBpsODMiGGz1rLfxTg9mfNq8RCS7bKPL9DcQbIiMzuPf2myvy2Vi1uPF2ccnq61/ZMxpncoShdDKVmc+6tJ3S/GL8rmDWFUJmduj6KBqNqvgsJitnsfxvCg3ge95i3lB6ZQ6m1eDhzRw/ZsGwKPihN5m9sQvraTtn4nrRZCv5ZsyRYj4wVnabQ8KjSOQLxf31f4Qeew2pVrue/+r2zIG75TIblN4gDofAHLPsVxiav/I/XEQ9Gm3pDmOvYoIM6zb5vvzDlVfZwpdHcJPkXiTTYD/LdLjVK/TpJHmspfjsQaGuejknYqbdX0nPdSn0VFxpAhgpO4oRLSYB40YEDGjiy23+PlbdNKlai+YB5vtmyaScywHttQHt4wzCxQ/olWK99cjq4pKETsr9iY9AvXJq3tMEJZxHwKDJlzmBna/U0s5YvjOmB0BdwqdumcM+hllHGgwjScwf7dCy4+FINsBLuqvx0nPWD03+Yl+njmow7l3wnY2d8qrAWviNfgINrn1MbKx1PSc5axMrVwodKeskcSxCi36aG/zxAHEaP57de1kS+/vqvTLIgbggAKztt0Aj0zu5yLmoVpap
 cl7ZHmkF
 OTIXozTNSwKfch96ToiAPkzeMrXbxJFuAr8RgNMwLU3DU0A63CT5BHPXAN4Qs9JHKw17X44XnMRQYKvJ6vBowNtQAspvAwTefa/jJfyqM2mY8o/TAzzFqWGeWPGhp2VO77tSqhnqqwMSescLke6GkYQj9oLgKEfd/Es5uDcKvA7xhXgXo5Nds3Ldy9BQ9SUeHKW3/XyTpBqG/jZ9Tsc9Hrx/k7Lv34pqD1w0JJj3OFGsxpWbNdTk84Mc0UQgEspKq2c2eDQoR0k1YimJq+YheKYVszNg3wO99fOqqyoKrixkKzqa9jBiCF4dr8jTxVV5//F4Y3N8q3IHfXve6VrzVo3qkH9TFjayQ+N9gqRO6Ekvv03Nt2AvmknYZ9Ci/+OcNJYYbGjKboibI44X+kCFv2tfWvdOo/5auBNW67WXkZPQNAPsDXX1QyQhZfMW0Ieh4sbRpA3dlLS+P98b9E0vYcuD3xy5YLBPXRaTb9Oc1Gllv5Dbcbc9ozHnT6tUL9jgW9Jge8Vmfv474WJ24FS9u/uiztZwhb0gcRuOom+OkWKX0P32WJqIkaDchhGPvzDiPrTb+jNEG0InLOscgyfahiCNr3AmQMD6oW9YNo/DXYa5BrPWbbHOuvDFWPruxwC++4GykIxduQPDfXXezaNUWRMQeIgJQbTW8KfURRWzUu1eq9/3MCsabOCGQdLww15GHHD8k1MpwqtPUDUE1x/PAG6lMqcTyhd3JBijmuW51Hi4Y0h96pkfZS2RgIMB3KS07sDLMplQyoxkTLGUC7aoACXn31denNnVVrdt4dtX0ozB6Q+g=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On isolated CPUs, pcp->high can be raised by PCP auto-tuning but is
never lowered again, and the pages cached on those pcp lists are never
given back: vmstat_shepherd() skips isolated CPUs since commit
be5e015d107d, and decay_pcp_high() is only called from their
vmstat_update(). On a 64-CPU telco system (6.18-rt,
isolcpus=domain,nohz) this left about 28 GiB on the pcp lists after 8
days. The patch lets vmstat_shepherd() run decay_pcp_high() remotely for
isolated CPUs, under pcp->lock, only when auto-tuning raised pcp->high
there.

v1 was only build-tested; v2 adds a reproduction and measurements of the
interference on the isolated CPUs, done in QEMU/KVM (not on hardware
yet).

Changes in v2:
- Commit message: say which CPUs are affected. In current mainline
  cpu_is_isolated() means isolated from the scheduler domains
  (isolcpus=domain or an isolated cpuset partition); in older kernels
  such as 6.12 and 6.18 it also covers nohz_full CPUs.
- Commit message: add the reproduction on v7.4-rc4.
- Initialize 'isolated' in vmstat_shepherd() (it is only assigned
  inside scoped_guard()).
- decay_pcp_high(): keep READ_ONCE() for pcp->high_min and pcp->batch,
  which pageset_update() changes without pcp->lock (Sashiko).
- decay_pcp_high(): evaluate the excess to drain again under pcp->lock
  before each batch instead of draining the amount computed once: with
  the lock dropped between batches the remote (isolated) CPU may
  allocate from or drain its lists, and the stale amount could take
  them below pcp->high, down to an empty list, taking zone->lock for
  nothing on the remaining batches. The first batch is drained without
  dropping the lock taken for the pcp->high update (Sashiko).

Test setup: v7.4-rc4-1030-g946d9ed1aa02 with and without this patch,
the same .config (x86_64 defconfig + PREEMPT_RT, NO_HZ_FULL, lockdep),
QEMU/KVM with 4 vCPUs and 2 GB, isolcpus=domain,managed_irq,1-3
nohz_full=1-3 rcu_nocbs=1-3. After boot, a task pinned to CPU 2 maps,
writes and unmaps 512 MiB of anonymous memory (MADV_NOHUGEPAGE) 20
times, then the system stays idle for 30 seconds; /proc/zoneinfo is
read every 5 seconds.

1) Pages left on CPU 2's pcp lists (summed over its zones):

                       after the churn   after 30 s idle
   without the patch      15170 (59 MiB)    15170 (59 MiB)
   with the patch         14990 (59 MiB)      475 (1.9 MiB)

   With the patch CPU 2 decays at the same rate as the housekeeping
   CPU 0 (pcp->high minus 1/8 per second).

   (Medians of 5 boots per kernel; every boot without the patch kept
   all of it, every boot with the patch was back at high_min.)

2) Interference during the 30 s idle window, when the remote decay
   runs (5 boots per kernel, ipi_send_cpu / ipi_send_cpumask
   tracepoints, /proc/interrupts and /proc/softirqs deltas): the
   isolated CPUs received the same interrupts and IPIs with and without
   the patch (CPU 2: 15 function-call IPIs, nothing else), and CPU 2
   received no tick.

3) Allocation latency on the isolated CPU while it is being decayed
   remotely: each page fault of the churn above timed on CPU 2
   (2.6M faults per boot, 5 boots per kernel alternating with the
   other kernel on a quiet host, median of the 5; the timer read adds
   ~0.1-0.5 us):

                       p50       p99        p99.9      churn time
   without the patch   2.11 us   9.98 us    31.2 us    9.94 s
   with the patch      2.11 us   9.47 us    31.2 us    9.94 s

   No difference within run-to-run noise.

4) vm.percpu_pagelist_high_fraction=128/256/512 (auto-tuning off)
   bounds what CPU 2 keeps (3.8/1.9/1.0 MiB in this guest) with or
   without the patch, but the churn took 1.4-2.3 times longer than with
   auto-tuning, so it is a workaround rather than a fix.

The patch is based on the mm-new branch of akpm/mm.git (872ceec1e3ca,
v7.4-rc4-1266) and applies cleanly there. It was built, booted and
probed on mm-new as well, with the same result (CPU 2 back at high_min,
no extra IPIs); the measurements above were taken on the mainline
kernel of the test setup (v7.4-rc4-1030-g946d9ed1aa02), where it
applies unchanged.

Open questions, as in v1:

  1. Is remote decay from vmstat_shepherd() acceptable for isolated
     CPUs? It sends no IPI and takes the remote pcp->lock only after
     auto-tuning raised pcp->high; an allocation on the isolated CPU
     that races with it falls back to the zone lock through
     pcp_spin_trylock(). The alternatives considered were decaying from
     quiet_vmstat() (not possible on PREEMPT_RT, zone->lock sleeps) and
     not auto-tuning on isolated CPUs.

  2. decay_pcp_high() now takes pcp->lock for the pcp->high update on
     the local vmstat_update() path too. Taking it only for remote
     pagesets would leave a window when a CPU becomes isolated at run
     time (cpuset) while its own vmstat_update() is still queued.

  3. The NUMA remote pageset expiry in refresh_cpu_vm_stats() has the
     same problem on isolated CPUs. It is not addressed here.

v1: https://lore.kernel.org/r/20261126134410.17447-1-ionut.nechita@windriver.com

Thanks,
Ionut

Ionut Nechita (1):
  mm/vmstat: decay pcp->high of isolated CPUs from vmstat_shepherd

 mm/page_alloc.c | 64 ++++++++++++++++++++++++++++++++++++++++++-------
 mm/page_alloc.h |  1 +
 mm/vmstat.c     | 14 +++++++----
 3 files changed, 66 insertions(+), 13 deletions(-)


base-commit: 872ceec1e3caf227655a58f7407a9c8493dcf56f
-- 
2.56.1


