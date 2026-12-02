Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 75965606A32C
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:58:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QG04rkhX
Received: by kanga.kvack.org (Postfix)
	id 92A776B061B; Wed,  2 Dec 2026 04:58:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 901FA6B064E; Wed,  2 Dec 2026 04:58:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 83F666B067B; Wed,  2 Dec 2026 04:58:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 6CC9D6B061B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:58:04 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id F0E2040236
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:58:03 +0000 (UTC)
X-FDA: 85498592046.29.A150F2C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf14.hostedemail.com (Postfix) with ESMTP id 622DC100010
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:58:02 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QG04rkhX;
	spf=pass (imf14.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796205482;
	b=eyS66XuWHhpdohb4O7IVO3y97Ee3G+zmOaXEEYdwF4BflNjzYQU1IEn5MFXUdi+tF9s7XB
	+WenH05F2wCk3AwBOBa/MU2+VyYHUSHhA3wyjFuQB1MNkuLyvu5AKmWD7Rd9T7B1OxJESb
	jXLewKbuxi4NW3DQCIUYFnATuY+sR80=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796205482;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NdXh/oHknoZgMgowgIVuT8EZDy33MM7N22K7VxfD0Z4=;
	b=6j8LLIOxa1FQl0qahrbBZ2lXpsNvTp9FVXUVYP1UufnOj8frPUtfPP/Q6cst6jy6iqodni
	PKF/aGkKwLyifeiIFb0rh0mzjGtbJHE58YBm1IymHur+NY4sZ5KPX7IX60R0dmkLiugWHX
	ZGQpkGMaqh3aT6hbMapC+37/GvQ3QcU=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QG04rkhX;
	spf=pass (imf14.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0409D626EF;
	Wed,  2 Dec 2026 09:58:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C65E1F00931;
	Wed,  2 Dec 2026 09:57:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796205481;
	bh=NdXh/oHknoZgMgowgIVuT8EZDy33MM7N22K7VxfD0Z4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QG04rkhXfnyCWpOFKRc7F4HXUCABK/sRn6O0JXBUQbUncZTioTsUgo+zJ3AQAR0qp
	 MtSo3KZuNNydTpcZDgd2UH0FRlsN7+OsZxhJ/6AVZO7QiNkqLCFWZNJmx1UgK+Ew+s
	 fBq6p83voeS9FvDXVefRXb7mE/t8pPMX6k2+70VOdP1F/7Vj2UhJIo4q6Y4gtemv3K
	 21pljAwFkH5CBZ5SAwN4d2ZarXob5/Wm0Di3yj9gnPj/hBIvoT1nhGj5QTfzsXUghi
	 Ua8UjodcC2S/Y02wGQX9i/CSH3slNzGVLoPAGwMmb9QJHgSoeKJXfGcvTieSWZN9em
	 korLGwXx/XLtQ==
From: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>
To: linux-coco@lists.linux.dev
Cc: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Joerg Roedel <joro@8bytes.org>,
	Marc Zyngier <maz@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Will Deacon <will@kernel.org>,
	"T.J. Mercier" <tjmercier@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	x86@kernel.org,
	dri-devel@lists.freedesktop.org,
	iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org,
	linux-mm@kvack.org,
	kvmarm@lists.linux.dev,
	patches@lists.linux.dev
Subject: [PATCH v11 13/23] irqchip/gic-v3-its: Resolve the default NUMA node explicitly
Date: Wed,  2 Dec 2026 15:24:36 +0530
Message-ID: <20261202095446.2029567-14-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 622DC100010
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: z8kccsf4p45ouir5c7tmy4fqrny5sxr6
X-HE-Tag: 1796205482-956208
X-HE-Meta: U2FsdGVkX1/Y50xwX3GoXNrEwmvZaCAZ5WRp+k8rSO+JrLAZVF8zy0++b6+wijWuSSeNgW4cTOrasmLn9yoEZEgjdIzme4vFPCoChfiMJ7J4PN+oRwWJE3F9A4tCv3DR41Z3CpovRQnaEWYJrukE8wYdjhCXIsqNKM9+ieIGCck34dqhN6qgDbitRaSNCDUsYoCrbozvwW5MBNfvfTxCH07fs9aG54sc/Re/LrYWvOt7h1fZRzPhc0uwwU5x7XtMdeaTsInnZtImht7I/0IYoOCScoqWqPK3/5/1y2BdHtCKk2v/XBOjjV+MDs/XnW1yuu2i3qAS2bnfMQmoCFd2Qm2EEpjNbH8z0hr7uVjwIOdMX0fSAg9KiVN5gcin14LWTcXQGknBO/mcN4R25Jule03/0dwa1AX6oYARut2qVne7UoyGAg6/1Hex/Gw3r3joHZALy5/drtwUuGdHLk5TenQsusUL0Rm9d58FH7ELlfeHSmJApAofqm040WnkKSr35+IjkEKxCjeIU3IKSXT/cNHERZnmAdOIhnrXbXYCCisRVVWf7hs4bHl12HifDJR7Jc5cx9H1+IjN8JwGynxY+LDH6vAK/R9vuaT0nevYp+1XwaY3kCTFQbVe+x3te4OVhHuGMX0kMy9jGVEpNgWK3jEmRtIb64c226XBO3p2fX+ySBicwRFj8lkbsMWw8NXxbd7mplEI9WDe41xenWm1tPtL2GKAy0NC2q67bGAo5yy/sA9fY+Yd9hzUpzziNyD4rzNzVcJPzJUbm2Q4Ml14Y2i+2aUKCpBE6obFR0YaglrwphnxaDbm4l31qhP672WqskvliC7E4taly+E8ABb9jD2B+R9eBMAxvEUpu8cCVyDIgM4Ao7ykxCcldYFio9wP7UU0s608sQTAH4ioQNUWtLCnENyum350e36h8z2+h0Ea7rpadMvFYM3t2ZCelYsXRlLe+MVjc/UUQzTxDMf
 mmfkMAhv
 vDj8AK2JUbOsezgNywNfXYV2GqqvAsQf8Czx3mrfLTCV0KhvTtdj4N62QEd8eU2bEAGkH1JcLeLghz2bVvRASMp12aGfVPPt1kJQyrz+sN7f/p2w+zjVb37PpgAcHCTTUqEQytjC6Jf63RIlJkanhr178XXDT8Ety3dAeng8crhWorpRS1VfpgzMQvcXmKP56dC3OadQf/TmbeGkxfwyEEY2+QD/HU0pG/0zO6++mH0BlI+hJ4C4JjMLtS0ZLRAzhBHP4bkR01vGbc5PzI4ZT4qmD4JfLLSoVna9VrtJWxYnXfgn5qST2SZyfSqzzayoYcy1jdUEXyHjUgx/fFhvgwkC0h/4BspQWX4QLK4NyrsqOMjQzrGTR3Kk4TLKJV4E8LaOCT2nTpkYbFk+cxmPCwAR9v39k7uX43q5nmtdlAtEWfuDrng7nwUmMceU/HjRTvsraPgRCZGlEGWAEkg5bDf6Zhl6QKN+XqO2W5Q/CpI59mWT+n7tEVZDrJg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

alloc_pages_node() resolves NUMA_NO_NODE to numa_mem_id() internally. In
preparation for switching ITS allocations to the CoCo shared memory
allocator, resolve the default node explicitly in
its_alloc_pages_node().

The CoCo shared memory allocator interprets NUMA_NO_NODE as a request to
apply the current task's memory policy. Resolving it to numa_mem_id() in
the common ITS allocation helper preserves the existing
nearest-memory-node placement for all callers

This patch does not change the current allocation behavior.

Cc: Marc Zyngier <maz@kernel.org>
Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 drivers/irqchip/irq-gic-v3-its.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/irqchip/irq-gic-v3-its.c b/drivers/irqchip/irq-gic-v3-its.c
index c952c069f937..ada5c30af41e 100644
--- a/drivers/irqchip/irq-gic-v3-its.c
+++ b/drivers/irqchip/irq-gic-v3-its.c
@@ -32,6 +32,7 @@
 #include <linux/set_memory.h>
 #include <linux/slab.h>
 #include <linux/syscore_ops.h>
+#include <linux/topology.h>
 
 #include <linux/irqchip.h>
 #include <linux/irqchip/arm-gic-v3.h>
@@ -218,6 +219,9 @@ static struct page *its_alloc_pages_node(int node, gfp_t gfp,
 	struct page *page;
 	int ret = 0;
 
+	if (node == NUMA_NO_NODE)
+		node = numa_mem_id();
+
 	page = alloc_pages_node(node, gfp | gfp_flags_quirk, order);
 
 	if (!page)
-- 
2.43.0


