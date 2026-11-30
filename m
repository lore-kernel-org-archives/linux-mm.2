Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2B6FB606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 17:19:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=IG47OP8r
Received: by kanga.kvack.org (Postfix)
	id 3C25B6B05BA; Mon, 30 Nov 2026 12:19:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 398D86B05BB; Mon, 30 Nov 2026 12:19:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2AF0A6B05BC; Mon, 30 Nov 2026 12:19:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id AA5F76B05BA
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:19:40 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 3872DA079F
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:19:39 +0000 (UTC)
X-FDA: 85492447278.06.545DA16
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf02.hostedemail.com (Postfix) with ESMTP id 4A1BB80015
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:19:37 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=IG47OP8r;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf02.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796059177;
	b=IzJBiMxxnW7k69YVVurmuyPCsfnNThPvpZVvr1PK+0zIQuFIkh9d/iFCzlkXSw0C38ygXP
	1U8LTMEUT8fScxFdxLufdmXgkIbEKjGDCNoMS2Gl1rP+7cx02mRpI85cOfKUDFXvJgDBri
	q/o245p/Acf6j0EzlAcLHRG+V+ta7Dg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796059177;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PaFeIcY8jJTZJxwBJzZhsFjZVAt2jLUrBOdIwSqkawg=;
	b=uKgI69LK+QZkbYs47QzTYWrmPuieb7bQ9ivPZKHTW9kmvPNhY8sp6gYCMtU8bAtRvL9IPl
	hib313cxRHKsi4MOIOBUM8Sd7ltEV7229M1/9XpWPi6X0hl6qggEsTMbOSflT6E7c7dl2k
	P0wcsTRaS/3cAZrlek6CIr/FaZFE864=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=IG47OP8r;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf02.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 6C2E91655;
	Mon, 30 Nov 2026 09:19:33 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 122D83F86F;
	Mon, 30 Nov 2026 09:19:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796059175; bh=quNX9zIoFfJw3bVRc20VYYhiQejsxvmjFN2Os/gJcwA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=IG47OP8rcxStYY2UHcWe39RqRZa9HrHwBcTGGes8VVqJz0jfRdPeKaCToCo6Y0L+y
	 /TzC97sqLoScn9q5pWwXKfWPhUUkn4BnrQ+7jU2+6A+vGKKTpMkna0pEsebRSMM54h
	 OXD3tDymzxFQqalM4FLdmnsBv0jjQXqBQ72hsIHE=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Mon, 30 Nov 2026 17:18:34 +0000
Subject: [PATCH v3 01/20] mm/pgtable: define
 (pgd|p4d|pud)_offset_lockless() for folded page tables
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-dummy_ptxp3-v3-1-456081a8ed0e@arm.com>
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
 linux-openrisc@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4675; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=m11hv1qaiaXC7qE0WzoPRrJrh+dOgnPkeuL8YOQBUcY=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDa/1A+QKELcvJwtrFvsXG81fXNk6tg86jlsEO
 sVWAzWpYQKJAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw2v9QAKCRBt1cPRWsUx
 M8d5DACFujWFIIIkyFZ0yIoZJdLDOBQG3vNpCOfnoy6rphrk224PVoWTfk6m87AWhwHtG5zC1ke
 qc/P9stHcIVlxBN7euSiZBP09gjIWcyaj1eGWrIhjlaR3ZxDUzWvunCQ9LY8SGcB5WE26HCLll6
 L2EGurLTd2rc3Wn3ZyGNd9p7kmUwohduBnuiE3RbzC3T3claQr7bs2w7XT2TSAZRDV7e0u/dm4A
 OFeGR+diS2jg0dKS48yp7erbXz6FOqpSNuaOd0FfpmvFrnnpr5Dq9AFotQoA5A+DBvLz1UIKr+7
 W3ebVN5jzzbL2qIygQccffWS52TIUr7iD0oYjUWSiBQ44XWdPVOo1OV4GiRdEBjAxZizkQY0qsT
 xAooVwlkw5WiXl6noxFt5XIG/W5yP20MYwr1lzhOPin18L1zHyV6vnNytpvI5jjPz5L1Lc34MTz
 zLgPeideWGTJ6lfVuZyqcsjNIh8sZiYW2aLO8FENKuiSHXJGC/GEnwuejqF8f1dI6twQw=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-Stat-Signature: agn9briohc4oubjo6oq753mx7wpgzdrb
X-Rspamd-Queue-Id: 4A1BB80015
X-Rspamd-Server: rspam06
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796059177-342804
X-HE-Meta: U2FsdGVkX18yYbwlQizpjq3QkP8trmjwYYURuYIB2MVhRXbjXuUHeVNpTbisMol6VEIn2Wf2EvxM8Er5Pm8bPp+EiHPdOce9e/k7aiwBx5lMc7mmocTf1bVASWIcPt0hg056ceqK9b07hf+Ttb3pzPAi7/hRx8UnWZfzGPpGc/7myC+RTxVBbC4AnVQBKiIVhgCGFk3w65SQiuwvVey8oeMbLQCCyIkeeAxONmEwZnWL/7SdTKAb23JI8xwzLWQPhXzXhjBdKq7pTIHOx4pwkolGIsLzKbYEQJ380GX00XkfqhpfgYe4Ui9ps//fa2CNWUC/5DkR25SBVjEMzHWZp+xKcKAXH1GJzvbAAF2NkY2GtM0OpU7/Y9vkYM7vy/gLo6GOq2IPdosfH9pCZ1zrGOJ2K4603sgFPKGWYgAEZ8FyhTFCLXo2GvtLhmrcdgBNMm4NtDuVajUHuCNbKlAA7aCuP0nK9CLJtn+5kxusVmYsmfTjha7FxFzGCA3dqSp87DPIR6yOpFv2u9peM+/1dmXyFYhS3m0/7/TNK5Uv8H5q8z5r8qRb6MPa8XY3tu4Ia1VqRLtWjNlhaSh3R3j5BG/ym2Byn5V/oXPwHJWHBmJS/HF0bvZrewkBlaLKhMZc1iio3vI9G1CI7ZOEFiNPsaXA5LiSGDNaKaXWrtWFUHOf4l+nf43Im7YvEBK3i0F/W5Yq4lQv8a4a9XCWUH2BSWqe08LKRVL1Qp+1l++NNKWP+wWgSP0j5Gm/N3C6+4UzRWlMGPppIR5OwjlQJZa4u4hZub/OIRhORUJhxSMEeJ4rquPWoWReChlfzT3RiS8b3RMlo6sowspecM6g4VH5qmnIKpx4JlSjBY8At2YYxs1cOmnYRWPkZu3WOZHdwyhNK6sqpfhWfcZDuMLXppG232Zjujt8w8HtisLAfak9tAgp9/dTnKpkIhxAVzfEkCD6KbWuqGag3u9U9/+/xl5
 PyacoQNh
 YBg6WTF/TSqlDRO1329WyLFQhwouM3SkO7IjGn6/qIFUBflLZ1mMfrCbltcRxHTtiHQXBxeC30KRtbY1fbCFpefgNYZIkVbEOEyAufGyQVDbO8ZsEUrJnvFnJT2vGYeVO817A5w2Hc81rFH5xEAASSnB928rdgG7ykpPav5ANXm/lB9kRsYsifa3w1j0APGx1HML2mtWsOsOZQXvct7GbTXML34guGLy0LCQsJ3nOl5bkzY2zLuqTEvQ2+D7XkQXHJzNvFm+oF4/r55+JLGPtE8+RdhAxYMxDfI4S07r86YCoxPK5ZiaYfU//vw6UHjRq7by+6a34eBbtX9wCz4CdU6GKnaxX498SjpcyQHHYxawo4zRgCrzlcT6+kncwmkL932ZulCghV1E77f9CNNMbqCYpzwI+wKEfxQtV9/1ro3FLFuw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "David Hildenbrand (Arm)" <david@kernel.org>

The default helpers fallback to pud_offset(), passing a pointer to the
stack value.

Let's provide variants that do exactly what (pgd|p4d|pud)_offset() do,
but ignore the passed pgd_t/p4d_t/pud_t, consequently not working on a
pointer to the stack value like the default handlers would.

With this patch, Drop the arm64 custom variant that did that. As it documents:

	Note: reusing the original pointer means that it may be
	dereferenced the same (live) page-table entry multiple times.
	This is safe because it is still only loaded once in the
	context of each level and the CPU guarantees same-address
	read-after-read ordering.

Do not document this, as the double read will be removed in the next patch.

Also, this patch fixes the pXd leaf recheck in fast GUP to read the live
entry rather than a stack copy, ensuring that concurrent mapping changes
are detected when the pXd level is folded.

Fixes: Fixes: d3f7b1bb2049 ("mm/gup: fix gup_fast with dynamic page table folding")
Cc: <stable@vger.kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 arch/arm64/include/asm/pgtable.h    | 23 -----------------------
 include/asm-generic/pgtable-nop4d.h |  7 +++++++
 include/asm-generic/pgtable-nopmd.h |  7 +++++++
 include/asm-generic/pgtable-nopud.h |  7 +++++++
 4 files changed, 21 insertions(+), 23 deletions(-)

diff --git a/arch/arm64/include/asm/pgtable.h b/arch/arm64/include/asm/pgtable.h
index a474c9fb485ad..4ed6c2cd91b30 100644
--- a/arch/arm64/include/asm/pgtable.h
+++ b/arch/arm64/include/asm/pgtable.h
@@ -1141,29 +1141,6 @@ static inline bool pgtable_l5_enabled(void) { return false; }
 #define p4d_clear_fixmap()
 
 #define p4d_offset_kimg(dir,addr)	((p4d_t *)dir)
-
-static inline
-p4d_t *p4d_offset_lockless_folded(pgd_t *pgdp, pgd_t pgd, unsigned long addr)
-{
-	/*
-	 * With runtime folding of the pud, pud_offset_lockless() passes
-	 * the 'pgd_t *' we return here to p4d_to_folded_pud(), which
-	 * will offset the pointer assuming that it points into
-	 * a page-table page. However, the fast GUP path passes us a
-	 * pgd_t allocated on the stack and so we must use the original
-	 * pointer in 'pgdp' to construct the p4d pointer instead of
-	 * using the generic p4d_offset_lockless() implementation.
-	 *
-	 * Note: reusing the original pointer means that we may
-	 * dereference the same (live) page-table entry multiple times.
-	 * This is safe because it is still only loaded once in the
-	 * context of each level and the CPU guarantees same-address
-	 * read-after-read ordering.
-	 */
-	return p4d_offset(pgdp, addr);
-}
-#define p4d_offset_lockless p4d_offset_lockless_folded
-
 #endif  /* CONFIG_PGTABLE_LEVELS > 4 */
 
 #define pgd_set_fixmap(addr)	((pgd_t *)set_fixmap_offset(FIX_PGD, addr))
diff --git a/include/asm-generic/pgtable-nop4d.h b/include/asm-generic/pgtable-nop4d.h
index 1cf739ee38aa1..9a912545a7b92 100644
--- a/include/asm-generic/pgtable-nop4d.h
+++ b/include/asm-generic/pgtable-nop4d.h
@@ -36,6 +36,13 @@ static inline p4d_t *p4d_offset(pgd_t *pgd, unsigned long address)
 	return (p4d_t *)pgd;
 }
 
+static inline p4d_t *p4d_offset_lockless(pgd_t *pgdp, pgd_t pgd,
+		unsigned long address)
+{
+	return (p4d_t *)pgdp;
+}
+#define p4d_offset_lockless p4d_offset_lockless
+
 #define p4d_val(x)				(pgd_val((x).pgd))
 #define __p4d(x)				((p4d_t) { __pgd(x) })
 
diff --git a/include/asm-generic/pgtable-nopmd.h b/include/asm-generic/pgtable-nopmd.h
index ff4235cf84d77..be7f6599d24e0 100644
--- a/include/asm-generic/pgtable-nopmd.h
+++ b/include/asm-generic/pgtable-nopmd.h
@@ -48,6 +48,13 @@ static inline pmd_t * pmd_offset(pud_t * pud, unsigned long address)
 }
 #define pmd_offset pmd_offset
 
+static inline pmd_t *pmd_offset_lockless(pud_t *pudp, pud_t pud,
+		unsigned long address)
+{
+	return (pmd_t *)pudp;
+}
+#define pmd_offset_lockless pmd_offset_lockless
+
 #define pmd_val(x)				(pud_val((x).pud))
 #define __pmd(x)				((pmd_t) { __pud(x) } )
 
diff --git a/include/asm-generic/pgtable-nopud.h b/include/asm-generic/pgtable-nopud.h
index eedee8e3ad68f..68df1a06b570c 100644
--- a/include/asm-generic/pgtable-nopud.h
+++ b/include/asm-generic/pgtable-nopud.h
@@ -44,6 +44,13 @@ static inline pud_t *pud_offset(p4d_t *p4d, unsigned long address)
 }
 #define pud_offset pud_offset
 
+static inline pud_t *pud_offset_lockless(p4d_t *p4dp, p4d_t p4d,
+		unsigned long address)
+{
+	return (pud_t *)p4dp;
+}
+#define pud_offset_lockless pud_offset_lockless
+
 #define pud_val(x)				(p4d_val((x).p4d))
 #define __pud(x)				((pud_t) { __p4d(x) })
 

-- 
2.43.0


