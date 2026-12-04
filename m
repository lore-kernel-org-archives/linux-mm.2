Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 26B66606A336
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 10:53:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=sqfZhloy
Received: by kanga.kvack.org (Postfix)
	id 450726B05C0; Fri,  4 Dec 2026 05:53:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 428246B05C1; Fri,  4 Dec 2026 05:53:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 33EB16B05C2; Fri,  4 Dec 2026 05:53:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 0EC466B05C0
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 05:53:54 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id A8EDF120336
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:53:53 +0000 (UTC)
X-FDA: 85505990346.07.DC2F188
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012048.outbound.protection.outlook.com [40.107.200.48])
	by imf11.hostedemail.com (Postfix) with ESMTP id AA26340002
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:53:50 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=sqfZhloy;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=quarantine) header.from=amd.com;
	spf=pass (imf11.hostedemail.com: domain of Pankaj.Gupta@amd.com designates 40.107.200.48 as permitted sender) smtp.mailfrom=Pankaj.Gupta@amd.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796381631;
	b=Pnu/PXUgXNhLkqKx85gS5V/APDoX3uQCCh5blOJdBzIQOgIuoMvigXFA9j8uh3xgrry9H7
	IbL/XDSjvNI7idTzPSvnKtYzpdYxwgR2Sp0Ko9FKF9lHUXaXyz9yVOivUQOIxOdWnYtptU
	2iDSBo6p6G1+E+2FD++5QH6d6FhfRJI=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796381631;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=hAlDhrOAf1OljyloJmsL6lR1nk1OaBE8orPbIkYhDvc=;
	b=MQsxIZKrx6oPzQXSPfuNGQsGQxBuXUP+AACyzNPgPXq+Km/U6D89pi7o46y9zB72086Cc3
	GPoyZBJyYIrESfc3jFFq7KKOlJ+LNJpwBNSCa5UY/OiXkE0qxVKdB0d6coaOWaWLseOzst
	w4Mcy9l8gWmbmsJzMklxMXp6NKl5Uqw=
ARC-Authentication-Results: i=2;
	imf11.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=sqfZhloy;
	arc=pass ("microsoft.com:s=arcselector10001:i=1");
	dmarc=pass (policy=quarantine) header.from=amd.com;
	spf=pass (imf11.hostedemail.com: domain of Pankaj.Gupta@amd.com designates 40.107.200.48 as permitted sender) smtp.mailfrom=Pankaj.Gupta@amd.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jCal31GzKc51H/mePeVl7ggzSyRfOUV6gZSEQCHcQa9AOGJu1N3cegrY46jrPC+Jz5dckoO4OWVZT6Tg3DIv58eR87VObtiDMBOGgq03zFJtpP2R/rOPqqPvT3mVAzY24UIZcJFizjLYv4FmlSkDYvV+6JDt4gj1RWkL5H+jGi+6ClsktU4I8/EZ19pSVhBXyvDuZ1H4QBngr2XZopdLDwmTjKlf7k6JLtEo/P18Dfrxz5e+qAVnHAhiV42p0g9gNtqcNYfoFQrAo5URvLqKQWs6xzKYX/boOYRgTSJBQqGLQZd7RNjk3OEEgOVkUHg5Or6Jm4BBrTdetvto6X4W7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hAlDhrOAf1OljyloJmsL6lR1nk1OaBE8orPbIkYhDvc=;
 b=gK0/oSScfR1FU71lMEvKb0BmcYcbQ7FAqXgwOazYKAcR21MKhOiqLu80dZc3gquiwDekPMBkfTv+AQv8DR6MkWFyBVdZIj6UAv+nR6M050+XSF6bd4R6TTEYlEjCUz7o466qv4TVPoNU/0zFUx2hibdq4+coJHr/gVCzGT98lBh3HXPfx1wgkbNy4lUqSdqa+ZYGu8aNAoLNwjw14twvHdr0g6ZM8V0SUh/YiF31JKGjd4kpS/wjq1SFCt2sVeQnuKrB2I1Mr/35oOeSPvkqqSRbSAEh1+kpFrcwIMjBLXDmx1SLZLf1DMfw+RoxCAKIF5c1dEXe3ZkAs0FIAGYy1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hAlDhrOAf1OljyloJmsL6lR1nk1OaBE8orPbIkYhDvc=;
 b=sqfZhloySknHqJ/djPQeDRh6U0ka7ak0Y2vxg7aSIfYTHnkDCNHITk46cNJfxbUMxLCT1h58y5Wrsiu58cs2rRVy2ksKqO8vqsHo7hgJfbG2zMSE5DwQ0bp0GOjdNDn/UGymq/ZAMlWAb5ZobjQ5svagyFQEhbKPph/t5KpEQY4=
Received: from PH0PR07CA0105.namprd07.prod.outlook.com (2603:10b6:510:4::20)
 by SJ1PR12MB6124.namprd12.prod.outlook.com (2603:10b6:a03:459::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 10:53:44 +0000
Received: from PH4PEPF0000B60A.namprd21.prod.outlook.com
 (2603:10b6:510:4:cafe::5) by PH0PR07CA0105.outlook.office365.com
 (2603:10b6:510:4::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 10:53:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 PH4PEPF0000B60A.mail.protection.outlook.com (10.167.243.84) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Fri, 4 Dec 2026 10:53:44 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:53:43 -0600
Received: from pankaj-M75q.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 4 Dec 2026 04:53:42 -0600
From: Pankaj Gupta <pankaj.gupta@amd.com>
To: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
	<x86@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan
	<skhan@linuxfoundation.org>, <rdunlap@infradead.org>,
	<linux-doc@vger.kernel.org>
CC: Arnd Bergmann <arnd@arndb.de>, Dapeng Mi <dapeng1.mi@linux.intel.com>,
	Marco Elver <elver@google.com>, "H . Peter Anvin" <hpa@zytor.com>, "Tom
 Lendacky" <thomas.lendacky@amd.com>, Ard Biesheuvel <ardb@kernel.org>, "Kiryl
 Shutsemau" <kas@kernel.org>, Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	<linux-kernel@vger.kernel.org>, Mike Rapoport <rppt@kernel.org>,
	<linux-mm@kvack.org>, <linux-efi@vger.kernel.org>,
	<Pankaj.gupta.linux@gmail.com>, Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	Karl Mehltretter <kmehltretter@gmail.com>, Pankaj Gupta
	<pankaj.gupta@amd.com>, Dave Hansen <dave.hansen@intel.com>
Subject: [PATCH v3] Documentation: kernel-parameters: memmap= and mem= in confidential guests
Date: Fri, 4 Dec 2026 04:53:41 -0600
Message-ID: <20261204105341.252273-1-pankaj.gupta@amd.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH4PEPF0000B60A:EE_|SJ1PR12MB6124:EE_
X-MS-Office365-Filtering-Correlation-Id: a6f1893d-2d82-4e17-8732-08df51f4ddb1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|1800799024|36860700016|376014|7416014|11063799006|6133799003|261009223027099003|3023799007|13003099007|18002099003|261026140227099003|56012099006|261022105027099003|261102123227099003|261028144727099003|261021121427099003|261022075727099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	zKruR7gZrWd6Urxd1Io/k1YMxmjwhAbfZiDzmAYD0fwj+teUjqkcEzCgEPSER+B5RCNvdW5y/bL1/cjRn4ZXaZATOnjubVkaLJztf1qAvAMLRso2Ur71rYvnVC25l19nJyoja4Gj/96th3LmAvhVWogYlRgMDpZW1Q47dvhfjRm2EYkLH8RkPF9rXIaQ2VtdwP1uJj34P8WWkFr28NjiqnOC8ZNiZVkuimEb96ZqvT7ki7ZRj49wK9y+g46tDMsnK10zt6ITtG5mjwp2KceKdODlXHHI87Nf3BnQT8FzCI5/g+JmgmU/Bymzg4AyT/5TjqXp0v5TNmXonB8pG2EwADgvgPrhkqQoPdg+rly1+TZ0JDUUnHROk/Bmtv/QoYT1fgK8h9PEmWY77zkdymL7oWSh5vSKGSdqajx1Pb/Rp/jJhJKEUIHwCdVO8cTlyS8k5e1qA0n6Xd5qELa3HSIKdX7I+tyfv4K3wAq4yOdy6eRbrKvLzrGSDkgxEykQhrThl1qJye3piEsaoo/YOgM6/qHk8GCsF8TNaJSdY1La1ZWxBEKZhoMRcVLguzVTtIt8Mk8i7G84hKwaY5gRWcpemMuThVMpdRkWx66hs74dQODrM7jYzmUagzfwbykSKWCDXeLJ8iwB9tFNWNtPvhwTMg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(1800799024)(36860700016)(376014)(7416014)(11063799006)(6133799003)(261009223027099003)(3023799007)(13003099007)(18002099003)(261026140227099003)(56012099006)(261022105027099003)(261102123227099003)(261028144727099003)(261021121427099003)(261022075727099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	p9ZcT1Ty8CgAugSjfwLEI7icjVtn9aNrxUHH8Smjw74gBYPm428dH6DERS9Sp95BBrGqiDRjDPCdFItfxTYeTtwqJ0MGjJVNiWmigyPoc5SMg2HNYVtN0S/KBARZErXNUJoXHAfE29Cqq9i9hSaw3N74xVSJbBqfUmXp5QUvMKsbuponjpHMWRiztkRaR5b57iQPcp8GfLjLxWdcplre+DG1H8+g2bIPEEQvbTO45drLJRizIpd1rE4BrvxHU9/jkxZLkPabqha8hujxu9pXFB/ZmVZkwrPjNsdl4p5qbA5qjiMTx0DjH+GhjAD+NCTbbRMxQoweLkHWGC5VMbbgeS/uuIFLXPE2W6xWniufwS4JWna/PG4l/reLDnw3EuXinKGFoaYu9es4x1wL2kzI8pe5is3HIpGzbqmk3EhGvCN6euwRELyGefkpte9Y+C5s
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:53:44.2051
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a6f1893d-2d82-4e17-8732-08df51f4ddb1
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH4PEPF0000B60A.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR12MB6124
X-Rspamd-Queue-Id: AA26340002
X-Stat-Signature: soo8u1pn93pojuy1ofatudejr6ocrmf4
X-Rspam-User:
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796381630-629425
X-HE-Meta: U2FsdGVkX19Vh3X67ozRCp/pfuy93iM7csHyG85Hxd5F2FIcChUNYkhSMIpmLcqNM5qTTYoY+ptIn7KazKJ7pGyln6RdWt4bYddc8rZTBPHHdCpTJ+4cRANifldSW043mIHv0rbj0lNNnp5gQzB7JWBoVt8Vf5SU6pVDiqhDQ6OWm6WjreSAq6uuwrv2VqzY3J1L+RaPmeYcMjj65zPGLsSRFrcYI3as8Xex7XuNIEPS5GTb7QjOGfbcyxZCh9KcZRmcXWVXszEDdF25wwWyhElR5SwNBGaR6pxtazg3AuYcGCZ8yfCZXTJf4GG9nPKuk7K+u12c6KVKOnvzQ3qjfEUUvu6ysacNEqOuaXpLlK7tYBsx8DoY4cFrIaLSmb/ccFfmZkd7c+xvKCHuM23bajgcm2h4LVcgH0k6/f//l3XNEpSOF5iwECEbOhrlO/HqESBkAitSEteeGnVABu/gWSzmL+M0hKLYqsrQKGfo/bQ66VRuH3i/TlfSH7tlV5GXuEymvu8+Ac9syrKU2VfcBpcWiBHNdUF9ys4TkzxkTmDgPdwwfc866JIsyvUl3tgCAypn6zOipqo7cs54s/5CaeP8JzAhCCg5ZELyYYiMWc9sKUCQHGh/weuNvCPuPSgyUiI83H17Io47kBco19v1xyWb/CU8dWlCWprkPdyXu/I8o5GNfOxTWLp86mBchis7CqFk4/TifiVGsEquBAUAy8mH7y+9YSMUMwziwSbbzUuyHqzCcYTEd3IEP1WMNp9FDTHIuoY//1mT4BcLcTepcPL1P2x2P6W2TE43IBRIY1RZiMkOAEIZBE8rYnaEmwl7GMJgsmF6P8YXBsOuvp4od0xc1LCQQqVHIKOkR1gk2gXOPQE9WTNGJ86ZmSVdfzVuDu7weZGqjlyVJ/S2f7afmclRvqY8lp9kGY0eY+3SxA3pMtTS5rFqnkvWpUm46PIC3rN0xYz2Vg5ZKhnBK6l
 oIERLuWU
 A/rFTqmzEk7212VEyUXsQNTeRRMk5yukmfbaHszSE+mwlkA2Kj+DyCB/Ii5sxY1vair7Fqw8obSmIyKjGW7OeVXUs+xEOfudii1kQ+oq/OFiC3aqflI6PrKvrB0YQ0zDFK9HJezQR1NcfRHSQcRp/VWEuR7+Ohthw1ut2okRlkyAprBVmK/n9tAQ+CC2x/E76PgosWMlqaM3i6l6uWv83b9prjSXAhiHrIKAW48rS/NOtjMjfwjCiWgogWt0EowL4NLkvMjMoJjwaOdhTpzw0rP/e2m9npie5daUNwu1Hu7qtHGAPQcfrwcwm+ipt7lEIuWBACWSe279d/9dai1iGX3sSSUfhnUVoiG6dn/gW/Ug10lKpYYAvUaZtkqnNM8ErJ6Iiz68+hYLjiKvpN4a70FputcIlFsS5o9xTEuHIZugqvuq0hgnDjfKg2BA5fniTJUyCEqQzp9IUhWEnpjCxMQf22/yMPglUPzLDaAkWnqKlwWHT+GpfbPQx0hdZz9WCj82TdMrqkL8WMdDvdkYkP5m152nIScDVfqjpUPNlIQuGQuydSpGOd3IoEV/3A2s2Q6eNWvYZ/Oxt5TU/27Gtm/9WNct3/XSR6dmxyzsfTUVUYV59l+MCheTAZPM1uuTexFLqYWOKDUC34F1uCWyB9kUo5fSajDErO1rvWiJ8eRFh9BPkzgsNJ69qLgpTT7BZbtj9EGWWrVQpE2WadJE6PxTnUdMxeMgp3uueFqn4vQOp+qZfL0DRNJ/Omspq4HVG9eXkvqFN3rLILpVYaZs/alaDwy4OMexaTEs6qjoP8ye7F6s=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In a confidential guest (SEV-SNP, TDX) the EFI stub builds the unaccepted
memory bitmap before the command line is parsed. memmap= and mem= edit
the E820 table only afterwards, so the two no longer match.

accept_memory() accepts whole units (2 MiB on x86). On SEV-SNP this can
touch a memmap= hole, which is not mapped, and crashes the guest early
in boot. TDX accepts by physical address and does not fault.

Making the bitmap follow these options is not feasible in the current
design, as a unit cannot be half accepted. So document that these
options can and will break things.

Link: https://lore.kernel.org/all/96be8f5a-8f65-48ff-8263-1d5d5f706354@intel.com/
Suggested-by: Dave Hansen <dave.hansen@intel.com>
Suggested-by: Ard Biesheuvel <ardb@kernel.org>
Signed-off-by: Pankaj Gupta <pankaj.gupta@amd.com>
---
    v3:
     - Say only that the options can and will break things (Dave).
     - Move the mem= note out of the x86 part (Mike).
     - Mention that the other memmap= variants are covered too (Mike).
    v2: https://lore.kernel.org/all/20261203113547.250526-1-pankaj.gupta@amd.com/
    v1: https://lore.kernel.org/all/20261125120301.223907-1-pankaj.gupta@amd.com/

 Documentation/admin-guide/kernel-parameters.txt | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index dce9b8f3ae98..a8617544b225 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -3915,6 +3915,8 @@ Kernel parameters
 			 the hypervisor, then assigned to KVM guests.
 			4 to limit the memory available for kdump kernel.
 
+			This option can and will break things.
+
 			[ARC,MICROBLAZE] - the limit applies only to low memory,
 			high memory is not affected.
 
@@ -3971,6 +3973,9 @@ Kernel parameters
 			Example:
 				memmap=100M@2G,100M#3G,1G!1024G
 
+			This option and the other memmap= variants can and will
+			break things.
+
 	memmap=nn[KMG]#ss[KMG]
 			[KNL,ACPI,EARLY] Mark specific memory as ACPI data.
 			Region of memory to be marked is from ss to ss+nn.

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.34.1


