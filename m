Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CDA23606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 01:13:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=InhXtfB5
Received: by kanga.kvack.org (Postfix)
	id 97AC86B05B0; Sun, 29 Nov 2026 20:13:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 92B456B05B1; Sun, 29 Nov 2026 20:13:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 819B76B05B2; Sun, 29 Nov 2026 20:13:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 543BA6B05B0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 20:13:01 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 5A083160899
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 01:13:00 +0000 (UTC)
X-FDA: 85490011320.03.3E15574
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012014.outbound.protection.outlook.com [52.101.53.14])
	by imf22.hostedemail.com (Postfix) with ESMTP id 7AB32C0003
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 01:12:57 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=InhXtfB5;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf22.hostedemail.com: domain of ziy@nvidia.com designates 52.101.53.14 as permitted sender) smtp.mailfrom=ziy@nvidia.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796001177;
	b=c4goBNCV84KFhzIh50zDl1pAqeCKPNAcQTDfDSitZ9XOmMXLU3bbhZHrXfIUWDKp19dq4O
	ESAmyMA7GeH5ZxpQb0PcvAiBJ+KH1WO4nu2kmP0hGUE69MwmxRG+fNABrt2PHUcJBZXz77
	RCYxTFzJ7qYPDjLnhqZITYS2lJLdR38=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796001177;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=q6qCDMIYTm3cMwHKiEiq6CAejrBM7FRdApZ/iwaqXWQ=;
	b=skUT010wW2uXN+Gi5eyfZWzC1I7YWue0ajCenRT58hkwdqpdHk8j2pIu5ds4nOFEc6hV/Y
	KYHkF7MTEjMEfyfAu3BC0kqNWLAYHMbLZG70uVQ+IsRvbLOXR/vyjNAuvVAuzKS85nKkTv
	Q0atRPbe6xO1QFPa+uNdrLLgVaO1O70=
ARC-Authentication-Results: i=2;
	imf22.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=InhXtfB5;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf22.hostedemail.com: domain of ziy@nvidia.com designates 52.101.53.14 as permitted sender) smtp.mailfrom=ziy@nvidia.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=htyFMPe7ZWT6oi9UIj45rMaxmXtqhvnjdkzzDwifnugTeMx23XYKu7wYWZrvB5AyQ5I3SqdfDYj58uGc8Zp5ReDS6IPvobUJOynJe3lgylW8Hv6etHU8rqfyxioxLU85wPJqAO1rkufJgn1zFipVwQT4cMzkuig7QgT3Kp7V3yfM5X+/tQ58GdcTopU+/QRxUhVItFpdsRD/EePAWqL2VHn81zRa0YidJ6f37+mqeLEs4CegxW+7tZELGnirPR23P+4j0vUwg5L1Lyt6oRgy3dfcd8kqe7GlaKbbMt3srAARnFtI15w4/6DHBkZHpiy/l7azIaT/34vNAezNjog6GA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=q6qCDMIYTm3cMwHKiEiq6CAejrBM7FRdApZ/iwaqXWQ=;
 b=iSW9pI96hQwnBo7CWpE4CLW65NC4JJxxRzy37E71RZdxNC++fO9VHigcmvgRnmoisu6VTqewwYKlwZWbAmXe+5J9xe7G+63+rLjLDay/CCcxwZeNgpw0TKwNJq4N7eOVQS1swU0CKQiQ2HsR/AK7Dp4H3wxs3MdIJNbhhuOWuacAzhRazZAX1iQuhNxVKbrrlsa14plRi56q44WuCyNPs03ZrJHmv3nSO+OzHLqT4YecpbvyZUCzsWEjTjFaCOJYgyxF+4gpS56eTLppAszUaR0ln5PjF0VD1bxCnTMkGbhZYlYG0mhBqx/FhXDltE3ZtNJk8E59uvY9pwWf5vp4xA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=q6qCDMIYTm3cMwHKiEiq6CAejrBM7FRdApZ/iwaqXWQ=;
 b=InhXtfB5GogcSsR7m22b8A35ESbcJi/4libvchMVUOcT1hrBFhc4kohxfmDg39odJK9wFXuZuFrbkqPE35uQvJyfQ7um3YkIHDZLsVxs7PsyT4qZ+AI/3lr9cojF06n4C3RKOG3xiIZ8Vv/JUUl1rtT9rqLn6MO5az5DDTizQmZ6O/8IqlSAVscbU2YLf93s165d3yZjJxA0zpgMCa8W/PcTHemYi8QNFrm5jsCYeU5E+lMCk/Ub25o54oftI8MVBiHit6UOkuaWEvQ9eMpxUmNwvl7j7a5obCZ91OQGcyPgJ7g11qtkGC1wWe9P0IiljUCJhNZYkE6QttZgGJcagA==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by CYXPR12MB9339.namprd12.prod.outlook.com (2603:10b6:930:d5::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 01:12:53 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 01:12:53 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sun, 29 Nov 2026 20:12:51 -0500
Message-Id: <DN85A41FKP03.1UDYJT9B5NA7Z@nvidia.com>
Subject: Re: [PATCH] mm/mempolicy: remove unused mm argument in
 lookup_node()
Cc: <linux-mm@kvack.org>, "Hongfu Li" <lihongfu@kylinos.cn>
To: "Hongfu Li" <hongfu.li@linux.dev>, "David Hildenbrand"
 <david@kernel.org>, "Gregory Price" <gourry@gourry.net>, "Joshua Hahn"
 <joshua.hahnjy@gmail.com>, "Rakie Kim" <rakie.kim@sk.com>, "Ying Huang"
 <ying.huang@linux.alibaba.com>, "Andrew Morton" <akpm@linux-foundation.org>
From: "Zi Yan" <ziy@nvidia.com>
X-Mailer: aerc 0.22.0
References: <20261127-for-mempolicy-arg-v1-1-525295a1b31a@kylinos.cn>
In-Reply-To: <20261127-for-mempolicy-arg-v1-1-525295a1b31a@kylinos.cn>
X-ClientProxiedBy: YQBPR0101CA0202.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:67::24) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|CYXPR12MB9339:EE_
X-MS-Office365-Filtering-Correlation-Id: 7ebff8e3-4b8c-46ec-9029-08df4e7f0efb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|18002099003|22082099003|10067099003|11063799006|56012099006|261102123227099003|261026121527099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	f6GvROu69t214afr2FWNI7yhXzUNSEFc3443xIKpTNMd7lNkgr3UhY9AGSIHMh/QyFbJOK3tZFy6B7YQMvviOF1IV7BnVt4bxmUz9BXSpU3awl+UpVINc2Ktucc1vTdTbReukojKIf04gyzawV+0V5reQvJ6NhavCl+akOsEcfAYDjPK/BuYS2lfgY4CNQT3kj3vj3NPfDbaWZFMBq0e3gc4tCZi7lvcH7ERbvWZzYIO7wTH2s5c0GsHuDZPa0ighFr/D4a3toWqs38mbFNTwLQYdsD7EH3v4FB+wtg7F+Q8eb0pKQQbRwuNXl1BHXaoM4eI9zU04ALicjaN19Un4vOKRMtUXWrUuk/K0SvbpBcg97qokHaIeEFrceqxb+9ZHg9tTytWEcFRRgzjlRA3lDLML8TyGTI8Euu8S8ld/lYLqY6tMQ3lLU2Pno6T+cOW+VUwbT0orxejNtRBW4mrgBL93u660scDDQH3XtNZfn0cFx0NUF/0nrwzLxW32v9mJa4Qkn2jWTyTNgjLJA4HgWeKRME4RIro2pyoWQgVC80kChGLfoHLHAL2YCi1Jg0wT/fBR31gzxhEPoTwa5/Ov75lcpORr6BEgz9zSnwSt0U4fjHzoBz2QYiIF9czllG4XOFnnNYIdIK44QjvKa5AhgJDi+OieXmb1Pj82Yw173E=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(10067099003)(11063799006)(56012099006)(261102123227099003)(261026121527099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VnNuRm9selc4aWJITzhjc0RZdThHM20yS0JRaFp2ak42VGZHSytqaXMvRVYy?=
 =?utf-8?B?U3p3bENQQUQ0bHoyRU03L0FRc3Y5SGJZVlJROVEwdFJYSHBSZllZaEFncEgr?=
 =?utf-8?B?M1pKQU1IU21rb2xQbWFXNHJvQitIREluOFdjaEVDNThQZW8vSUNXWUd0aldr?=
 =?utf-8?B?a0tqSWdRQTFUMjd4Rml2ajdkMDRqUzdaeFlqY2JaL05hMXZPckMvb09JSWww?=
 =?utf-8?B?SnlxcWZ6eFRxMmxVNlRBMmIraXNkMllyTjVIRmZkSVpnRnhMTVNJbWo0RlZF?=
 =?utf-8?B?TnZ4V1hUQU5mN2JqRXNVMEVVbzljYjdmSzZOY0JHMHJBV2t1YzlNeFJhZWVY?=
 =?utf-8?B?eCs1czgya2FPOHZIRUpXdWF4RnI2NmQwOCsrcTlTRWxVRTFSZHNKb2ZrTWJi?=
 =?utf-8?B?a25ERk9kaTdvM3hETWpiUjlwbVMxRUNiSHgzZjI2R083Tkt0NzI4SlNwTC90?=
 =?utf-8?B?WTI2TXN0M0xycUVKU2YxcktYS3lKaEtCZWJEMmhybWFNOEZ4N2lTdFVGWUJD?=
 =?utf-8?B?VW4xd2QxcnhvSW05azZEK2g0c2hITExteHhvTUhqSTRMNmhXSlRqQzIrRzdi?=
 =?utf-8?B?OFhEbEJyK3c2YloyUnhQcVZwUWJKbVN5U0lrMWUyeElNdEZaNVV4Q3VpcnVK?=
 =?utf-8?B?RGFTQnJTRGd2NE9VZTYzSFJXTmM0QjhpMjNJTmVST2FEYmVRN2VRWkJ5dGZR?=
 =?utf-8?B?RkplVkdqS29DWUwyb0xWT01aL0szaUgwZFdZNmw2bFRzRlBnWm1IQnlTdUtQ?=
 =?utf-8?B?SWUyNDBxdVRiQ3J4OFBKQVlkL1ZjSDlYc1VVcW5zUDV2VmxDWnZpaDdHTVB5?=
 =?utf-8?B?ZEduNkNWaFhWZXhQb25FS0dQc1NOTFJ4eTIrbXRJWEJRc1lIaHVyYXdFaTNF?=
 =?utf-8?B?dlR1akcrWng5eHpBd0k5M1htV28yZ1hhUzhhWW1ETWdvcHpOU3BCb09Obkcv?=
 =?utf-8?B?S2d5SVJ1ekhXMXg2cHlmSlNBVzB5UUF0QmlSU0dnZ09LMmdYZERqc1NMZUds?=
 =?utf-8?B?SnFYZyszVU9hMjVCcXRGMERlTnlkNU45SlNOOE9nYWJ2dHpudmxhVnBsYSt5?=
 =?utf-8?B?cXl6a2x1RFZwemlHN3FtcnBPM2VwUjBsMzJpeTVKbFFxaVI2QVBtTmtzcU5k?=
 =?utf-8?B?VEVVRzQ3UWIvVXdFTUtJOEJrWDdaaFZxNXBCcHVEcnpkeUQ3Z0J6SThScWwx?=
 =?utf-8?B?dTQzSnl6QTZtSWt6cHNnNTJCS0EwWU05ZjVicUhERVFKSENBajhDZzd5QXg0?=
 =?utf-8?B?OGJYelJUWFNyRU9IdFppN2RkVC9kQU9uTWNnT1JsUUNPNVQyS0VmVUY5Mlp6?=
 =?utf-8?B?R25jZ1lMMUlNcGMwU0N2Y2p1UkhDYmNQdEN1dUwwNGxCeXJJRnIxajlvQkdh?=
 =?utf-8?B?S2ViQUkvckpvNmlKYy9nZ2kySU0zQVNWQ052U0UxT0J2ZC9SM3lpY05KMGZw?=
 =?utf-8?B?bTBpQXdSVDJkaEJJVVlqcWxmcFF6TGVobzRIRXNrWHZkMUhyL3QxS2FQMHZ6?=
 =?utf-8?B?WjU2bUhWajY2elJzUFg1NHgrMlBWNklPdU9yaEd5dVM4NFhoTTRaS1gxSk1Q?=
 =?utf-8?B?LzR3QTNuYjFiRjhPaUpqeUcvWXpmOEg2RFJQejRkV0VvR2RUTDBYOVR0dFQw?=
 =?utf-8?B?cFRDU0cvMVFQeFB6eTVEZVJTVGJrLzcwdVVIalF1TWh2ellKaGdnUkZaSDZU?=
 =?utf-8?B?WjFwbytQWmlLYVVpM3QwSHUvcm1RYnlzdS9zRTExd1psY1Z5Z1JTMzhpT0pW?=
 =?utf-8?B?U1M5YW9MTUp4SS8rbWN3OTZPOGN6ZUlSd0duK1VYaTIzN2Z4VWlzNUQxUjU0?=
 =?utf-8?B?UnJmNXZXSlpPUGhabzhLLy93UGY1NG1naEtLSUI5U1pzR2tzT21zN3NRWVMy?=
 =?utf-8?B?S3Y1T1lIWis5MCtCNm8vQ1dsZkF5Ni9iK3UwREtaSWkzajM3VGMvSHgvblBY?=
 =?utf-8?B?MzBzVjNCeWM0alI0dXAxWHZTWk1XejlKQXlQdnNpRk05V1lLaVNTYUtkTGhI?=
 =?utf-8?B?aXQ0QWZsSUVNdFNNSzVZMUJLWStDZ3hjak1HM3hiUHk3blFoY0FCK1d2R3FK?=
 =?utf-8?B?TjlWeVFrdGNVOURreDVMWStKc2FIUTROd3hBZHN3b01TWjROUndlOEQzRnRN?=
 =?utf-8?B?ckw1Wk1BSGVNVU04dEh2UHJyMGE4MDNZbjd1bXlteFFneWNLZFgrMnZMQjJt?=
 =?utf-8?B?ZmRxUThJWGZMdzJZb0IwbEl2V2Z5VCtkdkNQNWN4N1RtRkl6LytGam5uejdV?=
 =?utf-8?B?N1Zqck9qU1hYRkRVdm10czBybHV1Nm1VcVBESEZVUWQ2ZVZ4V3kzWGJGbVhr?=
 =?utf-8?Q?VfDqxu2aDHJ3BU0lY6?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7ebff8e3-4b8c-46ec-9029-08df4e7f0efb
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 01:12:53.0666
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BXfuj/mu4C90cB0rRy4QulZuDuE3BMAT9/bfck1T4uqyyU+MeWOFL3VOnxAxrY9X
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYXPR12MB9339
X-Rspamd-Queue-Id: 7AB32C0003
X-Stat-Signature: ed8xw8tj87u3ofdu1mtbbqxihkdf3fep
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam04
X-HE-Tag: 1796001177-760422
X-HE-Meta: U2FsdGVkX1/XaklyD6xX7G+d8iE/ZADDXa8mlEy6DhSHzgnKQRsObWMi1TvnFHJuASguCpyhdwN84hCQx7biTc42Nsujvlv5KzeHW45m6zyojyqP/ZW6c1BawoChkIHS/BA+13mXr/TaB+IhupeZZ4IoHrkL3LG7HeMOeMMzcVnoqstD3NRrnBDJB+6ETOqNEGDzS+CIZB0PW7XEmob0gqp9M13IJCLNSdfUc4FLvK5DOztGcv8zX5Dz52hEvei3RyMW31zl7W0oxG3CiDznaGhUszI4VxbUn0zvQnCy89HSBskM+Oi3KFR82VXY4sSLW1n1jAxEhTyoneaAQFdS+LmkUcs600VjYT+sYWxkGYHvDQUgKAJuT4Z7/rz9DTAK3Ip8SiySVlkSxr3/tXrBKw6Z4nOxuoap2DYocxLb/lHJDgQyVvI650kQJU0JTDkJ8cbzOC1qAxCoNniciltQ8BjMQbBPE9gfarCYhsGCgVFmVNpyEGnB3u8dTJFPxra4vMKh6jD3bn3yxBO21OZsWDUwdW/C7Yt6ydMMGVZ2IkKEzibbANg6IX4RUet+6bSLcp+GTyv5qH/dODAvqlaONu79Qi/8l/8WY7bVYypNUSBI70eGAhoKCl/e47dcssd3zoPIYrpdsK6IoIrzsJG2lByl2hAEkxhge7KRURUppx/T7akkYRlahSVinTcgq+yvMso3Ns71aQ2gJhVltEomyAFLFyfBqJC9+2hSeYRZO9SIiDLrlyt2aYsY+wJXczE2yaPVv7Tk9/O2kNUN4n9nChUK9dJcNeTEl4AWxYjFv9HT3PKahF0DEV7xAFTmK6jnQvz1d/evQDipwwXF1J5Njuhs/e9U3BkS8UKqU02JwYwVdWViwFKtvrpb8sYhmcoessk7v8XpQXW8SGZ3SYaDX504pDdBV3vKhsFsGWCcLTSSekWHw9zv1/Mykv+Is9WA9F/8Ew2r98Cc/CGBBVX
 jALXfOJB
 lbKA+nVppYkH1ZvTkjWQl/Vu+YqAl2F/eDUTLtbNGRzSmv995qOZ7TfgoaXoL1JzgA7dLBnYSG56rd6KlK0hozYb5VsgUVcpo31ShE140mD2GR2triuUaDi2SQdFTTla9HLJYWnMXIcyitfQVRL76YH4vAMeaXCJXgtYCwSA9XZQttLqcu4Wh2dE98EPxlSVCflIJCdA2PoNU/hwpYRqNNmabJ8UmSTIHIRGyBPIsFuBAUoWVb0X9m6uLsw8PGcjBUYo2j5fwdbw+RQvs8XFI73lOy9azm/Bb8lwkMeaqgRD3Rm4nQq4Ei+5qU8lYlGFCZvgWavVPB6b9M+9DjvCa5TmcsA5v0Cfuc+n51g5RR2kY3GuSssjUNoAFSfYtF7VA/uygf2dC2JVE/nv1Zm2jaC/r74HeO/E8swJjaoUUprXhe4L9xux2yarXa6A4S3/i/LKZTXd1IQYOnnOORO/keeS3YCEX+Hm+zxN5w1RNpSN+fNeVPRrrFd3Cx+NK2AfdM4Tr8lqVUyd12cpjLwe00LdCOAxbXvMQvGYlHAwp6pzfnmp3Q1jWwbXKNyTimfM6FvkiWM3xnPw0Z++qawerzvPpytsSG/umRzXw4AfdDfuQkde3t4SN+lZbJv/lij6K1T7KociIf1zz5r6bci7jiR81xmunPiYalJFoJWprNr/SYfzWN/99N575WHj+8c2YhV7/Q/FxQx/FqBca4mTMEWruhbflP4mmoHnSY9JeYzFvBuxljCHDT+owRs8UGkYeR+yNO+h4hEVrL2RLZ6h+KBcElP1gMVNaTWROLbwq4cysSNZ8uJaphfslYp9aRM27YvUg6vKA3H3nnXmbBY1Mp8YqLw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri Nov 27, 2026 at 5:35 AM EST, Hongfu Li wrote:
> From: Hongfu Li <lihongfu@kylinos.cn>
>
> The mm argument of lookup_node() has been unused since commit
> f728b9c48d56 ("mm: change lookup_node() to use get_user_pages_fast()"),
> which replaced get_user_pages_locked() with get_user_pages_fast() and
> dropped the mmap_read_unlock(mm) that was the only user of the argument.
>
> Drop the parameter and update the call site in do_get_mempolicy().
> No functional change.
>
> Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>
> ---
>  mm/mempolicy.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
LGTM.

Reviewed-by: Zi Yan <ziy@nvidia.com>


--=20
Best Regards,
Yan, Zi


