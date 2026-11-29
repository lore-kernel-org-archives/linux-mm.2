Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0E3A2606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 05:59:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=sel1 header.b=nAfbwmb8;
	dkim=pass (1024-bit key, unprotected) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=selector1 header.b=EcZtX9bN
Received: by kanga.kvack.org (Postfix)
	id 0B0E46B05B4; Sun, 29 Nov 2026 00:59:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 088D86B05B5; Sun, 29 Nov 2026 00:59:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EB97D6B05B6; Sun, 29 Nov 2026 00:59:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B878D6B05B4
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 00:59:26 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 2B6C31C402A
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:59:26 +0000 (UTC)
X-FDA: 85487104332.11.953DD54
Received: from mx19-00a35602.pphosted.com (mx19-00a35602.pphosted.com [66.159.255.51])
	by imf04.hostedemail.com (Postfix) with ESMTP id 3301940002
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:59:21 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=mbzuai.ac.ae header.s=sel1 header.b=nAfbwmb8;
	dkim=pass header.d=mbzuai.ac.ae header.s=selector1 header.b=EcZtX9bN;
	dmarc=pass (policy=reject) header.from=mbzuai.ac.ae;
	spf=pass (imf04.hostedemail.com: domain of Arina.Kharlamova@mbzuai.ac.ae designates 66.159.255.51 as permitted sender) smtp.mailfrom=Arina.Kharlamova@mbzuai.ac.ae;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1795931962;
	b=t8jg6jk7oEoxyuHzJBWJETcwFHcL0Q9zWs9/HyAGUX4dyXGXD6eToyzWhtzU8xvPSHJZ6p
	lylmpqwODwMg3RaMjvqBPc70lc2cEJtfkQqg47Yg/Zgg483dJ4EAcld+hempsfRA9AvHZZ
	U2PBf9VD8GPp6SeqbmTf+RMKUN5WxOU=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795931962;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=jFO6aWX4MEg/Iykix6Esrml35z7xXE3SJ2iTt+hKsUQ=;
	b=3Y24r077sEmt4cLSTUO2EzylqHylTx//IdNQh2sXOKRl1q9ElRnBMSfuqT5N8xma6Ma2W5
	XopQ7QWUNb4FDjjb/FKuYOn3ZebUiMnHryPNywoZUqSLNYeEot0bJpOY4qZK1C04P4oexG
	QKv2IHvhbyLkemX5yRDPj/fwF2j5S3c=
ARC-Authentication-Results: i=2;
	imf04.hostedemail.com;
	dkim=pass header.d=mbzuai.ac.ae header.s=sel1 header.b=nAfbwmb8;
	dkim=pass header.d=mbzuai.ac.ae header.s=selector1 header.b=EcZtX9bN;
	dmarc=pass (policy=reject) header.from=mbzuai.ac.ae;
	spf=pass (imf04.hostedemail.com: domain of Arina.Kharlamova@mbzuai.ac.ae designates 66.159.255.51 as permitted sender) smtp.mailfrom=Arina.Kharlamova@mbzuai.ac.ae;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
Received: from pps.filterd (m0510869.ppops.net [127.0.0.1])
	by mx19-00a35602.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AT5YtSG1660741;
	Sun, 29 Nov 2026 09:59:04 +0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mbzuai.ac.ae; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=sel1; bh=jFO6aWX4MEg/Iyki
	x6Esrml35z7xXE3SJ2iTt+hKsUQ=; b=nAfbwmb8HhPdi5Q0dUS/5Kkw8Qy4C4gN
	lAHFB3uWLf+JYxyixkrtS13ylWslzw+DPv1blAXoUD4W/qQUCPmWsvNYmMd26tZi
	wSz8D3MiOzRm2RvCOYJb/RZZwxHbo9TGBqQDmXNPaxmA11Qo3aXeHtbuukfcV6Zt
	478vTp2p0QumRYtShMidRIWquddhH6OiB0rvZQ4F9TkbDEMnWM/rGUXBM8X2EJvL
	2whO6488EWi6+AeVzviBK/erau99+MoljdM6yjvVmkBLReWULPTHEhJFpyeDMMhj
	vZSoEGvb9Ct84EkLcGqEK4wpSxkUVMm5ZDomzcnkQD9NX9FkESGm5Q==
Received: from dx2p273cu003.outbound.protection.outlook.com (mail-uaenorthazon11022111.outbound.protection.outlook.com [40.107.55.111])
	by mx19-00a35602.pphosted.com (PPS) with ESMTPS id 4j88h4849f-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 29 Nov 2026 09:59:03 +0400 (ZP4)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=D8PDeTIAT0+gAyvkHanJGFvbq2AUXl9fcWtKohx90s1sIB1fW+68Hs8+heWZcA0d0TRGJPBQoDfymarMpWrp+ZfsCbXOc2PNUXeNbZgotxkJ7UyKeRZV7DeuN1TeM+09W/CUmenTGQnyd3f9sGVaRm/jJm8q6V7CSz5YGnjZdJOzbwXOiBiunr116ftRKAe4fvxnQCo9U2GEM53ewzoBNRZ6+1aUjwOj88GTRVlR69bQDgA8H3LTxXwpvsgPnUlQThkzw6j51gxXSAEQ9xgOPsOEhZKwbtjKRrUHmD0eF4PfP8PUuBHf8abETZxFPkimvLEieK2SUopZ3VhwGDiIrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jFO6aWX4MEg/Iykix6Esrml35z7xXE3SJ2iTt+hKsUQ=;
 b=Tvgv7k8JooP28kghZ4KMwe0W/jxFGN4fXwvVjRPp0v9YWvZEDcYvQqQCiAj411yDR26FPWBz/2KmAU4YMLMhXkcqrP0OXXISjVMQowdFGH0Eyj03KMZj+IF4DNeBh/YUBRkLQP2loXUGbdZHmBi9wLtCkDXZjlIY4AEffNvSc03Iikj3Z7reS24VnSFALYfQwm8KreW9kxVObYn9F8AVIYNS3DGGTlBoHf+zMFSb8jFT3gNYWMt99XR8liLHwMtvv16mv/ed2HRqmx0lR/pLsQPd1CAG7WfTVJ066rm1y869F0/FahGQqrCw3D+i9F3Lhol41OBbdU4Kq2w46HNJJg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mbzuai.ac.ae; dmarc=pass action=none header.from=mbzuai.ac.ae;
 dkim=pass header.d=mbzuai.ac.ae; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mbzuai.ac.ae;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jFO6aWX4MEg/Iykix6Esrml35z7xXE3SJ2iTt+hKsUQ=;
 b=EcZtX9bNnOBtulq5YgEyGrphozsw8s1g6WJPtTGsMr0BIrR/oChFlMSndsAP1aKJgcRpMXekgaxyCUWU1LkVBmsULhQ+PgkRd40asiXi6XPJRCxOPMGRBtG2Q3gsCgUHAfCp4lGHYYrQfU0LlKFHHF8LkjN8vwMjwD8YCWqzi48=
Received: from DX3P273MB1075.AREP273.PROD.OUTLOOK.COM (2603:1086:300:3f::7) by
 DX6P273MB2439.AREP273.PROD.OUTLOOK.COM (2603:1086:300:cb::18) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.12; Sun, 29 Nov 2026 05:59:01 +0000
Received: from DX3P273MB1075.AREP273.PROD.OUTLOOK.COM
 ([fe80::dd9b:1899:a139:711]) by DX3P273MB1075.AREP273.PROD.OUTLOOK.COM
 ([fe80::dd9b:1899:a139:711%5]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 05:59:01 +0000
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
Thread-Index: AQHdf8a7/P2juLNt2EyLt/hFhMH/MA==
Date: Sun, 29 Nov 2026 05:59:01 +0000
Message-ID: <5D9788EA-3C7B-4174-BB43-049C1C774804@mbzuai.ac.ae>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DX3P273MB1075:EE_|DX6P273MB2439:EE_
x-ms-office365-filtering-correlation-id: 352b04f5-0f0a-46cb-924f-08df4dddde00
x-ld-processed: c93272d3-1b07-4b3d-a3b6-19b34a973915,ExtFwd
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|7416014|786006|10070799003|366016|23010399003|1800799024|11063799006|261009223027099003|18002099003|10067099003|56012099006|261026121527099003|38070700021;
x-microsoft-antispam-message-info:
 PPVkNhtvAsmifd6fiRk3uxjFutAgDCYkFf3SsAb39c+MJ+s6YmXw5kD1c/Vfg5kM3FK3BYFcuT7MF0ReBUmElmz+5DIW+TxmE6B7IH76hglBIUSa/5gTwqq3UHNh2v9luQPWuvkrjfDtTRYVp8aUIEJV6ityIfmVhFdzbAhCP2ZGWhP+P5fojzXuJH+xi6MW9qqSZJEmoDSRp9V6b51vi6EnyRertJHFHfdMttXt/sPlgC99ntIxosYvS1RVO8jcfGRr3uHLyziJjgkHyviGeiSAY6WbSkR7L/EbhgvLd1/2Tzxlm8yEccKgfnEkYGr8Fn5ePnQ+XA4O9wnsYlhlM/s5vBAoaF7zdV8sahCicX2cNBcGxuV+xqE9eCH9nTGRTqhkshsCEb7E9zLMshWMst+C8dNHKxQJa5Koha6uINvENn9+XKkK2nqVLGlIPqHwfOICW1fdUnSBu13Z1ZHNi7/A7W3a/JVNG6n5GoWWCiwhtM/BdzvESslCcJiqQlGHMlk3lsdVGQUsPyqCYuA99XKQfPluvmk8L3AAbUERyO7aN/esV7fjUPKcuJxQzx3TFndZ5JSuhdSAH1AOvutsCf8Gdp3nnux896k2/80xYSXzEHSTTzeiEQqM2ujC19QOnaEZ75mRu6vblpKSEpdjLl9AGDeP6sgkiJOr/8W9PkUmLK/ORv4OxBem1OT6NpWqLRBwMkc9t0+MBq9aVbWoNw==
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DX3P273MB1075.AREP273.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(786006)(10070799003)(366016)(23010399003)(1800799024)(11063799006)(261009223027099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?JBO0A71ctjTwqrfbLh3TRib3q96AA+40Bm86qZryszLH2L/iyELTt+Fa9zWP?=
 =?us-ascii?Q?5XNfJ61WXbD92jhb5RjaVAmje1e2YwBXa5cuXJRi5KxvOO9SMuAQuC/7zXds?=
 =?us-ascii?Q?Js7lJff2VeUeTi9i6tM+etME9ZNbEYL5Nn+0eSp/MmA0p99DLqNWrWETg7Tv?=
 =?us-ascii?Q?vNnRpSHvzfVIOFcKPi6I7/eAOWHTrNDmnXC6yDLbNBp2ubKqb1/DICGiutLN?=
 =?us-ascii?Q?mm72/eymNa1eArLn2peu6uTlelxoTqj7WDA6NkRbzc6KHGwo75iWNt8CaaKJ?=
 =?us-ascii?Q?N/nBLja4zKdpSnrAxA5nDzWpGozV2SkkVnqaK1Y+HTVhOOY6BJ5Y/MtwPQS6?=
 =?us-ascii?Q?yU268Um0NCIgfla9vvG6s7+LXRF/ffPwvr/3DWu+CblJCyeQi/5FIz4A7MMG?=
 =?us-ascii?Q?uWJvcYA1TIh59UvdNQnC0WuWO0lQscIZU7aiL0BMD7/YIxNk36DnAAhhhaXM?=
 =?us-ascii?Q?sEWTSUBJdR1GyoQxc3rv1+G5gtHFRruVItIGBy7XgdssoZkCb4uy/JkzX0Dh?=
 =?us-ascii?Q?FGS7IkYNu8Ly2UvOu5VCJVPn7FrFxUFsSWx8WnOKRX/pnclul7J4DNxbL83w?=
 =?us-ascii?Q?NqJZGgkcT+tBiKtuh9l+hm5+2drbPQ49qayjmIYueJDwqg84XXPT4rcdAiXJ?=
 =?us-ascii?Q?0VfmGQqcPosupqXpxD8xNJ/TJ3X8qP15e9pH6yKnz1rjP8FmhQ3hF+90vk5v?=
 =?us-ascii?Q?w/z34AkDPnmjJvZL11LYUwIqpR220YsTlG/+bzlFZNNLHhz+zo1KHzVYGbYN?=
 =?us-ascii?Q?ZUTQkPCVjT+oNQVjj21soLNUUKEWHTcdvSJYXr0CxzxbOa9BOukB+4d7Gbfw?=
 =?us-ascii?Q?cQ5RLWRBFknH/MXA8mCwhFllHKVs8bJ/0vbJh5MIauHoYLbed7Hegv3g80EK?=
 =?us-ascii?Q?KwMdAIeqPLX3eIhKKjV7DF5wgpOGmm++oez+isPUop1z7iahHB7dWCDOrRnd?=
 =?us-ascii?Q?6Uu48JFtPFyGbPrB0EvWl3a0TiT1G04t47CURSQ0kxMT6qZphtH1Odb1TXlJ?=
 =?us-ascii?Q?DSUINlp495wAgOOjKUuKwOivPlSGZxId+AdC0rK9Q2g9lhQiReM6rVLYDmV+?=
 =?us-ascii?Q?fSX+BYXETXQnPkPpwyN4jDf9mn36UcSwnwnO1Ncg76WrXp2+bDX73NxeXQI+?=
 =?us-ascii?Q?wc4HegzAV9YFFJcoMgV8xdDNjnvrjcQ/4AqPUdTb8DapMQs4TtkSSJncMioF?=
 =?us-ascii?Q?ByMOApLZcE12wMyrXPMgMBh0GWiO2P2+7Q4wzwt37pn6y54SVlTEshZCN0Uh?=
 =?us-ascii?Q?y+0dbXNgwxgPuwn1P6IUcE+azbaEnggTyUy/HqlXLPhCF+UJEpmAE624D6qg?=
 =?us-ascii?Q?Y6Sejki3b+NSGO04t5L6huFfVVdUgNm1uLn0QU/2n+04kqLQhEppS3eSWXkk?=
 =?us-ascii?Q?YRz6D3huVO6NbYrZufu12S5w8FiJnGSGgiljfNTuqtApJTEkXESPW2VhAs1W?=
 =?us-ascii?Q?fmStUH9mwK0+HXxQWnk5D8rBTtuKJR1oWNpf+XXXxbTtICHbRZ+QFxLn5u4G?=
 =?us-ascii?Q?EMHsdG+5Ws31w2Kn1xKQn5/Or1/WglvSGkrA+h5WQflMbdqB7r5OtZ8F3FcW?=
 =?us-ascii?Q?s/+Fl//DPGv/vBGQQ9d4vQHTsLVuKjxIrMKOM4+WiUE5/Zi2M5evdlglyhxU?=
 =?us-ascii?Q?pi90v9hVg0CxLMbhl7YA3Gs4oVfPIgt1mOcvzFQcCVoqsfbIetPMXUOVve7+?=
 =?us-ascii?Q?E3brTGgLd7JHr+6szI+Hd0aV0Yk/TXEudfqpexQhopugMdhTIxbfqb+r/5Bf?=
 =?us-ascii?Q?LjF9+aWun+hS6tJuZBdWOgJUVVTGBHw8VILpG3vlAt8eu3YTjL53SWtFEYHX?=
x-ms-exchange-antispam-messagedata-1: yLAuqxYKyPFRubqWWbPGspYAyEl45VFaPyw=
Content-Type: text/plain; charset="us-ascii"
Content-ID: <F224E7FD3AF8EA43ACB7C12E56208E63@AREP273.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	ZqH4WuJFhyLW3qRRLCsOyboM66PqJbrrrBdUx32HwYintukKM/iawH4I1SSlqRtTaK/9wvlmyYkfNB7jXWDGeZ+1qInyf8MHb/oPMXFuQ1huQSfSHUaBwC3xTEOPsc0YoM4Katarh41hgCWhFLFbBshIzp/PHVotNnLNzwGjOYpIvIMic6gOuifMLhbmqVXMqHg9QNT9zSmPAS7WLAxyDSckz449NahxKfFzW7AaWoOsS22zu+2flGr+jMM6SsDf2nYTgQ2NE7M43CEKTlvD0cgp4jsSgr9QqQlAymE3K0ao7Uq/6WV08uuex/3jveRScOXqsroOrRPRUerLAtbinA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	BuVzANTAJLTbqMOhxe9rz73YO6mKZ1ANKm5BFqe4Nu8HvX2RrkYWFE+vtjPbvSim5pwa03fmkpiTdGI5UDwU4TEksjipnVbsyEOHg1cn1IPB69VNcxFoKYvYlsRDISFTEBpXyT6/LjGeI+rLXcZZtIJQh2GY4r7tPP7cqOmaUP7cS56AaAHPBuJPpLShtpap+VJ/nWAygTVg4z3q9INAEBGU/wjXoY5iUvsEkDAOSK10kvAOvb4vyqhJCzJtYwj41DqlDAzKIZOf3Ef+5BhBH2Ra6woayLIL09qOU8jXv1LxWMXmQUNkziJvDzZ0683KbJHNWfwVrWU4hkzLi1oK1zATa4fDw9mqCb0keUQj2hVtj+PgOBITARfkeHGIFOQdoLZlcvIrMV6PKgmEex2LFjzOSGb7I8t0Y2jVVc1lhPsr7/MUoR41ozYQd1EMfyzgJxWQ8P9OJG1up3OVP5nFjqF/Fannb98Gq1tfkIA0axSYGpicTJTythMVCgDchAxor48Au1498nqHnI0OypyYSoHkgxdTEu7CQg5LJL36+pYAe+weml0ZaSkm1/ytXttU8veU24YPchF/RayNAwhpgqTeIc49SBNu3bs3U67tWD1Rs95KbqqFG1iTBAAJ4Fz+
X-OriginatorOrg: mbzuai.ac.ae
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DX3P273MB1075.AREP273.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 352b04f5-0f0a-46cb-924f-08df4dddde00
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Nov 2026 05:59:01.7391
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c93272d3-1b07-4b3d-a3b6-19b34a973915
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: oBzaA2pXu4GzLO6rXs2C3riz2dcXMC2KYyz+abql9oNKcsfOl7y26/cTbqJFayCO4wPPaYtwMc38NTcLK8OxGinXlR3lXNyFRxFzmlvOduE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DX6P273MB2439
X-Proofpoint-GUID: eylqACZ9mW3oV_lgHyddNdCEVXc3yCuW
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b0bbf27 cx=c_pps
 a=PbaFWNdCd89er9XDWZi1Tw==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=zJRp6_cAMcgA:10 a=x7bEGLp0ZPQA:10 a=aQvQCa7QHqIA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=QdMwLR48cosC4d8wL4pC:22 a=1OPiFu0_GU543GzHaBlU:22
 a=3NPr5dsWNDvtOhq7reAA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDAyMyBTYWx0ZWRfX04xwqu085X2c
 SJMDb7xfsW9c8BuMTY4o+BtiPpZiFptQYVe41r7cCXwKM0mrry9uON5OPL117eg6o893wcFcN0A
 wpdTsCubyyluP+Wvufpa3w9XKBZ/LBw=
X-Proofpoint-ORIG-GUID: eylqACZ9mW3oV_lgHyddNdCEVXc3yCuW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDAyMyBTYWx0ZWRfXy1d0kqvOjucf
 brlV0q6sAphcHSYLrm2OiLths1MW9omKBG/u3o8rv5kNkjmF3EJTsIj9gOSkZgexR2FXo4BBIHu
 EnqRzqWEg8iT9BSw5lyqdTsBZAt3sxJ2ZAQLgULx3HtOHuBC/dxvxPzd3Bd2ErVvuZSjM+rh6JA
 xBx4H7RiJGccO2z1zyiMW9auaDYpP5w7CRuGC+nFA2ib7SMtDk0fy6kPYueCadnuy0CfTV+JLqZ
 oH51SJoQKmCw8mrLN3SZ/RNxVP9jn6oMTorr5N1FRf0aWrF8HALyVtfqPI4O7QrgGqGwK9tmPDZ
 lhsV+y4DPFYq1Azpx5tRlYfK6nJG1Exmj76ItrNBC227juLL+gVOFxDy1/f7LJ5BUUrTZk5MFrf
 J0j8Eh0R09xeV5viH7At0IlLWUu4lWJGOoEHAyoFd9hGLiqLzbue/8fv1ZuP4Qpzf8ZicjCjcEM
 5kaJJHIOXsCNmfK7nkw==
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11980
 signatures=596817
X-Proofpoint-Spam-Reason: orgsafe
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 3301940002
X-Rspam-User:
X-Stat-Signature: qoan5hnpnbhug6azzta1qxh869h1acnz
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1795931961-956077
X-HE-Meta: U2FsdGVkX1+aVzf6d3Wbq6lRnEqNIGvvJGxX0dT84CdyIl0QInm3pITJV1LjKpbY1dJ7EeHLOKItZJ5Bwv72dnI+wu0Im1k3DY40qdY3NxunG1gFPnWM0uj0xWlNxiQ7okPqyUbCsgIfNhcFPQxZQG72C7zJtRI2DAIXV3t7aukC7PJxm+fEwQds+nIU+iZQfNTxKMiIHCQUaesjgij38Uhz0D/y6oHqYJPeSivVJGNfmBLPzSGE3/TCgJum9fL+5g+wdPJSQfwT6rE3aZkAx5asXT3jnSRR+7tbZsDaKeOFdGI/FG6lsv9pNqJEBDNcVA3lGp7loIELHDRVYiIa8CNzGplyryz0uoiRA/9b19NNvkC+EONT3h+F4yNBQXIJlCg+4NLOLE8YFlGnExJDa0IEa5+of3vvyTZliB0rl1IcGvr+sE3zmQZvCGsk/ctrN28q6MRhJ5+wdydlS7Zf4WIzH5pbpIxvD4xZx3uAIDpfoKNA11J9VxvufuiU7L8MHaL4ox8N/3lVT5/YzBreMcWQ9KEEghqp5CfP+eagShIfGuoBIuvsjpn/D19LaoOcGDBG48wNfNDjL6OUnEwJ6agW0yF7fnMX06VHHv8BkYjzfNAx41vVzpiRulmZsFv/XbDlLA8kfuRRJd5y8+VNmiCFBf7GXp18VYjzOMnVj+rWpkZjINAPNR7ObXrrjyXjFv4Xif5rtRPLT9HTvLQuofSbJl/h4YVknvnS2vTaaN7LyPuL97C6afKmL+0m6zQcewadsos64A3rx7iXr/alDUBXtMES1s+FHItlmXcf8u5FMWE7nhjPWPcpmMHZn8qegG3lQFfnNQ6cWNTeGPe34lDokIYsu0PC7fn6CLPaWi+XnCSHxmOQZ6ZYg4MW52UREg91iUsWkA5cfRzFPusg8dB7vv8bBTFTcEqoSKQWNggWTrNnXgOvqw7EoWiC5A4KIklKygFbJh+UYccSN/W
 jO3L9v8d
 gspinBAOLON2fH+fTmPrvXNceh9cbPE8yYqEuWs2of9hjLgMLEDpgJ63xH4EyjH/kFSkzJXa91gEulzkBGsHoI2vnyLYym1ztoYrvssN2H/xzknxCD9xofWQnVCACk0FCOEEOUVBjGu9NSfGmZuUFedUbvv94tGOHcE2xmwbEV9I+38dsuQXfY7G5SM0ywGALoj2eQHmuuQLXfJAL9gsXsd1kTPRbmg04s2qjY87fSdtsIdewRW8Gh7ntDxUNcI1U7nOBllXckZ9DmEnInDn8X0OmoW/5WyRlLtsxoB1qZLQcYLbG63XkUpRFHepmUd370vzhn068JQhGcuOmPK4GTZ4zB7sDsaM61cs/JP2U+0F4MMaxvE3W3rG4rtskL9YopBsAoDZmi2cUq02dHPVg0etry8DlpRtjIJ5TAnnHZwa1YtEDaI1tyzBLtTIMpwlj+/J0o+gdSKheWrSxkZFvZ7HgmesiiNEr80eHPW8QSNg9WKdgrwpAvQpEzBbPIAa7ygf2dc+KEZlOzP6SY+frUoWzbNJB2QamgWdVp9oRVuv+JAWgcuhXCgxKPrPVYO6riT6HEe+aEfk8ClTxsZadeNuUV9Dc1MKbL6JkgipRkJ9v1Z2tEwhv+J7i+wYWsXYnuk8Fo787e3nVVAcLGmGVnaTN0HNWOfex0Dq1OHmUDV6Eaj8jPcbMzW90Kez3p0Vshl1duv6scSud+KNkgSxzu0c1UAgRDY9crqJEo6djJzkwLs0=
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

Sorry about that. I will send a v2 with a short changelog and shorter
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
Arina

