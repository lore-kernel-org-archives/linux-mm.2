Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 238F6606A686
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 08:58:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=trbXXhgZ
Received: by kanga.kvack.org (Postfix)
	id 1211C6B05B1; Mon,  7 Dec 2026 03:58:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0F9186B05B2; Mon,  7 Dec 2026 03:58:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 00F426B05B8; Mon,  7 Dec 2026 03:58:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C17AE6B05B1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 03:58:57 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 41E65140849
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 08:58:57 +0000 (UTC)
X-FDA: 85516587114.06.77CB249
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011002.outbound.protection.outlook.com [52.101.57.2])
	by imf15.hostedemail.com (Postfix) with ESMTP id 1CB88A0012
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 08:58:53 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=trbXXhgZ;
	spf=pass (imf15.hostedemail.com: domain of bharata@amd.com designates 52.101.57.2 as permitted sender) smtp.mailfrom=bharata@amd.com;
	dmarc=pass (policy=quarantine) header.from=amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796633934;
	b=7DvkmB+i07j9RhtDtxG9tr6zLU2Ft+uw1PrhLdtC7mDtJRMeEz/ATF9gjnLaBG7pv87MgV
	e5qpSroGfXO2mATn+Ba6N7WOvbqNJtiiK3KGOPb1TVBvWm+7mvYpyFbrhoBKFU/NcsEY21
	53771LBgPl4BCQUtfvPER+Z0KEDrFqs=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796633934;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4M4go+Kkl7aLJVPPQylQVxGoDXzeQF83uC7cehBCVhg=;
	b=b/ORYTOCVI1TMmg/7RXxPAtJ4GE6WYWRrBCEfOFCqIrY2+WRAwdZ2gdB0RHgOJiJ7twS/t
	xK/3V0z67y2nhz3jqmzcibj+nHk1vRy/Sdr4mMe/5+uRUeBb7IJEGY2oDRVP+3QFfvYlQd
	KnfCMXryWpawy0x38lGFFreE5zFgJy0=
ARC-Authentication-Results: i=2;
	imf15.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=trbXXhgZ;
	spf=pass (imf15.hostedemail.com: domain of bharata@amd.com designates 52.101.57.2 as permitted sender) smtp.mailfrom=bharata@amd.com;
	dmarc=pass (policy=quarantine) header.from=amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Kpw5zH45TCjlsi4HPBbIqxvi0304W5wo8DrJQNAH3oClbHKv7XRYb2XRBob9/78e1Kl2ZuNbQ/KzxWgHSsnl8V6rhmMqzfdz6OfD6R1z3W0ENFmyETUsdPz2QSoWl+ibXjfsNXu6kyzKVw/aM6lz7vSIG9h307JDFAeTCkLLWWJ/rfJBnV1wiDod+f8ZESYknS/1saRqmDEbfY1awEYjHI9dQWUQ7EFPkqPGQH28pyitXIC0lwlURrtTWwnF7AbamFJWIPDI1kwYCF8b8WVfGHRQewChlV/ZY0jzeMCwQIkuo2qgcqBxqhpWQiZrABFBGf590tmDGjTAmoIuayBIFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4M4go+Kkl7aLJVPPQylQVxGoDXzeQF83uC7cehBCVhg=;
 b=BWQ3HvUbIbVjt4AfOInR0sZwq7bauEtH8/Dh3QSMw8sspU0JjoveFbf2N/5NzvCZTP7as7EotkBJm5wZnkGzSyflHHkQpTllE4ZkiH2y6w7E30bTsI5Zuz2aIJKMa130LQtfCDZmAtl7IfZPS7GBW+50c0o7jC6e8NPqFElzhehUYGX38hUpvr/Q4U6rwMhy/1vEZ4Fl4qyIIL+x5+ODZd+zhnbUCR0a4jgJT5XUoGS74ZAW5qWJdsz45r8Y9unVE8Kc7ET42Ov+sxfo3Z89nfmE51eJmUqncEv/e9u7sNzKQmXwBDtLiEEc8ncQFsIyaSA52kDXcoaH3wi67dztLQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=google.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4M4go+Kkl7aLJVPPQylQVxGoDXzeQF83uC7cehBCVhg=;
 b=trbXXhgZ8yjg3Kcfamgw0GBnkxBjO6b57aV32EULNg8w8ahuLIJEWXuPHr0eMtesoBmePQ8JcOIqeSjuczNInFKYPVtF24FIcCGGWkmgnK+bwV2PGPXyY+qizk5lhA6py+uPBlx41B729BMF4Xv5/7DXEJOkI6it/GfpQhQdlzE=
Received: from PH8PR07CA0008.namprd07.prod.outlook.com (2603:10b6:510:2cd::16)
 by CH2PR12MB4262.namprd12.prod.outlook.com (2603:10b6:610:af::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 08:58:50 +0000
Received: from SJ5PEPF000001F5.namprd05.prod.outlook.com
 (2603:10b6:510:2cd:cafe::b) by PH8PR07CA0008.outlook.office365.com
 (2603:10b6:510:2cd::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 08:58:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 SJ5PEPF000001F5.mail.protection.outlook.com (10.167.242.73) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 08:58:49 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 02:58:49 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 02:58:49 -0600
Received: from [192.168.0.152] (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 02:58:45 -0600
Message-ID: <7ef18f67-c805-44ad-adb8-aa95050160c1@amd.com>
Date: Mon, 7 Dec 2026 14:28:40 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [Linux Memory Hotness and Promotion] Notes from December 3, 2026
To: David Rientjes <rientjes@google.com>, Davidlohr Bueso <dave@stgolabs.net>,
	Fan Ni <nifan.cxl@gmail.com>, Frank van der Linden <fvdl@google.com>, Gregory
 Price <gourry@gourry.net>, Jonathan Cameron <jic23@kernel.org>, Joshua Hahn
	<joshua.hahnjy@gmail.com>, Raghavendra K T <rkodsara@amd.com>, SeongJae Park
	<sj@kernel.org>, Wei Xu <weixugc@google.com>, Xuezheng Chu
	<xuezhengchu@huawei.com>, Yiannis Nikolakopoulos <yiannis@zptcorp.com>, "Zi
 Yan" <ziy@nvidia.com>
CC: <linux-mm@kvack.org>
References: <d229982e-2d9e-6a05-daea-935c39ecb350@google.com>
Content-Language: en-US
From: Bharata B Rao <bharata@amd.com>
In-Reply-To: <d229982e-2d9e-6a05-daea-935c39ecb350@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001F5:EE_|CH2PR12MB4262:EE_
X-MS-Office365-Filtering-Correlation-Id: 3a6b1423-8c9f-45cf-0106-08df54404fa3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|82310400026|23010399003|376014|1800799024|36860700016|11063799006|261009223027099003|13003099007|921020|18002099003|22082099003|261028144727099003|10067099003|56012099006|261102123227099003|261021121427099003|261026140227099003|261026121527099003|261022075727099003|261022105027099003|261022113327099003;
X-Microsoft-Antispam-Message-Info:
	UjfibFrKT0Kv0H8oaLIKYBvmYRDmxJVolshI5D+leebYHdAu30H1nb1NuGbo+wqETCSSKQtZ062MPbOVGEdhiFr6lVas5jdutCpcUY5Iqb4KYhXh0cYnvRQ1aRH2eZECwb+1J1Sto4Dtdu4NakB/NYeW5gpWPb94u9jjVdrWaFLQoDW5k4d4YybK1X/9Qm5Xf8woRmbf0h+1RvVM+RbP77orsjsXngSEv8/Z2k1Eo+Pn/yp4eylw5O4r9UbQo4bdH2DbCyIklZoZ5miE9d98FvHgVrV8SP1DQRXzNlGkLVzUJj1Luo1aGjG0IZiVKpvoQsYcfLR18OyxU3gdJ796JD05bFjKdaV8FTQXEDmuqMoqOeWblmPXUzJ1+jiBbkv4tZVk6Vv7q4gCv5KLERwfMhIlYRaqQ5NFw+Au4c7uit4RKA33butaHXmRrUBMhxF7tmZ2Eg96jdwuzLjQjYy2OijuMm0zkCwDjz8D2Wx+QlFViJQhjTFutfZgv6SBe6bUQ4t4W56SlDaTC4vQddA2U7FJRDsD0quL/3yJyimsfdw2KO4V0qj9P3J30XdcuU5MOKGfsAoBYZ+/oeik18lqM4r6WLNnfR00JQF2g29qGcg75I29CQ4A/8k8X9X98bMszobeFP+lvSH+50FIQNsWc5YXsWdP9zk5W/3Bj2biwUk6sdF7EN14CqHozhcsaoJiQ/Ji0vTB+EeH8fod5Xl4ug==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(82310400026)(23010399003)(376014)(1800799024)(36860700016)(11063799006)(261009223027099003)(13003099007)(921020)(18002099003)(22082099003)(261028144727099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022075727099003)(261022105027099003)(261022113327099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	nzNmSFA5HgKJtGM9BE6uw82B2XSz6Caz5DiFv9c9mnOuPNjHFYGzGsZzTrmx+P+5cBzagzM1vtjzXj7lNhPS4js/9XPTJg4YDJC17CKeFq8l2SwskOn89pB/Z9mkh4T2zKI0+upo8IedGuogxC9jmXm4C7S1hN5WXEa0Es9WKLNQISRmq4A02r+hkHp7VEPEhwlaY//fq4BiqUPzTupm+hPExbaH4clczxF9mfwTW3cXCfgEHt3t+r5M9M/owH2I2IOt8OXPXUiIr1Kz0YZhI/XsIRYypOHDsbIHDgIGyEn/GKZSlRqmHkcLDJMZ0gLUGgzWMZCV3m6yHOqzXSqnmsmxLXQ0nFfBUhwExjTBaRFZTxW/va3zNRzKERvWbKlYLydeLw4RauITBC7dt0lra0Rg4//JkUaxuaJt4+lfQMnWCxiA0VUsqktcNQYyG0Wx
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 08:58:49.9262
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3a6b1423-8c9f-45cf-0106-08df54404fa3
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ5PEPF000001F5.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4262
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 1CB88A0012
X-Rspam-User:
X-Stat-Signature: 51qssez8w4gestb6t7qpm6snp5mo9k54
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796633933-776158
X-HE-Meta: U2FsdGVkX1/lho+T0n4DevmEYyFojPXDIB8ORRtfGoOuEwhdWSaIhZHzdpydH/gWfSpxqhw7ISSawVZSYWfRmF/JUPaFasrGrzvJn5PEGQ0NM9F0nzb6b26R++kbsPRgCe6E9jhq1Ttfd+P+R829le3fIobE6qrIYtZDMkRRScn4jez+ndGY6dtcwR0ti0iq23YKa0Mlpzk2N3+hA3mN7mgeVTdew3bfoWAAQKT9ECV/vD/8wqP6RfMNj7/aKZ+j98snBMUhh1VFx5L9OLY3nAZux7xuiAcEmzOww+dgLWyHiYfUXEkkBtUwc7077uty17zkJFSBe5/XGt6r6XDEKcHe8W53Dd+JHxRuFKwIuzUCL0vKV6owVIc1JRCD40efoOrJbfQpGawi0gddeMVtqjurT4keSRkcoPT0cel5RHxXcVroaZemmB6ePKrD1MCstTqDYwiU7eK1qbxnFDSlZ1nqR7EjRPQCzV9ut5DXjzf8kGAZe6cx1Cfx5oVA5YWSf0SBsFt5DDFBXxnGsXoQn0R5pI625Qu5gPOmC7kUaPzu07y/9T6DbvpuaIiXDxs7KK160sOg92kA4fWyImLQe6tqO0RLJFI7AvqXucLhHLhR5lL8l5dwdxLFvdScxqkrcbqGgxBSbKw8xfgih7FUowz9EQGa7ujCOe6T/wArFy4rzINz16l+FadwjfZsUiB1DhhL3n3Li+rg4q//m0GjWCsIiXfjpSF9J7nFuTrlnUUj29Lo9tEIIJ/KSEd4bA3vWLjyK3VgyV4zpGnNmRNPGW2M461yBBD1w191iuW9Kkb8v5M8yNrfxcIx5Ulq4HF4sZigdzLnMz6pC4a95PySY+QFwByt4QhQkSO9bfb5R2MpP5Z9WCAbS5OUfWtRX45cl3ScnNjmPOnNlXmDhwfNEa+l66xyYfNyBt66uwst1TsoRPHVRzjlxZjSiJmWVZHjTc0yi/fwYAcryKSk9kA
 dFhX2Gir
 kWv+g52txcv5RHjytbC3IiCVpy2L4trvpMvpDlO78rBDmLzzvFO/3Ql/mTD3A3WJMjQfK+KvpZMR9ZkrSb8adM9XrM+ufFGpWl4Z4v509TFtC9wUawXDtUdeqfLivEgBLlAw09hIU2gUVrvkC9bE19mKeRk947+1y88FIXytpt7lBRKfBWWWs+Yg7ZrXtlgJ6EgvF3iflf4MZ9NOz44PV/NlN6bHP/7D7SvGXUlPmpOe3JIhXgR8Iw6wrwF+L1HJq4usSD26P0rmqHa5EPaC/QSytzvATEiP3ROuL3xLK4gpaT8fZU5v5QYVv6Dl/nEfXv50BN0ZUJywJeG3MbBkVdXyeOBOnTR6EmWrnfEiiJrkQiomYD6+HCUW2F5v1H7vVDZxLO3aNuQd6FS4SPl1prdTHSWsyIAIo6EJRlmTkUGbmkgv+R+uqRBYjalHoHML+QUEffr0Dru1T5mgMZr9mdUFLWH9u2it8K6yn2XvUveK2GV2GOsOIcQ31Q0rgxt61AU4vdgt/W4Ufczh4br//OskRVGGCTbMgBIp8YH6Xzi2F9d6NdBCy3Z8LecKVUEkhkhOvBNSpx3nS89pJXkGzyWQDBGpJg9amg6OhrVyMGhlMIZpD6LdEDyY7RagCsFgbroYNFpZS5HKdKJBf+cAHqwm2Z4fGtynmjUauX5tu3c0iNIgB0qVzHVGHnfFMZNtxhpnzD5bNn7hMzogPP8XtohV6A1LEh16m/YOoATyl5aKE/W8g9Saizx7gv6nkj/lpcrth9pZiEAHjSMOcDy2KjscLr9qzi2BRCVZjG3GnW/3jkFsITCkWwyXqg90A5d9vhM9Z
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 05-Dec-26 5:41 AM, David Rientjes wrote:
> Hi everybody,
> 
> Here are the notes from the last Linux Memory Hotness and Promotion call
> that happened on Thursday, December 3.  Thanks to everybody who was 
> involved!
> 
> These notes are intended to bring people up to speed who could not attend 
> the call as well as keep the conversation going in between meetings.
> 
> ----->o-----
> Bharata was not able to attend this instance, our last update is that he 
> continues to be focused on the asynchronous promotion mechanisms 
> incorporating feedback from LPC.  We'll watch the upstream mailing list 
> and future meetings for updates.

Started a new series for async promotion, the first patchset can be seen
at https://lore.kernel.org/linux-mm/20261207054318.416224-1-bharata@amd.com/

Regards,
Bharata.

