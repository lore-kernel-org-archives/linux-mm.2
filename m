Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 06433606A690
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 17:22:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=fdW8HEKe
Received: by kanga.kvack.org (Postfix)
	id 1A51C6B05D4; Mon, 30 Nov 2026 12:22:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 17CBA6B05D5; Mon, 30 Nov 2026 12:22:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0B9866B05D6; Mon, 30 Nov 2026 12:22:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D67216B05D4
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:22:21 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 758C41C4580
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:22:21 +0000 (UTC)
X-FDA: 85492454082.13.8CAACC8
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf05.hostedemail.com (Postfix) with ESMTP id 9184B10000F
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:22:19 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=fdW8HEKe;
	spf=pass (imf05.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796059339;
	b=r5dDgA06i9rUt5HbvZYd+agJt0jpAfxeaTJl4sbISVxhOpPHGP3KO3K3pvxgWhlaxIDNbx
	htmnhBTQ2CiV+5+AghcFx/0YEZaSMhB4pEnjV3lgfXR7v4IXNsgUg2H4n8n5QBCWiCjuqu
	6JshXJqhpOL+nv593r9TdTR32kF1C74=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796059339;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5o7BRqvZemOy4I3F9webe1p/ouSg2QH1C9yt6t24z0o=;
	b=8ZR+i/zIMYukTs4iWRyJOG4YRGV7bnzeuFAztxgFHwxccIOQUF9yI/X5mkenQzKbcmpgTH
	fuOEWtTzovu1GIewW3OwdlWM62Tt/gtttv8pun3tbtPTGuY2Ji09bF++nrDQIsT8mKjnZP
	CBrnevJg5ZAt7Vvg6X6i/gHh9rE4geM=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=fdW8HEKe;
	spf=pass (imf05.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id F19B21650;
	Mon, 30 Nov 2026 09:22:15 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 0324C3F86F;
	Mon, 30 Nov 2026 09:22:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796059338; bh=Q9JupG6Ga9Yd5poWoXsf1ojyKybY/JhVHRMS9+yuENk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=fdW8HEKemfJ0L44NPOnorGxoKnjTw35r3KyaDzcOSIBLpLg/jgc4wGK+ef1KpfWN7
	 FinbRTJ9XOyt/AfQ+wkm1UIfcd3mz/qPNTxBiD4goMpqQG7CP7Gm5X5lQxrnGaDdPv
	 EdIaH7OYP7Ji4KI32z8D9lfQcDcqxX4TgEPh3ExY=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Mon, 30 Nov 2026 17:18:52 +0000
Subject: [PATCH v3 19/20] mm/pgtable: disallow calling folded
 set_pgd/set_p4d/set_pud with dummy
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-dummy_ptxp3-v3-19-456081a8ed0e@arm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3423; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=wn+xbNqkdezctD1uOfR77s9+bFTC1HhX6zz+en43LNA=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDa/+henpwdzUmwF43FPak350DNbIfuIDt2vTq
 qEjGt2A2w2JAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw2v/gAKCRBt1cPRWsUx
 M3z9C/9dbByMRyTcZCxr0UU2sNuT175ySSMA+MjBhlA+iSDoV9LUpE08RioKhqKEDIK8RCP6xKs
 /1Qxk/qMY57PtpxjKZ+KRwhwQc1Spxm6bUUZsnyh9pTYm6VjLf4GRUeAaCEsa7i120HenJiOAYY
 qq01YoLXySbYKjI3rvhQ496ZUWwalIilAMQL0YBa60gSGsInjQEyHWzdtTPf+iVs5psrMgk6YHn
 lYMnmsnRmhJ0TBR3TAyJveHOXWgY/cpCmn4aT9xoEAMf6OTeJx7AyJtMbIB5xuKWHmlRr4Q7swV
 DVe78rYkxcTPjDNY4ySLNLIQTg3ibmya442sE474K2FAjtK4eJi9He7ECzk292/tTZgVxbTCT80
 n64Pc6cY0QLe8LsMzQ0CRqzwuIDq2WuVOKw+fVwsujzM6hwrb33zGzrr4Es6J6PF/C5QktTi4u8
 /CWXwxzYdWDQ1CrKBKVcv03uSidaZ4b2kKcYDdVZmE3i6zIguoVrFoJ7FXfWbdQVKmCwY=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-Rspam-User:
X-Rspamd-Queue-Id: 9184B10000F
X-Stat-Signature: tstdeb8mc64p1qt1e8scsc8qh8p3z76m
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796059339-174100
X-HE-Meta: U2FsdGVkX18X+B1UGZUODTlOgy747E4abwucP093VakTjdrfUJ2bAaZB3HV27PFVrL87sGbbM1j5/hk8CPBNEpzhl6SeJoVZcpQc/LSuhcsRyrfRPfQaPHtS8JNHc3xMxlHy3rdjn+epx1gaW7ZrMgjRqKpiFyTeeiDw7+8dnS9WrgONoziUCaxyH1e8ET5WBGKgRV8PRF/F3bAp8K55yI3hjvFohKV+bdF8J1qocm0N1w05wRuqGBH9PFGRUs2JtQaGoqtl6Xs/TT/2hmytwcgP3+BZ1LQGzFr8LuDPiNMeRLoqZ0qkcrLgyMr34OjFxh8yecmcfANudXmJqqzFNzWBvtQPDcJdASqHqaItvyZae7b9YAUKM/LsMr5R3MqA+RiBXTHOGkV4g2wzjlIQOMwTi6Uu9iNvO6HuhCpIT4J9ICv58tXF9C/2G7Kv4ZpMC1A4DcIFFye8P0UIVK3ogBjP2Cy+UcwdFpo0O0uW+eB+bC8Ydc/Oi0l0/IrrlgI+ZV3sohwn90EI0PVrL1dp8APLFA+UYj1sYNQE8549nI3+bn4IiQGYV97jmQ/Tpaee8Dtu/VVgJlJa54cDZBeahlAeZ6MzOwOSlgePP/JcoyYqEZLAPqsT7SFeN1H8Cbzam4RhCuuywpTTrj1EyQBcTRzGiW/slQWVMj5DovmMiBvAwtocnbNi342BPx4nEycE2MLV8CxBQTSGNoAGSm23HIltHJsDX9THiqzs1wwM2yWV1Sn/jJYzhu1ZgwvkYjHRl28LFzdd2b0pSwccM+8TtaiyUR4FpKNoYS3QACur3LVpblJihuFBAxVOtAajz7en8NnwJ3PsdpmnoIrBtLAQijDMk8ejuZiKmE8K6MwDB6ewgrsszM0IazTI70styRNxm2ZkWjH+5g7QJ2TX/g9+sXZtV6QwB1Xf/Hclcrf7yN3lye4Kwu5yQIEKkTO0DC6Ql5EssCotsWEt4W4atVR
 wHSOUQqS
 W4FQXSzbWPCj68tiLRbHUp+gQIslYUz6ZmGd5Fn8PF1v2Z49WNpOscScqGknJ8qK7zF9nz56nrwcJ2UN9BFWljo6gOHkevIWIYbrzESqYAt6/awYKPi3LD7EzjeTHaN91ERVJZKkTusdC5T7nLiL0pE8fKExSyd/z+ky5SE1/jZ+Tf358++z0JiRtRuKdrub5cyVBMLBzNaXXKhIzxqJbz5zWt82Z7NjMyH4+HI2Xzs6qWpsI8Xh73AnaTvwNCc/EE2JBZP4SVU/Dufwl1Jp1VynA1NkdfWsZrsdYERxMvjjLsZFVKUj1JrzKYKUfXW4PuLOF0OX59dOHX7XUv0otTg+Ws4Yxjx738/lnliHOgyHB2vGTLrGAh5wzMXy9PJnonO+vDSmxfo6soJEDsyfpuybBklF2u/YsDyUMZe9iinaHuRyvgBQHETl6UuqWUx0E+bFvmI3kAjwZOz2vxJQ+G16GJLkFwMG4WEE3CgoJDCr3IYjGKtAoU+DaHxYjNyd6cVJFCE3JQC0oqIhu8tO/7qxkvgbha84KZB0JjT5E7yAzPMw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "David Hildenbrand (Arm)" <david@kernel.org>

pXdp_get() could return a dummy value for a page-table level folded at
compile time. Passing this value to set_pXd() could cause unexpected
behavior.

Prevent this at compile time by ensuring that all calls to
set_pgd()/set_p4d()/set_pud() are compiled out for folded page-table
levels. Make the compiler complain if these helpers are called with
dummy values.

Since there are places where set_pXd() is called even when
the corresponding page-table level is folded at compile time,
drop the incorrect comments for set_pXd().

Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Co-developed-by: Yeoreum Yun <yeoreum.yun@arm.com>
Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
---
 include/asm-generic/pgtable-nop4d.h | 11 ++++++-----
 include/asm-generic/pgtable-nopmd.h | 10 +++++-----
 include/asm-generic/pgtable-nopud.h | 12 +++++++-----
 3 files changed, 18 insertions(+), 15 deletions(-)

diff --git a/include/asm-generic/pgtable-nop4d.h b/include/asm-generic/pgtable-nop4d.h
index d2dccf7542da5..12b01768134b5 100644
--- a/include/asm-generic/pgtable-nop4d.h
+++ b/include/asm-generic/pgtable-nop4d.h
@@ -28,11 +28,12 @@ static inline bool pgd_leaf(pgd_t pgd)		{ return false; }
 
 #define pgd_populate(mm, pgd, p4d)		do { } while (0)
 #define pgd_populate_safe(mm, pgd, p4d)		do { } while (0)
-/*
- * (p4ds are folded into pgds so this doesn't get actually called,
- * but the define is needed for a generic inline function.)
- */
-#define set_pgd(pgdptr, pgdval)	set_p4d((p4d_t *)(pgdptr), (p4d_t) { pgdval })
+
+#define set_pgd(pgdptr, pgdval)						\
+({									\
+	pgd_check_dummy(pgdval);					\
+	set_p4d((p4d_t *)(pgdptr), (p4d_t) { pgdval });			\
+})
 
 static __always_inline pgd_t pgdp_get(pgd_t *pgdp)
 {
diff --git a/include/asm-generic/pgtable-nopmd.h b/include/asm-generic/pgtable-nopmd.h
index 2afbf2d8659dc..11b04c1071295 100644
--- a/include/asm-generic/pgtable-nopmd.h
+++ b/include/asm-generic/pgtable-nopmd.h
@@ -37,11 +37,11 @@ static inline void pud_clear(pud_t *pud)	{ }
 
 #define pud_populate(mm, pmd, pte)		do { } while (0)
 
-/*
- * (pmds are folded into puds so this doesn't get actually called,
- * but the define is needed for a generic inline function.)
- */
-#define set_pud(pudptr, pudval)			set_pmd((pmd_t *)(pudptr), (pmd_t) { pudval })
+#define set_pud(pudptr, pudval)						\
+({									\
+	pud_check_dummy(pudval);					\
+	set_pmd((pmd_t *)(pudptr), (pmd_t) { pudval });			\
+})
 
 static __always_inline pud_t pudp_get(pud_t *pudp)
 {
diff --git a/include/asm-generic/pgtable-nopud.h b/include/asm-generic/pgtable-nopud.h
index 3264673c0c386..5ee8f1852cd8c 100644
--- a/include/asm-generic/pgtable-nopud.h
+++ b/include/asm-generic/pgtable-nopud.h
@@ -35,11 +35,13 @@ static inline bool p4d_leaf(p4d_t p4d)		{ return false; }
 
 #define p4d_populate(mm, p4d, pud)		do { } while (0)
 #define p4d_populate_safe(mm, p4d, pud)		do { } while (0)
-/*
- * (puds are folded into p4ds so this doesn't get actually called,
- * but the define is needed for a generic inline function.)
- */
-#define set_p4d(p4dptr, p4dval)	set_pud((pud_t *)(p4dptr), (pud_t) { p4dval })
+
+#define set_p4d(p4dptr, p4dval)						\
+({									\
+	p4d_check_dummy(p4dval);					\
+	set_pud((pud_t *)(p4dptr), (pud_t) { p4dval });			\
+})
+
 
 static __always_inline p4d_t p4dp_get(p4d_t *p4dp)
 {

-- 
2.43.0


