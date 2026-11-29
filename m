Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6D962606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 05:59:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=sel1 header.b=Sg8Haq2W;
	dkim=pass (1024-bit key, unprotected) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=selector1 header.b=fDsM/3M0
Received: by kanga.kvack.org (Postfix)
	id 5BA0D6B05B0; Sun, 29 Nov 2026 00:59:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 56A9C6B05B4; Sun, 29 Nov 2026 00:59:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 40A876B05B5; Sun, 29 Nov 2026 00:59:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id B8B4E6B05B0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 00:59:15 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 2CD7EC0317
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:59:15 +0000 (UTC)
X-FDA: 85487103870.20.0C01C19
Received: from mx19-00a35602.pphosted.com (mx19-00a35602.pphosted.com [66.159.255.51])
	by imf26.hostedemail.com (Postfix) with ESMTP id E90D4140003
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:59:10 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=mbzuai.ac.ae header.s=sel1 header.b=Sg8Haq2W;
	dkim=pass header.d=mbzuai.ac.ae header.s=selector1 header.b="fDsM/3M0";
	dmarc=pass (policy=reject) header.from=mbzuai.ac.ae;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf26.hostedemail.com: domain of Arina.Kharlamova@mbzuai.ac.ae designates 66.159.255.51 as permitted sender) smtp.mailfrom=Arina.Kharlamova@mbzuai.ac.ae
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1795931951;
	b=7OG0OUODKCHNfZrTc6+qJHWHx7rdNXejd1vxavKBBA3qr0t1uZnsEbqC0UNyCLjY3h5X1l
	26LFYZSez75ZIQFSqoOmIr8rDd5TbWGYw2Arhjuw4MmonNDREFb50JEH1vSkuEBXzICWv4
	g3So13NX3YJ0qkvfGylT4gUEhZXLf0s=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795931951;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=+OZLUkHEdVWX295A/9GHR9kCZwhfFCf6ZvzV+aZB+pI=;
	b=D/5uwoCE9rHoX3o9mlyDqDhmFAQ5bj22CgtCnC94d2553Yj1XlJz1xN7mTndGgorCPrDI1
	zc3M3726+/zJo++ZwtDPDkPT3lW0nV+X/6nQYxS4vxXP+599hCTwIdS51wsJmE4Dgc0VnW
	0g4bTPmQfK8L3V5iYMbbhsPaolDbhyg=
ARC-Authentication-Results: i=2;
	imf26.hostedemail.com;
	dkim=pass header.d=mbzuai.ac.ae header.s=sel1 header.b=Sg8Haq2W;
	dkim=pass header.d=mbzuai.ac.ae header.s=selector1 header.b="fDsM/3M0";
	dmarc=pass (policy=reject) header.from=mbzuai.ac.ae;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf26.hostedemail.com: domain of Arina.Kharlamova@mbzuai.ac.ae designates 66.159.255.51 as permitted sender) smtp.mailfrom=Arina.Kharlamova@mbzuai.ac.ae
Received: from pps.filterd (m0510869.ppops.net [127.0.0.1])
	by mx19-00a35602.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AT5Tg9P1650450;
	Sun, 29 Nov 2026 09:58:07 +0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mbzuai.ac.ae; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=sel1; bh=+OZLUkHEdVWX295A
	/9GHR9kCZwhfFCf6ZvzV+aZB+pI=; b=Sg8Haq2WXQTaoIin9PiZFaPQ0EhbCCv+
	XrA34e7gti3/kmRuszZtBplbcpXkoe6V5aJbLZGeXh/Vo9k73WnX7MDbMAdbdF1J
	suNPXtFRos40iXI6yOtgdlyHREdFdoUmt4nTYlIW7J17GlT52ucQMQEKs89xBdFh
	Ac0uyBsyKFNc0rmXtV1taljywigHt+spu6ErQ51acwyNAYDQNwn4dNzmF6LK8NiE
	ib3d4U5jQ401fskrTCsfRHxCBZjVJ+oZKa3MnFSq815BnGgCW2iFtHYzDUrb0wNm
	oXfSPlHMu6ctgOVPyPsfaPjjkk7TDRPZ1FOwKyAg30TQweti+RRQoA==
Received: from dx2p273cu003.outbound.protection.outlook.com (mail-uaenorthazon11022111.outbound.protection.outlook.com [40.107.55.111])
	by mx19-00a35602.pphosted.com (PPS) with ESMTPS id 4j88h48493-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 29 Nov 2026 09:58:06 +0400 (ZP4)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Agbq4f/eriyfkotP3W04Q53G+3HxEHy9eHVCVQ34FnNdzRavR8MKWv0n3kV2+J706IabhcahZ3jQTkO2ZOjOxNt26VIW7tt8HWouKbsiOPVE20tz3E4+pZYHFD7CiBAcuUJqk9C43SwgaQVRYcK0ZC/tjLBhVs72GfwMPxb3ftZqeFlesj7BPSTAQRbqOJ6vJrZ4wL2f8HLTZdiV6abIQT/DHjerqLUQqtdwiIq9ofHDt/cF1hnLn6Uc/B0CGLtJT27rAaSEV968YyutcRji5iagQILVtK9vDprCm0xOopJpZ26+crIxKqasInHmE4H5hOz9UhiFcN9xjtz8Xl26Og==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+OZLUkHEdVWX295A/9GHR9kCZwhfFCf6ZvzV+aZB+pI=;
 b=sbVfptYwpRaTxsRI/WwsVnut+yCGlCz35NteZUSbX9wSv3sqVzYUn3khWt7ARGy8wN3X/1nM25gLXwLKismrdvxXVRZAoYaVbrD5BflKujPKuI087884gpUDeUtMlRG42ZtR9gbDOsnRKwl1ryYrPfV0Z0XXOFzS37FVvdS0WwjY/Os1bEWnJScouD88OgtwPUleu17gSr9EYU8lps1Da5RuPUqGEGSIabRptVlY6ywe8tVvbWOmp8qpZgYh0oE+ky1IXwTVO8IT/+rv72w1n7zfAeV2JG3u7SaRNDB/d2qQHlmOy2bigWW6V7kSjYd5eXBfuRJfl+3XelveD+bO8g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mbzuai.ac.ae; dmarc=pass action=none header.from=mbzuai.ac.ae;
 dkim=pass header.d=mbzuai.ac.ae; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mbzuai.ac.ae;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+OZLUkHEdVWX295A/9GHR9kCZwhfFCf6ZvzV+aZB+pI=;
 b=fDsM/3M0lUUsOys1qixJ+bk5UOYDUmN177Xtv6thjle2na7rVQRLQwM6KYYHPnz/jT3NV7DLY/vcycv7EC115FOMqleNM+MNjTU215zMWEznZkIWGgzU8ZS/+atXktR64R4WeoFDHD1niljekrc3KLfApZWQpHLdtlGtcpKWuVI=
Received: from DX3P273MB1075.AREP273.PROD.OUTLOOK.COM (2603:1086:300:3f::7) by
 DX6P273MB2439.AREP273.PROD.OUTLOOK.COM (2603:1086:300:cb::18) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.12; Sun, 29 Nov 2026 05:58:01 +0000
Received: from DX3P273MB1075.AREP273.PROD.OUTLOOK.COM
 ([fe80::dd9b:1899:a139:711]) by DX3P273MB1075.AREP273.PROD.OUTLOOK.COM
 ([fe80::dd9b:1899:a139:711%5]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 05:58:01 +0000
From: Arina Kharlamova <Arina.Kharlamova@mbzuai.ac.ae>
To: "harry@kernel.org" <harry@kernel.org>
CC: Arina Kharlamova <Arina.Kharlamova@mbzuai.ac.ae>,
        "cl@gentwo.org"
	<cl@gentwo.org>, "corbet@lwn.net" <corbet@lwn.net>,
        "gustavoars@kernel.org"
	<gustavoars@kernel.org>,
        "hao.li@linux.dev" <hao.li@linux.dev>,
        "kees@kernel.org" <kees@kernel.org>,
        "linux-doc@vger.kernel.org"
	<linux-doc@vger.kernel.org>,
        "linux-hardening@vger.kernel.org"
	<linux-hardening@vger.kernel.org>,
        "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>,
        "linux-mm@kvack.org" <linux-mm@kvack.org>,
        "rdunlap@infradead.org" <rdunlap@infradead.org>,
        "rientjes@google.com"
	<rientjes@google.com>,
        "roman.gushchin@linux.dev" <roman.gushchin@linux.dev>,
        "skhan@linuxfoundation.org" <skhan@linuxfoundation.org>,
        "vbabka@kernel.org"
	<vbabka@kernel.org>,
        "workflows@vger.kernel.org" <workflows@vger.kernel.org>
Subject: Re: [PATCH] slab: fix the kernel-doc of kmalloc_flex() on counter
 overflowy
Thread-Topic: [PATCH] slab: fix the kernel-doc of kmalloc_flex() on counter
 overflowy
Thread-Index: AQHdf8aX2SHyn8x0UEitjJho4XXfVg==
Date: Sun, 29 Nov 2026 05:58:01 +0000
Message-ID: <7258FA47-C5FD-4FDB-A50B-484C82D82A68@mbzuai.ac.ae>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DX3P273MB1075:EE_|DX6P273MB2439:EE_
x-ms-office365-filtering-correlation-id: 07bf5ce0-76a6-4eaa-81de-08df4dddba34
x-ld-processed: c93272d3-1b07-4b3d-a3b6-19b34a973915,ExtFwd
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|7416014|786006|10070799003|366016|23010399003|1800799024|11063799006|261009223027099003|18002099003|10067099003|56012099006|261026121527099003|38070700021;
x-microsoft-antispam-message-info:
 yGJftzP+9KNr1TMor6BCbnzOAvS0HPMsc5yReM7iWsj/a1itqr+6jvDS+4HFSFy+PU+a/h+52mHqL29tjjRNUDdhVj/RHUEhyLBgKuu8CX8KzTCOYu+cpSoaDzXgbpv9ohZmZJ01rQ4wQ4kc/w9qEAI0BEINP+FNpC0AC+wt59HNBAbfiK7WxS2t5rdkPTyfo9+ZxHMCGLlGMhPP5J60hq+i+lh1gC2iEVUI+jeyeev79oHdtQ3YiGM/T4hXgr1yLp03gemFe3BdbNPfnMrVdWix+jEQLQ8UUDN/v2F3H9hJ4e5pZqpn6Ge/Xbivd4M6uBsfbW2Qb+jRep0+au+qRkrNYcSsQmvi1iYv2w1R6u+gcDQj/iAOUTtEEFngPEpbp5/tRSBnbmkKU0i+7s40sjQ+wKH0oPpAjD1Y4qdl6fsid0g9xl/xN+o58sMA+ic7W+lBLFIi6cTPymBvLQqYoitj/JyjKDbgCYzjcbt+8di5qpl3OE4duq2LJFwgbCf9C/d6dHYEVbonPb0mIKzotPhheKTt3eSEg6r/nJUuMOipSO/JzwEzuhgvGkKx7FwE8dHpcDJUFIfNqJy+3IAOZtLAVdmzVNbRLf2ZP2LK5nrGu43oSM+0s9qXXGLbrQ4ndwpYai4n3+b1yI3qAFjhkp/OkmGZhCn1gGgk+GJckGD/Lr2OHE552jDdofDW9HJUySyXNHSd/0/pZ8N6SPHRDA==
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DX3P273MB1075.AREP273.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(786006)(10070799003)(366016)(23010399003)(1800799024)(11063799006)(261009223027099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?I5U0N8d9R8MBaatVQahrF0X1HcdrMZyPwfM8KJrGu10gbHkHmmkmAtcM+82I?=
 =?us-ascii?Q?cBuCJhJXtekWAcV1maln7ivEsWtUj0y7wDS5mPnOct1zOEVCDPXWV+KzItNe?=
 =?us-ascii?Q?MI33359JonesGGqygFZ9JNta1E/xH8DWWD5A8WkxrVkuTeRZuaRQ2T9pvHvL?=
 =?us-ascii?Q?DwHpJ5xqb152tDuOekBmPs9UITnzl8KdApUTB5usQRT7dnGpgu95Ees+tewb?=
 =?us-ascii?Q?JHs+UcIA6ErQmqk1e4YGNG6mZHbldRrdyJ+H8MjB1iWdglGlxueW9n26qTMy?=
 =?us-ascii?Q?2Gq0n8BdfrUcXHK0DyFVrELPQaKxEJqivf/hJ1nqK93knOKFoa2DF9NgM20t?=
 =?us-ascii?Q?NIj/Yx5wF4a8yOeveJQpa3ryAvdD6nmEq2dLIdYkMsfutPTF4RIDztpQqws9?=
 =?us-ascii?Q?vX/hndLgV/ua0E4voPUscY8xWuyH+QOjc/DmV2MqjNpGMPwfVaLEe8k8iKbg?=
 =?us-ascii?Q?fU1GmpKJAJe4PQB5RIhXRSxzCdr8Um8xHCmaRv97840HEPQvn5Ok/jOeQUjx?=
 =?us-ascii?Q?SFfzccDZGzl7eTrraLyyJIc0k+8uVKg3QglXLIniqwNKgY+80t2NsQzOJn4c?=
 =?us-ascii?Q?mpTY6Fyp9Z/jMloQfz42bWckE+P/G+uGGBS+nVSv4nhgWcdFS6TF+6esmy3w?=
 =?us-ascii?Q?gE+nC4QulILI9xCrwi8bCEal+s59aHl7wmGM/i8EfvtCwb/j9TsdO7YK4dF2?=
 =?us-ascii?Q?uYG5KryuWPJOFe57N/+kgzpxwOLlY4sSFKU7xEJbGTRANFfXGCwKyu5cwQtL?=
 =?us-ascii?Q?XoBmOurzTSm5A2tSGfBsZbN4GzGQhR8V1YAHC80MX5qXjn9Z1uettdd19eTc?=
 =?us-ascii?Q?vFzt0w5uZVlZWwQ1GdczM373CEBMgO7uyhJXiBZcj1RU0+Zn/deUbZpOjVwS?=
 =?us-ascii?Q?M1ovItjGc5xRxEoUcddmaeDTbh2vu67ECZUXvBPaOzIwUarqAkU27BBg4qIg?=
 =?us-ascii?Q?ZfjUYYSnIt8eXEw6uUnW03ao71j1w6RuZ/hGdldeJ+GfL4OHmmWV/4AHW6AR?=
 =?us-ascii?Q?MXAHc/jsDgmhmIIHuwDcEPjuvBtDGaMhk0xI/dTJcKaPS6R8dhWEl2ZMXCuK?=
 =?us-ascii?Q?wqZdT1U51C5vaQtzDuO910uQF/l3VIBO3RNxEcTce9PfXmGX9gFAM74J3pJj?=
 =?us-ascii?Q?BxFUZ3EEPkZe7eg2bR44KqvKpiN/YOAlN37i4ZMojwugBwp0YKQNUeit4HXx?=
 =?us-ascii?Q?ej9gxLXWL36zUKXShcRgA/12nLInMaZ0Wh+IJtbjGLmIyIp85AO8sE9nc6CE?=
 =?us-ascii?Q?HgeLCCf8NnKcSgyxNdpGCD/4DIYPavPeKz4Xx5eId0RB0cRMLovVE783X/Pn?=
 =?us-ascii?Q?DIojjBNqoM2kX3kqhXepegL0u1ASShCFK0Ht6x1scxR88p+57uyZdxzf7Ydi?=
 =?us-ascii?Q?j+ygSttv0bcwXcWh3Fpr/t0ba2fcEKKcAfTa+YijTkvgmdGOqb7X9E8X1TQb?=
 =?us-ascii?Q?bud10qM96LQIQZutq0HphR24z4wRVVWYsxc0PzpnPgOd+NIQScdw7VHpZfbP?=
 =?us-ascii?Q?1N8TK1hra//3vyNkq9zWKJgINdgulqMeQkrlieG5X2dipBtqxPRPu1iE2Wnd?=
 =?us-ascii?Q?sEtLMbX1+Y9HD/rpyhxoM3GTSX21/2H0Pz8/4hfTJM8wM9CU7bEHFdZjLDvT?=
 =?us-ascii?Q?Ky/8wonQEI4IG5llo1XHGeIR4O11i57+8K3NiUXqT7NaUtlpjhTm65NpCUqu?=
 =?us-ascii?Q?R90K3OAuLNO9X00q73Wu4WyH6PuXhwU9ro/ejt3SLYCqG+rYA05ckYDk9XYQ?=
 =?us-ascii?Q?Rx3fLSDUfXZ7UGS2fZ1hNvpGuZEPgLgvmSHoaedwlDl0w3l3Zg4LCTp8Z6ys?=
x-ms-exchange-antispam-messagedata-1: HO0oWiJTP+d/g69RzbDjBUGBlcgh23p/s3I=
Content-Type: text/plain; charset="us-ascii"
Content-ID: <E6F9F28554AD434995B8C7439BC79A0A@AREP273.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	JXPo32EVdw+kZCmsaIhn1JyiHyCovsOGioxHHlvYXKQzS2mHme5Oaj4yjpSCGZ/rmmBN/DZXVM4HY2+o1Pe5ZojLUc0v3ro2xlLVRYlldcMfs3kmCtEAmMCkjd2AEfXyY54+RMd+gRDw+yU23zJr76dYWgDRJTEWxu6bgDcPh+yXPlUgIHZOIlOwfbYlsic1jnn9QRh+M7Cxk2280g9b+PSLqroOLee+rgupdd/Wkc7sSt6x9o2nkL6grODF7+PlbvSS3LmbbTtbIinXCXA73WA9k5zxvg4FFfa56F+TJf0opAIAbqctofsoH3TKQ1GrsKIB/R7W54eNvMrJkKdxBQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	uDuJUc83uOX+WtWmpEeAO7q2c9dXr3NYQadgwfxfyIffUbL9KaMfgGcIAtUES0V4qGTe60smVV+S1GTJ+QS+BO5pJMd+5/J+rk7eVakQmvaYGA8Aavw+s/Y8Tv3g9OOZAjOV+QHAcF1s95MNBvzfNcdpKTY0eicV8VuIrrAJjoE+pHOi7qZxqPsyKFnyIUletgq47XvK82ksvOyI5ECV5x5U5hWD7gnV+PI+eBZ6yHHmDA1Dlk8ynaLE605dZfZlJv/rkeTgpk9VQfLEQeObEYZZ9h0C/W3vYovKhsotOZn8FQFOxOo0lPHc+PujdBDXmrPDuMZB+LEI5sQ1DsXFE842yoORfmkoIyuBN/ZIkeioRrhC9M219ZOGWE/72Jv21JufS1lRpymWZlJCCSjzDUEArqWTAMfkv5xtWtWWgdF/msdgVfQjlFICLj5up9hfPG58MAxLTp8viD6+zqw4i3Upyxb5rth87YP+Owexmvo5ogtk97bUj3AvfifaTv7oSak5VJ5st+R7uPwhYX9594BbNDhcmW3bjQKqkCNYVBVCzvQ5ZhajkjAyOw+ACKg68K608kTjy1PvMcsb+TKS/NwyMwGNnmhJoY15y4jwVgnNTFE7xw7r3EXbTPcNBbmp
X-OriginatorOrg: mbzuai.ac.ae
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DX3P273MB1075.AREP273.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 07bf5ce0-76a6-4eaa-81de-08df4dddba34
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Nov 2026 05:58:01.6488
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c93272d3-1b07-4b3d-a3b6-19b34a973915
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: QYNG0H9J2FAvBe1ashEcv8+9mNwQEF+SPRhi6ItxnZSMDzTvXlt6XtHi4PHcmgpE7AxZBI0LADZNaAoOhYcYr2D/gH7h+cu3N8d+dGb/c/0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DX6P273MB2439
X-Proofpoint-GUID: ZbOGDd2jV4qjeoqWg-TrvA12Im6kqHay
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b0bbeee cx=c_pps
 a=PbaFWNdCd89er9XDWZi1Tw==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=zJRp6_cAMcgA:10 a=x7bEGLp0ZPQA:10 a=aQvQCa7QHqIA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=QdMwLR48cosC4d8wL4pC:22 a=1OPiFu0_GU543GzHaBlU:22
 a=3NPr5dsWNDvtOhq7reAA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDAyMyBTYWx0ZWRfX8INSiJ6nz8mB
 m/+Y7w+hyDq5PM6VI/E4fm4X/1yrFrnldLXgIBApPr0vHQLdpSvUBmxx1nu3pCF9pvHypzikzda
 zAHM5vXD2ANy2NPG171DxUCR/dAzsKA=
X-Proofpoint-ORIG-GUID: ZbOGDd2jV4qjeoqWg-TrvA12Im6kqHay
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDAyMyBTYWx0ZWRfX0EP9Hgh48a43
 tp6GqaWjrCCTSjuOVmMj5BWR+6i9bq3aaZsBB7lxkzKTdk9CgtzndzLXTU/qHHkKcKc7TMVnWOQ
 eoATSTAm4tyCFZzAkWuvGBXczMOK83ySg0UxYOec52p0dhCSrAZ3Jqfa0zqDEdWtdIkPDc4HFrq
 y7eykVND8i85ymLoS+PppGuU42uHrSlIsgr1KXFAnjrijVfkeW7KrvA+yGqsnot6Aoa5ffLmSKE
 gFjttAELhGRlaZMmzFparMXhPIvIZglBwwRvfkdMGkfdLiIvXPeF+tx2xhKYaA/8jppW6Pnv8DX
 FQXPrdmkCgUQ8pN1Y7Yg2snCKVu2s5X9s9BojErT22RwzH3rpEojR9L1SIWsZHVmAHne/FhH7Oq
 stfMLTzI3u5Z5ysO+CGJiJdnuyI8tFigUH3f+Z9u1HKgGVPnlGXmvN6H1bsVJZTKhlQFOXR6N6z
 POqeU2k708hk9IFWbpw==
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11980
 signatures=596817
X-Proofpoint-Spam-Reason: orgsafe
X-Stat-Signature: mxzdtf7xdf84us9owrypr5es9gphbnyh
X-Rspamd-Queue-Id: E90D4140003
X-Rspamd-Server: rspam06
X-Rspam-User:
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1795931950-270772
X-HE-Meta: U2FsdGVkX1/9EqOYyGt+9VcwyTw8C8Hd6T80FXjdL0slKNi6NF3ERzdkB5dFXCOZt2WT/8Jgq4aLcrgpEE6P+cXy5XH1kXyKmoVoSrkhDw57G16u7iLGu0dHipLDlcKvny8dwAgEpQ4Xy9qfmm7WwhvTX44v4YDVY+GX61uMVDsCwvZnFyEWV78g+knUJO8GRKngrzL5QDtN5gLk8BpRF1fZvFQ5IOfmHJWIZH6MeZoSb8mqiIB6r39y1q+W3dhoGP17pdZ37ZAK864Npatdb8gbWY4p/0/IBMhhOJkz6+/yfUm39mN9VrxR3kKDuCXysKNsu7QEzGs82szzwdCiSqW416YoLUIpW7uqJ3YmOwWVS6Dwr9m0u7Sl8v8nBBU1unnD1dSa4m3bwizx+gR2PM8pb82BGwXevkWXB//FnKXJtc4/rl2TZwSBBPLwJ2yyL8N/uqfZjNiZr2C4qZELif8mvT8a1zLJyylV0CQ2NvIqkOEeuHqdNQlwYwY1EAyoOaV4p6PpqWPulcuKvpEUAHyaOx10mncPqdLmF9jeBWfa5rQmumW4J3DfmwQFNpJIw1TcM6/NXvT/Qk6aK7OdwLW4DDNz1qhH3VsYbS62NyNgpofmI3YOQsdreP2a1NmKnErsLpqGRQBtSgtjod/lQgAy9pPF6zIYq1JGzGDdbN96xvgFpPtyQpxOTlPtDB1ZjP/eRs6u8Un6S1yAM+0SzoGFCUPJpbJiSjyALLpGx6QmuRQadmhxIY5TWIuhI7T+dV8aJGmpipnlE23rtzWhrleLQimHbkAvA4CHQTFVkayRKQZm3tsJ7FYDpzukbtXEIzi0vNBbiiUdjlfhxLEMfd3A5UwCJiDMbTQrlWTZaahGmETt1U0FyYDLiBCsf1qqZHbkwJfZfkx2Ql8XwBas7ZKUqGcG29QfrQzYPGb4hYy9TY5iXefzJXOouispflCibsSOA5hmZFu+UwT1SRM
 KE9erIyS
 J0Y/851NAcy6Y5UpuBFRSgRM0pFD5rH0xE8CXSiy4iaIuguEX3TzulNJxS5b+/zP9Bj5XPZ5fq2KkQDGw4Yovc5WiYoHp8bEfHAg7tV9keVMoX1iN/GjJhFnegifZWH8jNSStlAShUL6DM+CLFBWeL7sHatODB20Jkqftu2onsC/qWbT6iEp5e6uCNY0l1fRBwbm1utYu1Nx+K3VOHqOkuIIYqe4VX0JyBZGU6pNGPnzlB6pplm6oHCeM0ZbOyTSn3S+TxhVKrZfseI1erCKzYd6TLxYhiDxJHu550egbTVJMApnGvUneR6krv6c9R6mnlY+1gkd8zVdC28fKmVkve0wj5Ug0HdYe0GyCHjrIRbI9Wv2dFu5v51EP7QTUK0JdLnqHoTlRPTp6iXdeQLb2jKf7/OUfRH13O0qGAS0qGo6khrTBo/1FvAP647ytk0crq8br4wy5sEjC81IT7uEu3E/6cz8GAuVBqxes9JCAkolrFIvqEc1cBxDyI8tRTMdNgQuyei0MCG9XKLVijFS3iasm72Es/2X5UlyMkNppZpk4oxUMIxqVX2xDxEPrXtpnXEskAlXjbRsaJTnQ79zR9cyeMSUXx4pdtFxAqR7stvxWCc039+L1JYzMxVqB7efjryXHONDfFjkkyZnYnhIFss65ZEci5TX1qKxKJJAit2pidQwowZQ3fM5akSCSRzNhabjv2Hec/7gWIjTH5fNuQOd0ieEIVCi/AJVnVatdAB7t7WQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Harry,

> Please consider improving readability of the commit message and the
> comment.

I am so sorry about that!! I will send a v2 with a short changelog and shor=
ter
comments.

> Yup, which is benign as the counter is only used by hardening checks,
> right?
>
> And they should be skipped with such a compiler?

Not with Clang from 20.1 up to 22.1. CC_HAS_COUNTED_BY is set there, so
the checks run, but CC_HAS_BROKEN_COUNTED_BY_REF turns __flex_counter()
into NULL and kmalloc_flex() does not set the counter. That is fine as
long as the caller sets it.


Thanks,
Arina=

