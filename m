Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B402B606A337
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 17:20:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=G6d8HFDB
Received: by kanga.kvack.org (Postfix)
	id D612C6B05C6; Mon, 30 Nov 2026 12:20:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D38646B05C7; Mon, 30 Nov 2026 12:20:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C27EE6B05C8; Mon, 30 Nov 2026 12:20:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 5E0676B05C6
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:20:48 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id ECEC81A0A89
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:20:47 +0000 (UTC)
X-FDA: 85492450134.01.E8DE47A
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf21.hostedemail.com (Postfix) with ESMTP id 1D89E1C0012
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:20:45 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=G6d8HFDB;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf21.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796059246;
	b=4BXVj7tKU2kTTErUs38GnTysAo/IO2ULXPRAMhujvn9v+uqH1vPO4vJJBmGlkNfWB56dlc
	Y1zJXm/J21TE0Zjye3G6a0TxZtzB4VJLyMHz87bMcEO8FKSl7Gs3Yx8BYNJ22rXuNoT28O
	8CxaU90Rc/PL7Z4YRXbGCI7oOf5NIN0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796059246;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jLsMKeXy5f8m29maBRTPf/rXymBgI6fozfGJSdFHqI4=;
	b=5CbrRYD5WAGNqIVemP0L60LtwTU6NphgleyBH9MeEU34/OSGtFZGZlpgY1DP/WsI4WOdve
	iY/LkLIOetyPZa+A8Vzqzx5J+h0Dqkzz0n22T+seemPRFU0Qj3KszWsrXwPSvaVkRcvKzh
	l+rhMhYTr2JPzadpj1r2cOQDq6ePBkQ=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=G6d8HFDB;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf21.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 89554169C;
	Mon, 30 Nov 2026 09:20:42 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id CFDFE3F86F;
	Mon, 30 Nov 2026 09:20:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796059245; bh=h8uFJoFN4sPze3ooOsYh9QfWjCYGi3MCja1R4RKgRz8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=G6d8HFDB3miA5Rk+eXu7QtPtvGgRQeiah9sRUlsmsk4p7NpcXvLtUcVaf4D6ozOon
	 s2R88Skwu8G0Im4IOqLNZxj5DtCIujCl2K3RFTDOdLImxyqDBppmWCmr3fF/Dpgjm/
	 3VTfeUVp0ToWAG+isAm5VVxNTotOJt9p98rBQAkI=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Mon, 30 Nov 2026 17:18:42 +0000
Subject: [PATCH v3 09/20] riscv: kvm: remove stack copy address of pXd in
 pXd_offset()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-dummy_ptxp3-v3-9-456081a8ed0e@arm.com>
References: <20261130-dummy_ptxp3-v3-0-456081a8ed0e@arm.com>
In-Reply-To: <20261130-dummy_ptxp3-v3-0-456081a8ed0e@arm.com>
To: Russell King <linux@armlinux.org.uk>, 
 Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Arnd Bergmann <arnd@arndb.de>, Andrew Morton <akpm@linux-foundation.org>, 
 Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Barry Song <baohua@kernel.org>, 
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Wei Xu <weixugc@google.com>, Johannes Weiner <hannes@cmpxchg.org>, 
 David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@kernel.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, Tianrui Zhao <zhaotianrui@loongson.cn>, 
 Bibo Mao <maobibo@loongson.cn>, Anup Patel <anup@brainfault.org>, 
 Atish Patra <atish.patra@linux.dev>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Dave Hansen <dave.hansen@linux.intel.com>, 
 Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
 Borislav Petkov <bp@alien8.de>, x86@kernel.org, 
 "H. Peter Anvin" <hpa@zytor.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Jonas Bonn <jonas@southpole.se>, 
 Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>, 
 Stafford Horne <shorne@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 loongarch@lists.linux.dev, linux-mips@vger.kernel.org, 
 linux-arch@vger.kernel.org, linux-mm@kvack.org, kvm@vger.kernel.org, 
 kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
 linux-openrisc@vger.kernel.org, Yeoreum Yun <yeoreum.yun@arm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2080; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=h8uFJoFN4sPze3ooOsYh9QfWjCYGi3MCja1R4RKgRz8=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDa/5/gszXNCoM9KU5123VLymKvCw4Ybm5mLew
 5jdDoUzLy+JAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw2v+QAKCRBt1cPRWsUx
 My4QC/442RwZnIj2CcIoucJeNd6WW1YYDxgHBCvCg0Id2q9zSSyqNcXxYLRe4RKIQxJz9p6loDy
 Y1luLlFAODFOe/KdqDoUflO5/q+AurFvCOsXiTt3pWFkrApDzJ/2wKJTEXqSRWwepy3slOCTkWF
 UMzezwkJ5fzJNzsVsLcn1pqLk5ALpcp5oohw5oX6KUeYQIJVMv1uiHiWQs+NPFYSLT8CckZux9p
 hhxJlbEMvxQ/YXLgwIOWj0T3hTZxmsYZ+yVKvnKSGik3QCaISDw5lidbSmfhRPRWNF91NU+wMok
 KXb+bQ1CmknHvNd6hAwi5Kj9tPVVSI5o6TOzthCk8bttToxtJMxu6AMJxsZDpICNOm4T/2zRel9
 Qa/Ji35usD+kskzncKeumNbg7Zs7zkEgPhFZ8nQkDPz3F9k3S4Vzpl3EPqSW5WNgUk8zjTFpXYO
 Xtj48FQ44b4SFYl2QcohmDaIjfoMs/HApgXsZ0tbE2f0VT3WVrkVuqbY3RALXXTexD+is=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-Stat-Signature: 3tm4amq6wuykdz6zsfzf1bdhx3indems
X-Rspamd-Queue-Id: 1D89E1C0012
X-Rspamd-Server: rspam06
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796059245-743879
X-HE-Meta: U2FsdGVkX1/rpd4H4cRSIMn5NVqEHS01LW7rtyV+7Mj7vcAyrum7AnaOnZ80XFBJa/7qNOvT/nDqC+4U62jwDMuPMfzGq+beESHNajFHBHHOKK7S+NG8TFiCgo6YFemY2r0Zh8GWMXrJ2xIOPy4XEbPqUzsYZMHskGG88nt5lkjNWt8qk7/bqThZQWQPBrcbj3v6Z6GLb+lVWHXY1Sc/qwL9ceuIVty1yRH6W1u6bdo0IQhiOG4A2WYYZic5O53as8eVBxbff1RtCAGPdhCdqUYHqTkkA3YGYj0oSGEmUbo6gnQqGfeYdcpoPvQ0GxI30bQXF1lnXbM3lKgMNfQ3hSrMczsHh4NlySQDUi9YpPMXR9w9BWHE+xVcsbBSmSLcQuJUPGA9okSlABtHxSLpD82XZyKvDDOzgpMPaIMhyfTDeSyjQvWKEUFqqj8o3ZwtI62b0VzX26jfsHtjUOjn8kS68+zJ4XeskXtOe1SJVZYi6oX8x2kDw9w2A15k8Yx0ahoKEi4SMWWtLfMzTWwQYd5WqVt2+g+BZqP1oByR2pSG97FFvg9AnoMkGd83jwx7APUmJP5viRNLQmIAwfu5+bhcZ863WRdfn4/4D2W+8CkNPhyqrLBXZ2h4TqsHTI0Pluv/tZ7eG1njYEEk900FaBJ57HDB+fYQmq5c3c2JTtOzfBQCcPMx3giufZP37buyX08RaJDlHogBaFbnSTSy7/CVjt6MXMb21KRmFEVK5d5ggW8ZSFPrSZs+IRerosuIKNnQ4W7vHuqXMtrSAHnCEr+pzBQQv1LrL3q+8hi9aVrZtC68Is0b/GOe0Xi65ZDVK1mhjBlLz8kpoPD6xUTCx/Ljkto0V6Eyy1JOKgBGq/Yv5LajNT6s7tHTfizvSJtvHHDvf1chkQOHFykNLUXN6hNIofWhDBM7ow61iQG4GMxsi0/bhdKzlOIgsUE+MI0/1OlxGBKr8PIg5PtWXWC
 PLFlq93G
 fDVjUij5cJVpYJPL41lXoXmxHdMuZ4zObRZo9LepISd1C6QkVdKlR9K8q/AL1sj4A8rVhkIQ3kGB0NONrdrkdIwno0xlD1Lx6cx3eZ+nW95gzvnqx1v33lWdimf7DuobSmjbLiYYAAXvKP1BOkKhAeXdDNEsNg+TXNCRHdcWx/zwuaZAQtU/ibuZ/IvJPB9TrmNVlFJ5IEMifXzQHKMnIjP5i7EpEhRU09NbO1PduTGR8X8NNV8N7Hs2goFBoctFi48X2RmQMy71CqX9m/Dzb3dZWEz961HrLjev5u8WJVc7joLvK86oA7uE8LlZvagc5auAYA/Uk769dXY+yTIV4DsvIvxrPbLwNfBkhg5d+HhFa2wR2yj0hLzYuzPIT0NVfBHKScejqrGVmFVTasr8BO17ERQoLxCgRaC9CnTb1kcFo/8bMzHrT72iWIHiW9O/Y1fP/sUsnu0NwJP27NVW3Npjow0k0hjkOhrPE/MXhvoEEw/sAzCUULNu1QYG4Fx27YiclPqhiJAnqQTHZpktLmXgtPcSBKLofAeqlUMpdjjCyylY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The behaviour of pXdp_get() will change with generic compile-time folded
page tables. To prepare for that, rework get_hva_mapping_size() to avoid
use of a stack copy of a pXd and pass it as argument to pXd_offset() so that
the folded entries value is ignored.

Replace direct uses of stack-based pXd values with pXd_offset_lockless()
and there should be no functional change.

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
---
 arch/riscv/kvm/mmu.c | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
index 738d9ee1eac9d..5d5225f006ee5 100644
--- a/arch/riscv/kvm/mmu.c
+++ b/arch/riscv/kvm/mmu.c
@@ -450,10 +450,10 @@ static int get_hva_mapping_size(struct kvm *kvm,
 {
 	int size = PAGE_SIZE;
 	unsigned long flags;
-	pgd_t pgd;
-	p4d_t p4d;
-	pud_t pud;
-	pmd_t pmd;
+	pgd_t *pgdp, pgd;
+	p4d_t *p4dp, p4d;
+	pud_t *pudp, pud;
+	pmd_t *pmdp, pmd;
 
 	/*
 	 * Disable IRQs to prevent concurrent tear down of host page tables,
@@ -469,15 +469,18 @@ static int get_hva_mapping_size(struct kvm *kvm,
 	 * value) and then p*d_offset() walks into the target huge page instead
 	 * of the old page table (sees the new value).
 	 */
-	pgd = pgdp_get(pgd_offset(kvm->mm, hva));
+	pgdp = pgd_offset(kvm->mm, hva);
+	pgd = pgdp_get(pgdp);
 	if (pgd_none(pgd))
 		goto out;
 
-	p4d = p4dp_get(p4d_offset(&pgd, hva));
+	p4dp = p4d_offset_lockless(pgdp, pgd, hva);
+	p4d = p4dp_get(p4dp);
 	if (p4d_none(p4d) || !p4d_present(p4d))
 		goto out;
 
-	pud = pudp_get(pud_offset(&p4d, hva));
+	pudp = pud_offset_lockless(p4dp, p4d, hva);
+	pud = pudp_get(pudp);
 	if (pud_none(pud) || !pud_present(pud))
 		goto out;
 
@@ -486,7 +489,8 @@ static int get_hva_mapping_size(struct kvm *kvm,
 		goto out;
 	}
 
-	pmd = pmdp_get(pmd_offset(&pud, hva));
+	pmdp = pmd_offset_lockless(pudp, pud, hva);
+	pmd = pmdp_get(pmdp);
 	if (pmd_none(pmd) || !pmd_present(pmd))
 		goto out;
 

-- 
2.43.0


