Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D73EF606A33B
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 21:21:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=etGm+C/9
Received: by kanga.kvack.org (Postfix)
	id 9DB106B05CA; Tue,  1 Dec 2026 16:21:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9B26F6B05D8; Tue,  1 Dec 2026 16:21:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8A1986B0649; Tue,  1 Dec 2026 16:21:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 5E2F66B05CA
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:21:54 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id E97521A0111
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 21:21:53 +0000 (UTC)
X-FDA: 85496686506.05.2A4C378
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012069.outbound.protection.outlook.com [40.93.195.69])
	by imf31.hostedemail.com (Postfix) with ESMTP id 2689220004
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 21:21:51 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b="etGm+C/9";
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf31.hostedemail.com: domain of csoto@nvidia.com designates 40.93.195.69 as permitted sender) smtp.mailfrom=csoto@nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796160111;
	b=ivkNRNUJQW4wxLGmU6OT7r3nZn6zhn8sQt3rGFrW8NWig4OIT98vlK0sDWFaHXQPHUHOrU
	twBwXXOVOqS57r0TwcGkU8/1BZ2orz/CKbDk+MKG7RZJuLPuHx0S4jJCdAWQD1/tARcmuL
	271jRhkfK9AZ5RZROlD7zt1jEL0+evU=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796160111;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=aRfUhXPWtQchN4ZhPl5gAexWupkvNx2hzjXoVkCsCr4=;
	b=yYGbxTNevScwkpojKc21XtSyHZA2uz7kvFhVhoHiu4LWVr0vi5couY/6p+YqkevWfM3Uax
	FHRi5FeOogNy7r3L25pKvFztRgKva9Kd2Qm4sFJKimlBqyxheAzZ6DDcZKmddHnkfxe1wn
	xZT3UTUX5XfrTcxcneEbOafAq3mZbr0=
ARC-Authentication-Results: i=2;
	imf31.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b="etGm+C/9";
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf31.hostedemail.com: domain of csoto@nvidia.com designates 40.93.195.69 as permitted sender) smtp.mailfrom=csoto@nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Vw8LIqBUpceMPtfbZNPa9ssUKZrCyTNxG+CkfFKamXM4jId5FBH6POrSLw3QO4av+8gZnYOJK76BTTNJa39dLKob5xJDogMQJxFKOKA6xdADXsLRevbjlOa450hmTWSWEsUVqqhntnCSf/VBuTIqzpqXJSpvtF+/MDcA7uvDW6btmsmp9lcLEVJarKOqonOV0J+CGNlUXamc3OqHu9Wz2Zw5U0+G9+M65W1+Pu0h0nyLFK1b7hRCsrLTAd/RwbtdeQJrnE6hEfK5iPF1rnxKvFhaLC7wvKP4cQdUYgaDBOgPNhJs1LewE+MC9hSO0/1sAy3FZJnWxB4HJuRvVFoCYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aRfUhXPWtQchN4ZhPl5gAexWupkvNx2hzjXoVkCsCr4=;
 b=Qv9RlomXexHgtbjQbI7g4LyWYloT13m3G+Vy6bLpr7gpemnV/2Oteb2AInIU7HrSMRJDe6aEa2hCJ0JNNQ0W9rb7z5pT+W1mTm4ejZ6q/wY8MRhNNkxZzCwXW3wzqoxew7R7wMMMM4OC2cJvjs1NCo5DjHeyHWBze/DC89mNBXadBr6ay3nr8hs0FeLm4cYX1YSXiU4Wce+gaDEvawhBDEh/AuoJBDhK3+UkzNAynJQWp19B14ZRKT9SXYA8ZwgaoVAQ1+eujxEcJWonwaKNoWw0Fue0C6EsgIhVGvZQYFoWIX/v9EOcMJ4JX7YYMPFKIJFbyRdwNydENsq6/tjPFQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aRfUhXPWtQchN4ZhPl5gAexWupkvNx2hzjXoVkCsCr4=;
 b=etGm+C/9rDMXiBTCh4ugcFe/8QaUqRi/EFsF5KfFt4fhvuiPikKrL52tSLxWV+zamBhrwud/bNybVrUTtiY6QDd+OEqWABwRtYF7dbxxb7uQTfiCzXsljfZ5MUbY+AcH0ylTuWFxvJCu0XZZXiOE2k1EIFTXLGXGatOqeBIu6wReaQQL9sxNufqtZ2cZQ2Npad3vFT4LxZk3nqcD8G5Ikjn3co4VAXFeWV4XxC1e7L3c7+LGkeDho1kH6FLOp0pscsULSZyqQrx/vZD09PE+F7yErB/AyNtg55yrPYTZ1sdBr1i8M14cnUIR65bKrjNEma+a+Ewqq71/Fyz8TaBfow==
Received: from IA3PR12MB246477.namprd12.prod.outlook.com
 (2603:10b6:208:70e::7) by PH7PR12MB6395.namprd12.prod.outlook.com
 (2603:10b6:510:1fd::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 21:21:41 +0000
Received: from IA3PR12MB246477.namprd12.prod.outlook.com
 ([fe80::624e:d5ed:7112:bd07]) by IA3PR12MB246477.namprd12.prod.outlook.com
 ([fe80::624e:d5ed:7112:bd07%6]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 21:21:41 +0000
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
Date: Tue,  1 Dec 2026 13:21:40 -0800
Message-Id: <20261201212140.1168851-1-csoto@nvidia.com>
X-Mailer: git-send-email 2.25.1
X-NVConfidentiality: public
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MW3PR06CA0018.namprd06.prod.outlook.com
 (2603:10b6:303:2a::23) To IA3PR12MB246477.namprd12.prod.outlook.com
 (2603:10b6:208:70e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA3PR12MB246477:EE_|PH7PR12MB6395:EE_
X-MS-Office365-Filtering-Correlation-Id: 0081946d-9610-4e37-47d4-08df4ff117dd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|376014|366016|261026121527099003|261026140227099003|261102123227099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|11063799006|56012099006|10067099003|261009223027099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	cu+GUUGsW5fpIk6caYdYAvlLektafXbmh8vnADLLle3Oxuqn/ao3pzmxxLnlIzC0EqXpZ0D97IlpmwdTp+P5WcQM7y8bkffA/12vyGt98YijTqEhbLAamSVMYNe52whAiDCY3UDGPansv04Tv1hF14jffzZMlwAgnQMbS/GSZ9/Hpe+P0l5jOx+C4+abOmT+lWxK/es+gc8oSFlVUSeD7JweltaWw2JHExbPLn8RtZFeCHstG5cVTwzkxR3vsGvUCYhtymTZaEAiw5182z89GAG0dV4SBXA9OfDXE7CepRgHtqruI11iuBtSzMtDtOMAoW72ft65Hp095hjzgrYzQEvyWEvZDLtAp5Ew/jm/gkI0NcMQgB1N7dEjrb2OJgi43OQx63WtQ5nZ7/+S7MIuXl5q7jdcCzXJdbd1xDfparI7RDc/I2Oi00a1Dbb+hBlCM74iXpnx8ULR5oEyUnDlIP+y8PV1lyLUwRwi8aINAdFiuRmdiRYSlbVEU+9FfcMPsUGWBFV8pbWLiYXSrJa/q6isPY47hXy7NBVolau0Nfj1Q+ZofcUof9ShM4J6b1hNrXe4ucWOniziDyI8nLyNrMDTaufduLjMth1XbSDp4uwxh9EisGZ9F/k1vMSwy+61rk+e0Bwk3Bhbz60Yf3BynRDus+AugDYmtFwT9i/tT8c=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR12MB246477.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(261026121527099003)(261026140227099003)(261102123227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(11063799006)(56012099006)(10067099003)(261009223027099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?bT4p36lHmOTn+4dfIH6OO7M0dRg4tHU0obUBPFHWSLREOCsT0iONM1sBDhhk?=
 =?us-ascii?Q?aVqB0M6buY5ExZmKLeTD36nB0pEjjhyc1jBESbXJoYBTNPQlQjQEn0xUPuo6?=
 =?us-ascii?Q?//FYTE5ZNWp75NJZhKE5as8Lp2aDUxYpHCKT+X3JTLItDG7CVVI7CyQ/oilq?=
 =?us-ascii?Q?fYv0030diMGK+uhA84hmx6if6PkeRGF57wSi8rf9TWZCXE+Vpx7G75YeUYEb?=
 =?us-ascii?Q?sA9RIWX2NPqWlnRSyGcEuroaR/BmjR/Qhb4JIjuMD8HiKdBtefHE+Fk3BdSi?=
 =?us-ascii?Q?T2y/NKpOadm/kYxscOZoT7c15mCZarbPE1U8bTxInWldQ4ZsU/72Hm3mdqyR?=
 =?us-ascii?Q?9QxJDFghvhwn7v1p2qICcHK+Dgsdkec7Kwi+PqzQJkADYhgHXZHoY7Lz6Q8q?=
 =?us-ascii?Q?9sFptjVinYLkkoQA17K/KjQI9j+Xn2lRLKaSfdhPtotzkDqxP5yMvicPME9U?=
 =?us-ascii?Q?3vQJbtmk2rtwP2KBQlxECnLNLdO091+Qty2CbvKGB5pNWLam5MaCSPjx0s4I?=
 =?us-ascii?Q?0MOQUSIU15zolCMzr30lJ7xEmiCSfO4zhELRA22lDmQ71A0q7oUlTim8N+nN?=
 =?us-ascii?Q?WY3Cv0hLHtcC6jWoLwZIBrhjRkVjx7SQ1Rykhkh5JvTV6/Sy7ritf1h6CB7G?=
 =?us-ascii?Q?hVz66s88krbIvuhFgcLz/gAet1wEL0uN8ijzCMGFHLUP8xNnMskLjCfveTEp?=
 =?us-ascii?Q?YjKagPX8LdRxONLuSCrFY4xBu0D9DM//oTwAVuWrE3pLN57rmIgIJx164ktZ?=
 =?us-ascii?Q?GrpIxksCOgRVxKjFF9LtN+hrR1LeJmc7nyMr1fq68XRD9Xp6nmLZKi6EWdlE?=
 =?us-ascii?Q?L+pGRoW0gZGPpqSMIJ1i2dCwY1j7LgCZmhNPQd4Fy5OMzwFjo4N0QSqnjHg5?=
 =?us-ascii?Q?RocHvkHxrfXtPZTDf5b9uTSyM0GVnHKfiF25AS6os0JnJwKZldBPP3nkD9RK?=
 =?us-ascii?Q?n/3YRVUUPlxVL26HcbFBCnNpyMlN02eo+WlZ2Le1YrnX/YeAxrv6ckE9FTGJ?=
 =?us-ascii?Q?LYYEleDcsJ4XwwW8qFkzSpIz9vf1m/+H+htqhTb6j4n5AKyc4gowRFyKBDoD?=
 =?us-ascii?Q?Go0PmKJkNkzasyAvQ1WipGGm1bq2ZFonluwHk+zI9bk73oKvbkNj/8qMTxc+?=
 =?us-ascii?Q?9oFAgOotiEv7GTVFhWHJm41WZuwTAx8L0mgBNYECNkpzSsj6uD+xAk7uY0yZ?=
 =?us-ascii?Q?KQzikWf+i8DWRsLPBd8AxtL2zYUAjfAfokln4pUaTokqCxQ6ViwHeaCA1mwV?=
 =?us-ascii?Q?sdiArPY4CGoTdxRkU7uf+QHvLA7FxVUh3AhcQdKQgkMPGnJ/uyxh1UNjjG0A?=
 =?us-ascii?Q?AbQTOtudbTvoD1ZQBDK2pP8mVNz121xkgWvqMgcTKA3pJoCxxuzXesK5Xw+R?=
 =?us-ascii?Q?esSJusTgmPZpSq/sw9WvFhekd05EB9tQpnpfG5tay/evFBLT3KC/E2OfIDCL?=
 =?us-ascii?Q?wNpz467dwYUvhPXkm6+FgMyDHtXaaSKeXNEP1INiZU/nVfD7/6UZ1oyrc3/y?=
 =?us-ascii?Q?nTA+J8qgw5sieC94hdDmkCJkPHjcGGB1eT0bUkI6L13wkeS6XsZb8h1Lh5Wp?=
 =?us-ascii?Q?uZiLlkcTwdzPbKm/BhJSaIo4EUmmotPGPoCLaBZ5pJGK7qsly6tkwVhiawWI?=
 =?us-ascii?Q?sJi19TOKduQ110mzcdgNhdbob+hIOz7DAs/BQGm42Y/V8PMuZjiISVSSaHJ5?=
 =?us-ascii?Q?Gj3OMxnlaUkkZ7SxtzW/b9kZEiOiUdxhdtFuwYYbC929ZeJi?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0081946d-9610-4e37-47d4-08df4ff117dd
X-MS-Exchange-CrossTenant-AuthSource: IA3PR12MB246477.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 21:21:41.6796
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: e5h1jL7DF3zAkF16sB2FpuNMg2zSATZ2ylJqIQN0atkIK+UQ5hgYmFH7Ai4gpoj/UTtgo+ewcENvSFFh0NJVYg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6395
X-Rspamd-Queue-Id: 2689220004
X-Stat-Signature: 63hnzuzd8hu53ctsozkwkwa46gdkuabb
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796160110-19907
X-HE-Meta: U2FsdGVkX1+vx8RLo07uKj8cTTtvLRd9/6CRiK6dpvD8tWwrsmZFUZe1TJh4/f3OcCO6Pht/OEZu1pWkytHyEVr27j22PuXoMcRCc3gzkumL3AmJmAWD/hrGSbE8b8EzLUkI5/G3ZRH2PZq+Q1ZN0nU3VA8BgL2tc/qcf5TNQAzjHMSY6U6eStIoh5NUucl88ReeJXvOdAwTwhN1SkHXSCvTtkfBDCNLdXEORy6E4qLQ5AHd9z0fWn7AZ1/wLZT0i/SamSVAMfwOD5+cFRbiIZ9rb6OzaPhtIWnbm/9yfYwt3taIABRniBfBZ6Zb6xctPwwaVcRn6S/5PU29I+el2K6Ah5zGCUqI5/oKtGlgMDzz/JhJlNNpPPL4Ik3hY7mq0JGSJSXF1a2qYihNVetV1IkKIKDHBV7NyeoV6veouSc7qoiptTSvAi2FfrhHV5qGzaZkeYB5MqIs0tr4yF+cli3D4C/R8SU9RcyLmft5/4LylMHRxUMdDDJfld1mbAMkTnSSEPdWuKjboALUaEZCBxMdgOlrBvt3k+IN4JHYWLRAY1SdNmQYQZ2h+Fmx3SzUrEceI/keeQCQ30zpFbnDh5mKucwhMmcNlm+rWjehNbzlRf/8A9KS7HGBqf0j5F2UIe15bgKHbe/C6vvZOShVxIW83xyh02Sm7oKjx1RoCHhVizKv/ic6dEpj+G9Ke0IpuB9Ja6uId84wlguISL6M2vBydksJNjdbEh+ylj1Bnr459B0Kpl/jaoT88Oim23DxONpL6LML1KW2HovAcXlhnv9QocT//jO8Hd/04fHwIER9vZ57YnHEeV7ClO0hgcb8oLU2Jo9hKrA05x4O9p0KrvsABPkv80VQhXyNcj00ZzW1LACfw3/bTZGYy3wWue3QCFqM4Vp/pAmOIWQ94GmIXQexDa7clufVxzWAnjPxaalVSdwnMdX91nZP4z4Z6QD+lKbt50u3vW4G7FASo0E
 hxCaykiR
 M/TVdk6leeQ7KG7/Jdk/uO3ifFZk0UlgleBDq/LW/RHixML3jwD1Q+yxKFr/TLzg/gJtd0JAO2bhjr2Ec89Aygzr3oRjx8cKBnviHsAFnMPGNcUV+TI12xQkMZtXKTqHsgUo0MEU3cFboATT0quCvKS0pX0LDV+j+pHUASk88MjP+tZctSzS9cbziBUyc6M+DV5HPbKMLGIxS25ew+3wnOoukep6x6ZJwy4x81BmYg+aaapuFR9XpG9EG8HeqM81j64AITTNpzARLnlyhK2hn2r6ZbmaqHBhx8C5NBLD/cLBkYIByb0GorsrhBFwPBFY3uno/i0YSX3d/s2V5GkKxi8N5bl26MQbi5JVxMkp8c5akp4r3oN2bXubVDQhiCOicQAzPu/6+2m1aPpyUv6Pe/a+Yiw4zn+1XFUiRrsacJKgtWJj1kNMGKJPrTrLqc+qTN3bXS6sPj6Jzb/xpS1tsgHPB1IFnvPC+/qnxBlUTs3umlCNi1l3o/vEUaddNyaFpciy4/RawvPJiLdmEq9CifG6AC9Eop8c4aAzBiI1yyCQv3mWlzV6xFcLqfoDg0LCX43E+xCvcUnLWxYJOuIL0m/lRDOTW5FdcgEyRsb19J5g03H8N0cJgY5NeaOhr0mnAnoe23ZnGQjyQbS1NHbR4w8wzGxG/0CwG5+ecbhtHB3h3JnJpN9HU/5AKE4P/4wfsIWPFgq7abss7MqRoEj55lm3T18Dn38myWhI8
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


