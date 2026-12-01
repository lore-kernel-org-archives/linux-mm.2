Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 50F68606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 08:30:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Tdgn+v36
Received: by kanga.kvack.org (Postfix)
	id 13CD86B00EF; Tue,  1 Dec 2026 03:30:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0C6BF6B05B1; Tue,  1 Dec 2026 03:30:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EA96F6B05B2; Tue,  1 Dec 2026 03:30:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B609C6B00EF
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:30:47 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 3308680966
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 08:30:47 +0000 (UTC)
X-FDA: 85494743334.01.FB6888B
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011066.outbound.protection.outlook.com [52.101.57.66])
	by imf16.hostedemail.com (Postfix) with ESMTP id CAA7E18000F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 08:30:43 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=Tdgn+v36;
	dmarc=pass (policy=quarantine) header.from=amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf16.hostedemail.com: domain of shivankg@amd.com designates 52.101.57.66 as permitted sender) smtp.mailfrom=shivankg@amd.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796113844;
	b=DUHZAn4chIyYMfjnOsST7gChmwMIJp1nGNUo9HpsQNRLe3OACp6HOhkGWRqiZTE6qtM61B
	nZtmCzuOlAv2vventoec27NCmBsVbpz7JoHg8qdG5RQhjFr7xZfsWGqvDoPS675rAnN9Vz
	hNjMS43uKYmMYDtJogzfSqCGmJmUl+E=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796113844;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=RwAXaamOhALWC2YRL9bdL9dXhHLnWWlv1rzzZ7m4ePw=;
	b=5Nl0qvxSvrMtpgPfSgHzXbsE/PjjAlOOTRgJs+DYmXZlVQxw9S15Aq6CAzCKd0lLXSu03m
	Zcg4JgEfOJSgUB60kfk1eJFVK3h0v4QZ87A9a/Q0+rM/DCxpNvAnewguRguTtvAuNDmh0y
	fHSDMR1fa++aFMTaU9dRi4IZ12bu0ws=
ARC-Authentication-Results: i=2;
	imf16.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=Tdgn+v36;
	dmarc=pass (policy=quarantine) header.from=amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	spf=pass (imf16.hostedemail.com: domain of shivankg@amd.com designates 52.101.57.66 as permitted sender) smtp.mailfrom=shivankg@amd.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fxjGRswP/eUNEzPt0iiHMt6KCTMdCTJyzqkX11OT8CxjGvUe6eNCyeM5Bu36+a9T6c82LRCps0Zb1I63IDBaQjH5wNRUAY/MGDzEiDgOoz6mbAv3WizJMYvYws2/lNYr3NOt1yWnx8n51+BhCegzeu422CNpbznfMZCVeFRnVr43hrzryDI9n8jO+X5kI2apL6cg7u8KnmJbpIhsxToE7yKxWywxfsAVBMT7QrlREVvWzvMTLfWI3ClqvHBOiq5nc+y1qMW2o6Q3FZt13BdHCrUzxkbcu1bmksa8UP8Oba0DaP7SwAPqAgeyIAin8Mc8tCqe2Ko8IdIjBy9E29bPOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RwAXaamOhALWC2YRL9bdL9dXhHLnWWlv1rzzZ7m4ePw=;
 b=kQp0NnFED58pcZil+aa9FEweVsAmJJGMaqvdz563iXNsgUziE6J7MTCW2JmPKOB/Q3qCV6eP+hzNAyt++f2fJjlvgF0CRJOK+AB2yGxyx/RwSlIikKjmeyytnUpiNtqSgGnDlRyLkpovPH/1qT4HoLS9pxcBdKy78Uc6Boj0QCmq13RMKQun44aAToFRoHCDpSw+oPAex0cSL80+Vbm36u4Y/Ti3k7NeGahj/o/X+KI6+NjQyU6wNs24Nq9vlUKy5oA5iARTTgejprXWVKwKR4uDn8w8WGWhIRPtInVASjzJFX0VvNo3YiLhjsLogHI9OruOFOVTko7hoImRtADU9g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=oracle.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RwAXaamOhALWC2YRL9bdL9dXhHLnWWlv1rzzZ7m4ePw=;
 b=Tdgn+v36n5MZpXNT6Pz/R/CTREl2G4FhEpnHLMxn0s3SCgDNhmRM/IAxjshRrMO2348Lu8uqfZqK8oGNqdSAUiarTgi8sSexBiILC7w6+y2SKIwTgcYUZMgN1BuG4dm69fI8q82UuEU8YnyNbyn1wrVdfN3piA7sbm0qqwM6PzQ=
Received: from MN2PR13CA0020.namprd13.prod.outlook.com (2603:10b6:208:160::20)
 by IA0PR12MB8984.namprd12.prod.outlook.com (2603:10b6:208:492::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 08:30:37 +0000
Received: from BL4PEPF000003EE.namprd04.prod.outlook.com
 (2603:10b6:208:160:cafe::69) by MN2PR13CA0020.outlook.office365.com
 (2603:10b6:208:160::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 08:30:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BL4PEPF000003EE.mail.protection.outlook.com (10.167.249.10) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 08:30:37 +0000
Received: from [127.0.1.1] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 02:30:28 -0600
From: Shivank Garg <shivankg@amd.com>
Subject: [PATCH v4 0/6] mm: copy page ranges with one copy_mc_to_kernel()
 call
Date: Tue, 1 Dec 2026 08:29:46 +0000
Message-ID: <20261201-batpagecopy-v4-0-dd82a573e573@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/1XMQQ6DIBCF4asY1qWBUUrtqvdouhhlUBaKAUNqj
 Hcvumldvpf838oiBUeRPYqVBUouOj/mUV0K1vY4dsSdyZuBgJvQsuINzhN21Ppp4QqhqVQtBSn
 DcjEFsu5zaK933r2Lsw/LgSfY38ORQtYnJwGX3GhF2ghjEemJg7m2fmC7kspfKWV5LstcQq2ta
 sAauP+V27Z9AStme2TeAAAA
X-Change-ID: 20260714-batpagecopy-5a2b45910e5d
To: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand
	<david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett"
	<liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport
	<rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko
	<mhocko@suse.com>, Borislav Petkov <bp@alien8.de>, Ankur Arora
	<ankur.a.arora@oracle.com>, Dave Hansen <dave.hansen@linux.intel.com>,
	"Thomas Gleixner" <tglx@kernel.org>, Bharata B Rao <bharata@amd.com>,
	"Hrushikesh Salunke" <hsalunke@amd.com>, Ingo Molnar <mingo@redhat.com>, "H .
 Peter Anvin" <hpa@zytor.com>, David Laight <david.laight.linux@gmail.com>,
	David Rientjes <rientjes@google.com>, Linus Torvalds
	<torvalds@linuxfoundation.org>, "Teja Vojjala" <tejavojjala@google.com>, Huan
 Nguyen <nhuhuan@google.com>, "Pedro Falcato" <pfalcato@suse.de>, Peter
 Zijlstra <peterz@infradead.org>, Zi Yan <ziy@nvidia.com>, Baolin Wang
	<baolin.wang@linux.alibaba.com>, Nico Pache <nico.pache@linux.dev>, Ryan
 Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Barry Song
	<baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, Usama Arif
	<usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, Ying Huang
	<ying.huang@linux.alibaba.com>
CC: <linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>, <x86@kernel.org>,
	Shivank Garg <shivankg@amd.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796113822; l=5932;
 i=shivankg@amd.com; s=20260518; h=from:subject:message-id;
 bh=6h8SSDk9xCAxQUah25WhzP3oux3CIrZhUifcRZrWMDw=;
 b=+za1rlsi+pR1Jr5oOpmu15MUm13RDKeQ1C7WYUvrGF8dDaPIFNU8kRg7+t45oAxWUuZtUQ9u6
 nvxJKJ2U+pcBE0YAX4XqIrNVV/b+KQxzrCp7Y1zks9Cugtp36s8XMnU
X-Developer-Key: i=shivankg@amd.com; a=ed25519;
 pk=2l2QGTeXuGkZTtfmx0nPQU8iFZfjYmX/ymMojitevx4=
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL4PEPF000003EE:EE_|IA0PR12MB8984:EE_
X-MS-Office365-Filtering-Correlation-Id: 2d053bb2-9f66-48bd-1442-08df4f856020
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|36860700016|376014|1800799024|7416014|11063799006|5023799004|261009223027099003|18002099003|13003099007|921020|56012099006|10067099003|261102123227099003|261022105027099003|261022075727099003|261022113327099003|261026121527099003|261028144727099003|261021123027099003|261026140227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	JT00aX7QWBMycGt4lEmVLf4jCH/sfzjK1QykjWwNE6WuBb402a+Gt1CwUINPaNlR/X2HUzG2CZ8j0S9FvQ60x1TrBLj+vSWe/qQPX/HbPlT8FlXb3lug/yO+3ntlE3Gbhe/zHbYYX+Rc2+AhTtR5Q/X6clmNEf7SwV0rhfIw73S+h2vyNaFVdi8AVNkZ6TqRv/Be42xjRG720nAkLvrWzJnWyEfBVJCs0ye21i6BTdUhzJhC/A/WcgjOylQGJoRMqDZPG6vKG+DTmQ/x0jIRCvJzdG6Bt/kgOQI2y+KVqA90nnYJPR4yodXmVMWjyKq+gGATpG7iJ2yXnGVz2dvpn5qDew3uCkNTa1Yv0ey3pu9cINM7dr4TyiRtRS28in8cr5Eb78fTLKGD+h4PHt+Ox8dNGZzYqcFj6AGfBaK6XDiLJpAe5KBaMAfpGU6M+QMyCsiAQO4T+A3bLOEZhC2VafOoV/hVSc2L4q8ejPh3skS+Kngdv3QBUOnGRZRPoPQTajCEaEkCxCXERl/BTIYFVwrP0JeCBcyFN8H7lBQvZkXo9dnQmu4aXUi/UZ6CHyVhGMyfnVg0acAE06M+fFtj0GIzaAa7j4X3LuSCyqAz1XMBkV4HLb6z5ZOYUFPatsb0S3fXBxLdsYgmLejtM86Qb7VClpuSdVlZFFL+AGcfNuQdhKQ+YSqqygMku8L0QFQXCEDUEoBjm6UdBS9gdctr3g==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(36860700016)(376014)(1800799024)(7416014)(11063799006)(5023799004)(261009223027099003)(18002099003)(13003099007)(921020)(56012099006)(10067099003)(261102123227099003)(261022105027099003)(261022075727099003)(261022113327099003)(261026121527099003)(261028144727099003)(261021123027099003)(261026140227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	BwaSsTUKzWbZBeyDjftHvaMnjGXah02AGogwv89yIs9DNFDETkUBswviqbl/2Nfbjtc6ql4k77+5d7Kbq+6SAXbGCiXdElyJi8eNwqLuUNfVHSjozyuzCOUUnBhBoh81gg+Dj55ibi1fLVhSHiZvTTq3iZ06FPCkGNfaVPVCG6PmepswVBYmmnMfxJOMkT7jr3MupkgFYmo167njypxsztoD2rXF/QXfSEYkj5JkgOENDY9nbqkpsPMZ9a55A00yiXciiNoG4UQ28sILtxmpvKHRPALluML0YLhi4VybVBjxkxrmaAtuUSBLcCRhEuY2Iig1Ymja5mUR2pwF/Ilu+rTEtGClDZeallQD4AmHAz/1xNN6tlAv8/0DvfcQocygNyxpFYx4sefzGChmujN9l/huMRK4Aoy8gs/iu36RkEsvO5dPiiDpV/uQHrYPg/go
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 08:30:37.1424
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2d053bb2-9f66-48bd-1442-08df4f856020
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL4PEPF000003EE.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8984
X-Stat-Signature: dtby8bmbgkyxenmwpopfdzntaryipkbj
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: CAA7E18000F
X-HE-Tag: 1796113843-325558
X-HE-Meta: U2FsdGVkX1+tjrqc1iK5D4kEadybmXTGCMY1EEe1u+ODBH8fLn8ck+QaT87SK3C1IJFWJ1cSfcKUVftRI8KtCLUXOqvee7PvmR649OAH0MsaYljlSXJT3nzNCk64TO3EL+RlnGLfisIfPPx/wGXRenwjGYi5qNUkTX6Gw2OC+l/epBLoyltZRhaWnD4WzltnBdaUk/pmuKz3J2tt0TYddcZ2jX3zWRH0lIHsqsviNDUJIXL30avOr/XcFkeww0jWabMYJFNvu9R7IWOd5hn+dbb48hMpY3Cw4Hr6rPBc5l6GFS8sFwGlZdPbQBj6bqjk9NIeKi41Gu0VwQ5T3IcFhK17tUx0MRIUKBBQKbAqp6Jti2Sf6P3hYErjcXSFp7yzZwT/3a0BVtHWAWNfMceCT/5ydNqUriZ6kw47wFaJtgCecDDdZMpZfBiZDhZlgAYN/4+NvV1R65Vsg6QDbGu/UyDAFZ2e+L6VaEAlhrCgGW3KuJJ9feYP1R3XLfw9O/uCmSiobJXBIbRDBjiC+dWezzYj6iLi3DxdiaK4X5Q7Me8ngHHX4WF+Lr2DPhsw/U17E2RAxkmDAUzov1Ln4v7xlM/3mdV+QYi3pOQpuPBjDvVYufP8JBh2454Q9bG4HK91Wzd0roItpX6Ew1HcTeOuvAi9R1y2ENBoOhMdBxbxTkWAX7zxHSRc4FFywOrRaR9LYHVMlVitJRpq5LX4L197IWGIBaY9BlGZL+flNWJ/OZvExDDvW5wZwlLtICmT+zXVk74trw2v8sLD/o13L7rQ+gaNJb+687453BQYBiRSrU9h+gabH0D/J8GJru5wbu6pd6aKkdfWoeQWWd1KB7X0LHksiXTFeDUDSttW7awaUtDHFsmgelDADqfT70qfvqzyhDGAC4z0/JXPtFXW99Bg7ZgrcB7xWKnMVce+BpUSYGXBxsrr9W/LdaRi+jbxz6dCAzLUxUtaEpJlch2EUsu
 k9wxrBW8
 VmRAC1NxMJPjApKWaTy2U4Nx+/7xCF5Dkkd3e+Z/qEvweMrS6pcQ4n2c8s8DT/O7lDHE14U+k7D/JMTGvuN6a1IhpnSIl2K6oK0tfWPORDuWfpX+MA0D2wvx9caw3mcddpaYd9mx3MkIvXafEejAcxJzdxR0hHO9ei7cnE+7V9MXKuL59yx1f2kOF4dkR8s5AkF5DsqyDhkqWN86OrarHOPKc7DYa00XXIWwavM5Vq7c68UMpp58G+WPVYwpKdvo5otCZJU3Etiu+HodVAHPKsUTYvVoMr81TnU5mf8yD0mAFrPVCGYDnx0e3Z/gnvQABQctMxzxq3n5kpp2Ngj7Px5Hk55LKrjn5PleT7z4ld9clp/CJP13AV3nRG/8SC7KT5FitlzZ6X/D8LnORX+HYXqzC3UreCAMU/qW7oW+W2HFyqXEwXwG2Cy5ulwwRr6fpdF/KSI9xSTvjeo++cCPH7TRoaEG0jwp2yNV1W2yTg7HhFtDV0pMe6LXUyN7Hxvr11S6qetxuKX5xPWBcH4c5I/GLgYJpV/jC7edsLNneXVWeGaxKljq6lQT1VOQ9favzGTMtDx/9UoD+hFeyIxH8WfEmZ6+X36YTR8htbp8Z0Me5ntHHBAhjGiRDslYbgpo5pkIl2yNySm9atp4q0Di/XTYdz1L0eUkH2+SSlfILPjpKwBp4QHNO2KmTe5fPohLE9KjR21eECEBVV6Wj3j3QpTko6mxSZjyRWgENTRiDeoetyW94bJ3YXIxlq6qFygrsItooxclg4OpOGcz5N8dObPc4vC5FhS0szxtVRWQmQz9fMK2N3KNUh/XXvyFA69g0J5yrwPRZHQzqEN5DAzMmATS5V3DN8/rG7FOarjkKvhLk6P4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On a Zen 6 system with CXL memory, move_pages() gets ~1.4x faster for
2MB THPs and up to ~2.8x faster for 1GB hugetlb pages, and when demoting
to CXL, kswapd uses ~31% less CPU per GB demoted. Hugetlb copy on write
gets ~1.5x faster for 2MB pages and ~2x faster for 1GB pages, and
MADV_COLLAPSE of a tmpfs file made of large folios gets ~11% faster
(numbers below).

Copying a folio with machine check handling makes one
copy_mc_to_kernel() call per page. This series copies a page range with
a single call where possible (x86-64 and ppc64), for folio migration,
hugetlb copy on write and khugepaged file collapse.

Test setup: AMD EPYC Zen 6, single socket, NPS2 (nodes 0 and 1 are
DRAM, node 2 is CXL), base (mm/core.git for-next) vs the whole series.

move_pages() throughput
-----------------------
A single move_pages() call migrates 1GB of anonymous memory, as 512
2MB THPs or as four 1GB hugetlb pages. Mean ± stddev, GiB/s:

2MB THP:
  direction         base            patched         speedup
  DRAM0 -> DRAM1    19.57 ± 0.17    27.51 ± 0.78    1.41x
  DRAM1 -> DRAM0    19.44 ± 0.12    27.33 ± 0.27    1.41x
  DRAM0 -> CXL      18.66 ± 0.18    26.90 ± 0.51    1.44x
  CXL   -> DRAM0    15.38 ± 0.59    16.60 ± 0.24    1.08x

1GB hugetlb:
  direction         base            patched         speedup
  DRAM0 -> DRAM1    20.34 ± 0.13    53.88 ± 1.48    2.65x
  DRAM1 -> DRAM0    19.10 ± 2.65    53.78 ± 0.55    2.82x
  DRAM0 -> CXL      19.53 ± 0.08    44.10 ± 0.19    2.26x
  CXL   -> DRAM0    16.41 ± 0.07    20.89 ± 0.06    1.27x

kswapd demotion
---------------
Node 0 is limited to 16GB of free memory and demotion is enabled. A
single thread bound to node 0 writes 96GB of anonymous THP memory, so
~80GB has to be demoted to CXL.

                               base        patched
  kswapd CPU time              4.25 s      3.44 s     (-19%)
  kswapd CPU per GB demoted    63.6 ms     44.1 ms    (-31%)
  demoted by direct reclaim    14.1 GB     0.46 GB
  allocstall                   7427        370

With the patch, kswapd keeps up with the writer, so the writer rarely
falls back to direct reclaim.

MADV_COLLAPSE
-------------
The thread runs MADV_COLLAPSE on a 1GB tmpfs file (huge=within_size)
whose page cache is made of folios of one size. Time per 2MB collapse
in microseconds, mean ± stddev of 30 runs over three boots:

  folio size  base           patched
  4KB         234.0 ± 2.7    237.0 ± 2.3    (noise)
  64KB         95.2 ± 1.8     89.0 ± 0.8    (-6%)
  256KB        69.1 ± 1.6     62.7 ± 0.5    (-9%)
  1MB          68.2 ± 1.5     60.6 ± 0.3    (-11%)

hugetlb copy on write
---------------------
The thread writes to each hugetlb page of a MAP_PRIVATE mapping of a
populated hugetlb memfd, so each write takes a copy on write fault, at
the first or at the middle page of the folio. Copy throughput (GB/s,
mean ± stddev):

  page size  fault at  base           patched        speedup
  2MB        first     22.40 ± 0.23   33.46 ± 0.65   1.49x
  2MB        middle    22.76 ± 0.31   33.37 ± 0.64   1.47x
  1GB        first     27.10 ± 0.03   53.25 ± 0.59   1.96x
  1GB        middle    27.10 ± 0.03   53.35 ± 0.57   1.97x

The new copy order alone gives ~15% for 2MB pages and nothing for 1GB
pages; the rest comes from the single-call copy.

Changes in v4:
- Convert copy_user_large_folio() to copy page ranges with the new
  copy_mc_user_highpages(), and drop process_huge_page() and
  copy_user_gigantic_page() (David).
- Copy each folio with copy_mc_highpages() in collapse_file().
- Move the batching check and the single-call copy into
  copy_mc_can_batch() and __copy_mc_pages() (for copy_mc_user_highpages
  cleanups).
- Link to v3: https://lore.kernel.org/r/20261113-batpagecopy-v3-1-297f5b2fd28e@amd.com

Changes in v3:
- Copy the whole range with one copy_mc_to_kernel() call only when
  CONFIG_PREEMPTION is set, otherwise copy page by page with
  cond_resched(), following clear_contig_highpages() [1] (Pedro, David).
- Handle the machine check first in copy_mc_highpages() (Pedro).
- Rebase onto mm/core.git for-next.
- Link to v2: https://lore.kernel.org/r/20261019-batpagecopy-v2-1-d75e7d0dfaae@amd.com

[1] https://lore.kernel.org/r/20261109-clear-pages-batch-v3-1-6693efe18dff@amd.com

Changes in v2:
- Drop the folio_copy() changes as there is little to gain here.
  On architectures without copy_mc_to_kernel(), copy_mc_highpages()
  falls back to the per-page copy_mc_highpage(), which ends up in
  copy_highpage(). A batched copy_highpages() could help there too,
  but I haven't tested it on those architectures, so that is left for
  a follow-up.
- Add COPY_MC_PAGES_NON_PREEMPT_BATCH to limit how much is copied
  between cond_resched() calls on non-preemptible kernels.
- Rebase onto mm-new (2887e63d2e8e).
- v1: https://lore.kernel.org/all/20260427142036.111940-2-shivankg@amd.com

---
Shivank Garg (6):
      mm/highmem: introduce copy_mc_can_batch() and __copy_mc_pages()
      mm: introduce copy_mc_highpages() and batch copy in folio_mc_copy()
      mm/khugepaged: copy each folio with copy_mc_highpages() in collapse_file()
      mm/highmem: introduce copy_mc_user_highpages()
      mm: factor out the locality range computation from folio_zero_user()
      mm: copy_user_large_folio(): copy page ranges

 include/linux/highmem.h | 105 +++++++++++++++++++++++++++
 mm/khugepaged.c         |  14 ++--
 mm/memory.c             | 183 +++++++++++++++++-------------------------------
 mm/util.c               |  14 +---
 4 files changed, 176 insertions(+), 140 deletions(-)
---
base-commit: 89b4b2b15b2063e1bf593e609c3c63313b7ff160
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git for-next
change-id: 20260714-batpagecopy-5a2b45910e5d

Best regards,
--  
Shivank Garg <shivankg@amd.com>


