Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6DBAF60A380C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 17:22:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=fgZu2ZeF
Received: by kanga.kvack.org (Postfix)
	id 65F546B05D3; Mon, 30 Nov 2026 12:22:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 610196B05D4; Mon, 30 Nov 2026 12:22:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4FFCB6B05D5; Mon, 30 Nov 2026 12:22:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id F1CFC6B05D3
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:22:12 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 91B791A08C0
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:22:12 +0000 (UTC)
X-FDA: 85492453704.07.06BC9E1
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf24.hostedemail.com (Postfix) with ESMTP id A6808180014
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:22:10 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=fgZu2ZeF;
	spf=pass (imf24.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796059330;
	b=YgQhnf3cpW/40ytp9svUb3jLMlLB7tI4cQp6s8euGGOKrz019xqtiaBeqnW9kR7lEDPlrB
	7NPsWc7gqSWv+IwVC6dTsJ8BDT8hFgjgqCke368U6GNBUF8a6PsE8H9VO19Zzp9UFg4cL4
	TXp6MjxePh+UpXOsd25lJeiFAxbcPQQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796059330;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=r03SVNisaJd6Dqlau4jEcL3AHt7KSVLlnibo546VQzE=;
	b=RX4gxN++s3Gyck7A8/oOC8mDMKt6TuBBv+ZB2Y3rsA9tPaGbDlLfDPpvqxSGcL6A10h1/M
	X56RiC9UmyTiFn1ahro6ycG3crwmkLLGtNIYg3FJBGxVa8mFE9wKsZy8XkruU9gYHK2gL/
	kFKx9jzv/zaUZ5x6pvfXLAgKzjbLvck=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=fgZu2ZeF;
	spf=pass (imf24.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 153B316F2;
	Mon, 30 Nov 2026 09:22:07 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 9A7EF3F86F;
	Mon, 30 Nov 2026 09:22:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796059329; bh=dSuJLJ9ohCs7txtQHt7hy5Mg9PfzhT9ZTRhsbp3QTUc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=fgZu2ZeFuOVjzQgZDnqEbsr+appClfwYBIb2xn0VuURCbQxTqbuAo6fi0YYwh/zlS
	 YJ91D53irpnwhQZSOBMi8x7Kby2gEnAXJxKBaEYt19Yta3ToKN2ILmoJduCt9VCSJm
	 AzEYy3+7LzUrMvTCWudIw/DgOCEhkLvZEevw3VKQ=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Mon, 30 Nov 2026 17:18:51 +0000
Subject: [PATCH v3 18/20] mm/pgtable: disallow calling (pgd|p4d|pud)_page,
 pgd_page_vaddr() and (p4d|pud)_pgtable with dummy
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-dummy_ptxp3-v3-18-456081a8ed0e@arm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3268; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=VRD/vI2+dr2wFISWOiD6XpoJffv8Fhm2BOtCv803wXw=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDa/+wF8Q4rFXPAxIFK5E0uJDfZM2LUxQ2JJqr
 Mshw4R4xQ6JAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw2v/gAKCRBt1cPRWsUx
 M0IBDACvI3pU1oBlFI1gBYodEgaMquU+0SnKAQ/vSYuCvPKakOyLtpZj0m7fE0rUKw2F/Dqt7ht
 Lo+P1qHUPHmqeSuRsrv1O09lR/P4YUkq3tEtXRNaVMkCb46gFNQddnr2eWqWbSbw/GjtKiy4vjd
 XJThYXtngRILAccD3sP8eUczfJsMEcdEBUkKUncP8327Yr8D5WuQZ+EkSdnb+a/bfwC+C7QIpOp
 Xc9Sw6RP+tgrf5Bi3xNLlzK3/ASwSn9Sy1pIhjmwFROhxTi7GlXIULOo+w36kSteL5E/57BEQt0
 IZ3roV6+BKijio8woAl1t9UrePF3dFgLvVxdaD4/jB67izUlUaq/28bRzf4OcO2RfoYdfQVOJCx
 mqvCrh4R+p9yTpwlSQb/9SAHt3pGwgBG/HiU6sF6qGSLZ8iceDyAa8gqvEviGVV5w8hXpi4Py6D
 SAjIS818guFgqLZwOh0YHgc8cZUtzfhDDryFvzDViSo1XdMjEpYhtz4zjStkrZKW96xY4=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: A6808180014
X-Stat-Signature: domsa8wm49x9gpoam99jormpos6ajqz5
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796059330-94244
X-HE-Meta: U2FsdGVkX1+G3zPnLIfeH0Ui/0+N5Kwnhlso1hJStDMJwEVOatRbu6T1Ux8buzXolPFy5IJAFOrBvv2S4bKkyK3CM0gt1E9iZKMtdQ23aZxOtjryhGlfdFOVD7VQ4/65gQMN+gvM5DEFzIIOuGtGWKoTNujSSsPh3bOrc5uZQldQ3kdGJA6Kz2JY6GzgCjma4+V1TXFpanaT4QORB1VWHulNajj25WO0smetDc70QvpjyvWodQYTZN5UHPkghjwomYflMZVYOjOwPL7EAuyGsIuEP7gj6KhNLebkVujyO/kBs1vupccCBOpAcTg2bL3WvLOHRnQMa560Hk4Mr8oH3R5d0M0i1E1N63H+EDcSIJSHj2GBB9OjVSddUCrctbmDehV8iQcg1p43xrrkIkzF/zhclbmxXrNmn1z/IuJSUe0THPisf9pdgTxvEZgrvxoyuN+BZ0NGqr4gjaoHmmDb5TWnxgdvoJ0sEBGwNsigPFnVkALLShNr37kUyabBQcE3vPaNTtp3bCy6SpLZPHHeaZNwG92LtWjXwIzZvbXDQ6Br7MY1F69flhSDugVeT045YpO4hjfYCqN6zEkkjQb8Cox8cLqCTiStFBUr2Z2c+MZLKvyp7p9sCG6tlt5NMh2db2hAIoXC4iGD+QFnB91jfhIA89zr1mk6QhsWPnsUdOGo1/0Wf1McDZPXjA7j0/mZXc+WXJox8Cdv+4uyhiQdDxxbvKZTxPupWuy1o1Lio5nhUZ+3xpgmmGutLz+wa/BMQE9NUN123bRRlDK07k/r+thF7vWlxZoujGhcZuWlbX6jR2qibsgLbydAHXBLGAlDRc7z9n8+R3O/lpjYb2jwe5jlwfyhFCR4VuQ8ZoxuwiUlCcF6wCMeksIvROwg964CltGIIxkas3lCp+AS5QajUMekvHx2/BXVfoNBK57RVLftHSRTkv9cH0C7kbpQKbdcLDXdM4MdylDNKjREGoE
 ztL5q0Qe
 V2fCvwjBFAQ85svsR4ztJOJM5OwpIgPlu0tsWTFMFaDrcaKsTW37oXHJnD9WE1iO33Qt1YoIAwfvjmXXjAsM9KBSnXVZN3YuCcYu8yNHKc9OEZNz/5wHceiYgaCOZlinH+eDWjb5Wl1tFkmSAD98XYuDhtg30agJm+3ME6lIBLuYJYJKnel53+dkzzRd/EtjfJ6pDIwU2cXDtdy4c9a7CqgpPESUtziAWh8Chrura3P3SqbMejPlz3gdSqzY8xPJ6Huif0+ZI3IfDa7l6ikr9F6riqa+7IxvV8xw5KH2ZNSndp8CI2WiNQPolSo81QdRchWO/DsLlzioYhfs4T8tJgdBdhuirvXO5auzFQnQrnMmpnwHCfEXmyVCp71xDyXDv0PA72bL7MEuyC7oehQPFV/5OJ/PbHJgNWBtlr9lvtKSOedwJWuC46qON8gwRSapg9XQpyfe4w2J2pkumCigD6zxyjvFKs9hdrR3DNsFE8zkgps2RKCEEIzr0iL5CNJTmuzOcqVPLy4L3YcwoL2uYygz071tUM7G4pLQ3A/DHpwDhvfI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "David Hildenbrand (Arm)" <david@kernel.org>

These helpers silently fallback to the folded helpers. With e.g., pdgp_get()
returning dummy values, pgd_page_vaddr(pgdp_get(pgdp)) will now behave
differently than pgd_page_vaddr(*pgdp).

Disallow calling (pgd|p4d|pud)_page() entirely, and catch when passing a
dummy value to pgd_page_vaddr() and (p4d|pud)_pgtable.
This will catch most abuse of dummy pXdp value at compile time --
so far there were none, and it better stay that way.

Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Co-developed-by: Yeoreum Yun <yeoreum.yun@arm.com>
Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
---
 include/asm-generic/pgtable-nop4d.h | 8 ++++++--
 include/asm-generic/pgtable-nopmd.h | 8 ++++++--
 include/asm-generic/pgtable-nopud.h | 8 ++++++--
 3 files changed, 18 insertions(+), 6 deletions(-)

diff --git a/include/asm-generic/pgtable-nop4d.h b/include/asm-generic/pgtable-nop4d.h
index 2d86325235da5..d2dccf7542da5 100644
--- a/include/asm-generic/pgtable-nop4d.h
+++ b/include/asm-generic/pgtable-nop4d.h
@@ -70,8 +70,12 @@ static __always_inline p4d_t *__p4d_offset_lockless(pgd_t *pgdp, pgd_t pgd,
 #define p4d_val(x)				(pgd_val((x).pgd))
 #define __p4d(x)				((p4d_t) { __pgd(x) })
 
-#define pgd_page(pgd)				(p4d_page((p4d_t){ pgd }))
-#define pgd_page_vaddr(pgd)			((unsigned long)(p4d_pgtable((p4d_t){ pgd })))
+#define pgd_page(pgd)				({ BUILD_BUG(); (struct page *)NULL; })
+#define pgd_page_vaddr(pgd)						\
+({ 									\
+	pgd_check_dummy(pgd);						\
+	(unsigned long)p4d_pgtable((p4d_t) { pgd });			\
+})
 
 /*
  * allocating and freeing a p4d is trivial: the 1-entry p4d is
diff --git a/include/asm-generic/pgtable-nopmd.h b/include/asm-generic/pgtable-nopmd.h
index bd40d3a5743ff..2afbf2d8659dc 100644
--- a/include/asm-generic/pgtable-nopmd.h
+++ b/include/asm-generic/pgtable-nopmd.h
@@ -79,8 +79,12 @@ static __always_inline pmd_t *__pmd_offset_lockless(pud_t *pudp, pud_t pud,
 #define pmd_val(x)				(pud_val((x).pud))
 #define __pmd(x)				((pmd_t) { __pud(x) } )
 
-#define pud_page(pud)				(pmd_page((pmd_t){ pud }))
-#define pud_pgtable(pud)			((pmd_t *)(pmd_page_vaddr((pmd_t){ pud })))
+#define pud_page(pud)				({ BUILD_BUG(); (struct page *)NULL; })
+#define pud_pgtable(pud)						\
+({									\
+	pud_check_dummy(pud);						\
+	((pmd_t *)(pmd_page_vaddr((pmd_t) { pud })));			\
+})
 
 /*
  * allocating and freeing a pmd is trivial: the 1-entry pmd is
diff --git a/include/asm-generic/pgtable-nopud.h b/include/asm-generic/pgtable-nopud.h
index 7475d0bd0f2e0..3264673c0c386 100644
--- a/include/asm-generic/pgtable-nopud.h
+++ b/include/asm-generic/pgtable-nopud.h
@@ -77,8 +77,12 @@ static __always_inline pud_t *__pud_offset_lockless(p4d_t *p4dp, p4d_t p4d,
 #define pud_val(x)				(p4d_val((x).p4d))
 #define __pud(x)				((pud_t) { __p4d(x) })
 
-#define p4d_page(p4d)				(pud_page((pud_t){ p4d }))
-#define p4d_pgtable(p4d)			((pud_t *)(pud_pgtable((pud_t){ p4d })))
+#define p4d_page(p4d)				({ BUILD_BUG(); (struct page *)NULL; })
+#define p4d_pgtable(p4d)						\
+({									\
+	p4d_check_dummy(p4d);						\
+	((pud_t *)(pud_pgtable((pud_t) { p4d })));			\
+})
 
 /*
  * allocating and freeing a pud is trivial: the 1-entry pud is

-- 
2.43.0


