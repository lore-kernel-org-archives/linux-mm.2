Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 877F8606A330
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 08:31:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=y7kq7uVC
Received: by kanga.kvack.org (Postfix)
	id 117336B05B5; Tue,  1 Dec 2026 03:31:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0CD376B05B6; Tue,  1 Dec 2026 03:31:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ED1D86B05B7; Tue,  1 Dec 2026 03:31:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C92E26B05B5
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:31:17 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 65D72140D7E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 08:31:17 +0000 (UTC)
X-FDA: 85494744594.19.913220C
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011027.outbound.protection.outlook.com [40.93.194.27])
	by imf30.hostedemail.com (Postfix) with ESMTP id 4231C80007
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 08:31:14 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=y7kq7uVC;
	spf=pass (imf30.hostedemail.com: domain of shivankg@amd.com designates 40.93.194.27 as permitted sender) smtp.mailfrom=shivankg@amd.com;
	dmarc=pass (policy=quarantine) header.from=amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796113874;
	b=MsZeV4llr/ZnQwWTD2bZl+UPJl+gnWAMsLZM4c3yU7+7n1C0zGAPr0BJKaG1EfBp0dLcWf
	lNcwTmfnO2fn+VVjcmbHG4hu7fLobbJ8/1gpkKPwtEI5Bg5zoCzwv6fqv8xtty5EJDFYPT
	8KKWmrHQg9uQ36c5wHRSjaXAvnGpfS8=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796113874;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XQYKqdoPrOA2scclbkFEDMptJfZ7HHy0ynDeqdj6dOk=;
	b=vJQ32tagCx0av3TayYdbbQCiHNk4CS25SFrcTRoVj5rV1uL0xjGO3nGp4BT9yyTqNPtwLt
	Qs1BM7t5Nh3DJyYOzkDIREIZvfBacVjjWVVgbHkzA9JuzMzQxu2ZaGNznLX6Gtg0l611qy
	jQqoHV1RKo8+QBXWjdtySMX49NtS06g=
ARC-Authentication-Results: i=2;
	imf30.hostedemail.com;
	dkim=pass header.d=amd.com header.s=selector1 header.b=y7kq7uVC;
	spf=pass (imf30.hostedemail.com: domain of shivankg@amd.com designates 40.93.194.27 as permitted sender) smtp.mailfrom=shivankg@amd.com;
	dmarc=pass (policy=quarantine) header.from=amd.com;
	arc=pass ("microsoft.com:s=arcselector10001:i=1")
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YuxJHw85iuw18eFHPXtN33Gv6XU+78uqapPi++utaLXizWEomNxdGVd8gjKgI4chts0+L7W8LTzXQWklnGEaMZqRF9gCaEAlb12UhsbObrPSwcUz0bsSXpU17T1cKUAHdXMd/goqTabvfIuupVnPaw4crHiGdsqpjiJqPF/xzoxg35Zut/cBSvGm5+IZ5PsHr18Jp3jw0C8mhxH4/BfeGJp9uM4xAHiV/rHdzUTnIoZzAm3/U+X+Nwf07ch6zN8tmz1Qf7KEZYeL+RSiqmQaZ6MMnYV434CKm8v53CIw5VBhAoqy07kt+cfiRwJJWHZS6d+eZ30IE8Xmpm1vPjhuDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XQYKqdoPrOA2scclbkFEDMptJfZ7HHy0ynDeqdj6dOk=;
 b=mzVU3OZBXdvcPaNgzFDiRrhRhy3FN638sRmcLhXd5il42k1uEbugE1XPa9fFSmmEOodfDCIGFA/EwwlPpdg2Rz2pfw5pENE2rsWOIY//ZdXK4Ig6aTTZdxsioLd+IvOXTM+f1BcJOR2YKRdl7WtrojUIRijON45bsP/EENm6atmrjusDaz+0olEeOtaXhGcxGU+YIkPQxl8kP0LhTB1kn/k4HzG+NSMBfezoDpf7zwubSgXsprr6vc9uRj3qKtv+XRFeDhN3BJRH56VHaMgHnpq7/qMDja/4l4rs0DXkn+dUgGk+5Flq2sXAn72Hs5X42MQa0AUNHG3BaeG1UnkaMg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=oracle.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XQYKqdoPrOA2scclbkFEDMptJfZ7HHy0ynDeqdj6dOk=;
 b=y7kq7uVC7C+WTwx+0Pb3XQvzOFZtg/xeE+iRne3CWw6on+p3p7cQYkGvzEB3LEaCiWTBITT6wVMR9uebrcHp3BWpXtowXup6lmXvHOsrRHwL2MhwNl5QERyRyF2m+246mJMUxBZyl9dGZVsFefg/xtcLxWPw6kYm4y6ssmuS0a4=
Received: from MN2PR04CA0003.namprd04.prod.outlook.com (2603:10b6:208:d4::30)
 by DM4PR12MB6328.namprd12.prod.outlook.com (2603:10b6:8:a0::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 08:31:06 +0000
Received: from BL4PEPF000003F5.namprd04.prod.outlook.com
 (2603:10b6:208:d4:cafe::94) by MN2PR04CA0003.outlook.office365.com
 (2603:10b6:208:d4::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 08:31:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BL4PEPF000003F5.mail.protection.outlook.com (10.167.249.9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 08:31:06 +0000
Received: from [127.0.1.1] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 02:30:55 -0600
From: Shivank Garg <shivankg@amd.com>
Date: Tue, 1 Dec 2026 08:29:49 +0000
Subject: [PATCH v4 3/6] mm/khugepaged: copy each folio with
 copy_mc_highpages() in collapse_file()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-ID: <20261201-batpagecopy-v4-3-dd82a573e573@amd.com>
References: <20261201-batpagecopy-v4-0-dd82a573e573@amd.com>
In-Reply-To: <20261201-batpagecopy-v4-0-dd82a573e573@amd.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796113822; l=2271;
 i=shivankg@amd.com; s=20260518; h=from:subject:message-id;
 bh=NCgjJ05VWzuIUapqof5vcQgkrHvuIHPIpHDU/SOuP6Y=;
 b=44q03sZ3XUPmla8YIT40UKliWFTdqcVidqucOvCR7R4TE/T/sC/Ecv8BJWtmAQWHIKS7204Am
 RfKGyJHc1HUCmV9rkzelCwWxXWqhGk93j4O2Xd73foia42WrW0pCcTj
X-Developer-Key: i=shivankg@amd.com; a=ed25519;
 pk=2l2QGTeXuGkZTtfmx0nPQU8iFZfjYmX/ymMojitevx4=
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL4PEPF000003F5:EE_|DM4PR12MB6328:EE_
X-MS-Office365-Filtering-Correlation-Id: afc49022-9695-4cad-f346-08df4f857185
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|36860700016|1800799024|376014|7416014|11063799006|18002099003|921020|22082099003|56012099006|10067099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261021123027099003|261021121427099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	5jlmboTUA09tt+tcdN2nbRjpg7021Jvug5CmNRjcxgvQjsQbWnzqyQpkFnbuvlbaWu8F2nIfdAoCRVmpagBhMjO45hd3e2Q+3rBfWS0ZqO5mZjt3H/Ss6U2a30QCNQzJmy106iRadkRatx0cHi3sv8ZWugBZNQEhIkvnlJ4Tlf1HK3iTY8zkBlarospE52WKsjv0dC00pdaSjBxHYVNo8AcgMheZN8TsSjOcWArAIneYh2+5esTK3/+YevmVp52lYbcg2hjLIQ0S6qimeGZEAwn4wh7Gbv3EvRCUaLe4ODcRyPEu4Hcbdkdo7+p37sG3n83vW0GGztakO8WK1giQq370qCh4SORywF6BGVBt1d6h5sPjeGKzWCG6KnsKKYCaIZLP25kwozzYq9BGTKvq8BpPYaQa6y9+m4BcNa/0QD6Y6w6wcVje1bvHvNX+TvUQuPoP/ZbUTNhgrqn9u/aoAkGsUnpSBeyo6VAA2iUxTRig+xExm/vq3u/PAb+TvFDjb/GwAzTbquEX+U3oxc9sAv9KsznP4sk25a9+Np9dixDpBqYLufaqdwHFXr6FASQZaIj1b3gjOwOKpvBcXpyPW97q3WnWZwbpPfdSlf3Dzt3VTQ0zeakQOJbFw4TrAjjIzPwRw7MNVkkv110965Pf+yBO68gnt3CwxO9DP2qr5DwSnHK6cIRW0HnTbdzMGGv1s0qAniFZPAVThR3EEO492VC2qywL7aL26VUBx/ubAJkUIWQocpRaBQppazm/Csss
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(36860700016)(1800799024)(376014)(7416014)(11063799006)(18002099003)(921020)(22082099003)(56012099006)(10067099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	j/BU8rCHC538zTR5xR+QcU2es0JvdhQgmJj6A+RtFHiQ6ibNVpf1HTkvYGBi0X4dUAdnjQu/jrsVAaFuSTxwzj0UwXXZE0/OqMblrmljrFbilhV1SaQBrdX8t6+tT0Zi2C7GsL8yzisvQ1cYO99DKH8QCcpUP/QY+csKiy2ciLAgnRapM1MoUM8SYWBvktEpQfrQ5yZlhOEvkcduD2VOqfoz2PfrFg9MbPc9Ijl3XntgcPUIb2YV+owmiB4igD3mJSKNm+dQCUykWJPoM5Wx4BUhrrm7cOLKgGwE93mXI4BmDDbxaZ45HmnqaTZG3mjEgcEnHn/mYhrP+TQf+20FTU3BAvm75T/5ER/lzgTYAAXlMgOVXAqMPUUnIDZddoZpHUHwbDZsBFXSlUOBGDU0acoH13vse3woh4Xpq4zKdc68Vaypx9g/hz4dB4mnkuO+
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 08:31:06.3419
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: afc49022-9695-4cad-f346-08df4f857185
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL4PEPF000003F5.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6328
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 4231C80007
X-Stat-Signature: hxxni188hq3bzqmabgxk4e8f7w6qmbjc
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796113874-441015
X-HE-Meta: U2FsdGVkX1+C014IaIr8t4m+WEhyN33ruCjKQdSvg0KE6AK4ebIfz7Ly5DhUNYM8Eqx3jdQvYQF4qAsRKw8fMnNHBZqvE8A7i+hwiiCVsUTMPik4puHdIS5ck+gwTEPNinuJfgtGkq+eQUUlSi/4kn8d66IbT283mIE5RFzHcjgdzvCus3jGwY9TIkb1CP4ZfD1RB1CX8r9aRn/2YjpCw/W1BAqNMtZqbciIkjU9UVERU9nXCv8xh1pB7TY2m0i7WqQUBwKwVwtDgBsA9mUk/9xWf97CoRKgcNc/DYkUVztLgxeCfnsLDjuzhXRJZzODGUbzCq99AUCJv+PTr0k1543DYGkrodr0gT75+9WkaPORg+1P5bWvfXDD7/gDVK5qebNPxRkNISkYZZWouK7YYFz8YWIMxUcB4gn/bbzpxotiqSz6F/wrhG23PTJ6OEEfj6UTKGi/OvqXCNw+manG0psVgbCHkHy7dBtOWgHi9ziwJR75h5QK3qkOVOkS3QzSwb4m4/AwnzG8OkujVwf0pmzJ7oD+GMY9EFgEUrk0pSWjYZr5k6OIkop9t3Xsphxql0xryqyqsditRg4eTGePO5tTTvyEpUUmSHO9PemLkgmlr4Miy8lvjCMmyfOS+bFmWUDw/61ix3nM0JmTC44F/twHgBUoR8T3gdCwHjV+dfPkU52g/PccWH6mSOT0NetOjRzdh/ANkvp0W7xE6X70wgzZwA07BMXjDTYt/hyyCglQh7RJhmyDRHA8nrLtbKPybSdFph0BUqtkw79l+D8KM9wq19mQ+MFKNUVA8CCY1JmKAUiMw70n9NlSaA4p3YKlBTat/RorkXBu4THnAMGkSzAZXxDK6R23FpNdlegJIRP/XWPdyhjgNE9erw9G0Nt87inMKt4hzwz1n5vT9r13WggnogPScnvO1zaOkyA5FCjpV47qVystjgFHJRtVfkZB2OwmgBJlauwHZ8A69Tx
 mq9/4Nnb
 mZt74Bxia6exU9uPYYF12aGDpOl5jj3AMOA419uf4oNauVw/qLY9JXCHsJylrYsdR+7Kho4/AE4mdcktlEviuQkrUKpBXhtjLZHIlGUA20Kp3RRnfEn0Bm+VC6SClBcxhid2ZAudRKyCz2rrGyTUM5clMhRnl01ElEAOLOfYzB8OuavFnonCPEsQyPqhap6AkYpemK52Ht6X+SAor7uV/WKZnxHLFPJ+SG6vCfsc6euo48wmq9lVXjvL3DF1RfGgPLsmZ7zMLNdLWym6ao25ce8HGT3dbUUWr7CW7TOcGjeMokUCzYPZ1iqvpN3Jf/gwh1NqvFPWVPEI0LYnOE8MCAOg6l9mKalEwrja9Di4B+5dTi9+7C7Xob+o2rTXbNacqAFMNgmVeEBQYPzdwyY4GJoSiKp6fJ0b8hAUTROwmys9Y9QNMIc+pDjToaO0tpX0z6qWSBpgNvt9AKZAuqJLmvdLLiplIB6L4swzPesS38xKKFFWKsAF/jb5RbPlvex8z/1jOfSxY0zv1iZKhdHEpOawaXZIBdtqmdv42LkAfPDQcyWB9gxyI9lIOpHwgqGKnvRVLIQYXXTdpkXUivGWwFleLXtXjV/JO45qBCjQBQ6nsIIPyZRCGLUWRN0I6hFET5XrN+/dE6hHOqMw5FeknfJXqCY+oJnba5ZpJoYRWD5ZzOoiyfuQ4IsyBYxasdJTFvPXhMIWfNJkihU8sszMmApaG6cvNnl53qT2iV3SKXWeDvQSKMWfzRCfGcBZrX886cd5dexgdBI6CcbLBLFa+MJOsc56qwvx7iGRVjK/8wvFlvHzq0QrjW7bdmcyHajoPt7jxksxOB9oDdSPUy/0cjvnD/yDL+6YDvgqRkDTfEKNno55Q3HApv/RBm3hWzx1+ZBHFrnkc0K0iPPwD/p2s7LUZbA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

collapse_file() copies the old folios into the new folio one page at a
time with copy_mc_highpage(). Replace it to copy each old folio with a
single copy_mc_highpages() call instead.

Where copy_mc_to_kernel() is available, the folio is copied with one
copy_mc_to_kernel() call, as folio_mc_copy() does. Elsewhere, it is
still copied one page at a time, now with cond_resched() before each
page.

On a machine check, copy_mc_highpages() queues the poisoned source page
for memory_failure() and returns -EHWPOISON, as copy_mc_highpage() did,
so collapse_file() still rolls back with SCAN_COPY_MC.

On an AMD EPYC Zen 6 system, a single thread bound to one CPU runs
MADV_COLLAPSE on a 1GB tmpfs file (huge=within_size) whose page cache is
made of folios of one size.

Time per 2MB collapse (in microseconds, mean ± stddev):

  folio size  base           patched
  4KB         234.0 ± 2.7    237.0 ± 2.3    (noise)
  64KB         95.2 ± 1.8     89.0 ± 0.8    (-6%)
  256KB        69.1 ± 1.6     62.7 ± 0.5    (-9%)
  1MB          68.2 ± 1.5     60.6 ± 0.3    (-11%)

Signed-off-by: Shivank Garg <shivankg@amd.com>
---
 mm/khugepaged.c | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/mm/khugepaged.c b/mm/khugepaged.c
index 93d4a6f159e8..06663bb9dbe6 100644
--- a/mm/khugepaged.c
+++ b/mm/khugepaged.c
@@ -2530,7 +2530,7 @@ static enum scan_result collapse_file(struct mm_struct *mm, unsigned long addr,
 	index = start;
 	dst = folio_page(new_folio, 0);
 	list_for_each_entry(folio, &pagelist, lru) {
-		int i, nr_pages = folio_nr_pages(folio);
+		int nr_pages = folio_nr_pages(folio);
 
 		while (index < folio->index) {
 			clear_highpage(dst);
@@ -2538,14 +2538,12 @@ static enum scan_result collapse_file(struct mm_struct *mm, unsigned long addr,
 			dst++;
 		}
 
-		for (i = 0; i < nr_pages; i++) {
-			if (copy_mc_highpage(dst, folio_page(folio, i)) > 0) {
-				result = SCAN_COPY_MC;
-				goto rollback;
-			}
-			index++;
-			dst++;
+		if (copy_mc_highpages(dst, folio_page(folio, 0), nr_pages)) {
+			result = SCAN_COPY_MC;
+			goto rollback;
 		}
+		index += nr_pages;
+		dst += nr_pages;
 	}
 	while (index < end) {
 		clear_highpage(dst);

-- 
2.53.0


