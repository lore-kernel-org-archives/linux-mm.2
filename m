Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5AA42606A33E
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 17:34:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ONvZmHe/
Received: by kanga.kvack.org (Postfix)
	id 730C56B00EF; Mon,  7 Dec 2026 12:34:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6E1A66B05B2; Mon,  7 Dec 2026 12:34:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5A9FB6B05BA; Mon,  7 Dec 2026 12:34:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id DCDD46B00EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 12:34:35 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 86673C0250
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:34:35 +0000 (UTC)
X-FDA: 85517886510.09.E8C622D
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012011.outbound.protection.outlook.com [40.93.195.11])
	by imf26.hostedemail.com (Postfix) with ESMTP id 86A39140006
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:34:32 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b="ONvZmHe/";
	spf=pass (imf26.hostedemail.com: domain of ziy@nvidia.com designates 40.93.195.11 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796664872;
	b=hKqvygbdVeDvSUY9a9m2wyTvVWoXsn15J0LQPVbav0ipLInRgwMK5mpbagcUn7uYhdjrNK
	LWVBmtIUxL1RF4pyrlsRw7rOoh6CWttmJ/EKZRSMw9j12aiyMmehfvrTY1wzXysKlbMQiT
	5tAW2iN5/T7qErpkqNK9E8qDLyqCQik=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796664872;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=b+zDHfYu2SNWvNvAebPXo5ZgukSLlquHe9/QKnljKJU=;
	b=lqezVHpBNqYAutRuPAWLb5rxBLvlWXSD8+SWKhtBgfbrW9Y26iozZjYgUB5WYrMFN5CRr9
	MsWSjQtfCBlxqNIoVdbIzIcKYsJcoIW4sdcNKEmUc+FL8JCKPnBbvsYi2L0yyiJeeFcEny
	Z7FedhcCJa4KppWe/4H2Q5KDgpcrwGA=
ARC-Authentication-Results: i=2;
	imf26.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b="ONvZmHe/";
	spf=pass (imf26.hostedemail.com: domain of ziy@nvidia.com designates 40.93.195.11 as permitted sender) smtp.mailfrom=ziy@nvidia.com;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wqHy7xDn4BcOK/opoi4qLJRBZC32gVP6kl5mPBnXtUbGz9PZZ48bqkZ3804GYKxo14IeuGzzdkyWDckWJuNmAFt5nz90M8G289O8pY11vuGIgw+2IQCSYysrIwjn+03rCFBFYrXrcdrjaS4sOg5IGaukKeBm5cmcNFciJHk/SRmwQyIPLZGRV/KbzEKAEWyHq3QqwvrhgBjU9P2dHGoUO4coA9dVvNTU15g00vOyc+iLZsqWkoQ9pdgXwabrxaRojc0eGCosfKdVIpFOGzefx73MRBtjwpleR4u+ddrnDVaiTWTQBGFaPDcGmfPTt6N/TOqXGfQUjEwVAyUuNf9hSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=b+zDHfYu2SNWvNvAebPXo5ZgukSLlquHe9/QKnljKJU=;
 b=ZzA0NcnwCAMwoJbTIPsWS97hgpBk0/vzNLcO4IHyrsBTRUUlFTiSu4rdFJ8lXpC6Bf8CnfzJiHZNIhdgBOQtKWjxcXhrSsBcg6xuzl7+v9EauNw6UiC21XwhKS2Qw4AIvB7yoebxhwbO8rBq6ep1WFo2NRIFZcr4fwQxCOYAl8Zp3PClFQ/K5JYb+1Ume9ONxgYXJwiA78VQkrLmb2cFkAHbNDIVVoXfBcijr49zImC6y6Oz7DK9hPuZ1fqVqX6yzoQUA2SgjMqcZBDfT/RPaXCMQnmUsohD5IIci8niePqMFoS5OZ3nG6itvXnoa6zy2ozBoVzeC87DH4qc0Y8UFQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=b+zDHfYu2SNWvNvAebPXo5ZgukSLlquHe9/QKnljKJU=;
 b=ONvZmHe/VNGFv6BJMEDnAgY5B+Mo2BK+LcYHQI6mTgduPIgO8PxqnYtod9MaVcE1asaqYNeL5TNEBwgHOSFQJ2b6VI12sHAX3z9zN/xTAWwkvNvViUve9qdOFQOW0DSdaIq5/PiSvTQRuEG/A5CPKJhBXA7bycghKX0QQ+dmUhPOeIfVVssKWWpfJ0PbJrtFriUltVD/lCTe167NzWU6u4UZ9CHeSv8rb1+RRyTOWs0KoEsgYOTQkBKqk9N6QwM671qfAq/KlUssUpst9wUYP0kZpq/05XF+8TUUwIzImTq1J0Djb7PNauZCTHGF5suK0PYXZWa8RKaUII0L70pPAw==
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by DS2PR12MB9709.namprd12.prod.outlook.com (2603:10b6:8:276::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 17:34:20 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 17:34:17 +0000
From: Zi Yan <ziy@nvidia.com>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: Qiliang Yuan <qiliang.yuan@linux.dev>,
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Juri Lelli <juri.lelli@redhat.com>,
 Vincent Guittot <vincent.guittot@linaro.org>, Mel Gorman <mgorman@suse.de>,
 K Prateek Nayak <kprateek.nayak@amd.com>,
 David Hildenbrand <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Dietmar Eggemann <dietmar.eggemann@arm.com>,
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,
 Valentin Schneider <vschneid@redhat.com>,
 Ying Huang <ying.huang@linux.alibaba.com>,
 Kefeng Wang <wangkefeng.wang@huawei.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/8] sched/numa: Placement signal for memory that NUMA
 balancing cannot migrate
Date: Mon, 07 Dec 2026 12:34:14 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <CE04EB11-F03F-4C45-A5BC-F6950AD2B9C0@nvidia.com>
In-Reply-To: <179666043235.2841792.13416252302668729373.b4-reply@b4>
References: <20261206-feat-numab-series-v1-0-2af21ad24718@linux.dev>
 <314B1CAB-97D6-4783-87A4-2069EC03A0D3@nvidia.com>
 <179666043235.2841792.13416252302668729373.b4-reply@b4>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-MS-Reactions: disallow
X-ClientProxiedBy: BN9PR03CA0257.namprd03.prod.outlook.com
 (2603:10b6:408:ff::22) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|DS2PR12MB9709:EE_
X-MS-Office365-Filtering-Correlation-Id: 8c21ee9a-461b-41ea-a256-08df5488515c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|11063799006|4143699003|10067099003|22082099003|18002099003|261028144727099003|56012099006|261102123227099003|261026121527099003|261022105027099003|261026140227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	FYuE56cXxhqU/PR9Z2V29IlSTWN9f3B+P7kF9UvTojcKX99nTvs2qVydlm2lXfreNKafldc6kusquH94tXmQmKiFTpUpETdu7ZJOb/4LohL6JGmYhUbCtB8rGqVvycFuZaSVpqvDdUFBmyp4Vh5JMI60M9EGmcU8I4h+DYnxVNFcmqAa9QGWTSDJfrhcDpjJxkNIF2+dprJUv5AftM7bHD2tUhqn0hDJhSxvDLcqdsMXvOUsOqqyAGKHDe+c465sT4Dxr9ifHyTCEaGWwk/Z9GJ+bJvArqZhQMVcTNQLhxHNulskLgbOD1k7Dl6e6os/RwHocBgIbz6UBFzN0Ln7bK1Ecw7QXSVTnELNeB4/mJvy2ZQF4xlxY0XWj44pfWT6Fgup5pVOiZOxz8Q905xXuRpE8OgCAQItgzw10J4/iTZC/bkbEgq73lbFAJO0ydQLTDLJdmYx2o3cxcibyFIcfhdGZLyFQ3VAfGohLiqelu5+bP81hneN6EEcyCmcU6lK6OzguAbABohBv6kpamy0sH7Ncma7zFRxsaMx6Vl8DjujShLFTrwtORR4GFdFtqUH6iOunyJDMpzLYfIUXP4lSI/qCH6EHRz47Lmfjl0fZSC0rVK4qelSyich9cOoaTdLEMCVP3No0MoguYUDz2gHz2+oRcypMj/+l1VSs7GH5Ik=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(11063799006)(4143699003)(10067099003)(22082099003)(18002099003)(261028144727099003)(56012099006)(261102123227099003)(261026121527099003)(261022105027099003)(261026140227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZE92a0w2bUp3U2tkdndzbThTZ2x5S3RySkpHVVJwWE5KYUVMbkY0YVNPWVhV?=
 =?utf-8?B?RE5CdnNMNHVaVzYrQ1dvSk1ERjluenNvaFc0a0VsT01wZDJSMUkxVUZNc0JV?=
 =?utf-8?B?KzZ4RE82TVRqUG9EVDFsOURkd0hVUGdXUDZOTGg1WDY5MXlmeVJzdG9ZZUhn?=
 =?utf-8?B?WENvN2wwTFZkRE1SeW9jcTB2TG9JZ0RqcFpURnYxWVY4cGoydmtRbjZpUm16?=
 =?utf-8?B?OUtSREp3L0JBSHNuL1lubmI4elN2Skw4eW9WQ3dWZEE4U3FWNFc4cnkzYm9j?=
 =?utf-8?B?K1ExVDhGZ3pXVys0cCtha0lEY2llbE5zNU1pdnRMbUZkWCtqK0F4MWZhdEdI?=
 =?utf-8?B?U2Jtby9ORStDK2xmREpZWHZjYjAxdTdVWS9lYkY1bmhiczNHOXhiUnYzUHFn?=
 =?utf-8?B?Z3RHekZwUXZyNzNkcjV3L0xHd1BlYThGc05FS3FpOXhOZjZybkc1aWptbCtE?=
 =?utf-8?B?WS9RNllQeHA0K3FxTFl6MUtJWHVmYTl3dldLUVNRdWJaaWg5MDJzRTZmVDV2?=
 =?utf-8?B?bldFeFBTZ0pwa1FhczMxTnY4SWdMM2VER29yZndPaTYyMEt6SklSbHNuend5?=
 =?utf-8?B?dVJoKysrYnhVY2loK2Q3bG5CbUNNZGlXNlgrMWhEaG9md1FJUVBSNlAwbERX?=
 =?utf-8?B?S0Y5UGI4UytPMHFuVkxONGh1Wjdya1JjYUx3T0MvQk9HV0RRTkkvMFNpMDhB?=
 =?utf-8?B?cEhtbS9vYUtsek9TS3JOSjNHeS8yWlExMkhVb2VLYnV2WldEbUE3ZXZuZXpm?=
 =?utf-8?B?S2MvZFZ1WnNpSmNsSkZ3cW16cnNweVVNYmE1VUNIQ2c4di9wOUFyckRmVWZN?=
 =?utf-8?B?M012TWEzSGpsSmwzc0M5d1lQQlBkN09xeGpaU0xVY0pHYlBPMnlZZ3dJakVE?=
 =?utf-8?B?ODdtcFpjcnUvY2gyd01ndkZUcFpGYk5NL09PbEs1OWxqUUluNUNrbWF4a0Vl?=
 =?utf-8?B?VmRMSFZnRmtHMjJ5T0RBOEg5R1lUc0o2S0FrOVVJZFhqOXJueEk1a08rbXU0?=
 =?utf-8?B?T2JNY1U3b1lYSzhKR3R4L1ZuN3J1Zkp2eUpaQmE3ZnRJa2JrTGI3QWtrT1hw?=
 =?utf-8?B?ZnNPc2toMy9udEVTU3E4QWJpMkZmbXgrN1lOcWg1OThJanNFckRkVFNSTG42?=
 =?utf-8?B?SU1TVDlGTVFDcWo4cHE0d1M1V3NNa3g2TUl2dmV1YndEVWUwbWtJRk85QlA3?=
 =?utf-8?B?SDBscFBNZkNIYVlsc0lxL3NWVFNaWTFIbUduN3dIN051UisyYUw0OWRxc3RK?=
 =?utf-8?B?ekZpTEhkVFp1a2lmalNwZ2NkdXVqODNpeDRGZUcxRi8rMnlkcGtBcTJHWSt2?=
 =?utf-8?B?YmdQWHl0NkxEMzRYb2dLOVNPd2QyTGk4bTVWbXdVYS9PbGJXa1ovbzZQb3lQ?=
 =?utf-8?B?Tit6ZVZyWkZwRUx4aTNRbTUvSWV0eTVWUTRVVGdtd0FOclRCUit4UE9mMjJq?=
 =?utf-8?B?NzZ2LzlWRzRGVmlRd0VCWnYzYWY4alk5UXdqNXEwcEpmL2ZoNUM3OTVsWDRh?=
 =?utf-8?B?aDVYRDR3UEIvMUdRZVc4UXRLV1FpMlNOZ0NPc2pxbmZLeGRqZkNycEZhZG9V?=
 =?utf-8?B?d3F1SW1zS3JyNUJ5Tm9zckJmZ0lpK2RNTGRmU0RZTWNUaHMyUi83dmk4R0pK?=
 =?utf-8?B?di8rcEtCYWFPZ0JqKy9kenBvcnk3WU9iUWhyR1JPa25nTE9mSGphSlpwS1l1?=
 =?utf-8?B?bUFEQlA5ZWYzb1BTU1BDK1ROU2dzaVBGcjFXdWpxMzZHSXVCMUw1ZXhNY1VH?=
 =?utf-8?B?bi94ejREUnNaaVBjVmh6d2RjNmRMMytrZDZlU0dJQ1g4Z1Qvem1qU21WYmlq?=
 =?utf-8?B?NjBxMlFocU5MUVMyOXdkOVMxZUtlemNBbHVkbVhsL0pDcHo3UjhuZUJTQmVu?=
 =?utf-8?B?YkpyaHN4WUpjZWRjUmFNMDJxblI0Y1RpUVYySldFeWtmVVBqdExiRTcxa2NZ?=
 =?utf-8?B?cUthZlNKeXpvZktBM0MxK0tzMmVZWDRvS1JIMDhHYW1pSTlJUUVsaE8zcE4y?=
 =?utf-8?B?QUNZdmoydmJNWThGdXRSM01aNlRYeDZpcys5VGVleVNuK2l5WXhPUmZkWXE3?=
 =?utf-8?B?Ym12N2JMdkxVZkozRUJ4OTRoVW9hcVVtQUg2OFErR1dXa0daTHRRUHBRT0lH?=
 =?utf-8?B?YTZMbVU2bjRiR0JBbjNCRWJYZnZtVE9jekJrZVV3cVpjSEtNRFJCTGFvTnBr?=
 =?utf-8?B?RlNaK3BWOStoSFM4eS9lYWNidk9QQzNBS29WMXRSc3dpTkQ4aFBkeEVCMVYw?=
 =?utf-8?B?em1lajBLWUk0WkJPS2dwVnB1c2hyUXlsWCtBZFY4cnBEUzNSM01zMGszYmhM?=
 =?utf-8?Q?YQ3jtFFFSqwdDzAYx1?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8c21ee9a-461b-41ea-a256-08df5488515c
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 17:34:16.9608
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: msPmJBMruvLa08jGvDoVb1ljfMPiFvWCTVViqzzj4U1Y6cFJkbnnljptRGVgmxbP
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR12MB9709
X-Stat-Signature: 9tkki9wre38pac951dpgaroner384cz7
X-Rspam-User:
X-Rspamd-Queue-Id: 86A39140006
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796664872-359288
X-HE-Meta: U2FsdGVkX19E0s1qNsB6rD4ls7WpIN3q+RfR7bM/W4Kbom+8Zgw+DlzKAebBFb/RdwYNO3+3vAx45LhcMFOLbz39FcwwOTGcmDrHuRTbkyJocT4VYGKnPSbfEZVzxeQMm27YE3wkoPmsjOPjI2BGnh9ulNQ3ldO+9B6lXboldyltOzt7/XAhAby6OkNACMTP+Oq7gylJYmMhI7uVenLVZi0XFllKNH64JcORodGrcu08J6pAQeE1Qe+pffq2pCP7IC2KfZZML1jES5rNd6WiIHUcFnC6qYqJWorXDncMD03h/oOj7wng8o77pOBh+HHcFL8n8ND9zMuR07+cRpjuu8E6AuIkajEY1Bgr3CsU0IlpfP2PDCa+1lU6P9YuhGRcBDXHjREkMlxqUVcQoymIwiMTVXK17ZixMZoDkQ1HM6+b/r8+VCsEKLRy5ZT4v59sLzzK88Sh3HbhOB9qcFpS4eX4Fd5fuo9ydGXETAVpoiZoRtsSHRmQlUtC92DaE2bh2AnGIjeZOuy84VKQAePcInNa5GIdZ0sevRysepCYflHcbHudRi+jOH9YKd4XhRLJ2gyf2biWGVmmvS1nbvnGgxykBwqFh+rXsUOaj29HjfAbohjrjN7PHNWS9tY3iXGxjXe31cA/Y6sPhVRe0A68Y2qoab7VdmTbwVsTZg3E5PFIkIC3QVSJ1q9NHgJrvlaUSPa8+9NKe/nSlg27OWB7Ma2pZroRAJFFNkPrR3Ewhqdk+iCToiYFTRnhr+g49HJY2Xu+emhlHR2Pkx0LpS/eYfTnrT2VI6gK2IozAoVi6cqM/0Iaq8C2TaUxfz8ZltTjate6BV6tBGoq2dIF4gmemtvoOC0rJWBsPn7jWVQaFmgWCSKGTd7i9l87qxslbO+ryUbsAkuCscTYZ530cnv3zb5u3XGv9N1SFRm4+pqihkEILyGCtAN6rR7l0E5/fQcFEdxLSgbNjmrdcu+aSry
 2BwbqBIJ
 roG9kb5ALhx7nEwKroZxsPJE4iLcCgMWk6JOVNkqPvvevTqBOB9Iluxe/EwW8OCQAQTBfgmBQYbJ/52bMeoN+G/kjuEH6zNfz3Ao7ScM7OONO4e1nLlv/P5pSkFnwBxOoaRtXwN4MN88+N2HU4u8ZaKyyDwdXjfQXK0S1Ma1qEHFqxJifkg5EhEyCf+xPgbEVM9RgS9mG4h/0isuFxXcpNgAe80XkOslAsG32VM97AHuyh2AjkX7Xb5iRsve2rxdZmC2ARyht02Tz+He35jawIoO0lij+9ca/kRd1OqcuN726i7iHANkgC9+uD+j+AnqSdqyC8VNYVhRiiMnYJY+cOp+veHy9HucZu1N3uxveWnkwX+jkC9FsrI9gFew8FLwbDE8xF/SVesyeTkTwZBrGj2J6IHSeAPnQ+24eGU077mAuHSh7nQy/4Imtfe8zvJB4fO8RBSzJJX8UZvVRKn0fjhngUPDROnwMpWp2vJ422RH+mVZi+4Vkd4HBGfR6b+PJabTbsLzPAbhoQl6LDiZde2GoEhKUXaOwdezi0OBIeIhgT+yQPTejIslPdzlkEsTZpPtzBlJrcXYuYrVcommdatQUxQLFDXiptUlRBC0lgftn1M/JkPQLNxWsQE5IP5Xx9Kkb5yJ2TWgylbunckBQTU2zWCXwwcGaD30BWH6vd1uIEirWub3hKowjp3eE+75Ntd0wXUCbT/kG6tMAOhZ/RGyJgDrex+sKw9Ji
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 7 Dec 2026, at 11:20, Gregory Price (Meta) wrote:

> On 2026-12-07 10:13 -0500, Zi Yan wrote:
>> On 6 Dec 2026, at 6:38, Qiliang Yuan wrote:
>>> hit memory that cannot move, and keep such tasks inside the lowest NUMA
>>> domain around their preferred node, in NUMA placement and in load
>>> balancing alike; within that domain they are still spread as usual.
>>> Patch 8 shares the samples between the threads of a process, so that all
>>> of them get the signal and the protection, not only the one that ran the
>>> scan.
>>>
>>
>> It is unclear to me how these “counted as faults” accesses can guide NUMA
>> placement. It sounds to me that these accesses are used to identify
>> tasks for your NUMA placement policy. Basically, you are trying to
>> 1) identify which tasks are accessing DMA pinned memory, and
>> 2) place these tasks based on their preferred node. Am I getting it right?
>>
>
> My read of this is that since these pages are ignored, the preferred
> node becomes the default placement for the task.  If these pages had
> incurred faults, it would have migrated the tasks because the accesses
> are highly concentrated there.

OK, it matches my understanding.

>
> this seems... reasonable.  Though a lot of the sashiko feedback is
> essentially "this is a highly inefficient way of doing this", which
> a brief look at the code seems to reinforce.

Maybe we can relax commit 03aa8e4f2732 to still allow faults on these
DMA pinned memory and use the faults only for task placement.

Best Regards,
Yan, Zi

