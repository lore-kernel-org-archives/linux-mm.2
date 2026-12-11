Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 08F9F606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 04:33:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=YmAlGqjh
Received: by kanga.kvack.org (Postfix)
	id 2B4156B05B0; Thu, 10 Dec 2026 23:33:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 264896B05B1; Thu, 10 Dec 2026 23:33:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 105E86B05B2; Thu, 10 Dec 2026 23:33:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C16F76B05B0
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 23:33:35 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id A96621608E4
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 04:33:33 +0000 (UTC)
X-FDA: 85530433506.03.AD58A07
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013057.outbound.protection.outlook.com [40.93.196.57])
	by imf25.hostedemail.com (Postfix) with ESMTP id 1D4E1A000A
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 04:33:29 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=YmAlGqjh;
	dmarc=pass (policy=quarantine) header.from=amd.com;
	spf=pass (imf25.hostedemail.com: domain of bharata@amd.com designates 40.93.196.57 as permitted sender) smtp.mailfrom=bharata@amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796963610;
	b=HQiiWrEU91PxH4NLBhYKtZxL+RXGBtiBrfVrPUNzR9H6IkgWI5SJRbckbF50lsG/Vt2r7X
	2zYtk12k++vK6w8Hg1rrV5MNLXEkwkB32sbbNcNugmWVt41EmnT0bounvKlh6+3PPLj3Pd
	xWjHLr2vORPg9yOAQuaZHa6eIv6QK4w=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796963610;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MnpeTapRAIl+2+yuKOAtMwLAmpDDtaa2WF2HKujxpeU=;
	b=6k2SZujdEg83x15khqCZPlkbSeS1kHZBuajdVdDuW3bM5D3KCQ7OEeOsP3fede6gTcL8Zu
	nxDt0bgW7hZ9NCmJhrkUwaNsg/jXlpH0FSZxsRM1u19nwUunIMOV/kXXPSOQ6VLK458jya
	vYn+LUEw3gX8oyeu+PwsplzGZxWnY6E=
ARC-Authentication-Results: i=2;
	imf25.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=YmAlGqjh;
	dmarc=pass (policy=quarantine) header.from=amd.com;
	spf=pass (imf25.hostedemail.com: domain of bharata@amd.com designates 40.93.196.57 as permitted sender) smtp.mailfrom=bharata@amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uUhq4lPy/uIJz3jDfZepHKmaPvEGR8VwTm6OhSOM5AODNb/9CLScRw2RjhZcbXFC+h/Cit5yoxX4T+jO0EnS4auKveRmCKUUUJlYt75bMaVZzYyG6kEAtRguTRVV6WJYcjpzSs0CMm1X0+7oq8LPk/jc0axhJ2N08OpBB36oKNX1I0xXvxld1pJhmbqCneW9zRt9yQU40HxieJh76qx7GMOy7m1fXldpYsf1Y8czF9mNtwv9WJnaZqTWi2Q+Lg6YpAyXvUqOxkthQ/nDxBFNTLT5lDP/C5/RCiVYIo3lrBpHxdPCJ0gWLyw7xDdpD2pZC9PoMzqW5MTStiu9KN82Ug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MnpeTapRAIl+2+yuKOAtMwLAmpDDtaa2WF2HKujxpeU=;
 b=p7t7EeoLDA9iUm5igIlhmwC7q4kTxE6qtSe0sgudO+5l0bpC60Yjk2F+/tCzYi9zmNYIGjISqfkoklYH/A3AgAOjzdIMFA51dY9AB5nz3caZ83PQ/os3CEa8UULNFNTaljPFll+IJHGtN20EMhVjfa0DbcX60USVNUjy0CKpMYH9viUzrJfgwlQhluyeHb97eQBBsMb65Npnj9Lcro+EqmL6vdmEl0ErnSf27mWO1JdIgUsmlyy8I7alGxXNK2mK8TkYJu8HnU+rIgMaPTeJ1kjviAGbCHdulpfqDWjslAU0yrorPjoFiHsxhcJbKJXzwcp9QG+eqfYqB/tQ8Vh8jg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MnpeTapRAIl+2+yuKOAtMwLAmpDDtaa2WF2HKujxpeU=;
 b=YmAlGqjheWbvf15VS3FiglPrJKjGozO38Pk8n0hLREFTVUHqQw2QJnBTQkRhJzA+m7ISu5lok+jwghJYeAAw6FyMkZZladOH5KosI1FAwgiS5TQGOwqILgEHof5+hhXfDodOaQvVMAvow+4KawApitdqA1QdcYang4OB8xHL4v0=
Received: from BN0PR07CA0017.namprd07.prod.outlook.com (2603:10b6:408:141::31)
 by CH3PR12MB9099.namprd12.prod.outlook.com (2603:10b6:610:1a5::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 04:33:20 +0000
Received: from BN6PEPF0000006F.namprd03.prod.outlook.com
 (2603:10b6:408:141:cafe::a) by BN0PR07CA0017.outlook.office365.com
 (2603:10b6:408:141::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 11 Dec 2026 04:33:19 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BN6PEPF0000006F.mail.protection.outlook.com (10.167.248.196) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 04:33:19 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 22:33:19 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 22:33:18 -0600
Received: from [192.168.0.153] (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 10 Dec 2026 22:33:14 -0600
Message-ID: <30425638-be91-499d-b60a-72ab8639d52a@amd.com>
Date: Fri, 11 Dec 2026 10:03:13 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v0 3/4] mm: Asynchronous hot page promotion - pghot
To: <sashiko-reviews@lists.linux.dev>, <linux-mm@kvack.org>
CC: <jic23@kernel.org>, <gourry@gourry.net>, <rientjes@google.com>,
	<weixugc@google.com>, <ying.huang@linux.alibaba.com>, <dave@stgolabs.net>,
	<yiannis@zptcorp.com>, <kinseyho@google.com>, <joshua.hahnjy@gmail.com>,
	<yuanchu@google.com>, <linyongting@bytedance.com>
References: <20261207054318.416224-1-bharata@amd.com>
 <20261207054318.416224-4-bharata@amd.com> <sashiko-outbox-255823@kernel.org>
Content-Language: en-US
From: Bharata B Rao <bharata@amd.com>
In-Reply-To: <sashiko-outbox-255823@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN6PEPF0000006F:EE_|CH3PR12MB9099:EE_
X-MS-Office365-Filtering-Correlation-Id: 51986f68-2364-483f-adab-08df573fe1cf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|1800799024|23010399003|36860700016|7416014|5023799004|11063799006|4143699003|6133799003|10067099003|22082099003|18002099003|261022113327099003|56012099006|261022105027099003|261102123227099003|261028144727099003|261021121427099003|261009223027099003|261022075727099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	8kd4Qq3rZr1b+YbnJPeI9n3uBl4bMMmlNwYT60quWshephwuslEHZelL4Vunf0T53XuGqZiFRL3gieLld4B3Oj8x/6TTSsdjUDQ9Rthfj4qzIUQHa/kDXwWvaGspecdadmvgzYe3CRkH85hvX/J/PgKwuaWuewAAvSg6Yd4FLnj70RE7PKC5zDLBROfwyMTBjRv+ykN2PKl2aXhw2kvjUwv53ZRg3r7IjuEC1XoQBFK1DtfF5Um2SQqtRWPd2IojMCxH9uaY8159Ff3X9sutWJNLOcUVd0MKepKKx880gz853lEx9f1QvUlce2ZWsZfkGwa3irUXcu+tHOZrSIRmbrh9AQTE5RYXrPXyGcXj61HPUoXO8THblvFEeQV5R478gL3lVL5ygWU4QRa1I7aau2M+QU8n2h0WcrjZPXuB++Vsup2TrDhJkqt+rSpmuB1RetZIYnLsKOT6U3uNt0mW4FUoubHp4NW+Me2vLHXNEzIhA0M0GOy81v4hZvc/Rf2UV68nccYto8vg6i8d25DghR4ZZlyCVyZ/T4N0X0w/EL7VUmfH4745NyF4CG8Cu0zJj3j3x1uwEGGmjw06XDTp8n6ZGCjqRc6r8E2IZzFe7by7IGxoY92GqkQSP8vuDsZqo+VUmWFtF/TV0fyWQmt+ymcgMADLlKc2v1SkTiSTT8gSPqjy7wzK5aHFdftRT/qT6BPY7jhSJFtOiRkrGnoQnA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(1800799024)(23010399003)(36860700016)(7416014)(5023799004)(11063799006)(4143699003)(6133799003)(10067099003)(22082099003)(18002099003)(261022113327099003)(56012099006)(261022105027099003)(261102123227099003)(261028144727099003)(261021121427099003)(261009223027099003)(261022075727099003)(261026121527099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	GJkUFeJPc5afzz6S/Mx/TrhGaoI6F0UdOEEJxII+gqlHE8Vslx6LEDuwQdulPaFAeMMsHxKL0/PWJEjkRp3gn9qEwna05lbYdbM15jH0aiWzjOPavo2XgbOPus3Oiqv8ujWsBMCu9NhhwnQQQ3YGVdbDR131DTl+EcLAO2M76orRIe5SVr3z3Mos1FqrWCPO7xHVcac+bmxMht60MB/2k1O25sVOOrxIpeAIJ4ll3EAt+adKT23vzc4gAXeqsZ11DvcL/wwwg9XtGUQYEdaWMtnOcUewfrVNhIo8WwpVnA57goRFgTTWSzVzShs0zJbP5jvsvickWoA2d7FhstOl+oarVLVZSwW4QIZpb59/9xIJMaygbOW4vVwdBlfn5/v3xHgV62Xvq1OfI20ApNomzhzhD0f6SPLjkdTFR3BtX7G3WM9z9cqaLaJC8X8zUMBt
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 04:33:19.2547
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 51986f68-2364-483f-adab-08df573fe1cf
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN6PEPF0000006F.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9099
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: n19ayxhnbwdbxb8483r6gcqifnct9w34
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 1D4E1A000A
X-HE-Tag: 1796963609-820859
X-HE-Meta: U2FsdGVkX1/hrTGwgTWa2hmnBe8Qz4dBrqyhh5Q52CP1nPBQ5o3xJDTyc6b/2F1U+5Urf25JUD30incvMma1yShvgrC12V8jfRMLJf2C+zeP3WxATooJ1ePJWIf9oo29lg1cLoNNwpKu+50kbPWDPNEm9yoR9PANUvEz7uMz/pRrH2koSVaVdKWNRIPEeLogInGBNbNkIFOKuzERc2w9OCSWKHmWhdNPjmkGFKcynrt9gDcMVUjKPcaQBPRlFn6m07S/itLBDVbpNBPT8UMObXkxg9JHEXOMaqIoI/RKdDzg/fVbmHsTAnYqOTjhElf1FaPSrhNh+KFCtZLdXKClKAQp5hBgZQM+h1YCMQ7biOfvgQkGm7Q2Ea9W6k2KI3EMp1cGj8a53LV7VP7mzsHfAzCMrQIN1ddVpKLh/1JsxXW4FL3xzzalNnsFYTM7jQ9n9RW1u+HR7ECqdPxxQql68+KXH+aDEyYSKSTyrqDYNuoOBKXD0Xo6QqbwToGLkDbQofu154+fVdA5Oy1KFJTUxc7oROfkZoMDymW51XQVunIMQOS6c7Nhbo3nAORtPwU950oqikfDj2KRP7mKX5Kvng+bazR1uPqiBhoLWXDGF5PHcNuqn9rppwux7UrKK/ykM0w+VrERpWFZWNm+wsOnLEeBL4rvR32s5sDOPpQwmnYp4kjP5jowVC++Bv7PRoC1LeQi9u4oqdLtIrGq4Q4dNGirc0FE99gU2Ba7ZLhJcRWlhnjGwdG+Tmuh6d2FjBKEDOroQ8U8s2OL3Vi+jaGChx4MrlhfOWxHURv2MHiZytdlwCLh54yzSsYJ24GJuV1yIlE5oTyBoXHfzA/8cCGdq+dDR+QV4kBqZhX+QRdXawqQN3pM3mRx3Lz8MIK8RKQre+NY40TaP6Z+LHmGXTNyRdHfhudrEUhWDChkCba8k8aV6w7BRD8rCr/izA0hvCQyeWFNpMiGnOSFJvAUJFd
 zSY2GeQ3
 MMocTEWlpsEGe7Ehjg/Zh3ayZq1JkgmRlIGAP34p4W/RRB9JSWNpaNbdrIYmEKgK00cFc5sotaTo05sF+/dY7YCt9GnIZL8fJ46pqvW07MF4ow31COXSgoTZ5M8zvlPOhZGIGcQDo9W/t5F4qtrIHboKvt92qF+ZZOunNyRsVkF4woSYPjOShR2riw/38XEp8uhxcpT0axyFPdniycl0MqfsibpdE4POS3dWd9TZ5SscIqeGJIGu1RKjELevi6yf4e9DrR8zkMSpYmEPhHY7pJF0RYKVkLhvGaSlfHftSMNoo08XHm7iT4osV3IKGyvvQV8hkMgaubZXSpvpCiNCJYuTs4H1xX9cQ+xPtSQzx6endsS7HWOM56OcMpS9DVSFcavoHvKa54XhonsmcPMzKtGrv+T0kjthZu6N3O0QmhQsb21dFvaA7Vemx7mp3z+D5N7/U709IeQl64meH/va4jSsx2R6eluVOWjrgg0ipOjfZoUYdAWVzAdzJ2GlaoO6p6P6onpSjBQalqRos301JbcoPsWkdnZnyfXvp3sgvaGjfZNbJfYO9kT+4ftAknCWxObqxjvir3v8E+AmfNrpEF8aMcjJPKL1Wm11c9O0/+CbbI8Zp66vnp7bHxVwV3DrDKg2mTOsx6Zmu+NYToKtXOCjJ+1eN5QKaNv7tF8Qi6Pq5aoUtC1FGbEQN2Ial/2AhvdY8fe6Nc4VoDoBrS5L9/4misaCIPXgos8SPqfRxttxZ/iZeZZV3aeW3oBYnprN1EajXCz3x/ApMcOqecdUlMvgi74WxXewa2eRTCzCenjxPshlELQGenKJrKrnxhbDxGi0LrFTm/vrl/UxRHygNePKlqkQ7elDPQxKl7hPFPJuUjaUbODCUF9KGDcrAtvLnSYcX
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 08-Dec-26 11:14 AM, sashiko-bot@kernel.org wrote:

>> diff --git a/include/linux/mmzone.h b/include/linux/mmzone.h
>> index 72ffb2959c4ff..83b1775a71300 100644
>> --- a/include/linux/mmzone.h
>> +++ b/include/linux/mmzone.h
> 
> [ ... ]
> 
>> @@ -2066,6 +2072,14 @@ struct mem_section {
>>  	 */
>>  	unsigned int compound_page_order;
>>  #endif
>> +#ifdef CONFIG_PGHOT
>> +	/*
>> +	 * RCU-protected pointer to this section's struct pghot_hot_map,
>> +	 * which holds the per-PFN migration records and the section-level
>> +	 * flags.
>> +	 */
>> +	struct pghot_hot_map __rcu *hot_map;
>> +#endif
>>  #ifdef CONFIG_PAGE_EXTENSION
> 
> [Severity: Medium]
> Does adding hot_map unconditionally under CONFIG_NUMA_BALANCING regress
> struct mem_section layout and __nr_to_section() on hot page-free paths?
> 
> With CONFIG_VMEMMAP_OPTIMIZATION and CONFIG_PAGE_EXTENSION both enabled
> (common on 64-bit distro kernels), adding an 8-byte pointer grows
> struct mem_section from 32 to 48 bytes due to __aligned(16).  Under
> CONFIG_SPARSEMEM_EXTREME on 4KB pages, SECTIONS_PER_ROOT drops from 128
> to non-power-of-two 85, preventing shift/mask strength reduction in
> __nr_to_section() (called on every page free via
> get_pfnblock_migratetype()) and causing half of all mem_section entries
> to straddle a 64-byte cacheline boundary.
> 
> When neither option is enabled (such as arm64 defconfig),
> sizeof(struct mem_section) doubles from 16 to 32 bytes even on single-tier
> systems where hot_map is never allocated.

pad argument used to help earlier but that got recently removed. Now
I have moved hot_map to struct mem_section_usage, so struct mem_section
keeps its size and layout. So the cost now is 8 bytes per present section
and __nr_to_section() isn't affected.

> 
>> diff --git a/include/linux/pghot.h b/include/linux/pghot.h
>> new file mode 100644
>> index 0000000000000..8d9727f992f45
>> --- /dev/null
>> +++ b/include/linux/pghot.h
> 
> [ ... ]
> 
>> +#else
>> +/* pghot not built in; request not accepted */
>> +static inline int pghot_request_promotion(unsigned long pfn, int nid)
>> +{
>> +	return -EINVAL;
>> +}
>> +#endif /* CONFIG_PGHOT */
> 
> [Severity: Low]
> Should this header include linux/errno.h for the !CONFIG_PGHOT stub?
> Without it, any translation unit or standalone header check that includes
> linux/pghot.h before linux/errno.h under CONFIG_PGHOT=n fails to compile
> with an undeclared EINVAL.

Fixed.

> 
>> diff --git a/mm/pghot.c b/mm/pghot.c
>> new file mode 100644
>> index 0000000000000..484b81f4980a7
>> --- /dev/null
>> +++ b/mm/pghot.c
> 
> [ ... ]
> 
>> +		page = pfn_to_online_page(pfn);
>> +		if (!page)
>> +			goto out_next;
>> +
>> +		folio = page_folio(page);
>> +		if (!folio_try_get(folio))
>> +			goto out_next;
> 
> [Severity: Medium]
> Can kmigrated_walk_pfns() check hot_map->phi[] before calling
> pfn_to_online_page() and folio_try_get()?
> 
> As written, scanning a sparsely hot 512-page subsection performs
> folio_try_get() and folio_put() on every cold folio before checking
> pghot_claim_promotion(), dirtying cold struct page cachelines and causing
> speculative refcount bumps that can fail concurrent folio_ref_freeze()
> callers (such as split, compaction, or reclaim).  Since
> pghot_request_promotion() always writes the record at folio_pfn(folio)
> inside the claimed subsection, a read-only check of PGHOT_MIGRATE_READY in
> hot_map->phi[] first would skip cold PFNs without touching struct page.

Yes, I have fixed this by claiming the record first, before touching the
struct page. For a cold PFN the claim is just a read of the record, so
the walk doesn't touch its struct page or refcount. The folio size isn't
known without looking at the page, so cold PFNs, including the tails of
a large folio, are walked one PFN at a time.

> 
> [ ... ]
> 
>> +		if (!folio_test_lru(folio)) {
>> +			folio_put(folio);
>> +			goto out_next;
>> +		}
>> +
>> +		if (pghot_claim_promotion(folio_pfn(folio), &nid)) {
>> +			folio_put(folio);
>> +			goto out_next;
>> +		}
> 
> [Severity: Medium]
> Does jumping to out_next on free or non-LRU folios before calling
> pghot_claim_promotion() leave stale PGHOT_MIGRATE_READY bits in
> hot_map->phi[]?

Claiming the record first fixes this too. The ready bit is now cleared
whether or not the folio is skipped later. Requests are recorded only at
the folio's head PFN, so if the claimed PFN turns out to be a tail page,
the record is stale and is dropped.

> 
> If a marked folio is freed or leaves the LRU before kmigrated scans its
> subsection, folio_try_get() or folio_test_lru() skips the PFN without
> clearing the ready bit.  When that PFN is later reused for an unrelated
> cold folio on the same node, the next scan of the subsection will claim
> the stale record and spuriously promote it to the previous owner's target
> node.

A PFN that is freed and reused before kmigrated gets to it can still be
promoted once for the stale request, but the window is now only until
the next pass. A similar comment on patch 4 is about this, and I will
answer it there.

> 
> [ ... ]
> 
>> +		rcu_read_lock();
>> +		memcg = folio_memcg(folio);
>> +		rcu_read_unlock();
>> +		if (batch->nid == NUMA_NO_NODE) {
>> +			batch->nid = nid;
>> +			batch->memcg = memcg;
>> +		}
>> +
>> +		/* If NID or memcg changed, flush the previous batch first */
>> +		if (batch->nid != nid || batch->memcg != memcg) {
>> +			kmigrated_batch_flush(batch);
>> +			batch->nid = nid;
>> +			batch->memcg = memcg;
>> +			cond_resched();
>> +		}
> 
> [Severity: Medium]
> Can caching the unpinned folio_memcg() pointer in batch->memcg mix folios
> from different memcgs into one batch and trigger the VM_WARN_ON_ONCE() in
> promote_misplaced_memcg_folios()?
> 
> LRU isolation stabilizes folio-to-objcg binding, not objcg-to-memcg
> binding.  Because batch->memcg is retained across cond_resched() and RCU
> grace periods while memcg_reparent_objcgs() updates objcg->memcg pointers
> sequentially without excluding RCU readers, either concurrent reparenting
> or slab reuse of a freed memcg can violate the single-memcg batch
> invariant:
> 
> CPU0 (kmigrated)                  CPU1 (cgroup offline/create)
> folio F1 (memcg C1)
>   batch->memcg = C1
>   list_add(&F1->lru, &batch)
> cond_resched()
>                                   memcg_reparent_objcgs(C1)
>                                     F1's objcg->memcg = parent
>                                   kfree(C1)
>                                   C2 = kmem_cache_alloc()  /* C2 == C1 */
> folio F2 (memcg C2)
>   memcg == batch->memcg  /* ABA */
>   list_add(&F2->lru, &batch)
> kmigrated_batch_flush()
>   promote_misplaced_memcg_folios()
>     folio_memcg(F1) != folio_memcg(F2)  <-- VM_WARN_ON_ONCE / wrong stats
> 
> Keying the batch on folio_objcg(folio) would avoid both pointer ABA reuse
> and intra-batch divergence during reparenting.

As mentioned in my reply to patch 2, I have fixed this by batching on
objcg instead of memcg. Isolation keeps the folio to objcg binding
stable, and the folios in the batch pin the objcg, so it can't be freed
and reused while the batch has folios.

> 
> [ ... ]
> 
>> +	/*
>> +	 * The fully ordered test_and_clear_bit() of each section bit below
>> +	 * orders this clear before the section bits are read. Pairs with
>> +	 * pghot_request_promotion().
>> +	 */
>> +	clear_bit(PGDAT_KMIGRATED_ACTIVATE, &pgdat->flags);
>> +	if (node_is_toptier(pgdat->node_id))
>> +		return;
>> +
>> +	/*
>> +	 * Don't take get_online_mems() here. offline_pages() holds
>> +	 * mem_hotplug_lock for write and, when the node loses its last
>> +	 * memory, calls kthread_stop() on this thread. Waiting for the lock
>> +	 * here would deadlock with that. A stale span is fine, as offline
>> +	 * sections are skipped below. Start and size update separately, so
>> +	 * cap the end at the highest used section.
>> +	 */
>> +	node_start = READ_ONCE(pgdat->node_start_pfn);
>> +	node_end = node_start + READ_ONCE(pgdat->node_spanned_pages);
> 
> [Severity: Medium]
> Can a torn span read or missing memory barrier after clear_bit() leave
> PGHOT_SECTION_HOT_BIT set while PGDAT_KMIGRATED_ACTIVATE is clear?
> 
> Because pghot_request_promotion() only sets PGDAT_KMIGRATED_ACTIVATE on a
> 0-to-1 transition of PGHOT_SECTION_HOT_BIT, any section skipped with its
> hot bit set stalls promotion for that section until another section
> activates kmigrated.
> 
> First, update_pgdat_span() writes node_start_pfn and node_spanned_pages
> separately when offlining a block at the start of a node, so reading them
> without pgdat_resize_lock() can combine the old node_start_pfn with the
> smaller new node_spanned_pages and truncate node_end before live sections.

kmigrated can't take get_online_mems() here, because offline_pages()
calls kthread_stop() on it under mem_hotplug_lock. So I am building the
node span from the zone spans, each read under zone_span_seqbegin() and
zone_span_seqretry(). A hotplug operation changes only one zone, so a
racing update can make one zone stale, but it can't cut short the span
of a zone that didn't change. A stale smaller zone only misses memory
that is just onlined, and requests there set the activate bit, since the
barrier orders the clear before the zone reads. A stale larger zone
covers sections that are going away, and online_section() skips them.


> 
> Second, on weakly ordered architectures, clear_bit() is unordered and the
> subsequent test_and_clear_bit() is never executed if the span,
> online_section(), or rcu_dereference(ms->hot_map) load is reordered ahead
> of clear_bit() during concurrent memory onlining:
> 
> CPU0 (kmigrated_do_work)          CPU1 (pghot_request_promotion)
> hot_map = rcu_dereference(...)    /* reordered early: observes NULL */
>                                   /* MEM_ONLINE publishes hot_map */
>                                   set_bit(PGHOT_SECTION_HOT_BIT, ...)
>                                   smp_mb__after_atomic()
>                                   test_bit(PGDAT_KMIGRATED_ACTIVATE) -> 1
> clear_bit(PGDAT_KMIGRATED_ACTIVATE)  <-- hot bit stays 1, activate is 0
> 
> Adding smp_mb__after_atomic() right after clear_bit() closes the ordering
> window.

Right. I have added smp_mb__after_atomic() after clear_bit(), so that the
clear is ordered before everything the pass reads.

> 
>> +	node_start = SECTION_ALIGN_DOWN(node_start);
>> +
>> +	for (start_pfn = node_start; start_pfn < node_end;
>> +	     start_pfn += PAGES_PER_SECTION) {
>> +		/*
>> +		 * Yield per section, so a pass that migrates nothing does not
>> +		 * hog the CPU.
>> +		 */
>> +		cond_resched();
>> +
>> +		ms = __pfn_to_section(start_pfn);
>> +		if (!online_section(ms) || !pfn_valid(start_pfn))
>> +			continue;
> 
> [Severity: Medium]
> Does aligning down with SECTION_ALIGN_DOWN() and checking pfn_valid() and
> pfn_to_nid() only at the section's first PFN skip sections where the node
> starts mid-section or shares a section with another node?
> 
> node_start_pfn is not guaranteed to be section-aligned (as page_ext_init()
> handles by starting at node_start_pfn and advancing with
> ALIGN(pfn + 1, PAGES_PER_SECTION)).  If a lower-tier node starts
> mid-section or its first subsection is invalid or belongs to another node,
> both pghot_setup_hot_map() and kmigrated_do_work() skip the section
> altogether; when two lower-tier nodes share a section, the first node's
> kmigrated clears the hot bits while skipping the second node's folios,
> silently dropping accepted promotion requests.

I have fixed both places.

pghot_setup_hot_map() now walks a node like page_ext_init() does. It
starts at node_start_pfn and steps with ALIGN(pfn + 1, PAGES_PER_SECTION),
so the node's first section is checked at the node's own first PFN. It
uses pfn_to_online_page() and skips a section that already has hot_map,
so a section shared by two nodes is mapped only once.

kmigrated_do_work() doesn't check which node a section belongs to any
more. Any kmigrated whose span covers a section can scan it.
test_and_clear_bit() lets only one of them walk it, and records are
claimed atomically. The walk skips a folio only if its node has become
toptier, so the folios of a second lower-tier node in the same section
aren't dropped. The activate bit is now set on the folio's node, which
is the node whose span covers the folio.

One case is still left out. When spans interleave, a lower-tier node's
memory can begin in the middle of a section whose first PFN belongs to a
toptier node (and not at the lower-tier node's start). That section
isn't mapped, which is the same as what page_ext_init() does.

> 
>> +		/* Node spans can interleave. */
>> +		if (pfn_to_nid(start_pfn) != pgdat->node_id)
>> +			continue;
> 
> [Severity: Medium]
> Can this lockless pfn_to_nid(start_pfn) call dereference a poisoned or
> unmapped vmemmap struct page during concurrent memory offlining?
> 
> Because kmigrated_do_work() does not hold mem_hotplug_lock, offlining a
> non-last memory block on the node does not stop kmigrated:
> 
> CPU0 (kmigrated_do_work)          CPU1 (memory offline / remove)
> online_section(ms) -> true
> pfn_valid(start_pfn) -> true
>   <preempted>
>                                   offline_pages()
>                                     remove_pfn_range_from_zone()
>                                       page_init_poison(...)
>                                   try_remove_memory()
>                                     section_deactivate()
>                                       vmemmap_free(...)
> pfn_to_nid(start_pfn)
>   PF_POISONED_CHECK(page)         <-- VM_BUG_ON_PAGE / page fault

This is fixed by the change above. kmigrated_do_work() no longer touches
a struct page. It reads only online_section() and the hot_map under RCU.

pghot_request_promotion() had the same problem. It called page_to_nid()
before taking a reference, after the caller had dropped the PTL. It now
reads the folio's node only while it holds the folio.

> 
> In addition, checking online_section() && pfn_valid() instead of
> pfn_to_online_page() does not exclude mixed ZONE_DEVICE sections whose
> leading struct pages are still poisoned until memmap_init_zone_device()
> runs after mem_hotplug_done().

pghot_setup_hot_map() uses pfn_to_online_page() now, which excludes
ZONE_DEVICE. kmigrated_do_work() doesn't look at struct pages any more.

> 
>> +		rcu_read_lock();
>> +		hot_map = rcu_dereference(ms->hot_map);
>> +		hot = hot_map &&
>> +		      test_and_clear_bit(PGHOT_SECTION_HOT_BIT, &hot_map->flags);
>> +		rcu_read_unlock();
> 
> [Severity: Medium]
> Does calling test_and_clear_bit() unconditionally on every cold section
> dirty every cold hot_map cacheline in slow-tier memory on each scan pass?

Yes, fixed as suggested. With the barrier now after clear_bit(), a
test_bit() skips the cold sections, and test_and_clear_bit() runs only
when the bit is set.

> 
> Even when PGHOT_SECTION_HOT_BIT is already clear, test_and_clear_bit()
> issues an atomic RMW that transitions each 40-byte struct pghot_hot_map
> (allocated on the lower-tier node) to Modified state, generating writebacks
> to slow-tier memory and contending with concurrent
> pghot_request_promotion() callers on the same cacheline.  Placing an
> smp_mb__after_atomic() after clear_bit(PGDAT_KMIGRATED_ACTIVATE, ...)
> would allow a read-only test_bit() fast path before test_and_clear_bit().
> 
> [ ... ]
> 
>> +	while (!kthread_should_stop()) {
>> +		long timeout = msecs_to_jiffies(READ_ONCE(kmigrated_sleep_ms));
>> +
>> +		if (wait_event_freezable_timeout(pgdat->kmigrated_wait,
>> +						 kmigrated_work_requested(pgdat) ||
>> +						 kthread_should_stop(), timeout)) {
>> +			if (!kthread_should_stop())
>> +				kmigrated_do_work(pgdat);
>> +		}
>> +	}
> 
> [Severity: High]
> Does kmigrated() bypass both its inter-scan sleep interval and the freezer
> under steady promotion traffic, while polling periodically when idle?
> 
> kmigrated_do_work() clears PGDAT_KMIGRATED_ACTIVATE at the start of the
> pass, so any promotion request arriving during the pass re-sets the bit
> before kmigrated() re-enters wait_event_freezable_timeout().  Because
> wait_event_freezable_timeout() returns immediately when the condition is
> already true, kmigrated() skips both sleeping and try_to_freeze(),
> spinning back-to-back at up to 100% CPU per lower-tier node and defeating
> request batching.
> 
> Conversely, nothing ever calls wake_up() on pgdat->kmigrated_wait, so an
> idle kmigrated wakes every kmigrated_sleep_ms (10 Hz by default) per
> lower-tier node indefinitely, disrupting tickless idle and C-state
> residency while keeping an unused wait_queue_head_t on every pg_data_t.
> 
> Also, testing if (wait_event_freezable_timeout(...)) treats negative error
> returns as truthy rather than checking > 0.

I have fixed the back-to-back passes by making the loop work like
khugepaged's. kmigrated now always sleeps for the full kmigrated_sleep_ms
(only kthread_stop() wakes it early) and then runs a pass only if the
activate bit is set. So the requests build up into batches between
passes, and the freezer catches the thread on every iteration. The return
value of wait_event_freezable_timeout() isn't used any more.

The idle polling is still there. Each wakeup when idle is only a bit
test. If it turns out to be a concern, kmigrated can wait without a
timeout when idle, and the request path can wake it when the activate
bit goes from 0 to 1. I will consider that later.

> 
> [ ... ]
> 
>> +	for_each_node_state(nid, N_MEMORY) {
>> +		pgdat = NODE_DATA(nid);
>> +		for (pfn = SECTION_ALIGN_DOWN(pgdat->node_start_pfn);
>> +		     pfn < pgdat_end_pfn(pgdat); pfn += PAGES_PER_SECTION) {
>> +			struct mem_section *ms = __pfn_to_section(pfn);
>> +
>> +			if (ms)
>> +				pghot_free_hot_map(ms);
>> +		}
>> +	}
> 
> [Severity: Medium]
> Should the per-section loops in pghot_destroy_hot_map() and
> pghot_setup_hot_map() call cond_resched()?
> 
> Both loops run under get_online_mems() without yielding.  On multi-TB
> lower-tier memory nodes (for example, 4 TB is 32,768 sections, allocating
> and zeroing 4 GB of hot_map->phi arrays on the fast path), this risks
> scheduling stalls and soft-lockup warnings on non-preemptible kernels,
> which is why page_ext_init() calls cond_resched() per section.
> 
> [ ... ]
> 
>> +	for_each_node_state(nid, N_MEMORY) {
>> +		if (node_is_toptier(nid))
>> +			continue;
>> +
>> +		pgdat = NODE_DATA(nid);
>> +		for (pfn = SECTION_ALIGN_DOWN(pgdat->node_start_pfn);
>> +		     pfn < pgdat_end_pfn(pgdat); pfn += PAGES_PER_SECTION) {
>> +			ms = __pfn_to_section(pfn);
>> +
>> +			/* Map only online sections, as the notifier does. */
>> +			if (!online_section(ms) || !pfn_valid(pfn))
>> +				continue;
>> +
>> +			/* Node spans can interleave. */
>> +			if (pfn_to_nid(pfn) != nid)
>> +				continue;
>> +
>> +			if (pghot_alloc_hot_map(ms, nid))
>> +				goto out_free_hot_map;
>> +		}
>> +	}

Fixed.

> 
> [Severity: Medium]
> Does pghot_setup_hot_map() leak hot_map for full self-hosted vmemmap
> sections when a memory block is later offlined?
> 
> When a lower-tier memory block onlined before pghot_init() uses
> MHP_MEMMAP_ON_MEMORY with nr_vmemmap_pages >= PAGES_PER_SECTION,
> mhp_init_memmap_on_memory() marks those leading vmemmap-only sections
> online, so pghot_setup_hot_map() allocates hot_map and hot_map->phi for
> them.  On offline, memory_block_offline() calls offline_pages() starting
> at start_pfn + nr_vmemmap_pages and tears down the leading vmemmap
> sections in mhp_deinit_memmap_on_memory() without emitting MEM_OFFLINE,
> permanently leaking those allocations and leaving stale ms->hot_map
> pointers.
> 
> [ ... ]
> 
>> +	for_each_node_state(nid, N_MEMORY) {
>> +		if (node_is_toptier(nid))
>> +			continue;
>> +
>> +		ret = kmigrated_run(nid);
>> +		if (ret)
>> +			goto out_stop_kthread;
>> +	}
>> +
>> +	ret = hotplug_node_notifier(pghot_node_cb, DEFAULT_CALLBACK_PRI);
>> +	if (ret)
>> +		goto out_stop_kthread;
>> +
>> +	pghot_debug_init();
>> +	kmigrated_started = true;
>> +	return 0;
>> +
>> +out_stop_kthread:
>> +	for_each_node_state(nid, N_MEMORY) {
>> +		pgdat = NODE_DATA(nid);
>> +		if (pgdat->kmigrated) {
>> +			kthread_stop(pgdat->kmigrated);
>> +			pgdat->kmigrated = NULL;
>> +		}
>> +	}

Right. The MEM_OFFLINE range starts at start_pfn + nr_vmemmap_pages, so
the leading sections that hold only the block's memmap are never in it.
I have fixed this by freeing the maps from the start of the memory block,
so those sections are covered as well.

> 
> [Severity: Medium]
> Can concurrent memory hotplug during pghot_init() cause missed node
> notifier events or leak a kmigrated kthread on error unwind?
> 
> pghot_setup_hot_map() drops get_online_mems() before returning, so the
> N_MEMORY loop and hotplug_node_notifier() registration run unlocked:
> 
> CPU0 (pghot_init)                 CPU1 (async CXL/dax_kmem hotplug)
> for_each_node_state(N_MEMORY)
>   /* passes nid before online */
>                                   online_pages()
>                                     pghot_mem_notifier allocates hot_map
>                                     node_notify(NODE_ADDED_FIRST_MEMORY)
> hotplug_node_notifier(pghot_node_cb)  <-- missed; node has no kmigrated
> 
> In the reverse race, if a node loses its last memory after kmigrated_run()
> and before hotplug_node_notifier(), NODE_REMOVED_LAST_MEMORY is missed,
> leaving an orphaned kmigrated thread (and if pghot_init() hits
> out_stop_kthread, for_each_node_state(N_MEMORY) skips that node and leaks
> the running kthread).  Holding get_online_mems() across both the loop and
> hotplug_node_notifier() closes the window.

Fixed. pghot_init() now holds get_online_mems() across setting up the
maps, starting the kmigrated threads and registering the node notifier,
and also across the unwind. So no section or node event can be missed
in between, and N_MEMORY doesn't change, so the unwind stops every
thread that was started.

> 
> Also, neither pghot_init() nor pghot_node_cb() reconciles existing nodes
> if establish_demotion_targets() later changes top_tier_adistance and flips
> a node's node_is_toptier() status.
> 

Right. pghot decides whether a node is toptier only at init or when the
node gets its first memory. I believe top tier node becoming lower tier
or vice versa is rare. If it happens, a node that became lower tier
doesn't get promotion, and a node that became toptier keeps an idle
kmigrated and its maps.

establish_demotion_targets() is called only at boot and from the memtier
node callback, which runs before pghot_node_cb(). So this can be handled
by reconciling all N_MEMORY nodes in pghot_node_cb(). I will take it up
as a follow-up.

Regards,
Bharata.

