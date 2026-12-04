Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9AC3E606A685
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 04:19:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=W4+xco0C
Received: by kanga.kvack.org (Postfix)
	id 1477B6B05C0; Thu,  3 Dec 2026 23:18:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0F8716B05C1; Thu,  3 Dec 2026 23:18:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 00E6B6B05C2; Thu,  3 Dec 2026 23:18:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id BBB856B05C0
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 23:18:50 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id F42191C1347
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:18:49 +0000 (UTC)
X-FDA: 85504994778.15.172BC80
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012011.outbound.protection.outlook.com [40.107.209.11])
	by imf12.hostedemail.com (Postfix) with ESMTP id 2ED1B40009
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:18:46 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=W4+xco0C;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf12.hostedemail.com: domain of xinmengs@nvidia.com designates 40.107.209.11 as permitted sender) smtp.mailfrom=xinmengs@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796357927;
	b=HqLAc7QIi7QYnVarxgLLIXzODsLrg4grkSyo51+ZgtpRRt8xwyo8oXcbQzzl74hgbTxyw/
	CJsR8DQPUnQkUMkEBQF2Fxae0OgKjaIN1ki7gqHLSKDLyvCpWXUU9p+pJRMz6ZdDeN5+F2
	T4mLV0a3viHPtk85CqMagLJC2GA5NtI=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796357927;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=a8O2U7DG1S1swqCCFM8W40y78yTjGmbV2tXi6ZVcxHg=;
	b=6F1P3MNysKFHWNrjpic7KQwKt7ODlIyg3jEblSlCU2o6BBwI3HwAPO9EZKwSMsk4yIJDsg
	O6RTSp6r2DqA22H20DevbUNXndbwrAEyeul40Z8x7GUCx4jMT66P12uLZLDgFI8sYAmRWT
	cLMzFEstpGbuDoK7H/aA24fmCMgKimY=
ARC-Authentication-Results: i=2;
	imf12.hostedemail.com;
	dkim=pass header.d=nvidia.com header.s=selector2 header.b=W4+xco0C;
	dmarc=pass (policy=reject) header.from=nvidia.com;
	spf=pass (imf12.hostedemail.com: domain of xinmengs@nvidia.com designates 40.107.209.11 as permitted sender) smtp.mailfrom=xinmengs@nvidia.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PyNJSUrVFWJaarL6gJW+hmuK6jM2aZuCwIAtknecquih39H72Qm/vKmpqtjFvh1ieohGUGVrnRDJ5nytoLI2axHOTcSX3RfnXIBnBHUgEv4UUulTor5RNqeJFuXPsz1SuDEZX3NSo9/nw8umDnAXCGXMt3XbN0wPv52or9AJR4lJdTZOTZU33KBOk3mmBUuJn29fmTP4OQY3Jjf7VZsF5O9jAxmGZIWxtgelg7a3kAOF8h+hDqcgbmxGdD2hTrhph6ONmi0vy4fyRVrs7R59mUhZ44q9Tnep5cbgRVgRYGVwjTiX1GZ/sTLKVdL9wKePtHGQe8NU7KvDgp9S9L4UXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=a8O2U7DG1S1swqCCFM8W40y78yTjGmbV2tXi6ZVcxHg=;
 b=e9dyPTBI/SR+VN4hOK3N81dmYV7lWpwOsaNvF4iIoPr2sX5twbehycBbvBtYmqFWpY4a9omDDyjsfFHRPzTwO0x18RazgrrqlbB3ivJ86c253XV3zpv8sGgfkFundGycocciNrb9COP5tQQ80yAkDT9MaMdMwbty9cEOumJwC5giPBDAmEHCXGQfcBBLjQZSgmPh5x9ePFE9S4mThtpC4sDtmxRMpAiC6TUeyihJtcHKAnaZxfa4dczeRTnX+4XXLC7DBXRa2CWg0fBaUyGtccmBmisXq+Dzav9FzJzR7pYRvpnRj9sLqASDAjOgHmdn2ytj+Q3ja+ZdtNhK86YIPA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=a8O2U7DG1S1swqCCFM8W40y78yTjGmbV2tXi6ZVcxHg=;
 b=W4+xco0C6h6Az0D286C42ggRC6i+AjJtOQ/hjegt8KPjx2fUpiNS2G+nPbOB05Rzprb9H19SBP+i61wCg1h8/BUhIXN+Xh6uCIWhOItZM/Zkn2PhoHYZeKdBSqoxL8wV0/T0xwHEm/Dx33Wu+35yTROGB24pkePsVmRTwFwzxrjweTkLmatqhBm6esYAp2hFxMGHNvIxFtDLPuqTAm6vPNPzfYJ1Etpd//q+taRjxWUf8+Jl09/yx/RO2Rn0zx3jVIAy2wtSvK5sBhkrMcV1y2iCLQfcVtWkUVYNm0AlUI3KFpMvVFKhCungV1mtDV7DRzEItqk0q/BYgJo+9QfrxQ==
Received: from MW3PR05CA0009.namprd05.prod.outlook.com (2603:10b6:303:2b::14)
 by EA3PR12MB326050.namprd12.prod.outlook.com (2603:10b6:303:309::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 04:18:41 +0000
Received: from SJ5PEPF000001D5.namprd05.prod.outlook.com
 (2603:10b6:303:2b:cafe::5b) by MW3PR05CA0009.outlook.office365.com
 (2603:10b6:303:2b::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6 via Frontend Transport; Fri, 4
 Dec 2026 04:18:41 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 SJ5PEPF000001D5.mail.protection.outlook.com (10.167.242.57) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 04:18:41 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 20:18:22 -0800
Received: from xinmengs-dev-vm-linux.nvidia.com (10.126.231.37) by
 rnnvmail201.nvidia.com (10.129.68.8) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 20:18:20 -0800
From: Simon Song <xinmengs@nvidia.com>
To: <dakr@kernel.org>, <acourbot@nvidia.com>, <kvm@vger.kernel.org>,
	<rust-for-linux@vger.kernel.org>, <nova-gpu@lists.linux.dev>,
	<linux-pci@vger.kernel.org>
CC: Simon Song <xinmengs@nvidia.com>, <alex@shazbot.org>, <jgg@nvidia.com>,
	<yishaih@nvidia.com>, <skolothumtho@nvidia.com>, <kevin.tian@intel.com>,
	<airlied@gmail.com>, <simona@ffwll.ch>, <ojeda@kernel.org>,
	<alex.gaynor@gmail.com>, <boqun.feng@gmail.com>, <gary@garyguo.net>,
	<bjorn3_gh@protonmail.com>, <lossin@kernel.org>, <a.hindborg@kernel.org>,
	<aliceryhl@google.com>, <tmgross@umich.edu>, <jhubbard@nvidia.com>,
	<ecourtney@nvidia.com>, <cjia@nvidia.com>, <smitra@nvidia.com>,
	<kjaju@nvidia.com>, <alkumar@nvidia.com>, <ankita@nvidia.com>,
	<aniketa@nvidia.com>, <kwankhede@nvidia.com>, <targupta@nvidia.com>,
	<linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, <zhiw@nvidia.com>,
	<boqun@kernel.org>, <daniel.almeida@collabora.com>, <tamird@kernel.org>,
	<work@onurozkan.dev>, <jgg@ziepe.ca>, <bhelgaas@google.com>,
	<kwilczynski@kernel.org>, <dri-devel@lists.freedesktop.org>,
	<peter@colberg.org>, "Liam R. Howlett" <liam@infradead.org>,
	<linux-mm@kvack.org>, Lorenzo Stoakes <ljs@kernel.org>
Subject: [PATCH v5 1/4] rust: uaccess: support bounded forward buffer traversal
Date: Thu, 3 Dec 2026 20:17:21 -0800
Message-ID: <20261204041727.4021092-2-xinmengs@nvidia.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261204041727.4021092-1-xinmengs@nvidia.com>
References: <20261204041727.4021092-1-xinmengs@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail203.nvidia.com (10.129.68.9) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001D5:EE_|EA3PR12MB326050:EE_
X-MS-Office365-Filtering-Correlation-Id: 763dd429-f5c6-485d-613b-08df51bdad78
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|1800799024|7416014|376014|36860700016|23010399003|11063799006|22082099003|18002099003|261102123227099003|56012099006|261021121427099003|261026140227099003|261021123027099003|10067099003|261022105027099003|261009223027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	TcZ/Z5iFHHoExxkhcO2FGlTXzh+bduXJnF5scLEkUV7TwOLLwL8kcDezqOuWuG3ySgeQrRok6NLBDuViLUNzEk8vJ9cmuPfsZE2M7S6A6D92zfk1bOAyJLh+oLDYa2vwCeWMecCC/BUPD7VzqyaH3N5ycyIoiNKJte+wJAHUJzgW2x5YVG+M5Uz5iU/Kbjq6jWyAsnnHZ02G3IBhKCW81ModtB24RSrCmlqsd3uRhRZ2MtjtClthKk6pGglKSBuc12D6LwrOqtj6qsoMdEvsGyeYvjjAhlRStjWL4egDD0RLpQkQF3VfNQkmS3CCoR+OHbpvlSkFfGqUeXQTEyP3PHKS7PGOOwJklyyPgNDdhkE5lPh2v/dHm1kZucPdVrOjOZxjJpm0ceaoBoH0B4VSFcIaogJ686j34QSiJKFgcddpkNYbSoGJOclEPPEbrHDgRA7vtZY9HTshCoLe7LkdsItdmqv2uSr4YC+HBSf4FwtU3QqRqkWyGhnR09kdLtYvytDYQ9k8mPwmgoQsTotfAZYtlO9l+f9viOClEvYmDUd9i3vqYcLP6WRS/gvXY7zSVeqDyDVYTn7XfCIZl2eimlCxg4vIj88At8K8Ag86fbehj38/18McQ6l4JsjJ/mSmni9HtTOKSUvdvQ+8DaOcMiMYteeh/8EqBosbmMaAQZ7S7TZuo4uutPGsSBcd4gqGFY853zPl51YRPHrBCvzPFw==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(7416014)(376014)(36860700016)(23010399003)(11063799006)(22082099003)(18002099003)(261102123227099003)(56012099006)(261021121427099003)(261026140227099003)(261021123027099003)(10067099003)(261022105027099003)(261009223027099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	enwYGAVNHXjACbqwgxPRKvm9sC3QxqAteKwvGKKRGkj7MsLW9Tc1nzVAFq6xe4YU8oW1JZajS/SfuCV6m7awujdFyAteNUnXhIqw6s+wMjhreXlM70TA5rKQVbyDzo6HY/bhdmc4fMCQaCs/cpsDU1fVwXyJ48QJwJ5fy7IVr0reqbfvrWbSlQgPyAYAC5uN2VhPPi6icYL2B8pCOVWikhVHVgV0vGbrrhnSNVoi9+sjuREzPI68CDXOo9Lmwy8rwavD1qfRaW2TihwiuubKkDkzhfu/Z0m9KhelEdmyJTuesMc+XoB9Di5UtCidVz9CeBCNbt2vi03PAajrml/ITV3iC+oU3XgQCtfQDfm8cd8oVkrMYFA8IUFnZhWv4sVetIrV5ZR5UDN2UYvJ4NJR5oZXncFHaAZDoKzTX0nAinlKWPO3ZHCy+ztBWkK1dy0H
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 04:18:41.0582
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 763dd429-f5c6-485d-613b-08df51bdad78
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ5PEPF000001D5.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: EA3PR12MB326050
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 2ED1B40009
X-Stat-Signature: b9th3inei5agkmr5j376mt88ebfcdhnc
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796357926-308250
X-HE-Meta: U2FsdGVkX1+wKBDNglsTaHfPBByI64dpCuAwTjPCaGOz5dNarXt1t8HJkpnZNfpwnRfIQVWrUohJ1hDoCPuEObnVNsNLuRTq1xP/kplz9erSJYgC9fm0JdMj9Fnfmc54CKw1hxwJy8vFCvJq2bZoWoLa29LLTlqlQHYyD3weoGHw9C4Ph5dYWbBCq3VzTT2DMYJUjsb+bi6hbvqbBbegGF4Wv9GB1pJiaYFg/Sxh0Pby8kXip95U4xFVwEMKOpgpUJWLZGElPcQILfYmI0Eih5VdlxpFVHb3oQMcMQsC58sZSZ+Cu63TMtDIgYyAn4w3XRDhpnD+fOrcVpL6Z3TGDXo0HKm5ZcfNlpGebSrlY02wyheGfCu6sTuTyxKIhW+MSu5ByCsF5jnJ2n/RzvNefT7wYTcMJR8aC7Zao/sIBnGaObhrC/2YmlIryH19wKcZtGujcQ75jzlPeLESNIoIFuwvs3+nOeesXphRcRbwUIEUzT7lOj84SKq2fam30uruj66XkpaKXBiQpGbjd/w/SgJBSamoSuQowltqLKk/1GXMyuJ59T2x/XkXua9RqvdMoywe69qIaQ+hmJuZyfzAAdO06oJcfk/grEJbzeusOXswvZq/EYwhe+k3nQGVXJdt4iPrCEA+2qXVc+5Y8c+RzVIIZDoN9iAz4aJI1BLGOnR9HJrDouecrnmWGJDhNA1QtMPbwv00F17BNvQEO7utPmoKFukrVAPWQfQ2vd25k+c/A7M5ZurWtaMUAjOVzKHiuKcGAXZYf3x2R2rJbPtfnDOly/IAxl87WYj5/YYAl/doH4pzN2J6lkBMWrlhPSjtUO/sRmthzerPW51OzXl8X611TdpZoMAA5TEtb4MC3jvBoTF0vEbpWWZ3qIgqr81RvZb21UDQoPT2EfNYpcIJ32OxHIiWsJI3DfWQrCD0bJeWLVxbzuV5n+TpFBxSP3W461F3Gu//CcDpSYYJlLl
 8IgmfPLJ
 kkZN5oj8RlsrAqKsbhpb5A/bxfpUzXTvAvf0HZ6v1CDSZGEKrRQA88/KGwULS78af2Ffzn7X20eAZ/c9W00Vd3WLqnLWRk93Pox3KECofqBfZy4ubDg2WzDs56sRNHvyflyUDdMx7yzBH/+wdnSrh4AxUl8nRGOyReoXiM+Skdjw8UwNlMI56CBLyn6rYXgEHFKoXuceGFOPka4p+pu8DwVBdQVi4oJI4uKSSdRDLj9YMLdXnJUTV0PQl78VX9tXyGtRsmHgS5W98p3Sk8BrKG0xLED/XOE4W0jhoZkWh7j0lGOrBC0KoWPVxgr1BIv1FTjc3yebBD5/mkFNoqNR7nGBv5kFgwmFFvgKqPsDQW9JgVK+7NbeweC23QsMkr6WkHxIsYDKL5rCvd8zzkjRe0UAd3Z4HVJ2R5CYKNClNYOZgFeRjGCM+vmz/taSXLnu7wcemJqF3Dr6KA4WGOXAEwWCnGT6bRfFs6tXJFqjqjY56F/MMmtm+cC/mub1Qfw4iZsaLfOWk/oeFFFccBbKVuZX86TArfudESQbBchFaBUkaYONPNvOo3WjkNb8W2iAZZuaBMHuRPIYkschZKwD6wSrkSmhLP6IT8K2EDOG0cRP8k+B1WrnBvFmQe00FrplUzevNSYmnSy3IxWWzIXwao1Vttwf/hWWHsjnDD5SUEAMdYNfCt1oKK2UNPniXxPwBLDQUQdoydVowuzm6QRsKQPYToVNASC55iZO/wKn7Xn/CRnbFROk5x892FIVt3YqDoTWDetVlWGNRwLDDwzSQfsv8YSKcmkWU3mUQ2mvaqz0pZwvMaAShB1OnEQi3tp0dmuwKkab6K1cvUL77m3Npc2AoX8BjLU0KGmCx
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VFIO PCI drivers need to bound user-buffer transfers delegated to C
and traverse device-specific fields without fetching preceding bytes.
UserSlice should cover that use without a separate VFIO buffer type.

Suggested-by: Danilo Krummrich <dakr@kernel.org>
Signed-off-by: Simon Song <xinmengs@nvidia.com>
---
 rust/kernel/uaccess.rs | 44 ++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 42 insertions(+), 2 deletions(-)

diff --git a/rust/kernel/uaccess.rs b/rust/kernel/uaccess.rs
index ab6b34a0fc97..d002769f21e9 100644
--- a/rust/kernel/uaccess.rs
+++ b/rust/kernel/uaccess.rs
@@ -15,7 +15,13 @@
     ptr::KnownSize,
     transmute::{AsBytes, FromBytes},
 };
-use core::mem::{size_of, MaybeUninit};
+use core::{
+    cmp,
+    mem::{
+        size_of,
+        MaybeUninit, //
+    }, //
+};
 
 /// A pointer into userspace.
 ///
@@ -226,13 +232,25 @@ pub struct UserSliceReader {
 }
 
 impl UserSliceReader {
+    /// Returns the current userspace pointer.
+    #[inline]
+    pub(crate) fn as_ptr(&self) -> UserPtr {
+        self.ptr
+    }
+
+    /// Limits the remaining buffer to at most `length` bytes, keeping its current address.
+    #[inline]
+    pub fn truncate(&mut self, length: usize) {
+        self.length = cmp::min(self.length, length);
+    }
+
     /// Skip the provided number of bytes.
     ///
     /// Returns an error if skipping more than the length of the buffer.
     pub fn skip(&mut self, num_skip: usize) -> Result {
         // Update `self.length` first since that's the fallible part of this operation.
         self.length = self.length.checked_sub(num_skip).ok_or(EFAULT)?;
-        self.ptr = self.ptr.wrapping_byte_add(num_skip);
+        self.ptr = self.as_ptr().wrapping_byte_add(num_skip);
         Ok(())
     }
 
@@ -458,6 +476,28 @@ pub struct UserSliceWriter {
 }
 
 impl UserSliceWriter {
+    /// Returns the current userspace pointer.
+    #[inline]
+    pub(crate) fn as_ptr(&self) -> UserPtr {
+        self.ptr
+    }
+
+    /// Limits the remaining buffer to at most `length` bytes, keeping its current address.
+    #[inline]
+    pub fn truncate(&mut self, length: usize) {
+        self.length = cmp::min(self.length, length);
+    }
+
+    /// Skips the provided number of bytes without writing to them.
+    ///
+    /// Returns an error if skipping more than the length of the buffer.
+    #[inline]
+    pub fn skip(&mut self, num_skip: usize) -> Result {
+        self.length = self.length.checked_sub(num_skip).ok_or(EFAULT)?;
+        self.ptr = self.as_ptr().wrapping_byte_add(num_skip);
+        Ok(())
+    }
+
     /// Returns the amount of space remaining in this buffer.
     ///
     /// Note that even writing less than this number of bytes may fail.
-- 
2.43.7


