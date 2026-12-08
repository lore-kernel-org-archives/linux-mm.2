Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B0BDE606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 02:51:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lhbfhvz3
Received: by kanga.kvack.org (Postfix)
	id A0AEC6B05CA; Mon,  7 Dec 2026 21:51:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9E2946B05CB; Mon,  7 Dec 2026 21:51:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8F8D86B05CC; Mon,  7 Dec 2026 21:51:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0980D6B05CA
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:51:38 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 85BF5A88B9
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:51:37 +0000 (UTC)
X-FDA: 85519290234.24.E6D9574
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	by imf20.hostedemail.com (Postfix) with ESMTP id B72621C0003
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:51:35 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=lhbfhvz3;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf20.hostedemail.com: domain of chenwandun1@gmail.com designates 74.125.227.132 as permitted sender) smtp.mailfrom=chenwandun1@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796698295;
	b=THfD/hIxnJUT9okA6UygzZ/5JLpBreg5VvaRXhLUQDWntfM7dC9Rgo1GUsscT598rHuEHt
	OBb+h5JYuna2X4b6KhKg8wFoQP/qi/fR7mTPDswoGKzZ0U/FkcGEU4ansawPuS6rLEkW2C
	E94YKSVRhIsRmizvah4r/G/uLWxZnUY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796698295;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=53F2uF5A3JUr1k9FdAInmIWxxLKUF++C+JgmrCes5GI=;
	b=y5ZiUy3nz3K/2mI/f0yhW3gW5UopwFE/omLpqQASs2DBopOnUGiXrPvHcatCrlMpLAjooC
	wJ9+EYfAED+S95bcEidwWeYpnb8QsMW0KIyY5MMvXH3ZZBI6Abgq3fjLHLUkX/WDNGOXRQ
	bdRFkwKFjiRpEcZ++IcewX1yYajNhnE=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=lhbfhvz3;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf20.hostedemail.com: domain of chenwandun1@gmail.com designates 74.125.227.132 as permitted sender) smtp.mailfrom=chenwandun1@gmail.com
Received: by mail-pj2-f4.google.com with SMTP id 98e67ed59e1d1-3b426133d98so1230765a91.1
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 18:51:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698294; x=1797303094; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=53F2uF5A3JUr1k9FdAInmIWxxLKUF++C+JgmrCes5GI=;
        b=lhbfhvz3SpPL+8gpimmWTtYs20b/QRy3oMSnvX0HJstzbNNpK2WS5mhfkFd67h7rVe
         W2lD34sOwktoNth15Fn2hHswJSW0VL70vmATd50RyGiSWbZR34aiI2UllrQTVsiquO+S
         03NihMyjGL//9U3XI/XDSMdKjGrjG1wfdIC17DjUqHzSPEQBO7DpKnNFZWHvI5imD1jV
         zDDD92ps0dwX8wLEZnBMG4Kjcv5Sn436aDToUovIbD7oN33zmrvspqbaTThaRDXhHlDH
         c5dNdlUv8s6YvMQnt1dVcOq0839B2WyQdQBPg4v1HCTlTUTmXKHUuBjra3b/ZyW87kCg
         Tvkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698294; x=1797303094;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=53F2uF5A3JUr1k9FdAInmIWxxLKUF++C+JgmrCes5GI=;
        b=zMPc+S1FNIcWpRE+tc2SDsLNHxZyv1Q8Zhyhijpt0sqrIJ1rjyekj8a5zNzDfGf35X
         8fwVAXIjaD17UT4Cq743hBLA7WYLUpO3nBYjsbuLY2ScdyUIGfcXBzyd349hUYHvLjyT
         aDDFVXtc8PwmIeMwdNRcNfrOTu2493bEyvfdyKbLLOY2YLOIZu55I24MqGAKKRCmGYIt
         ZClqAYGOSpEMSCcTZafwTBHfkPS1uG+otb1uhIPOSAqz46e3Nv+mt/naOEtQvqmMirZt
         Y//JGoX0x+vHl7ztBrqe2T6ixHbZ/4ciWwZu4JIJnHdZ58ynVowi1gY7YVISxFjRAg7F
         6Xgw==
X-Forwarded-Encrypted: i=1; AL+hErEdXMqRfMgqXhIqxP9BtsmDsWtQlcpn+FUVG5gL6k4YclPJBehPaUO93eK5K6+D3vc9p41p7mH3Lg==@kvack.org
X-Gm-Message-State: AB4q+uErPbMlRpIZ0jpYfi+Es7qEvQXGaipdpqvLXwHJU4PGjKSJ1ekQ
	oHzO6GSJprEl+UUr8OqJ0FplovWk7W7lpwIj3jSOCby3v2PtYqTVzvT7
X-Gm-Gg: AZFdTZfSpNXRV3jkGf/1OEfbyxCPaiItbUQq8iEqsoBa2YEEdfMHwlIiZ4nvK4wxD36
	fNAHuShvjFEYcDl113oZptMZ0W+tndAnM7H/4kNu7OQq02LgGXWZX1nB1Cj/cFV5crZAiBc0KHa
	bZkMt8giAsLYQZ3x0a4IktQFFBLQf4eqqIdh5HtBjyWFYQyJpXLVtaUu8nuv7qJUuufVxbMsIWs
	TGwqHLlwiexKXBMcjoAZPaNbhzPMrWaIK3qO6nE95xjFUcko3F2HcBpmKWPI/8BDXpohb9Gu0xA
	1bXMLSYzJvcwhOC4mmYZcqwU8TfohJEUS2MS18/Go9+vsQn6/yFvVxYLYiYXjm7aMPBU1DN4UGZ
	4UsSO1k/JCa5lrQGqeyzaLLLD+O8uuJ0lJ60NsEZB3WHtxD48WZV9L93NmbrMNYTi4ZeBgulH3/
	2QmLTtQot93nnQUWuMYNvB7eyc8Yp1Gqag9qfeKRGIdIkbAiuSPCsWT0Gob8IG/ElV8Y+V45O4c
	uXZbqVBCEWDCGnQUe7OynIvJCebIX2cVyQKykJ14czVOGoGi55pMTNe/9OfOP+BJNkZ+n6gxjFH
	E0OII1RpdLIVDBMQcu7ZJDjalpO8hw4kIgyHkDK6iw==
X-Received: by 2002:a17:90b:53ce:b0:3ad:eb15:aed9 with SMTP id 98e67ed59e1d1-3b5e0536f8bmr11213344a91.9.1796698294473;
        Mon, 07 Dec 2026 18:51:34 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm648721a91.1.2026.12.07.18.51.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:51:33 -0800 (PST)
From: Wandun Chen <chenwandun1@gmail.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	robh@kernel.org,
	baoquan.he@linux.dev,
	rppt@kernel.org,
	m.szyprowski@samsung.com
Cc: catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	chenhuacai@kernel.org,
	kernel@xen0n.name,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	hpa@zytor.com,
	saravanak@kernel.org,
	akpm@linux-foundation.org,
	pasha.tatashin@soleen.com,
	pratyush@kernel.org,
	ruirui.yang@linux.dev,
	robin.murphy@arm.com,
	ruanjinjie@huawei.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	iommu@lists.linux.dev
Subject: [PATCH v11 8/8] crash_core: skip MEMBLOCK_NODUMP regions when building vmcore ELF header
Date: Tue,  8 Dec 2026 10:49:32 +0800
Message-ID: <20261208024932.2843062-9-chenwandun1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208024932.2843062-1-chenwandun1@gmail.com>
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: e8jp4siopxjd7itqrqq35t7q1tmyytgd
X-Rspamd-Queue-Id: B72621C0003
X-HE-Tag: 1796698295-166099
X-HE-Meta: U2FsdGVkX1/W37Zo6s4HiR2p881hayZSvIgIQEuxE/8CnvekmMF0KmS+ViBE4F96piygKCRXVc5ZzajVdpDbtwZW8GFw055nl3chA0ueAGoHozQliUJXV+SiB4KJvnROn5MHsHnLspEx5b/8NiGsXHqtqRh0gAd0TplPyC8MMNoRqeQaiYvO7r+LjJOXSROembS0m8oEv2dZbYGPbbEpIx0VSCaaob4JWyFz/sTVfHB3EhA7dkIbiONZSTQA0pA+LjILY85nawKksJOqtA7w10jM7pLenVWAxSUWRV/Ur0LyovdZOByrPl4ywldZm+bucgcjIoFW9UM7+cCqHgzfAXywUJepN/jgiQarbs0y5oN7yYFLdaL/WR0F643wRqtz6C3o38jPkTByyH8qKFjLj2WVW2YdMz9ZOaeMsRExBgbqqGfNpmLgd9L53eKkIlXg2mMfAL9J9GGU0ovfpWCH9aY/OT7lWRmdYyj4VAX4MY+/YxX+LwoHtIZt9y0qDe+sgdLf1npqnvncV+UiNnGxCuIMPh7kNTpnVyk776I8x/VOgNpwGbvro26FEgYzUoRlFcbWM2GKxXUSnM7T1p91b6tFbbL32XtysL+LV2PxucqnADROGyDiGx94Ro+AazD89ZGsyyGFbBJS1kvy0RRpvS016qVP9/Xis1JC8uIIsWE6tXX/15MSBB2NkMjfT2liAhuFmg2yXBYPgigVyrg+z8QALAHKTWVrFae7CFV3wFcD81pQCmU0Tr+TcTAW0D8X+BJUifHkTmPu4iYR1+5HcRKLnm41OFRvySuqzjXU8+IJgtCenVJ2rSeZIkowMJx6pnKgRUsM0NC7ooV/Vw9lbbSO2Q75DBwayDvWz7w8X9MxqAl98qhnNn0tnKTAjKYIA+LAFa0f/O553/JM+REXnLsTu/TDVsy7Q2j0flXGg5o538I5McFE9SxUORD0ktEHnjd07GtbWg38Ka3dCdQ
 2D2LeqPE
 DpOYc18GJvim07kIK2D+GUmAeOzFguLFSNJOV520J3FPFuqO0qxTCgA8JXdOds+5S0z4E3vRV8QDkez+vnIX2swiBiggFexk5qrepDlTE/0q6iJ7jZNI2bDL3oJvpFh5ZCd92o+Xk91n13eGzUkxrPO5ZBIJehSvKvv+dnRBkKIPHwrKBCOyWjnY4vmslZnDnQQe76aHTnxj7YbnEB7OKW0ubG91xEPUTsKQ0jMBlxT9HedDR7uZwvZzxnqKM2loNNkKTCvGmlmMqP1pQD62zEKK+BGgIWfvYNsxjlQZmw7R7GBaRrOWA9u+UdfHjXISmuXDEOEfIlDK/A3BKiPwZavb6ginUksQ92Yt11tG1YUyw79AcfOfTXJtOF/ZU49pR3AbEfp+ZjrquDUgEGz99ax/blO3KuTlQgxWtXhCWF1M8bL24EG/Z3TJEpLS9Yha434CKs759hxRASQ8RoNsW3rkx4nQltawz10DAk8E9LudHyWdfAZbMK9HfV/gM14RpEO1vHMKHUQ0u7WVrb9rwA5woXTdSFs3EAXAB3HDFPDYDiOpWS1aVxAfiaocXiLRCFiEkEn4cl/goVgkKW2+cWOt+tMwigNZEyq5g/8tyE6Sa6QAK1mGOq3xJlL3Q8eBcIEg6VsFKe75W9poh0uPFpMJtzJnxIAd9cZqWW38oUbmiS7dKAguvPkhcpBlUoIzNiREmNcO0qNoobk5HgKT1Ueb/vsvgl0ie5oRJ+KNoMx9Ah26f3LUhlX6anDp4Yq50XnvJlFfPc/6yNJbWCKpjflk8KpbYApHdqV65F0LtWoIx18hHPFTFjuD5Z4S6koOYIovCrv36z2rmQPyucWOH1fA+yUNrU7V56HfdT0M+hLqbm8iCWFcnW56mLazTTvdwtFTI/P2ykGK7PQ2+Corqj4jDiaN2fIq8rp8p
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wandun Chen <chenwandun@lixiang.com>

Reserve regions (for GPU, DSP, ...) carry no data useful for crash
analysis. Exclude MEMBLOCK_NODUMP regions from the vmcore ELF header to
reduce vmcore size and capture time. crash_should_skip_region() now also
returns true for MEMBLOCK_NODUMP.

Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
Tested-by: Meijing Zhao <zhaomeijing@lixiang.com>
Acked-by: Baoquan He <baoquan.he@linux.dev>
---
 kernel/crash_core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/crash_core.c b/kernel/crash_core.c
index 394a0bbcd01e..edb3947fc313 100644
--- a/kernel/crash_core.c
+++ b/kernel/crash_core.c
@@ -283,10 +283,10 @@ static struct crash_mem *alloc_cmem(unsigned int nr_ranges)
 }
 
 #ifdef CONFIG_ARCH_KEEP_MEMBLOCK
-/* Exclude NOMAP regions from the vmcore. */
+/* Exclude NOMAP and NODUMP regions from the vmcore. */
 static bool crash_should_skip_region(struct memblock_region *reg)
 {
-	return memblock_is_nomap(reg);
+	return memblock_is_nomap(reg) || memblock_is_nodump(reg);
 }
 
 unsigned int __weak arch_get_system_nr_ranges(void)
-- 
2.43.0


