Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3B021606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 09:29:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Ff/vWzlP
Received: by kanga.kvack.org (Postfix)
	id 016666B05C3; Thu,  3 Dec 2026 04:29:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F301A6B05C4; Thu,  3 Dec 2026 04:29:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E45D16B05C5; Thu,  3 Dec 2026 04:29:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 37A016B05C3
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 04:29:03 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id B7A421405C8
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:29:02 +0000 (UTC)
X-FDA: 85502147724.23.2C21789
Received: from mta1.migadu.com (out-81.mta1.migadu.com [95.215.58.81])
	by imf21.hostedemail.com (Postfix) with ESMTP id D09111C0003
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:29:00 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="Ff/vWzlP";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf21.hostedemail.com: domain of hao.ge@linux.dev designates 95.215.58.81 as permitted sender) smtp.mailfrom=hao.ge@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796290141;
	b=mn1noU1BI9mWJndFrWJdKKCkl98FY7xMvLsQ2NYUtNvi63PT2l83NiQkaiVa3/Tbi0nQ8d
	k3VABbD4jBiW0ecDWuBgaXU5RNdt32aOkWC5x2B5qEua1t6Za1DNcgWKVNQJIDHhEQaZV9
	n5Y3KFzejYEGMRF364RcFyK/I6bC/gc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796290141;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=d8GPmNrrbDyVAn3i8pP3Irq5ZXZX7zbqtdgKc3xpyyA=;
	b=Gv2Lpxeqwz7pusYdhBR48EURlKC4iQ5KIcMH1qO324txlKZXlJEFHuXJYU29GuoK7JvyvG
	aiYrRZykihe6jeyx5JP18ASNuWgazNK1dyTCfP2qNDQbyBZTGsyBQevh8VoNNVDW0UEXgo
	3vCdm8s6Y48a8qmnu0+zhndx7ZacSYs=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="Ff/vWzlP";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf21.hostedemail.com: domain of hao.ge@linux.dev designates 95.215.58.81 as permitted sender) smtp.mailfrom=hao.ge@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=kV3VwCyfCvJMLMAaZdOv60N3vXq9IpfkDxA+THuP2XI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796290139; v=1; x=1796894939;
 b=Ff/vWzlPRHPBKF/mxdwHi0iu0Ee/Sf7neeIJNGzj1CEfImyVxI3470V/3bnjPf/BwD9wYeNb
 vgxS6JTDKDYw4SKYJmiVZyJ6vtOhNznyevEkn/Z8DvFr48miPnG4vUOrC2p80/b8bJN7UczB6le
 Z9L1Tf/JJFUvaSn/s+DNtjW0=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 0a5f493f40565407;
	Thu, 03 Dec 2026 09:28:59 +0000
X-Mizu-Trace-ID: 0a5f493f40565407
X-Migadu-Flow: FLOW_OUT
From: Hao Ge <hao.ge@linux.dev>
To: Suren Baghdasaryan <surenb@google.com>,
	Uladzislau Rezki <urezki@gmail.com>,
	Dev Jain <dev.jain@arm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Alexander Potapenko <glider@google.com>,
	Marco Elver <elver@google.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Dennis Zhou <dennis@kernel.org>,
	Tejun Heo <tj@kernel.org>,
	Christoph Lameter <cl@gentwo.org>
Cc: linuxppc-dev@lists.ozlabs.org,
	kasan-dev@googlegroups.com,
	linux-mm@kvack.org,
	Hao Ge <hao.ge@linux.dev>
Subject: [PATCH v6 09/10] powerpc: drop redundant unmaps of failed vmap mappings
Date: Thu,  3 Dec 2026 17:27:27 +0800
Message-Id: <20261203092728.157806-10-hao.ge@linux.dev>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261203092728.157806-1-hao.ge@linux.dev>
References: <20261203092728.157806-1-hao.ge@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: uta3jiydhbnim84iid75gnwxohuskq19
X-Rspamd-Queue-Id: D09111C0003
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796290140-185553
X-HE-Meta: U2FsdGVkX18bGplXrHH771D4HQe3MHJlseWv6+ds2h2f8JMsYu7f7xztFnk+5d6gRPTkIio/ssDvTZojcveunx/IA3wwnz6dkwq2e8/3KTjbc7uF5mTJW5iRxMMJQpz2OTZjYfVIA9XpIISzXrCszFfDIRdADaXmbFb9ZI2tWOMMlzD6hhXNdxXAzl30ur8ICsqGR4LaLhhaX8LvI5MwmiGsmN97JS8ows0Q5eTmrUPKuxcGdBumwP53Z+4waw9cG0u0Rh3RBpQ5ge+fAioCmZRKmRO2Mm8kBEFEVwck2LEcGeKjUIRI/OJNecYtabQa0nkBdKFXj/otcMUTQ6duiTZ1tZYVbjXR61mUSzsbRksc0Ams1qkNg80p/3GQxW/nIC/FQYBno4HqEOL1KHdUkeMK8lcqPTVtQdIgkcuBmPlOqwlXNHwae3Ea+i0LMOCq9dIeHnh22+/lDpunownffyqg4+C6lcwAUii/JZH6i/11qlZUo93DHYr64oAdVmKhw7t+DSKnfepD+muYJdv4vS3KLYAoPLBJgkxzk7PBykE1Q4jgSN26Gwr9mgFmwKqwluXiovn98WBBxi9F+0y83D1gCKqGr/RqQVQnkMtsbS0Lq+s8UxXwcx649tbXqjvShkkGajNa71OL46HkqSQbiFReImPkQDxfhynqd4ANpf68iGoQltuitiUC0OAXjBDb04Y3MTgbb2swCr3KW4rXvCMJMjQQgEPO6NBp/jTYhjOVl4Uqv3LwWEYdjPTByd7EhgaYwEmK5TWUiZEIWFb1mzm/xNaWHuVmY9pTG/2YNjhz63/b+3n8eXaAYWbGqHl903HNyp4TckcFuACEI50kSa7STxCqbBEkuLbX1xQv2aAD51j3adfUt0/hPxfiA98bJRnp07LVkbAkABuRcRAy7uTGyMQZYsPVddnmdVv5WYzf5TyyrRcjTFHgPlSC/7sgZ1QMy4DoQA3g16m6Ygo
 EEXsEPVX
 3a/4IP8yvi5qoXBT2m1KMCgrYlPk2LCDkvyyJcfx8V9mcnfjB1qjeRLYNZMnh/C2yAmgOU5Knt0xtT8VN+ZLAtIDA9pa7sYP7O2WgGxnb4UjO7twr4AM6i5y2gGuvI0W3yihoXVjbLcW+Ejzubgh6x0np1E3Cm3fsQ3v41sZ4srS2O5ZZ5L3AGVnHZdPvec7HDDh6AJ36VpkOCmyFGv5/d+jmxS7Z4dXEL/nkGfHVYPcbUy9FhyGVS1NGwiDGEmSIsobmz2cQdVYcYgyFysB6KjuMiS+U7kzFrCeS5SklvUVB5kLY2gBTZ+NlygrhO/Z4Sb83WiEd8T/y6mHLWSgQAaXt75A/E9zjc9cvU7sgtYVxf42rk5BsnfpfcQelrljzu9yd1Qz/Q3RSJCAuItgAnbTsnJUo4Ewb5SWCz5YDx0qILx5zqRuAcAmtfGj4vaunkdArcH+5xKp/xO4pojkEBHPQmjNtCgply8iqPaMBwMKavyoPj9HTDL2yRBAiUFfCvanMDmtyi5YcihYLHdZ8vXbNmeRH1uBeb/KQMHQu8HR0W0Q1wMNBIfof0Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vmap_page_range() and ioremap_page_range() clear the PTEs they
installed when they fail, so the vunmap_range() in remap_isa_base()
and ioremap_phb() has nothing left to remove.

Reviewed-by: Suren Baghdasaryan <surenb@google.com>
Reviewed-by: Uladzislau Rezki (Sony) <urezki@gmail.com>
Signed-off-by: Hao Ge <hao.ge@linux.dev>
---
 arch/powerpc/kernel/isa-bridge.c | 5 ++---
 arch/powerpc/kernel/pci_64.c     | 4 +---
 2 files changed, 3 insertions(+), 6 deletions(-)

diff --git a/arch/powerpc/kernel/isa-bridge.c b/arch/powerpc/kernel/isa-bridge.c
index 5c064485197a..93029d85e6ea 100644
--- a/arch/powerpc/kernel/isa-bridge.c
+++ b/arch/powerpc/kernel/isa-bridge.c
@@ -46,9 +46,8 @@ static void remap_isa_base(phys_addr_t pa, unsigned long size)
 	WARN_ON_ONCE(size & ~PAGE_MASK);
 
 	if (slab_is_available()) {
-		if (vmap_page_range(ISA_IO_BASE, ISA_IO_BASE + size, pa,
-				    pgprot_noncached(PAGE_KERNEL)))
-			vunmap_range(ISA_IO_BASE, ISA_IO_BASE + size);
+		vmap_page_range(ISA_IO_BASE, ISA_IO_BASE + size, pa,
+				pgprot_noncached(PAGE_KERNEL));
 	} else {
 		early_ioremap_range(ISA_IO_BASE, pa, size,
 				pgprot_noncached(PAGE_KERNEL));
diff --git a/arch/powerpc/kernel/pci_64.c b/arch/powerpc/kernel/pci_64.c
index e27342ef128b..f74269636d5e 100644
--- a/arch/powerpc/kernel/pci_64.c
+++ b/arch/powerpc/kernel/pci_64.c
@@ -139,10 +139,8 @@ void __iomem *ioremap_phb(phys_addr_t paddr, unsigned long size)
 
 	addr = (unsigned long)area->addr;
 	if (ioremap_page_range(addr, addr + size, paddr,
-			pgprot_noncached(PAGE_KERNEL))) {
-		vunmap_range(addr, addr + size);
+			pgprot_noncached(PAGE_KERNEL)))
 		return NULL;
-	}
 
 	return (void __iomem *)addr;
 }
-- 
2.25.1


