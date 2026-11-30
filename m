Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 94F55606A327
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 17:20:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=bLeJOXP8
Received: by kanga.kvack.org (Postfix)
	id 8A62A6B05C5; Mon, 30 Nov 2026 12:20:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 87D606B05C6; Mon, 30 Nov 2026 12:20:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7941D6B05C7; Mon, 30 Nov 2026 12:20:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5611B6B05C5
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:20:39 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 87A74A7177
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:20:38 +0000 (UTC)
X-FDA: 85492449756.05.A54C990
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf15.hostedemail.com (Postfix) with ESMTP id B01A0A0017
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:20:36 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=bLeJOXP8;
	spf=pass (imf15.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796059236;
	b=C40eQZCXGaTeSNR7bdBU+4yC9Ylgjuk7JyfXjSvkSAXCRySx5llULCgUs6v81BSbZT42Ym
	4stnvsj+roCfsB1t1mMyeqUAgsINsIzd2r7h8kBVZ8pPfCe1zXoLtV38C0W4Fcxc7q6Clk
	KFDueKTg3lFUNGMPKhCz36KRrhDDCFc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796059236;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HLNvHrR0Fpj6ftr47GYXDwUrEMv6CUTbezLhLSAnnFs=;
	b=Q+eToQKb+8fCrAr28DJJWxcB3vu4jgGFP1Xsg9RJm3LAv96fLrK5IUhM0hCCZfdDj17zfU
	MQpVHemobBZscw/vgKvljyfMFLgl5VhXPHyqQH+YaHNiN4n32waMZP201Ude9r36MI7UNl
	hXrNJ1E6gS7NExgLzp+PojVVCvzF8qc=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=bLeJOXP8;
	spf=pass (imf15.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E8DAD1655;
	Mon, 30 Nov 2026 09:20:32 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id CCE8F3F86F;
	Mon, 30 Nov 2026 09:20:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796059235; bh=QYmfwdLe215hLGuFdCj5safJ8gxdq3zlW1ht1LiurFo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=bLeJOXP8BcySCffbcHL4UQfjG3jdSOJR7acDU0e3KQwTVQVSIEWSGbpv4+eCrq2jP
	 BIQgHSbQGVPZLrlCbn2Rb+oZ+RFpS/CWD4PBWa+jl4jFSIXg8DhIYVDpkOlFwQjL1x
	 pzA6OVwDBB6zax0Ai5mL3LIRisJO/xvRk1IulBdU=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Mon, 30 Nov 2026 17:18:41 +0000
Subject: [PATCH v3 08/20] loongarch: kvm: remove stack copy address of pXd
 in pXd_offset()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-dummy_ptxp3-v3-8-456081a8ed0e@arm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2052; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=QYmfwdLe215hLGuFdCj5safJ8gxdq3zlW1ht1LiurFo=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDa/5c3KPaaRwn+2xd1+5YpMjbWpGtBz4PlZ14
 9WZybvRJJ6JAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw2v+QAKCRBt1cPRWsUx
 M+sHC/oCjmxeFGn6FqLQDQvGjSrZbeaeHhC06aHDX62jAQk+7NxrlrMSw1DCNFoD1KDTCg/0Z/o
 3nKwu2OS6XQrYVHoXQP71EWjjmucdmAMtQdiddG/D9D9QEnnHFDB124lu910z6PPneVg/TCTfpv
 2ry0xF1gKTZ52yNFh7Qwi0pGUDOmJHAWXnB6QAqF3JZcHy3wHKpofyAsAQvovsOioCy+uoXsj52
 r5LcTHUcBPHONZSakkpgRc15QiOWyKnZwwByyenlK59PYI/H9iguGrPTIKat30hFia4i48z/dWm
 41wJp3gBXyRA7D7x4lof1Q55vJVnBrqOHeOc7kJQkzfEvjpAwyURyQzajnuv5sQjWWWYmoNmpLR
 ZGhod2MABytvhAQgaDy2ZS0/ZKSGufuv73hiydYwxldI9+JuIC817h7X/Wif1N607r5/M/9lrdQ
 oKgH/NYev6Sn3cXo2Ypz9MkygfBkUVN9vitgs6iPk2m9dpeMHpuqTnqPPQRwslE3fTD5U=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: B01A0A0017
X-Stat-Signature: 9hku4negjrog5opbdchudhowysd8wtff
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796059236-548721
X-HE-Meta: U2FsdGVkX1/fjvnuvLHqOIYDXI6mI1gKeXynPpoeZqeHiPm8H+PC2espEMzs+hRiIcARD6+nLE6UKWRd69fjvNekXVoUepB2eOGTKbmt1UbWgeCK7I4n/aHuv31R8Ktd74BlYnxNrzRkdvI+lITuMxCTGwG6DHv8xh0U0OBScE8jAjXfCNeMHBJBK6v3eq0zcM7FwgAyxoR0pqaU1D+f+oS7VpTIHiNByfoIKsus8YH553WoUjizQVPR4k27w+tZXw7J71yXKhr9uirz4CMmF9/WjIFWJT+CQSDBd0vrTPltKGWfPVdLTs8nUVadWCiFz5E5a5QgkHVH2uMhvFFt3ziaJYI9r8yKrzK2m9y82FUm92PEKHy3/RgfsEdhysT/Qwd5qEc2RT14s+ZhivexrRwg3lbR1e6xeWGWmvWzTDD10B9gszXi0Zhs2gCQk/eSNzAIYmwxcWulCSwe7IDQH/sBkh/v1mZDZP0aPNUCOYb535f1chwd/BC+I1to1k2y5sq26T2rOOBgPdYnmAmFnPVvq2FGkbnXI1wP6wj5qfFVgV8zkutJbTAAFCTiNMwHipJDn6SGN0h/SyHAupy2RiMrdKi4aRogv9tauAjUdP1o93ZUjv3vA1LBUbenXoVkX860wXLH+MR6gdr88HSY7JU8gcKwquOYoSRq2aXu0zDC798Vkh1Nyt68BqxpeeGb8ll8/bKpruAkvhvAn3NcP21Vzq9mhxrbRHKcTqx+23qXLDLtZ6MKaId3HE0chIwTYyZ1Oe4CSLon2ImmPIQTMLkmSkvnDO0gmFrdMzhO9QWE+NYsnMFD5O0dZnhR3Xp6SHquA40YllBNrx0jN4qGeAPh8wy8XOGH+6ZgmqRlZ3tS4WzBuMsosAVI356eBqRe0OPjXR7LZw6t+1MfFrGXOSlYb7+kMrVqyo51ZrTywtsKBemUHlrSnW90Pq4dXzrOG2IdHLBtivgbKGkpnzl
 UNaehkSr
 2vLc61gSB/B6ZO2KA4/mV52feJssl/zhr5yUCm/1+TOt3U0g5DcpsDTK8b96Pv//hYPlH9RAAo/aDDj1SfoEDnfunVUMn8iYPBYu3u08VWsz49dgZJUOgXJ8WTfBi/cAGDpU85V3JU18S+/a0vYOGT3yAwbo/Y/NsUzevcrQ1RDEfusI3CEmHFrzqID6wfCDZ5nVcldi7inVKpJdI8Hkf0stjlPVzGKW3Eeuij0PhpJTk3hxCMvgfzl7lc6JSz+FsMf19GT1rDWvwvS6w7S6x23AnSF/yHI4r+s8fcW0ZJE+lWOeIx5EAQgU/QsbNYw1at1zEk0XYBOLBHG80rLgRGtvUIt7IuxhjSVJYF374tXLx/6SiwAvzL2rcWifrZjVYLHnw2s4m0mLWdy1/seCGggWRzN3UO2VoAMGVZQo8SZGvmRi6IJ6WB3EMNZnsEFuTPdK4y+SmvuaqnJPmoSpLNPETKZzjSdAe4dQ8iUp+Fe5TRIvYGdNNUNOIa70IyfTwKTCnIwWJaNjYhMdmDn5o7Qj0kMC9fCb2Mvs63ekwLpnjnD4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The behaviour of pXdp_get() will change with generic compile-time folded
page tables. To prepare for that,  rework host_pfn_mapping_level() to avoid
use of a stack copy of a pXd and pass it as argument to pXd_offset() so that
the folded entries value is ignored.

Replace direct uses of stack-based pXd values with pXd_offset_lockless().
And there should be no functional change.

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
---
 arch/loongarch/kvm/mmu.c | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/arch/loongarch/kvm/mmu.c b/arch/loongarch/kvm/mmu.c
index 64fddd9f0ada1..ab0a06b73e8d3 100644
--- a/arch/loongarch/kvm/mmu.c
+++ b/arch/loongarch/kvm/mmu.c
@@ -679,10 +679,10 @@ static int host_pfn_mapping_level(struct kvm *kvm, gfn_t gfn,
 	int level = 0;
 	unsigned long hva;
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
 	 * Note, using the already-retrieved memslot and __gfn_to_hva_memslot()
@@ -708,19 +708,23 @@ static int host_pfn_mapping_level(struct kvm *kvm, gfn_t gfn,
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
 
-	pmd = pmdp_get(pmd_offset(&pud, hva));
+	pmdp = pmd_offset_lockless(pudp, pud, hva);
+	pmd = pmdp_get(pmdp);
 	if (pmd_none(pmd) || !pmd_present(pmd))
 		goto out;
 

-- 
2.43.0


