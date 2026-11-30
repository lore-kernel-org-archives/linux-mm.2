Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 05AD2606A32C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 17:21:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=bqPpoA2L
Received: by kanga.kvack.org (Postfix)
	id 3031E6B05CA; Mon, 30 Nov 2026 12:21:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2DA226B05CB; Mon, 30 Nov 2026 12:21:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1F16E6B05CC; Mon, 30 Nov 2026 12:21:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id DEE4D6B05CA
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:21:25 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 6C2E8120BA3
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:21:25 +0000 (UTC)
X-FDA: 85492451730.01.5BCF3D1
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf10.hostedemail.com (Postfix) with ESMTP id 80E8DC000C
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:21:23 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=bqPpoA2L;
	spf=pass (imf10.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796059283;
	b=JEUoVGyV+67hJOVYdrF9DV0K/LVWNqSdr4C//DDSX1QRi/mg4tfyxDVbl0/Asc1RbqrluF
	S4f8wIRtvWDuvmViiiHuO01eeizKd/rhv7oZ+GXiSeZrsymQ9wSb5l4Izj4XbezqFwVgka
	vgJ5ONMyNNGfXU5ju4HaahdmJIgz76w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796059283;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eb9H+uxRvArRVVJKhsUr+93SDYJ1x6sKU3xCIma4RUU=;
	b=nq94E6nuZ+yz4869x+AbsI3KOabPGaf50rSbIj2EVlq5Yev86cq+/TgoEOVGx8mPOI6eJr
	YEYXVA3qvJhDBNgG9WetzRYr+fZsB+n8jFUFLT+NNryUgpu3dUh5Uf4LeAyPfx3j993Mn5
	cjRlT5x3nLxCCHgecf7xYmtJhOAKp0o=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=bqPpoA2L;
	spf=pass (imf10.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D61051655;
	Mon, 30 Nov 2026 09:21:19 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 82E903F86F;
	Mon, 30 Nov 2026 09:21:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796059282; bh=zghhBXP63HUkMVsnVTW1BBI8m5GQHzJyarBmwmrVkLw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=bqPpoA2LO4c+2vS2LHceazSXVMWc5raP5voIdef0m+DLUpC281Y/20D06CekHyjpJ
	 tPqJRoWejGCrN3fjZR/9fFKpetZ+Uww0BpWIDiZzJ1ZBbR2I5Acb89zStHpyZ5W9aX
	 NyEvthEPsGKTPgUdvXXXOyf5Bwy2+ZH4rP5XScE0=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Mon, 30 Nov 2026 17:18:46 +0000
Subject: [PATCH v3 13/20] x86: mm: use pgtable_level enum in
 effective_prot_pXd()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-dummy_ptxp3-v3-13-456081a8ed0e@arm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2497; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=zghhBXP63HUkMVsnVTW1BBI8m5GQHzJyarBmwmrVkLw=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDa/7VnPMpwLEqMZ9Po2lV0qQiJlH/TZ1iZL8k
 ORScNVma8GJAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw2v+wAKCRBt1cPRWsUx
 M3qxC/46c8KrVwkV7EHubsP+k61RlF2m6yC+Eyjuckq0QP/wHcoCJ8KY7SoATtVmiOODXSUPHBa
 r5HXSI5y5CeubabXBFRINuy39nfZ7tEsQd2/8+rNwF08GkM9X0VEDCiXzbXj9B0I5yc9RomtTkw
 ltf9rU7aT0ACOb8plVaB3yL2FJM+y2BowS5M77S2aMGDQhSjCrpW7QcdrHwx3xGV/jVUNKWbIA5
 rcA5vOXQCN5MTbhdVgRt2yyc62ZpJfOIpa2iKiRRmmwfonmrVDzyXgsXkhFC1zx+w2s4D1LTEZ1
 h101eOhOmqeZ4xxjvKk30xHjZKeBdq4c/GnzH1UCbSlH3hRkIf08F8fmXDgmmCd9YT7h6nPh2d6
 ntjND5HvmBwl3flQhf5Z8iceUiSup13GuFBSfYNHPR3q6NLrxcLu/FJXUgyyWq+Ahw9+WBD+s8R
 czALMXaB026RopI2Alp8eN0vRl4KyqaQBDhc3LPRJZeiiKrIzUiuPShDmpy2hBmN+OyXY=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-Rspam-User:
X-Rspamd-Queue-Id: 80E8DC000C
X-Stat-Signature: yaq1pxb5qaemf4tyjy9agse3unn1esxj
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796059283-981276
X-HE-Meta: U2FsdGVkX19Jis+jZrYOCo1KvmU1gFzSE1yFOuIPgU1zRW9HcqGwtwJRX/x9gWGE4MH2xV0sfUbGycSZ+4nSdzlZfq5XozeS9w/KtT78I4pbpA0aCsWYVrgbsrExTzxm7XVqD2i14QQHrRHlyw20AyF456h+QD39Kg/O1cw/Hbly7En8Hdcvgu4kHxlN0woc3RZ3cmoS0t35Jn1rM5wyT4Gi/xDhLKFU9hic5k+Vzs5sX6MM7xPwW3xZ00e4Z86xQb+qNCxoMPcM+SO06TvMFaeciTq9Zh/sKxF5R3Yoe8VlVhwLKj8wWNjWz7vM/HqY8gBGea+RL/0jkRvI5LruZgm+OeVGhmufnr71j1wMXSDwYKALnGamXA98mguwOv0XtktFnQiUEixD+cYjARkjj/qiPtECxu10V9k74y0BfHFWvBUr6q33lXqHBcmUG4679HbNJwUvWQFQAm6aNUXbTA9gsM7Dy9HBy45qPblSE6ks3/rDoyzib1HseUlTWNxjd3SWRBTOp0ppntehVvfbv+CCL6M6xJwSoJTl+58rpNVWTwXJouK3fUZBF3kVN8fzkUgQCGb3bClTy2a7Q8zw4lw3vBXVzizXSqSO6u4ootiWO+cTyUKpqLvBs2MmscpHWj84ZpgMFjtzSjhZnrfdmWi66iOWUUKbnYVmf1p4BQw5kqww4wpjJvl01hv9+R53WrLHLD8KYaQJX7+O8VeGFijdC2d3dZC1dI+8il9IIX3dYjWdsO/bMfLY0TuEhnZFieCfImSkYebSr5rdKtqJk73NTUrlvASaPUrDkmvd5sccMU9CH1gatLPVMiGXu28MVgsWzfYQM0Tv2NhDEegDxNTFaGaWN2/qIN3ArK8oR/m/wxULhVXC4KuSY8WmJtJTBDS/IKZ9kLLBaOEYHdI3KHh1JqhrqOYUpCDYm92rQ++hkCW0VupuOuxh1JcOsJSbWSfbfuPazG84Gn7JIh7
 W8xCe4kS
 6MBITKMedcOEN6GcFpM3/6dKqoQVB3hD3W4J3UNp850YOHPUN50UGS+1fn+GoxECbe07UEKajaurziSmWaTRhsGl42KWjBMRH6lF6KsjAUpOD96/KiImgocvVF3getIQJG5Cos4km/Lp3t+gWHJ1k8vG5mvcC+ko5AWB+nZYTqn/oUW9fi4FRwfrJIN9ZSp+c2Rffz9xfwT6pi1AbDPDp0ttCYWRhXYZLG20SpBKqKLv4wIDkabpEGAP3IRc1g7BD/TVHzeKwFJvzQ5hI5tELLeSZvBRp4TNW0PqsI/5wIZnLcNk6G1JdxNcgyi634+y3556nP76F9OKLd4LIpH9kDQo1vDZTORhv/gjq1MV2T+NleE5buH3vIqFbIpqzwUKU3J5KArufOJRVFVIFMwje7hghjDYEIJ9eAlzgv7g4LJq/OttZiiEVRE+Es6zTI6ctQAXtVEiog+8WCZOyGI6Vpz4HnrPXkXtr/ZSGtbuayJsTzRQ2wTfUKQUaCDJinGehnbTP3iVXtuM1aQiIPNQrFZ6riWT+GCPPDmcgzEvoVaoI6xqauddK0D9U6yrHBgBJg/5Gnfebt3g3Ss0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Instead of using hard-coded integers in effective_prot_pXd(), use the
page-table level enum so that architecture code does not need to know
the numeric value of each page-table level, while also providing type
safety.

This also prepares for using generic MM helpers, mm_first_pgtable_level()
which use symbolic names for page-table levels rather than integers.

There should be no functional change.

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Acked-by: Dave Hansen <dave.hansen@linux.intel.com>
Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
---
 arch/x86/mm/dump_pagetables.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/arch/x86/mm/dump_pagetables.c b/arch/x86/mm/dump_pagetables.c
index 2afa7a23340e9..a18a61e732c3d 100644
--- a/arch/x86/mm/dump_pagetables.c
+++ b/arch/x86/mm/dump_pagetables.c
@@ -248,13 +248,13 @@ static void note_wx(struct pg_state *st, unsigned long addr)
 		  (void *)st->start_address);
 }
 
-static void effective_prot(struct ptdump_state *pt_st, int level, u64 val)
+static void effective_prot(struct ptdump_state *pt_st, enum pgtable_level level, u64 val)
 {
 	struct pg_state *st = container_of(pt_st, struct pg_state, ptdump);
 	pgprotval_t prot = val & PTE_FLAGS_MASK;
 	pgprotval_t effective;
 
-	if (level > 0) {
+	if (level > PGTABLE_LEVEL_PGD) {
 		pgprotval_t higher_prot = st->prot_levels[level - 1];
 
 		effective = (higher_prot & prot & (_PAGE_USER | _PAGE_RW)) |
@@ -268,27 +268,27 @@ static void effective_prot(struct ptdump_state *pt_st, int level, u64 val)
 
 static void effective_prot_pte(struct ptdump_state *st, pte_t pte)
 {
-	effective_prot(st, 4, pte_val(pte));
+	effective_prot(st, PGTABLE_LEVEL_PTE, pte_val(pte));
 }
 
 static void effective_prot_pmd(struct ptdump_state *st, pmd_t pmd)
 {
-	effective_prot(st, 3, pmd_val(pmd));
+	effective_prot(st, PGTABLE_LEVEL_PMD, pmd_val(pmd));
 }
 
 static void effective_prot_pud(struct ptdump_state *st, pud_t pud)
 {
-	effective_prot(st, 2, pud_val(pud));
+	effective_prot(st, PGTABLE_LEVEL_PUD, pud_val(pud));
 }
 
 static void effective_prot_p4d(struct ptdump_state *st, p4d_t p4d)
 {
-	effective_prot(st, 1, p4d_val(p4d));
+	effective_prot(st, PGTABLE_LEVEL_P4D, p4d_val(p4d));
 }
 
 static void effective_prot_pgd(struct ptdump_state *st, pgd_t pgd)
 {
-	effective_prot(st, 0, pgd_val(pgd));
+	effective_prot(st, PGTABLE_LEVEL_PGD, pgd_val(pgd));
 }
 
 

-- 
2.43.0


