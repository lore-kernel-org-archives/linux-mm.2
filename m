Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 77FCE606A320
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 17:21:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=VFmC4LHQ
Received: by kanga.kvack.org (Postfix)
	id 85A5A6B05CE; Mon, 30 Nov 2026 12:21:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 80A7B6B05D0; Mon, 30 Nov 2026 12:21:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6D2776B05D1; Mon, 30 Nov 2026 12:21:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 486F86B05CE
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:21:54 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id B6276120BAA
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:21:53 +0000 (UTC)
X-FDA: 85492452906.26.CF0B9F8
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf13.hostedemail.com (Postfix) with ESMTP id DFDCB20009
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:21:51 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=VFmC4LHQ;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf13.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796059312;
	b=FW7KR6d4+5Ah9XVntcSzqEJhqMoVyUOrCQFbdpzk1M1L+UYlGC+RbvjcVkukPhGqGHDQ0O
	8ZJr5qAT69Pfm/nWF493gBAvOMBHDTgPbl0sWQKJ9T3Bmjr86L0gkjR663y+eC1uwKh/5d
	WSzp967sdzz7Fc+d+ZoWl4bTImPFGXg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796059312;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bzbkHlCXIOztNCUIQ2oe4PXisYyJ6l3zF3m0g0wGdqo=;
	b=4bMbmtzi6+k7QHgUWkF3/ht3UP88qr6z0hIw6OPsIgRp5DIWm0I6jBNICxdmiuVuq/vaO+
	IPbksw4b/AfpPg+ZfoVnsJg65a2J4nKBAMdXrsIwMabv2IGpikatgSep5J2aPNTBXXPuZ+
	l0Jeed+tkWS4vQVsSJicjE4x7antDZU=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=VFmC4LHQ;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf13.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 5F4ED1655;
	Mon, 30 Nov 2026 09:21:48 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D25543F86F;
	Mon, 30 Nov 2026 09:21:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796059310; bh=3qwcredkJP47Q0knCs8r2zQMj6PgEaC6pvNuESy4rVM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=VFmC4LHQyS+KGxVWADxchDp8Dcp9ZIDFQ3QEg65EZgAqEn+Qns6s8nQ3367g/5+Y5
	 luTZgTHyj4y0xcgJ/EVMd/3ovvgATz6VYyPTwYQ0QNEYZRH7hrnwBbW05FNM7nk3fI
	 Qsua0CqsxH+JPPET4PnprOvkTZ4sJaefh59KLjLY=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Mon, 30 Nov 2026 17:18:49 +0000
Subject: [PATCH v3 16/20] mm/pgtable: optimize pmdp_get() and friends for
 folded pagetable levels
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-dummy_ptxp3-v3-16-456081a8ed0e@arm.com>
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
 linux-openrisc@vger.kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5359; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=7UYhDG8FvnoAk5ImIUgRe9XhRYP6zIOaKvnUSG6ABJs=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDa/9+XXtbng++GtM9GaI3EgWCBhEm0LLNbbmq
 giuqRSfu7+JAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw2v/QAKCRBt1cPRWsUx
 M2jMC/0V8VITZORwqyZUI5fzloMQsUfCZknIyeg/vcLkvaRlg8Jf8HSfx2YceJAw70fHmkUbSNU
 2+vbUs2VQ14erBKW4rRmE7aJjweuzRJHyZi5tjx2EP80sVzxuvp6KY2GO5FP2mM3WY+xOsS/6oC
 sjjfYvDweed2Jh0KknUtqrSu0m+bnjJdjH3FLaPWky65Rc4Ow6N65z2sUJh8qi41QHzsR+sua8B
 ui/KWQgBJqXlbtiIqH+DVhfyzZ9GsdVhs1VTB2On7rs2oAG/xqbjhEUPw2fX1ns71KAeUy/lX8J
 0GXQsHw60J/zBnnBiuTUWlGPMccjiMyPh+F91bH5pgS8APvqKO0v+GNNcljwTc/FkNeiWC5myYd
 LWbNvy8UeNy/ILArb3XBoMOVlgvTkjr71/Ma5VJrAsfiJ5Z7JnAcCDBuQ6womj+EZpOVCxinAZb
 x7rUvGebI3jWsuTbQrX5Yv2sSmElaxAlcRpjal/1pMEMn2gWwsfbdRqhAHrNBx/4M3mIo=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-Rspamd-Queue-Id: DFDCB20009
X-Stat-Signature: d88tj9y8wskhy3a8dprbzyb7kbjke5u4
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam07
X-HE-Tag: 1796059311-348881
X-HE-Meta: U2FsdGVkX195Pd34XIKhey5sIHbsU6PUaRhCiHzVvLxe0lyXEI1fS7llYhIWU+WZjkP1DOsaC5+fs7lLh/MfHIAD4iy9xVfg1BIlFNW7owMBSxhLbbinnEJRwoxmtl9ADdIsY1tLkU2qUGsB1EpANyICO9c0/fXPQ5i5lCYet3nk2QFS/kXB8zaOjRwifJPV24OfyhgZceiwYfEwbeBGkJVCDZi29Vsxg9DfHAcX1MS+w+QPHalbuuG2kbni+Z1NPtbhl9HWfml4jmzo0hwJF7lJTHFJPpak96ZalAHG8hMHgYhG8fxDR2DyCvUP6ybwlrfKVn9/oTjJVgXP1jZDl9ebTIPTQtSQcnTeqA36Rcx7NVamKFhy4dRQzeJ0XTO2ARRLqF+UVdZu0Pn+hCO1WQK+9wtc9SJ99a8CeYU3zpgFH2hYdBqg/cYoGp9tpf9xF/Vde4XxL6GkmFCBXHPiKFXn0qa9eSFGLW2AGKPo2Re1a6kIdgvXVRLOMNNKbFuZZ0n2B5q6XRFo811rPyC9O8dl63EHF9VGGyZmh8dGX/R5ubFhC2dfbXc/3jpbAg3wx36spbkAJRstjORVgGg+072gc5IyTCw8cu1baLEVfztjZhlgeBkGSR+v+3AP50anUgRXY/qZESCVk5iB+OkXXq6b1Pd4HdqNEntcujW6U8QwK/2gouBRG4J+LufmcfxhDg85vdC1cpeRCpph0vE8p5rIWEK6G6YBS+8jBBuFdAnBg3oh0tOiXpiwjyusnGK128WnmafZlaSuh0r6Ge0kDrku6Y/i4FRAIybfMjgXJ7LhptCBQe1C1Uo+O40WPYMrr7LY7pmLKD/sseUnP6SKRpZjK+T2EexW/gp9mS4uIt/bm6HM6kun5PpeO46jpWpk01OZa8s6ObxHkBDbHomJoJfyJCmTNdYBQzjVaniS1FCTelpA767oZSQREjgSbkJpXxFFFaVRASRmbvNslpn
 e7AUT7tI
 pBqtG4lyKY2hkeG4eJjldD5dbm65NK35v+M3xO9cBkhBxh9chvTHflqLTIkChKVEF/WLOkk7ftSSdBswvZCYTfOqC+tDJDFPKBB648nvR3dvY7I6ejUmnKYPXl9VxU4//EOx8+RutoyoODnKtPKvBb7s0mt0S2WcXGCa1TqN78d/pAuUUpnh1h1VJ/cNJUNSfL+amGB8sOuMW7PyYeH53N8fmh9aZD1hhi+PWSG7jwifwknnbb2aDXxFo9kAkmLyxym6y1sqyDw17eWNx2uJ8JKJAz0dCggcWX3BD1QX/5DMoMtYkbTkOLIDyNWP6KiN2AMi3W1RK4nvmDzLXdLhaiDhhIqusuPiwZFBtMAxWfZd444keOKGycqLNTTSKIxJAYAQI47O9U0iXh8wh7U0n4QNNuNgt7i9Ha7/iGgGz4FD/LVoyCGZRWqIEmjFuUakPQxRZhiTTvGGMOUlyPVhXVlmOsmW79ic3k788b+D0be2Gs33vVQOk+CKgWWG+kTPJglnWSJSYnnLqY8AhNU4HaOCYUw==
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

[1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c9@kernel.org/

Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 include/asm-generic/pgtable-nop4d.h | 8 ++++++++
 include/asm-generic/pgtable-nopmd.h | 8 ++++++++
 include/asm-generic/pgtable-nopud.h | 8 ++++++++
 3 files changed, 24 insertions(+)

diff --git a/include/asm-generic/pgtable-nop4d.h b/include/asm-generic/pgtable-nop4d.h
index 019c3f074b771..acd62ee233536 100644
--- a/include/asm-generic/pgtable-nop4d.h
+++ b/include/asm-generic/pgtable-nop4d.h
@@ -34,6 +34,14 @@ static inline bool pgd_leaf(pgd_t pgd)		{ return false; }
  */
 #define set_pgd(pgdptr, pgdval)	set_p4d((p4d_t *)(pgdptr), (p4d_t) { pgdval })
 
+static inline pgd_t pgdp_get(pgd_t *pgdp)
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
index 1dd5b165234be..9322f07ddf1ef 100644
--- a/include/asm-generic/pgtable-nopmd.h
+++ b/include/asm-generic/pgtable-nopmd.h
@@ -43,6 +43,14 @@ static inline void pud_clear(pud_t *pud)	{ }
  */
 #define set_pud(pudptr, pudval)			set_pmd((pmd_t *)(pudptr), (pmd_t) { pudval })
 
+static inline pud_t pudp_get(pud_t *pudp)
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
index 5a2b0a81ae197..8f01abbb00503 100644
--- a/include/asm-generic/pgtable-nopud.h
+++ b/include/asm-generic/pgtable-nopud.h
@@ -41,6 +41,14 @@ static inline bool p4d_leaf(p4d_t p4d)		{ return false; }
  */
 #define set_p4d(p4dptr, p4dval)	set_pud((pud_t *)(p4dptr), (pud_t) { p4dval })
 
+static inline p4d_t p4dp_get(p4d_t *p4dp)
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


