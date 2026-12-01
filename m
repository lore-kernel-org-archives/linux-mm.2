Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5F63C606A32E
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 17:09:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=K5R+t9TV
Received: by kanga.kvack.org (Postfix)
	id 77A106B0662; Tue,  1 Dec 2026 12:09:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 751166B0663; Tue,  1 Dec 2026 12:09:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 618A56B0664; Tue,  1 Dec 2026 12:09:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 37FF06B0662
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:09:13 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id D3693160F68
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:09:12 +0000 (UTC)
X-FDA: 85496049744.13.96401C2
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf08.hostedemail.com (Postfix) with ESMTP id ECD0F160018
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:09:10 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=K5R+t9TV;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf08.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796144951;
	b=Glv1+LKU7bC6fZL/2dHixlph0A/hgjdRaYeuoNiLPMsPCYapCL0J/sGTlzXsrv22ag/Nsk
	8maU9so6HcVtjeS0K6Ik7KHrqJ79IujkwzJg968YWtwN10qJxiNcNA8jr2lTaJ45DijCGN
	ExoZyCCMR52De1RZfSKf5kUcebFTQOs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796144951;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HsDYLHi1tZqRjejM2fNtsFYzLDJxyYAJB5m6PPvD5a8=;
	b=6kzAkLDOLcJ0c8daEECAdvNACPekhHC+YGzFjgadwSbPvoDKZC/vholxvvsROTiAPVQgge
	Ge2Eybuymk+lV+/Y0KqMiaGDZdCfYYUx1s/3ZJleDr0GOv4NuTns2sn+Nx95RIANKMcWDm
	vcEJUsUlXzNZSz5tbuAa8JYw0bXejE4=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=K5R+t9TV;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf08.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 35A6B1BB2;
	Tue,  1 Dec 2026 09:09:07 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id AC0013F7D8;
	Tue,  1 Dec 2026 09:09:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796144950; bh=HeI9P3f82ozXELFXeHQh+VkumHvB5kuXz049f/pFEWo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=K5R+t9TVeSjdkxRWFdr7DgAOmCaRVLWlAtswJryA4wwlHpi8Tt6lctcefKSewKKP2
	 tdqlCzVf1DqY+vVE6P8G/UQAYNY+jYwgS4LQtpAjwOK4ey46EYuFtXtafddhv7B1SI
	 4gL3NIAkQnji6fxt/4vn13SciGkrSXI3f5yIYpvU=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Tue, 01 Dec 2026 17:07:18 +0000
Subject: [PATCH v4 16/20] mm/pgtable: optimize pmdp_get() and friends for
 folded pagetable levels
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-dummy_ptxp3-v4-16-9dec1da6a49a@arm.com>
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
 linux-openrisc@vger.kernel.org, Muhammad Usama Anjum <usama.anjum@arm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5436; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=+i/YoqQM1mfROXa3WNWRvjaj3rJ2tocKlHzdTl3FAxg=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDv7BuwSnD2l7Kz3YfeFeU7IWkH14U/6XLJM60
 dRfhpQyVs6JAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw7+wQAKCRBt1cPRWsUx
 MwS6C/9j9pQwglxcvY4pyRAuTUW2nD2+YRBG5M5X9QWphfQnqjheTcaizRSfjIMdUTUGC9T0Wpc
 UVIZAa1kwPjOROJFod+1/xzI6MkOoUxIQPlpMe4Mn92zyDW+PL6dFMaSuLXibDM+TLwP0Gt5kwi
 jx3iVQp7UfRascT5t3i25AVbi0ucw1WFxpiNiQcJRxpKqaMhexXiX68EJyArtyCz9Mhr+IRDIMb
 MwcCnRSs/FFE2pP9zMnQiqQ3T1QcRQxqYv8EhtJzDlFm1sAuyUvYoHB3h30zPbuOoJms5rvc0nT
 IBcWN0KJdFFTtImMkof6iEEamLe/klOlwwSVQYY7mOLcgdKO33foDcCfV6Gtlv2FODt0R5oFgP1
 GKW6qf5nAV5olODYUbBWYGKbQKsatt7iwrK7bWcM+tQz8EHvhNYucnLR7bZzV3997LY7lLNwDIp
 iS6sJ/JhfkQlDS+WwQAlzmJ2wYsAs7LYoI/ght1/pfWVALucMaKQ5KI2xdTn/NufmqgYQ=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-Stat-Signature: 34r6hh83fwcqi7beiad6dnm8dfju3eno
X-Rspamd-Queue-Id: ECD0F160018
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796144950-133924
X-HE-Meta: U2FsdGVkX18/P3mi905MrHwBjpDJr6otSa1QziKVqh3+RCY0uaib8DcYiaZlp6Zexj/2NYJbn1Ikhi7fN+kOpmerk29vEmjmzDb6Ajlz0L/Sd7gyKtZvnw+eA5SugziLM6owzNb0dt1RtcIV7r8nsawOu7qju9Vk59OmUz6OkTQOPFiYQ+YRHifnY+9Yfz4JKMKtwmqg1Z3pl1h5WMuUZ28o72qzi9HwgLXc2HszCzMwK+JLBDEC+mcnlKPS7DZ2I9nfHe9ge/CP5Cc4aBzRxqSlH+vB1UtUfi4hJ/yMvv8F7Q8KkqkN/7Z5Nd/aC9CaoQi4dEW0DEejCTeFxIEVn/oOGUhAOqF42DrJcAPpMJ8TM27TfJwccE0bFB9tEr9kNBecxI3N97IoyGCy7/WRQJSkCTc4poEBlBKeTrYkiWU4Ywj/zxIEMoYdu0I+647a6O/LzwiV5yULbqMV3D/x0W2Lru5ZNqM7Uhe4DI4eLVgMxLTcMt16i/ZD1pN+FOMDk8fX2ZkxBQ16xL5GJKWAb70ni60j0SIjPO1UFZVKhTnYvGA663JWLd19mVwytLhCw3EiBww/g7VhC9l21qUDfpfUOUhcAIrCmzkWIHJlFJBL1aPX1WFg/QT4K5P9gXr0+arebHBe+etWOnx8807ckRwMpzLns3v8rGWzx30SrpoSDyZ+0QxSn0QMLzVtryhZXfS6kQG+yCLaQwQFyp5RVRhOCqLIs3qm0Sx5Upr8jXgXiU2yjwSHalI+WypgOkj/zX3wq3SpZ++K9wrB3LQNehJe4CHI6Q6FFa3IK/motSzTpfVdV2YhVtLCf3kTA0r0oHAB80eMAa8TB9BqKi2vdmHm7BdBX7F06nfJOmdFVnzWRmYPrjyCC24w6HBX8qT+paGTA8PqHxTwtYc1aVcZPUpyRSYAriYMseYd1soFSYPvjuJRSkzWuzJbR6zA4V3hNc0CvIbDe4YlfTkMCJg
 8U6UGPRI
 I5nj4k/o8fyK5v4PtjuD57wsf6M0OXBMHWLegWTIhPSaP0tRekCYRWanvv6QGBhnAkIkJ3pBlVuPYwgB0HErhibipuEJdo7v/dz8emQ1tIhbB8wpHwwhVzInJXyiP39WYf5W/GPZaj1hSP2YVPxXvseX+KOQB5RpD1bh/xTZVuIKgu+OHlRKJx3IEtrZ3Kn0+3JlCxZIXPQfNbmvYwYAc3qp5T3woIDFmQMRicRLnBG1ZYvRl+BkbQZteGOxcrTwp15sitvGHFGI8YoRrPh/3SZajYaEt4mcDaPSHMBx0pVyVeM++NQDz/UWmSKgFvpGaUWH86L3WAPRPWzj+vOz/Dkucv4FIpMY1HhENxqcnWkLK7V7a/KVFkr86orYZQ4qeri1GkgYrw8SzgtkTc7/ta4oJT+viHj8mZUJlHbgbBESfmmCN7nI5quxhS/vGAfdnxXX0jSVahp34BqP1jr+KrRllC4Fag4Z7c0Tc+ENBS/UdZlXZHQy0pCCW9ihDotRAALiZRfpPv5NBs9SePWv5A27vnVF9Xts/GtOnxFAy4psr3nc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "David Hildenbrand (Arm)" <david@kernel.org>

Using pmdp_get() and friends in common code on a kernel config with
folded page tables is suboptimal: they default to a READ_ONCE(), forcing
the compiler to actually read that value even though it will not actually
be used afterwards.

This was recently reported by Christophe Leroy [1] and block conversion
of more common code to pmdp_get() and friends.

(using pgdp_get() as one example)

Most of the code ignores the result from pgdp_get() on configs with
folded page tables entirely, as it's hardcoded:

        pgd_present()==1 && pgd_leaf()==false

Common code will just treat it as a "this is a page table" and call
p4d_offset() or p4d_offset_lockless() for the next lower level, where
the obtained pgdp_get() result is ignored entirely.

So, return a dummy value and avoid any memory reads.

There is a catch, though:

1) If code calls pgd_val() and somehow relies on the data, it would now
   see dummy values. The code really must be aware of folded page table
   levels. Fortunately, code usually ignores pgd_val() completely for
   page tables (with ptdump being one exception when calculating
   effective permissions). it's checked + fixed the x86 ptdump mechanism.

2) If code passes the pgd_t to a function that would work on the result,
   it would now see dummy values. The only concern is really passing
   the pgd_t on the stack as a pointer to p4d_offset(). Most code that
   would do that, should actually use p4d_offset_lockless(), which
   handles this properly. it's checked + fixed problematic instances.

3) Calling set_pgd() / pgd_page() / pgd_page_vaddr() with a pgd_t obtained through
   pgdp_get(). There was once such case in riscv code with set_pgd(), which
   is fixed.

As an example, this is the generated code for perf_get_page_size() with
PGTABLE_LEVELS=3 on arm64:

Before:
00000000000052a0 <perf_get_page_size>:
    ...
    52dc: d53b4234      mrs     x20, DAIF
    52e0: d50343df      msr     DAIFSet, #0x3
    ...
    52fc: d35e9a69      ubfx    x9, x19, #30, #9        /* pud_offset_lockless() */
    5300: f9403508      ldr     x8, [x8, #0x68]
    5304: f869790a      ldr     x10, [x8, x9, lsl #3]   /* pudp_get() */
    5308: f90007ea      str     x10, [sp, #0x8]
    530c: f8697908      ldr     x8, [x8, x9, lsl #3]    /* pudp_get() */
    ...
    5360: 90000009      adrp    x9, 0x5000 <perf_prepare_sample+0x548>
    5364: 92746908      and     x8, x8, #0x7ffffff000
    5368: d3557675      ubfx    x21, x19, #21, #9       /* pmd_offset_lockless() */
    ...
    5394: f8757ac8      ldr     x8, [x22, x21, lsl #3]  /* pmdp_get() */

After:
0000000000052a0 <perf_get_page_size>:
    ...
    52dc: d53b4234      mrs     x20, DAIF
    52e0: d50343df      msr     DAIFSet, #0x3
    ...                                                 /* no pud_offset_lockless() and pudp_get() */
    5318: 90000009      adrp    x9, 0x5000 <perf_prepare_sample+0x548>
    531c: 92746908      and     x8, x8, #0x7ffffff000
    5320: d3557675      ubfx    x21, x19, #21, #9       /* pmd_offset_lockless() */
    ...
    5334: f8757ac8      ldr     x8, [x22, x21, lsl #3]  /* pmdp_get() */

Link: [1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c9@kernel.org/
Tested-by: Muhammad Usama Anjum <usama.anjum@arm.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 include/asm-generic/pgtable-nop4d.h | 8 ++++++++
 include/asm-generic/pgtable-nopmd.h | 8 ++++++++
 include/asm-generic/pgtable-nopud.h | 8 ++++++++
 3 files changed, 24 insertions(+)

diff --git a/include/asm-generic/pgtable-nop4d.h b/include/asm-generic/pgtable-nop4d.h
index 2613d56a63cf3..62dfd4920b19f 100644
--- a/include/asm-generic/pgtable-nop4d.h
+++ b/include/asm-generic/pgtable-nop4d.h
@@ -33,6 +33,14 @@ static inline bool pgd_leaf(pgd_t pgd)		{ return false; }
  */
 #define set_pgd(pgdptr, pgdval)	set_p4d((p4d_t *)(pgdptr), (p4d_t) { pgdval })
 
+static inline pgd_t pgdp_get(const pgd_t *pgdp)
+{
+	pgd_t dummy = { 0 };
+
+	return dummy;
+}
+#define pgdp_get pgdp_get
+
 static inline p4d_t *p4d_offset(pgd_t *pgd, unsigned long address)
 {
 	return (p4d_t *)pgd;
diff --git a/include/asm-generic/pgtable-nopmd.h b/include/asm-generic/pgtable-nopmd.h
index 1dd5b165234be..ae636260a2d16 100644
--- a/include/asm-generic/pgtable-nopmd.h
+++ b/include/asm-generic/pgtable-nopmd.h
@@ -43,6 +43,14 @@ static inline void pud_clear(pud_t *pud)	{ }
  */
 #define set_pud(pudptr, pudval)			set_pmd((pmd_t *)(pudptr), (pmd_t) { pudval })
 
+static inline pud_t pudp_get(const pud_t *pudp)
+{
+	pud_t dummy = { 0 };
+
+	return dummy;
+}
+#define pudp_get pudp_get
+
 static inline pmd_t * pmd_offset(pud_t * pud, unsigned long address)
 {
 	return (pmd_t *)pud;
diff --git a/include/asm-generic/pgtable-nopud.h b/include/asm-generic/pgtable-nopud.h
index 9e63e4c96f720..a309434e2c006 100644
--- a/include/asm-generic/pgtable-nopud.h
+++ b/include/asm-generic/pgtable-nopud.h
@@ -40,6 +40,14 @@ static inline bool p4d_leaf(p4d_t p4d)		{ return false; }
  */
 #define set_p4d(p4dptr, p4dval)	set_pud((pud_t *)(p4dptr), (pud_t) { p4dval })
 
+static inline p4d_t p4dp_get(const p4d_t *p4dp)
+{
+	p4d_t dummy = { 0 };
+
+	return dummy;
+}
+#define p4dp_get p4dp_get
+
 static inline pud_t *pud_offset(p4d_t *p4d, unsigned long address)
 {
 	return (pud_t *)p4d;

-- 
2.43.0


