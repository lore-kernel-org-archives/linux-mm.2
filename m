Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B7731606A334
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 11:36:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=hGBobKaU
Received: by kanga.kvack.org (Postfix)
	id E01886B05B4; Thu,  3 Dec 2026 06:36:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DB2296B05B5; Thu,  3 Dec 2026 06:36:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C7A0C6B05B6; Thu,  3 Dec 2026 06:36:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9B9CD6B05B4
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:36:12 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 2FF671605BC
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:36:11 +0000 (UTC)
X-FDA: 85502468142.19.68BB49C
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010030.outbound.protection.outlook.com [52.101.56.30])
	by imf12.hostedemail.com (Postfix) with ESMTP id 1CE4240009
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:36:07 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=hGBobKaU;
	dmarc=pass (policy=quarantine) header.from=amd.com;
	spf=pass (imf12.hostedemail.com: domain of Pankaj.Gupta@amd.com designates 52.101.56.30 as permitted sender) smtp.mailfrom=Pankaj.Gupta@amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796297768;
	b=Z7CPe4/Ixm5H7Nuuum+9X+S6NNEmEwTs7Uo6R+PNOuvpkY5oEvjrkpYPQslP0cqWo5ZDUR
	W0tDQyhG9xBSFeEFv5nhs3hj9Csba5Fiu8Npbx9MJ4EwAnrEBe1zSDQqWo0Tm4//y9Y6qz
	gnZ3u20vqVkaHYneL5khC+7jZNvufWo=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796297768;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=AO/alpj4s+6WW7VW0u9K3yztUK/+A/JdXb6ujPCOSjs=;
	b=Cp9PC4peMiZjMVJTmtI6GNhSYpCaeXXIZku//8iJiSzsVtu2q6F9BgZgv6UPYAa8AbaB8a
	qLEEJMD+IitJCtySXJ8dLRvvXPwoVUl5cbvEIGJcupvd6uYEZjiQxKFSqcipz3TC4UhCyD
	f2EDP0+TwbcQkaXbBk1y/3IcdHvIlmA=
ARC-Authentication-Results: i=2;
	imf12.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=hGBobKaU;
	dmarc=pass (policy=quarantine) header.from=amd.com;
	spf=pass (imf12.hostedemail.com: domain of Pankaj.Gupta@amd.com designates 52.101.56.30 as permitted sender) smtp.mailfrom=Pankaj.Gupta@amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NPf2S/kAjJ8HdOUGvdxOmSlAY2CuiulIzcfO1Cg8ZJunUAbR2BhZQuusWqMr48ei99YyA7sV62cwjPnrAIucrumW48LvqYuWxgMSll+wtBnzkt3DZW0LYyqEY95x4u+v3ZvyWiCsLC+Es+1ecvqBcSAaWedmTYn4q+0D5moER3fqUxlMhzUoyi9XBGaPqJzjLoxJNhAP2gbtbwCiSgBTwlOgZuFi0h+J7AaHtbHlIXccVP36NQr6/XQ/+JAPeZHncXRs8cxDC5T5q4pJKe++lm92Na8Y0JvnHQy8M5Cktxj0w58qiFQC+Ffff20OkYiipjBIDkkmmHItrGXOl/dLjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AO/alpj4s+6WW7VW0u9K3yztUK/+A/JdXb6ujPCOSjs=;
 b=pgR2S0vek+L1sIcZJe3Hxz322GDZefOosS3ow3Np8+qZjd0+ctPm0g9YpJIOQ9KoC+wk0pxJ0xgsWpq8KbzqLkzYGzGrUEPbQRXBZEccpmWl40uP66HBjldBt1Co7ctXrz1NC9b8vUDaholhapXqGUv0yfAA+lAcYOEiABQTelft59jimm5QqcLDxprWIIiVR9O2vdvMVtUDPL75XCE6iSr3CQKwvmr8hRUZ5ULPT9bj3uA1LfEXqNHT/aq7EGM/SayM8IlcuGtyJ9OAYWtHaB+ldoe5FiUnU6497XrTLCPD1wJfHvFFilrZayjpxeBz26IvQ2t9qKfvKeA/9SmpRQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AO/alpj4s+6WW7VW0u9K3yztUK/+A/JdXb6ujPCOSjs=;
 b=hGBobKaU1gxJrCtCyNhTlrvLht8mRzKYBzZPN/W+HCvOtxZAHMWsBxmThk38AuOSTksXQxPdezloixsW3nJkKft4XJhwHfHuun9mgWDjLka333rWjzHRQpn9W7KFSOq3Utk0RUQ5LOdTQC0rl5A/J2dJi+2bbRVsecRPmr2alG4=
Received: from PH7P220CA0134.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:327::34)
 by SJ1PR12MB6363.namprd12.prod.outlook.com (2603:10b6:a03:453::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 11:35:56 +0000
Received: from CY6PEPF0000004D.namprd03.prod.outlook.com
 (2603:10b6:510:327:cafe::8f) by PH7P220CA0134.outlook.office365.com
 (2603:10b6:510:327::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 11:35:55 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 CY6PEPF0000004D.mail.protection.outlook.com (10.167.247.138) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Thu, 3 Dec 2026 11:35:55 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 05:35:53 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 05:35:53 -0600
Received: from pankaj-M75q.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 3 Dec 2026 05:35:52 -0600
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
	<pankaj.gupta@amd.com>
Subject: [PATCH v2] Documentation: kernel-parameters: memmap= and mem= in confidential guests
Date: Thu, 3 Dec 2026 05:35:47 -0600
Message-ID: <20261203113547.250526-1-pankaj.gupta@amd.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY6PEPF0000004D:EE_|SJ1PR12MB6363:EE_
X-MS-Office365-Filtering-Correlation-Id: 44526bc3-d244-452e-2f63-08df513197e4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|82310400026|36860700016|1800799024|23010399003|11063799006|261009223027099003|3023799007|13003099007|18002099003|10067099003|56012099006|261102123227099003|261026121527099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	EdherbG5z0NTJVVll0CXJGKvvOlSt8AJGAyt+UxoP8T0CjzTMDfVzYqOPJ+SUoVuhIpJ+9uEpVAqDNaptO+TiOtEqulLsHkrA1FiAglgJssnZNUlp+1UwAUcdBCr04ha6To1u/tVOvtpoZVMy8IzsU3GfoMC6WGsznaa2U46vsFOEG3hR6NlJA33o243D2CpCKZ8kK/SSRdEWlFNju+DkEilTWP6UU5Si7eqRr9J71zJHxXnnsq/4zJASSM7n8YBwl0Vpm2UtEHr5zcx7ppGvnxuhzGNZu4NixcGywZOD5VUX6v3rEJw7jdq7RP00JKvnvcif/qxZFAsb0CQSi3pgA40m4E+PTuDly6mydwHSqTcqB1owGJcnzDoWshDwBbVNhV4KtGRVBYZ57LNA4HnVRd6UOHIvEvql1Yhf66+sinsiVGzIiBHH2H0SUBaFMjllg/gwLiUe80ylQFz/xYwPN5YTp/GmSnL++uoWAyHfVuUQHtPsB5xUmTmXrey+kzNJtsaYWIaetRKF4Re9E4OMSPWjpIGDz5iSU9beHQMyqpTNukTHzAe0u0jKnpRJH9HZ3ShBzOm21QSAEcba1oSylEel777muIz5DXAEyobEdblqjlDXiB/xjItOwuynDQadkWVUHyIAC80eo/XW5Qx2w==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(7416014)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(261009223027099003)(3023799007)(13003099007)(18002099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	u4Vi5sAnUeP/CNZ+goHVvnSNTUNs2WRnu+0qJEhwZdogndYcSmODzCp1Z9i6+KGon0R6Yaqu9MvB/XwPby81aVEupaX2o7d4SzKhYQUbIuiwuxHZzyClGStMQKbs50c0aC3J8oHJP5gXyy5BohRv7sycfyt33EceYc2O6CCTDZqTLoU4LTTw01VrP5TSIdkRp1FBlyRtJZmvwj/3sgPV016M6vLh7a4Gd8lHPQ+wYMuKWKSpHTHnVcp9Hg4tw71BalETX8DBFbsCy06WtPQmPRNgXL9Ztyk+kvG7VdNqDKKYnvPP7IGvbF78a2gornvDFICTGRbXhHgTGuuL3CdvnB+U8jSrY83mcdPlNmlE0aW9sKZzLyvG9eXzE7bFKvHAigDYZ4ngiOmuggx7mFHGvBVQoi5iGBcm4bBcY+OFZmU7ee3s7N+latmalaEvFuHO
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 11:35:55.2610
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 44526bc3-d244-452e-2f63-08df513197e4
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY6PEPF0000004D.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR12MB6363
X-Rspam-User:
X-Stat-Signature: ikphbc6p4d797nthi1t9un3m7oehm7p7
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 1CE4240009
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796297767-740405
X-HE-Meta: U2FsdGVkX19ODChejSXVEPk+gjRVSGjNIATcLDYjJmYrsXoXKtQCdwIey9AyfoYCI7Bmt3QyH1InjkswT8OJp0meZwrspixtwlOc1LH7aKK789PTjixuCtYrYbEbYPyXuz0+dUOUVwnlm/tZLCXhR083j3PxR/4E0Venlbkaq1ICUR/Vp0Ryc7JoUidpi6C8mQUNatpdP5APJLWSav1p1BHTDhdXD8AkiYP0SnVke9tNyXxcmAmzh47rrQOxXd/w/jFsM9toPLtxdF+P4KMFq3yxnBsPr+LxJNFc5F7zTREvVD5SgY0MyFJiefewS/ZcdHJ+MpE7pVVtbxkke1KgriJOZQH9giG3+pYToZm6i+6RgAigkr6AVOjeDVjBOQ4XiaSeHWcfJjTfZJeU360+x7UJsa1Ow7LKT9z84pwFeKWo/d6IqsgHyMv7oWnqaKECkoTOnHee3mpjg6LncwboG/myZ/35sT10MBIcHf3v6Us8sNZ1vyONj8kfdxONOdW5GBguPx1PTLpEWfVBCNqsP/i7gtQci5AAw1KAkQp41cYPSJLic06MgLoUG41JkEn60yJGe6yDZvmVanBmFXvseNCLQUeRs8DV2T1Y+OIWRWz48M1QOTeVypjXVEtyTYFPmmiZ/OzZ/9yIMPbOsxoMqePsyvHA9WlWcYp3bHWw2L5+7WTjvg+Il8uzkQb1A5ppFgvVs7CPnxKooizuHTNP938X60VF4z5HmzsrAr9mW0tFGWL67NTEdu7O++GqYKxHkimMhFZ6r4gpah62MfIhi289IYd6kBz51yI5ogCOwSk0UMBA9QEcNqhn5L+Xg41So7i1qzzv6Y+ZxBq179g5Gez3crxOGL4SUPU2+XREeowBs4kK2aLZGzXUv72babg+LQkkzG9PW6MDghjZob/W8dxXAXs0Nwy4dBHlwsvn0qaLK9v4HvqiaMCXnw/QJsc03qo15KiYBJONSSEvm0G
 i9YdwA1V
 zsjltAi2f0gY1uN6Kee7D5oTwCa6agLHlVKsw8S+MTqItjwgaxNGXdiWr+hzC2XkRug6Z6g53RDIghkzeXGBuiiv+ErYy1Oa19xwNlU2k4+qwO9Skk4VPsKQNynNWTDDHRqxW80w8PpUBdbf9n5+OzojEHMpKsiOvB7oL7Yr6jaZsiuKWl5v5fakufEhCeA8ur6ca8i02epXT5YNkZQ1I2+fadeoCYKp4zHj2mK/ittaOpADD1fyyTNSpe6FZKX14OagQyG44LKIglzs6FvNSSoZ/gpYJIzFkyXfP060NDz+swn13JqGGVpEGVMwsCmSGraZC5pB3Qhh6HMKC9qfWO6BPLN0nvoG1C2fQU2MlJ2Y7LDZJubUKWyd8l+E8HJUrsO27hNnqpqSZDsv9bJWUCDk9JkblaZElWAtxVq6SUy8xA0Vy+zWtcrwHs5rrsQkIi/3e4PHlAkdUhTWxCxtroEBcZEVyiltXIytOos8NslXVdwJ00k2DRn4/DeS2sKX6QxAaPdS4yOUaxubr7VNK1sbp8ak93mocNCZUse2xWvW2M7OZeNwecniyVwlbVe9erxDCI9pT2d7K/Xu5VuX9WEJXkZsXLj4HIRjD/bLmeP3xYhj9B6kwvaOVaCD9t4UAwPsxYod1lEBxH9eF7gy5FmpziXdHPvnGivrC67zDDYFSaieEn6sI42q20qTdxOTg+Oc8BmPFvRovX7+VpKN9oxa7kDr20sgZ6Sul/Oz7bhV02fU9IL5YFTP7Wh+WagQNhcwqVaHCmagwFfrfkp57Ofg/JYpotP3GrPuP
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
options are best effort.

Link: https://lore.kernel.org/all/96be8f5a-8f65-48ff-8263-1d5d5f706354@intel.com/
Suggested-by: Ard Biesheuvel <ardb@kernel.org>
Signed-off-by: Pankaj Gupta <pankaj.gupta@amd.com>
---
    v2: 
     - Document mem= and memmap= as best effort, as suggested by Ard,
       instead of describing the unaccepted memory bitmap.
    v1: https://lore.kernel.org/all/20261125120301.223907-1-pankaj.gupta@amd.com/

 Documentation/admin-guide/kernel-parameters.txt | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index dce9b8f3ae98..9636e662fed1 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -3930,6 +3930,10 @@ Kernel parameters
 			in above case 3, memory may need be hot added after boot
 			if system memory of hypervisor is not sufficient.
 
+			This option is best effort and may break the mutual
+			consistency of the various memory descriptions provided
+			by the platform firmware.
+
 	mem=nn[KMG]@ss[KMG]
 			[ARM,MIPS,EARLY] - override the memory layout
 			reported by firmware.
@@ -3971,6 +3975,10 @@ Kernel parameters
 			Example:
 				memmap=100M@2G,100M#3G,1G!1024G
 
+			This option is best effort and may break the mutual
+			consistency of the various memory descriptions provided
+			by the platform firmware.
+
 	memmap=nn[KMG]#ss[KMG]
 			[KNL,ACPI,EARLY] Mark specific memory as ACPI data.
 			Region of memory to be marked is from ss to ss+nn.
-- 
2.34.1


