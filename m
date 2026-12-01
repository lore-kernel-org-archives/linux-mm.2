Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BD4B6606A686
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 17:08:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=enNFmfva
Received: by kanga.kvack.org (Postfix)
	id BE45B6B0646; Tue,  1 Dec 2026 12:08:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BBBD26B065A; Tue,  1 Dec 2026 12:08:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A838E6B065C; Tue,  1 Dec 2026 12:08:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 74D876B0646
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:08:26 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id D02F240F66
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:08:25 +0000 (UTC)
X-FDA: 85496047770.20.C925DA5
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf14.hostedemail.com (Postfix) with ESMTP id EFA8310000C
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:08:23 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=enNFmfva;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf14.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796144904;
	b=krBzqnpHiZi4r8qhhR18H7ZTQqVWV8I21jHOgRzMVhM3ELhEu85VIqhP7aqqblsJDGUjeW
	odGGm0ujgz+vg/DDN9186rihP3DDyWtEmc110L1pv0K23PMfGR7aseDAKTdMSAaKt9S+kI
	y0009b8/S5S4NYBDm/Jdam+845BbC3w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796144904;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WJKXydm3RcZqe2swptu8gjbuaO5y1v2wEvf20UDfTsg=;
	b=0bLUErbWH3K+XjcpPTdhZAaKW42nl02YRjZHfVoCIPl6vpALt64aZV0CWVCDNHoYiMbLE+
	df0wSWmrOPE4jHvCaV0U0SKZ1vwAxUsDabwNXC9zZ/yJ3g6fff+xM07Em3bA5BtZG4d5cP
	yJxQE305ywSB5QT/W7Ptps6blABemrY=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=enNFmfva;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf14.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 422D71BC0;
	Tue,  1 Dec 2026 09:08:20 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 9E1F43F7D8;
	Tue,  1 Dec 2026 09:08:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796144903; bh=lhgzLbwcXpI+isaWkTv9eT0oLI8tcMV5RkIve7EUEww=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=enNFmfvamhTUgzyEzVjW95bpGZb0WRX1PXP7JirWoYBCgoXLvzReXCakOZR3NT1mF
	 QmcStUyS4oJ6Ad9isJGw7glL0MmhPiXGePOqa9Lz9+/079Re9UPS9JOvyV4e2lIgkG
	 AMONtEwF0GCmCNHiiifBrh/xVcT1Ube0a1cQ1/Gw=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Tue, 01 Dec 2026 17:07:11 +0000
Subject: [PATCH v4 09/20] RISC-V: KVM: Don't pass stack copies of pXd to
 pXd_offset()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-dummy_ptxp3-v4-9-9dec1da6a49a@arm.com>
References: <20261201-dummy_ptxp3-v4-0-9dec1da6a49a@arm.com>
In-Reply-To: <20261201-dummy_ptxp3-v4-0-9dec1da6a49a@arm.com>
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
 linux-openrisc@vger.kernel.org, Muhammad Usama Anjum <usama.anjum@arm.com>, 
 Yeoreum Yun <yeoreum.yun@arm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2213; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=lhgzLbwcXpI+isaWkTv9eT0oLI8tcMV5RkIve7EUEww=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDv6+JytxXXV4wI3Q677tsXIQ+4QaG9+F7uLNj
 agc+CaiMHeJAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw7+vgAKCRBt1cPRWsUx
 M20LC/9oVNKlpANgy64GgKBjyZ5H/PXRiZYq88AS9xUbbcZkPSmxaR+Iz0bW8hT7iZHTHq4U+zQ
 baZ0Xuif22gcw9XA+RVQwtcSjW9s8CBe/qkRN7iNi1QEB9vpZWtNdez8kFQbCTDHYvcLzsmpk0a
 XuuDlyFO53cwoxeVyFPRQcoSusjcz6jCrNwFg/59y8gPSd8AA1jz1SgAD2f0dNBT5NDOxws+Abo
 bbpxDX4deYm1oHgJd4CtLOe4/iCS+UGVUZJ0dF2Osvg3KOqBhEXPQjL3Y27ohrwFxsiDUKC/o1w
 lWZhj1WZ5y4qECAUv++x7VGijXWPZHPKKoajEkki+7DO8zbUC6CgARNMWPyCX9/Shfv1gcA4BPH
 ttROsQyjjwUhPoSs6rWNMlhzlQsKyv84sPlw3VI1fP7M8jKbaHPRBRTw6/iazpoTTJ96SS6pOtB
 sXBqGt83Fvw2TrKqfrbGLmYeWCJuCkpN19P55mPySMKcxctD2M5f4tzQpkwQxOj65E4p8=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-Stat-Signature: 77cayumpomj4xiqehsgh7oao67dijwfd
X-Rspam-User:
X-Rspamd-Queue-Id: EFA8310000C
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796144903-929922
X-HE-Meta: U2FsdGVkX19iZb797UoPSFwkUJFZ1+N4QKNYpKC2B+/4c1zJQcGoZKY0nRulodo848Oq/o4vzVjzBAXdHliLuIRNRj303D/yxI7zUz+bDrITkj0QZTAMICgHwN86G+1rXHyMlotgJTampOlVEE++EX2rJiPRovuq/xdt7acHYJWnTNNoQ8r9fz+nfP36pFCfidoZx2ZVZprnXRz0C851xhCbn3Pde0AB7sCpIlzvpMvpb/nRCVvalvU5WCpD+8WDeUzGNLY6414HDaL2sI83K/vgNdGZ4j2WA0qgembzI1TUg2EUh0cQBWMWI0agoOlVl0T1csv/m0dabFklst5kfcYphOgmA1gaFRV4SXnZhVndM+Lxpm1ELXPh7t53mJrRrUe1tB9YkuwOmmnxUU5+9DDMCpiGm64jOqMcluAj+1v/bikIUJxXi7wAFGdqadROkS4yLN5tnsAjamcYsCNxoZmwzI6lI5JVZU/LXldW5U8iXMRMzrBytsB3o7AY78fexlhUhvQZkhzf0WjtvAgXDjWOQC762++hlxQIHMMSKaMCFpUl6xSyK+a22QD2ExrGQysDdjlUctmYrm4DufMoDU8VNXI04S2LRZSLVwUjMsBFWZo7GOC8B55uvYT7EmUIL6zdfO16LC+SAM3c22ZKG/IL5cnNwLwYUigKsNFRUA03uZDngeybkyM8quDTu18zPC3no99FSgX7GtV3j+y6f4dx6pTTDLxx33fY+WyGAogeQ0uDfBQgdlO94Vl7mGjnpxOSmYkXtGiz7RPVGM5trXbzYFsvhDK+h0Ig8J9YUj5C5d0lxLTaFRqhhRQSgj+vmGEEYymTzdOHgZlj9YUzbW9rlDv3/BfGjHhWzMh1ftqr7x93gBpZ+7dcb9I36cXHFgmzXfYlA8DNyxzup59nATdr4dXYYMXxZ7IIP0QmNw0VKz60Piiqol74zJJRoHUTxXfm0axRWKtWKUBJGET
 S1PnU4sc
 e6BWE17V3StteFW1YSAlPF8EdygxxCVxnWg5Nrp4bmFSiMuKk6n+2z4KptT8Lp1vYTTaZFzhnX+GX0pcW1qMlSGCJbB4zeufCijtstokP6+vQ7xBBNgtEcDgDxfNlpjEeLU+qpnO8rwNhqYo2fLbj17QDiOcnOC5UIWO+5oVNoYs3DWHzWiBYQ0Krj/pxKuh06SQ1tlfFK32cWUI/6uhra3ze8iH9ey2HyKmaNuBt/TlFdObtKhHMM1/Js3LP4NoL+VijBfsKEHjIqgpUNYlHE32WkMzK56icKBQfSREY2QttW9pX3waf5qJvjjnij6sFllY5Fh159W5lgSCQcFHk0jeFz3Xd1f57JhPSRS7/JX9cpWL1fPMkbFZTZRzXDTmXGswMjSKBnWcPnCL+IAaazu70ibnWRLD628nHzQaUvEZYOoNpFJ4Bq07NmzdZBEojq47oeeK7CGTVpg0CULkrU+9ijr3m3yX9y8t6cx6hRr64VItynybccLd0JR4XkQ92pP8jtQ5ucmL9K8XxtC79FwxcGH3/P/hZ6StltUHa6uGiWLU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The behaviour of pXdp_get() will change with generic compile-time folded
page tables. To prepare for that, rework get_hva_mapping_size() to avoid
passing the address of a stack copy of a pXd to pXd_offset(), so that
the folded entries' value is ignored.

Replace these uses of stack-based pXd values with pXd_offset_lockless().
There should be no functional change.

Link: [1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c9@kernel.org/
Tested-by: Muhammad Usama Anjum <usama.anjum@arm.com>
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


