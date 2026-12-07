Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EAF8C606A326
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 07:34:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=GGtXFv6V
Received: by kanga.kvack.org (Postfix)
	id F2E926B00EF; Mon,  7 Dec 2026 02:34:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F070B6B05B0; Mon,  7 Dec 2026 02:34:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DCEEF6B05B2; Mon,  7 Dec 2026 02:34:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6CEED6B00EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:34:02 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id F26AA8042C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 07:34:01 +0000 (UTC)
X-FDA: 85516373082.08.83930B4
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazolkn19010045.outbound.protection.outlook.com [52.103.7.45])
	by imf08.hostedemail.com (Postfix) with ESMTP id 1B6EF160006
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 07:33:58 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=outlook.com header.s=selector1 header.b=GGtXFv6V;
	dmarc=pass (policy=none) header.from=outlook.com;
	spf=pass (imf08.hostedemail.com: domain of x-professor@outlook.com designates 52.103.7.45 as permitted sender) smtp.mailfrom=x-professor@outlook.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796628839;
	b=dhqUA7IP+RVH/henVLIE1/bMILuni8hoQkAOrNpNHIhRa1sQ/lM1W9aUYP67uVZKVRMpiV
	jjtxxuSiaNAx5d7xMqg49pf/MCs5D6jDfOx7a0EqBEAmk4I4NcGlPqFJV55fXC0ycPQPDb
	U8dgPd0hh1cQzmulKZ9CxbkFmEmcZW8=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796628839;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ip8H8h0XycBImsUyzWiWhgT5mN+0w4MeGTMwbovCNdY=;
	b=qfxbhghi9zyOrk7X2XXsdG3FwNZabXuE3FdEgrakXvDRNGf/FFEqd6yhaj6QdWWzHFHQJG
	V26ULFyR9u9ZLDCOXMIQ7GOyJc6ABSA3zOy4i9qe9GreM9xiV0cfVwEKiyD3veuF73Cuvf
	O3U0fGA5GkF0BbM3T7Qy6ffqfMS74w8=
ARC-Authentication-Results: i=2;
	imf08.hostedemail.com;
	dkim=pass header.d=outlook.com header.s=selector1 header.b=GGtXFv6V;
	dmarc=pass (policy=none) header.from=outlook.com;
	spf=pass (imf08.hostedemail.com: domain of x-professor@outlook.com designates 52.103.7.45 as permitted sender) smtp.mailfrom=x-professor@outlook.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=igD3JfB+XEOx4UtGjqPy932mu8hXzhfe0x5Ctun3lD1jxW8P48mD+59TqGsZaI9F4YEOZbu0LCSZ25B4F1xZjevWP0s1InkBO2BRu+BQ8iLfFN7k14zZDDfPu9u6BU8g9mRi9mk1U6xqjJIKsQ8YdAZ77Q+dj23min+0jTHtZqjkUTpF4Osr1W1tdk6gUzn+ISk499pDI8Fzwnjr2AHrt14sVjubC7++nM5bHUa7kvRjW5EpWyyO4VLJbSWOcZWcXqW7iSSRmTvGCvxd2WEw10Uh2ZQdZ5OIu0QMVMKePRRKQE9ViBfDPiB86C+nGv2E2UXwSgnHbmszajGPidmy/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001; h=From:Date:Subject:Message-ID:MIME-Version;
 bh=Ip8H8h0XycBImsUyzWiWhgT5mN+0w4MeGTMwbovCNdY=;
 b=eDOBr6YITnnGST9igc8G6M9kL5pY+HqIWf5Q3fme9IJn29QgX+++ItBtgyuV/efp3Kq3CZQ7CTzeHukjvBGXuHRkyNXvntHknTwePwACUpDSB1qKB3NvKrBMMB2gJCjmABpC4CBvVwPFSBQa4eI09ODFF0U78zuyjamGtaXh4eePzpMRfmnpIb2e/VY6+oNDe4VjWGIOsRO9OJxOeAt2RqHT4nPqswFHnfhRPO3KH35MJ1fXXgQvpgMhE6gBI30GKFBP7A82qkLvDP9s/9iiWdRvJYup0iRygIeiDEUZ34fMDKsv7tvuKaGilIf97JVXaJFAtFpOsf0BppeHYSiC3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ip8H8h0XycBImsUyzWiWhgT5mN+0w4MeGTMwbovCNdY=;
 b=GGtXFv6V+GWdMgMNTcPZhFuPph2tWduCwCmCr1M9MM2QGyWzgtG/2i/1Blpvlj3IEVOyolhN4wk1pSsOu+8Pp8JXqKsVHYKr+N5MxUTqKZ48CXomYi9G2dnQncZNFqbR3Omi5UEzgnBnTwuK1ZnIyTjQ78whZ1YlO4YzdtSZxfpbimtH1hTERFFsvfVYtCpmejmFQ31HCNF3ZfdK23o1aDcl9ALCyfmFYpwh8i01WtpIQrBsWwk3og1NPEuCwvQqChIZOtZy80mBdCvBFlBjp67J9bxhFYoAeChd4Huhg1MPnd9geO2F3pUVE54nCVsZX4pfFv94WgKF78rnpkIjSg==
Received: from BN6PR05MB3281.namprd05.prod.outlook.com (2603:10b6:405:40::35)
 by DM4PR05MB10196.namprd05.prod.outlook.com (2603:10b6:8:180::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Mon, 7 Dec
 2026 07:33:55 +0000
Received: from BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42]) by BN6PR05MB3281.namprd05.prod.outlook.com
 ([fe80::5b9b:67c7:5397:c42%5]) with mapi id 15.21.0688.011; Mon, 7 Dec 2026
 07:33:55 +0000
From: Yingjie Wang <x-professor@outlook.com>
To: "netdev@vger.kernel.org" <netdev@vger.kernel.org>
CC: David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn
	<willemb@google.com>, Simon Horman <horms@kernel.org>, Binbin Deng
	<18983559317@163.com>, Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko
	<mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt
	<shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, Tejun Heo
	<tj@kernel.org>, =?utf-8?B?TWljaGFsIEtvdXRuw70=?= <mkoutny@suse.com>,
	"cgroups@vger.kernel.org" <cgroups@vger.kernel.org>, "linux-mm@kvack.org"
	<linux-mm@kvack.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "sashiko-reviews@lists.linux.dev"
	<sashiko-reviews@lists.linux.dev>
Subject: Re: [PATCH net-next v2 3/3] net: multicast: account device records
 created by sockets to memcg
Thread-Topic: [PATCH net-next v2 3/3] net: multicast: account device records
 created by sockets to memcg
Thread-Index: AQHdhJFYFw2pwKHnR0qT5f7iI6n/5g==
Date: Mon, 7 Dec 2026 07:33:54 +0000
Message-ID: <20261207073347.3260473-1-x-professor@outlook.com>
References: <20261205081856.2229881-1-x-professor@outlook.com>
 <20261205081925.2230129-1-x-professor@outlook.com>
 <sashiko-outbox-252269@kernel.org>
In-Reply-To: <sashiko-outbox-252269@kernel.org>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN6PR05MB3281:EE_|DM4PR05MB10196:EE_
x-ms-office365-filtering-correlation-id: 2c04e2a2-3b39-454c-7665-08df543472af
x-ms-exchange-slblob-mailprops:
 a+H6FLLcF3oArmUeIqZHaFYD1WEyA+laSNSH64zWsMBuNZNI/fQQm5prVG348LqBXx8WGkgp75fSVgyEBEwWgyKokvtCo7h9Us0KNdzZDSEYgGy2IVGgQuLhe4N+8JfcdZwM7l63TjdIdKEatjbOpCTV9fIVTsUQxlQqnYvK6Ph6PY0mrEEt2fDhNBfaN2/ezntk7rnwgijtm5OZ7vrcqvRtTlI5scGrFDM9wbWb7M4IwUjKKIdzT4ySNrFIHbE3NRFxjmxxE4HXdRx6EQlaxbQfLMXZESRsvajuptOrdetdbCwmc1baHZLuHuS4Akz0zsEJQHR3hVGI9sLh10TjCF0uAwrxXuoBrlRdTS0ioYDd/gNjFmDKmmosyFG1Z7RBq/eCr/aMYps6zyOdavkOEAosQFuFLCEQsQbGKHbHyjjuzqCn2j9jAVv6z7rQvJBiw0wCL3witfcNkx0D3vni28R75z1B1KLHsadxgsEGoLPGn9PWsqujICiZRJ8rxwhUtoOISzF0aW5/giNBc+RH557J7d0vOg9hkJsZwlYIBxRlaToYvkdWiXZ3rHcK7bEwQiEE8f7Qwri3CXgkt/rdyall3eaPuLcMUZcdlWcFPsTgV6mKkoJy2TCm7g/kJoBAzTTcnu9Vjk49JmXopCKpoFWIFN8BrLgHGvkCRwnPCES0XnpRNuoCmBPqblLL/ZCZc9MgXoNo0GCJcTf2S35uNTdwCevypAbnikSOiBC9uT23vlrO7u48EznS9pLnDEYxWOAk2aMl6UZiKI9LT0CVEuclni7f22d5ZBNjSyPeW/XVQxA6pEbeQlwjegV+KMEJ
x-microsoft-antispam:
 BCL:0;ARA:14566002|24021099003|31061999003|10092599007|25010399006|51005399006|4140399003|12121999013|24121999003|11091999009|21061999006|22091999003|38102599003|8062599012|15080799012|8060799015|19110799012|10035399007|1602099012|40105399003|26121999007|102099032|3412199025|440099028|4302099013;
x-microsoft-antispam-message-info:
 =?utf-8?B?d2J5VFM5cGlaWHNpanVMZnZWb1ZoR3lqNFQ2eWhRZThwaU56eHpHQk5KS2k0?=
 =?utf-8?B?RTQyNUVneWVxTTF4cWtvMjJobjdUV09mamgxaVBBNzRmRUZ1Z0pZcmlsR2RW?=
 =?utf-8?B?djQrSG5hN1VIUG45N1NXTjNaUDNTb003dzBEZ1ZiMzI1c1E4ZEd0dWJueFhT?=
 =?utf-8?B?VG5iYkU1UlZNaE8rVU9MK3EyWktub3NOamVxSElxMnEzTGozQm5rbGdBNVNG?=
 =?utf-8?B?NEdjeHFMUzRCeFNaSkxZbllNZmQ0cXppTzdISWVLV3pyVERRRTRpS3JBRVhD?=
 =?utf-8?B?RkYxSEt1UjdkbVU4M01ZcHZ1T0tBRTNHaDNiU1Z0SVYra1djY2dMQXJBbXYz?=
 =?utf-8?B?ZE1YNG5yRFZMRFR0ZjBEb1V4Z3NxRTQ1SkNyakhjbnBhNEZBMTZuNEpaUlJF?=
 =?utf-8?B?WXF4cWJJL09MMzdXZ2kzUWdVaHhzaXJHM3dSeTIrTTFUZ29RbFhUNDZqdmth?=
 =?utf-8?B?R2ViMmtBUno2cmZONVhTWmxqU2FLQ24zTER6MUEyN1h2LzdoeDJ0RkY5Z1FU?=
 =?utf-8?B?WVhZdzhETkh6Q3lOWmdqTDZTODBKb3p3TTkzejBuTFJHNXJhZzNGbENONDVa?=
 =?utf-8?B?dVNMeDhZWS94YmV6TmtJTjZpUGp0WllML0RmeU1hTlVaZWYvdDUycGlMSmNH?=
 =?utf-8?B?M3R4SGZsM2pia3YxV1lLd3hZbkJKU3doYTdWbHpEZ1RTWXk1RVYvSy9NOVUw?=
 =?utf-8?B?byt0TkZnVktYeUx1SGxHQUp1STJPYWZ0b2g5b3hTWWt2SFl6dE52MEFQaWg0?=
 =?utf-8?B?ZXZON0tJWGxwUktrcVhBQ3o1UGZkM0lSYVJ5dW8yZXRxbktwOGhyV0pPVFpt?=
 =?utf-8?B?dHlDVG5mVXdnOC93UWRVVzNQZFdlT3JidEJHN1pPMjhUaFFBZWNyeFJLb0E4?=
 =?utf-8?B?Z081U0MrOWxWM0tHY2xnRWlPTnYxUUNKY213ODRnK1B1eGwvdFV3R3dpTlQv?=
 =?utf-8?B?TDJXNWVXMytxMVlrYzhHbXhnL05YaUVnQXcxN1c1S2ZsV01peEVQc2o5TTBL?=
 =?utf-8?B?MzdKRGNzMEpHWU5pUjhSbzU3VENjaERvRlFHK2UwaHRubFZHK1NrUEhWWFFj?=
 =?utf-8?B?ZmVnWE9nbEliVGhXQ29FdmhrTXlkREszS3hNTnJtNjZZYmpDZ0RmZUoxMm9G?=
 =?utf-8?B?aE9VSVRyenFLVTJGaFFGWTUwNytmK2p4NDV3d3BzaVZaUTRWa1dLUlpDL0tz?=
 =?utf-8?B?QW5VWndBYndxSGhFNDRqN3RtU0JNUHMxWVFYUC90ekJza3o1VEZLemE4YnAr?=
 =?utf-8?B?UHJ1d0NZdGJKU2VKbnJVWFd0TGtGZWFoU2ZhMUNQWFJ1TnBvVzFkY1RFbGRJ?=
 =?utf-8?B?RlBZR0pCMVMwR0RDM0tVS2JGNmhOa3F1eE9jR3o0aWJUMG5tY05BMlg4a3JV?=
 =?utf-8?B?c2xYRnF3QUJQTVFydFdrSFNJV3FlNTVWeUh4anZzcnRqdzlRUFB5T2dGNlo0?=
 =?utf-8?B?bFlDUm9KdHN0NnRUQWJPMWs0TFNqeDdyVkd5SUpIaTZQUXNFRisxV1Q3ei9v?=
 =?utf-8?B?WTVNUjdXcndLbFZITDlic0g4c3h2aHJzdFZ6QnFGYlhzWEdReUpFNnprZm4w?=
 =?utf-8?B?RUVVK0JXcXhoTWxyOC80QnExaVVsTTBIV3E0MThSNWl6eFUvMlZVSkR2OU1S?=
 =?utf-8?Q?lioMyweMRN0odpDfXjz90qD7sg5Vmw52qO7GCLPvZDfQ=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?bHZZdVZCeTRIdFRRZXdGTzlzcGM1R1o1OWl6T3dYekRLb0JuSDNFaHVXQjBj?=
 =?utf-8?B?VjMrNHkrbzl3czA3MW1pczZManFpNmUvUGxxdktQaldjUXFHY2RLdWdReTNJ?=
 =?utf-8?B?bTVTZThBdDk2ODhjNXBPMmtPQTQ5TmMraCtnS1hTNTZrb0lvbjY0cU5KRTRO?=
 =?utf-8?B?aFpDcWRlK0dDR05KZkNUdDhUUmJra2dZcjFFVitTQURrT3l5TG9tSXg0WUE4?=
 =?utf-8?B?QWFSZjR3M3dKc2doays1RHQyeWRLMCs2QzdjaHc3cVkrRTVaVTVIYWdwSEVC?=
 =?utf-8?B?S08ra083c3pSOUh3U0VvYjdtem9CNmdyVm4vbVE0ZGswemg0TWh4T2RmOVhG?=
 =?utf-8?B?TXRWVWZ4OG85Y254R1AvTzI3THlZNHdvTlJTTWdVMU9UVERvbDdyZi84RWFB?=
 =?utf-8?B?bHQ2YmMwUm8vVFVndGJGZG5OWFo1NVdmSDZFd3Z1Q25VdGRoK3YrZlNWU2x1?=
 =?utf-8?B?M0MxNUhJVHBKRndoODlQdFlKOE5wQUgxc0p3aWZWdGk4VHB6djkySVBkQWZn?=
 =?utf-8?B?VWZDOXNkcVdhTjRhQWJPSlcyS1ZZNEp0QThHR1lBanY4eHdlRm5pR3RiTGUx?=
 =?utf-8?B?Zk1BdDlhSWdtQmMzdThEemM0Q3hGK2czcFNTYmg3b09xdHByVnpBczkrRkpx?=
 =?utf-8?B?a2FlWEowREZkYUx3WTEwM1VFeDFtYUpjTG9iM3d6SVluNVl2TmdhZDBnOWJ4?=
 =?utf-8?B?RERrU2NlcTZrQ1V2ZTdzeXhpSmV1Y1FSYU91dlYvcUxGVlJQSkJLWk8wczFx?=
 =?utf-8?B?MUx5d1dabUM1djJzNFJJME82RTNSUndVL2xZeHJqVHp1WUpGSGVtN2hUM2FU?=
 =?utf-8?B?TDVpVVgwRzB6ZVlIT2pMamhKcDFZUGxJeE5lenZEUVlQWXU3SGRVVVJSdVpl?=
 =?utf-8?B?U21jQTlXM0ZkOVZIRGIwcWVWNmQ5MUFFRCtPSGF6SmE3K2VERmp3dGtqRHpO?=
 =?utf-8?B?a2IrMU9VVmlMR013a241QjVUUm5wUjh6YytUdktaM2lxakZUREtuM0NLTjNs?=
 =?utf-8?B?UlBGMEc2c0RpZDJxTU5UOG1LWUYyTXlLRFlsZTRhRVp6OXVzQVdtbS9MTGNP?=
 =?utf-8?B?cGZVT1F5endPUmM0Q1FJRzBCbEhvN0E2QTRoYmUyVjR6bWl1TmR5ZStQL1ZJ?=
 =?utf-8?B?YXBqSXErR2lLeURCZG92ZkxtcncyaVpIVGhDZ1R5Z2lSdmFpU1pmd2pYU3lM?=
 =?utf-8?B?Rk9ETEozQ2pxelJ5QTVUQ1RNdWptMkRMZFQ0UTljSW8rVWtvd0NPRU1jb0xI?=
 =?utf-8?B?V2QxK0tVVURCanFPYVNBdVArVTkvaDgyZ2QzQ3RVQy95N3R2NU5DMzZhNDVB?=
 =?utf-8?B?dVRoS2xjeSt6YXpwQXo3QVduWUlOdlk5dXBxWDh4WktzZm55ZkFkV1dZSDcw?=
 =?utf-8?B?eE1HRXRJYkd5SFhNNWNXekxYTGlwVWsvOVZMS2o5VE5XRVRKRG5ycnZYdjBL?=
 =?utf-8?B?K3lZMk1yTk5TVXBNUy8vRG1velZZMXRCM3BXbXdkRGhKUTlqWmZneWlUVlBq?=
 =?utf-8?B?WmEwNHk4Z1JOR051VGNFc1VPYm5OTjJGUEVhbjlKY0lmVW5QWElqd0R0dm4z?=
 =?utf-8?B?Y0E5TWdlekpwVW4wbFFVYURZWW5sSWEyWHlTM2ovNE1sOFRJR0lQMWRnV3JT?=
 =?utf-8?B?QjQybi9KdjArS2liVzF1OCs1N2VpY1BPVHJUUUk2QnVBTFBDRWpmdVRkaGRC?=
 =?utf-8?B?K0o4YjJZMHAxQ1JaZGlNbXBFMVJMTzlzMlZzcEVPclJZYXFUcklmdWx0T2hU?=
 =?utf-8?B?U1JicmRkTU8rMmpxQlFtdFZyb0lENVVVNG43ZkJRMzdGSHdCakxpZFM1cHdT?=
 =?utf-8?B?ckVGbFh5RzJaMExpb1lvSmJwWnFQeUFySHdnUlE2cUlxakpPM01BOHloOTYz?=
 =?utf-8?Q?quFIeXDbtc4Yc?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BN6PR05MB3281.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 2c04e2a2-3b39-454c-7665-08df543472af
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 07:33:54.8652
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR05MB10196
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 1B6EF160006
X-Stat-Signature: 1ar1t3hrmhc5yg9ejrpb5drfxp1mcji4
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,TVD_PH_BODY_ACCOUNTS_PRE autolearn=no autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796628838-814448
X-HE-Meta: U2FsdGVkX19BJc3IGl4qfw8UhqxDbf2R1i9waFHGdjuCenFjK68i0i1gFPn0qNcBJoPZ4IIwUQfx0lJFhfi+5982R0SxwvKMzOy4xjac0RycaZIx6SMAVDNbLuJJsmyofgSsLlRMe0HEcL0scppNdVqutNad5DErSn7QVV2Urx4as4EShx0slVokLaEa7ENa2ucgLYK/2J46mfGxZdY/kwCm7GvpwgsuLFgIkR2zhjplSVqoJIKh54pxAGYzdsO87W/XNocEHkzbN2n0b7zlcTjZYONoiuqXBezJvKI23OWjlQ2RzX5bWNLQ7j+Vm06PvtKNL6eJ2ejju+mELaV/1EDC3+2WOwnmrgSprdJZ6UkMbQM7JaQwzJrjtSqcHZlQ9M1VzLUCyM2WhKgi5li92X9kXQ9q+UJ3fCDmJ65yHwBV4SnwiNM4kVDnG84o1xoIYDu6qUnNTF4W5MqICLREsXYATb9q6MpCSnDoa1jrRJD0NRO+dx8h2wkQTH1UKWcD78GkmYRtWtBdTFbI+ZKd8aJpN9u8nudSM5kdLgqOeS5eZxS/WqEDq3OD+bpGz7pB+QiXpQs9NqFezlU7vMaSaH6m3RxXl/xhJ64HcCGi2nAcJIIIjS4+2fuUwpwIMoRcZ7GWC4ijc1l1u5ZkULvgrLtAj1f++Mwculr1xELjYKFb2JMoewVssrGaC/bL7UFCVnv5KSGEeUusNWlA163gNc76MsPzHahCPFuMVJm4FtLXGpXXjbm83ei22QiHrpUB9oQ6BU8hIk8AD+esfB3Oc08YztIYdYWH0pf+vf9woNF8kO6pb5Crdy35BMt/ZSvzezpPTAf4mwm3ViI/ErzHXpAfwSr+Zm3bwM5bkcM50rpF53AglxI3jr4RrwB5GL9cx8SKc1To8DwLjrDgh7lPBO1/rN3+K2+qJX49WEir2zyhd6v65gaVN6MuwwlgmjTgQ4qeBPAm86DfG4Kno4w
 N2v6JDWG
 eoTQ/qVbzoLHNEi32mJRYXTa1fMMHXmU0g4BAQLNOB8lI+U58pep0Tv1KuLJRMUAIyN2jjfnpgP2Y9OvpfPILGzxW6xRrXNIFmIIK36nRUcLNb5YRoR5hZ/l7JrWxcd1UbTnsZI2SL84AuHz4d2W0HGph1w4PAQP68nK4nBsIJ5yHzJXeULBnTk+knYj48rcDG3G4BdIIE8KCXMZfjshQJ93hxhxYLxYvDcR/SWbqFeqTPmJPU3Z83kuXwCnELiV/XHPhna8HxY4SpH53ovyVhy7s9AaBT5S+GVl3UNxSvXwuNN8yo928rN/RqdqwE6oISSMoDxiKAvfmP4yGvuD+MeyMH92Gi78IpRWSejYUWPdRp9ZJDra4HadD9Z84UjV1ZQisEe+vYaic4r42SqjyzDslNoSN5o6Dv6It+JFMJYm8ajFPSVU92PCll7weMO1+lVuWIuheeeDgIlbaXQbQwYC+GUN6OqhsOx5w9QDUAhiYLox4Q1kJW9vwh0tOzH3RTTCP9OgVF5xj54oiLFwrk+wbLenYvG9Q6NvcjSmf7KTbGXrqKZpVQ5W92sMeM5nQZzLGOm78Lbwb9Ud0yudtsH7+tQKUy2jtPp1uQJGBFu5HjgztKakr7hWZcEo6oF9j/4sHSdxevwxdamYTPzWZeRyYiGnlD7DasnlHejC51rAoQkSeq3tM4+7k99ia52tUnV+O+UZ6jtwoLQROlv5nM3+j2jL9itpA2LXe9ab8/9hBTN7vv13MdxwB9VrlOtqU7WcxvEBFot7D1bxFJtuQ+0XLfwd9NLIs1rXv66BLwzY/xLAOAxo5St5w6vY7vqRrazLXGEHMg7b/gFUGD7ks/KcZbKIWdCrCYN8eI0FfCjvx8BBuWvxiS4KWPWOEWKkr+jktijiNLEREvmk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhpcyByZXZpZXcgd2VudCB0byBsaW51eC1tbSBidXQgbm90IHRvIG5ldGRldjsgaXQgaXMgYXQK
aHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvYWxsL3Nhc2hpa28tb3V0Ym94LTI1MjI2OUBrZXJuZWwu
b3JnLwoKT24gU3VuLCBEZWMgMDYsIDIwMjYgYXQgMDg6MTk6MzVBTSArMDAwMCwgc2FzaGlrby1i
b3RAa2VybmVsLm9yZyB3cm90ZToKPiAtIFtIaWdoXSBuZXQ6IGlnbXA6IEdGUF9BVE9NSUMgfCBf
X0dGUF9BQ0NPVU5UIGZvcmNlLWNoYXJnZXMgcGFzdAo+ICAgbWVtb3J5Lm1heAoKQWdyZWVkLiAg
QSBsb29wIG9mIElQX0JMT0NLX1NPVVJDRSBhbmQgSVBfVU5CTE9DS19TT1VSQ0Ugd2l0aCBhIG5l
dwpzb3VyY2UgZWFjaCB0aW1lIG9ubHkgYWxsb2NhdGVzIHVuZGVyIHBtYy0+bG9jaywgYW5kIGV2
ZXJ5IGNoYW5nZSBwdXNoZXMKdGhlIHJlcG9ydCB0aW1lciBiYWNrLCBzbyB0aGUgZGVsZXRlZCBz
b3VyY2UgcmVjb3JkcyBwaWxlIHVwIHdpdGggZm9yY2VkCmNoYXJnZXMuICBJbiBhIFFFTVUgZ3Vl
c3QsIHdpdGggbWVtb3J5Lm1heCBhdCA0IE1pQiwgYW4gdW5wcml2aWxlZ2VkCnVzZXIncyBsb29w
IHRvb2sgbWVtb3J5LmN1cnJlbnQgdG8gOSBNaUIgaW4gMzAgc2Vjb25kcyB3aXRob3V0IGEgc2lu
Z2xlCmZhaWxlZCBjYWxsLiAgVGhlIGNvbW1pdCBtZXNzYWdlIGlzIHdyb25nIHRvIHNheSB0aGF0
IHRoaXMgb25seSBsYXN0cwoiZm9yIGEgd2hpbGUiLgoKPiAtIFtIaWdoXSBuZXQ6IG11bHRpY2Fz
dDogR0ZQX0tFUk5FTF9BQ0NPVU5UIHRvbWJzdG9uZXMgdHJpZ2dlciBtZW1jZyBPT00KPiAgIG9u
IGNsb3NlL2V4aXQKCkFncmVlZC4gIEEgdGFzayB0aGF0IGV4aXRlZCB3aXRoIDEwLDAwMCBJUHY2
IG1lbWJlcnNoaXBzIHdoaWxlIGl0cwpjZ3JvdXAgd2FzIGF0IG1lbW9yeS5tYXggaW52b2tlZCB0
aGUgT09NIGtpbGxlciBmcm9tCmlnbXA2X2dyb3VwX2Ryb3BwZWQoKSBpbiBkb19leGl0KCksIGFm
dGVyIGV4aXRfbW0oKSwgYW5kIHRoZSBraWxsZXIKcGlja2VkIGEgc2libGluZyBob2xkaW5nIDY0
IE1pQi4KCj4gLSBbTWVkaXVtXSBuZXQ6IG11bHRpY2FzdDogc2Zfc2V0c3RhdGUoKSBjaGFyZ2Vz
IG1lbWNnIG9uIG5vbi1zb2NrZXQKPiAgIGdyb3VwIGpvaW5zCgpBZ3JlZWQuICBpcF9tY191cCgp
IGFuZCB0aGUgSVB2NiBmb3J3YXJkaW5nIHN5c2N0bCBqb2luIGdyb3VwcyBpbgpwcm9jZXNzIGNv
bnRleHQsIGFuZCBpZiBzb2NrZXRzIGhhdmUgZXhjbHVkZSBmaWx0ZXJzIG9uIHN1Y2ggYSBncm91
cCwKc2Zfc2V0c3RhdGUoKSBjaGFyZ2VzIHRoZSBkZWxldGVkIHNvdXJjZSByZWNvcmRzIHRvIHRo
YXQgdGFzay4KCj4gLSBbTWVkaXVtXSBuZXQ6IG11bHRpY2FzdDogYmxvY2tpbmcgbWVtY2cgY2hh
cmdlIGxvb3BzIHN0YWxsIHJ0bmxfbG9jawo+ICAgYW5kIG1jX2xvY2sKCkFncmVlZC4gIFdpdGgg
bWVtb3J5LmhpZ2ggMjAlIGJlbG93IHVzYWdlLCBjbG9zaW5nIGEgc29ja2V0IHdpdGggOCwwMDAK
SVB2NCBtZW1iZXJzaGlwcyAoaW4gYSB1c2VyIGFuZCBuZXR3b3JrIG5hbWVzcGFjZSkgdG9vayA0
IHNlY29uZHMsIGFuZAoiaXAgbGluayBzZXQgbG8gdXAiIGluIHRoZSBpbml0aWFsIG5hbWVzcGFj
ZSB3YWl0ZWQgYXMgbG9uZyBmb3IgUlROTC4KCkRlbGV0ZWQgcmVjb3JkcyBhcmUgb3B0aW9uYWws
IHNvIGluIHYzIHNvY2tldCBvcGVyYXRpb25zIHdpbGwgYWxsb2NhdGUKdGhlbSB3aXRoIEdGUF9O
T1dBSVQgfCBfX0dGUF9BQ0NPVU5UOiBubyBmb3JjZWQgY2hhcmdlLCBhbmQgbm8gcmVjbGFpbSwK
T09NIGtpbGwgb3IgbWVtb3J5LmhpZ2ggdGhyb3R0bGluZyB1bmRlciB0aGVzZSBsb2Nrcy4gIFRo
ZSBjb3N0IGlzIHRoYXQKYSBjZ3JvdXAgYXQgbWVtb3J5Lm1heCBtYXkgbm90IGdldCBzdWNoIGEg
cmVjb3JkIGV2ZW4gd2hlbiBpdCBoYXMKcmVjbGFpbWFibGUgcGFnZSBjYWNoZSwgYW5kIHRoZSBz
dGF0ZSBjaGFuZ2UgcmVwb3J0IGZvciBpdCBpcyB0aGVuIG5vdApzZW50LiAgSVB2NCBzb3VyY2Ug
ZW50cmllcyBhcmUgYWxsb2NhdGVkIHVuZGVyIHBtYy0+bG9jayBhbmQgd2lsbCB1c2UKdGhlIHNh
bWUgZmxhZ3MsIHNvIGluIHRoYXQgc2l0dWF0aW9uIGFkZGluZyBhIHNvdXJjZSBmYWlscyB3aXRo
IEVOT0JVRlMKaW5zdGVhZCBvZiBiZWluZyBmb3JjZS1jaGFyZ2VkLiAgc2Zfc2V0c3RhdGUoKSB3
aWxsIHRha2UgaXRzIGdmcCBmbGFncwpmcm9tIGl0cyBjYWxsZXJzOiBHRlBfTk9XQUlUIHwgX19H
RlBfQUNDT1VOVCBmb3Igc29ja2V0IG9wZXJhdGlvbnMsIGFuZAp0aGUgY3VycmVudCB1bmNoYXJn
ZWQgZmxhZ3MgZm9yIGpvaW5zIG1hZGUgYnkgdGhlIGtlcm5lbC4KCnB3LWJvdDogY2hhbmdlcy1y
ZXF1ZXN0ZWQK

