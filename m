Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CCAFE606A32A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 17:09:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=jjJH1EDG
Received: by kanga.kvack.org (Postfix)
	id 074AB6B0666; Tue,  1 Dec 2026 12:09:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0258D6B0667; Tue,  1 Dec 2026 12:09:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E2F2D6B0668; Tue,  1 Dec 2026 12:09:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id BFBC16B0666
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:09:19 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 5EEC51A0E69
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:09:19 +0000 (UTC)
X-FDA: 85496050038.27.E73FA1C
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf07.hostedemail.com (Postfix) with ESMTP id 6CE414000D
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:09:17 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=jjJH1EDG;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf07.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796144957;
	b=iGL+8BkMvMUB7bIUqBO/YJi9AxGhYGqzREUsyhGrzD47E9SOP2yh8Lz1eGfFDDKQCO03aE
	DHuy8lV8WDxNZSL/zF9BZ6NYCtvjYj188074iaszmVoKOgNKzaiOsENsG8uGQ/ct41+NCG
	mi7PK+1pzxXF0W3qobz0kWZ8Llp50go=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796144957;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qDYPyXdaWa7rpn+OyiioRGttsVws3f+PLIF0ftwL0ug=;
	b=tmITdKWtdxM+K+92rg4e0ZCzVOV4thdjx0Q25XzbwZFnwdVnUlQhuHwaYezV3agakBX/2C
	mwGqO6pWD4vrRanCVQ7b0v1zcEmmk6CYoymnJYba6o/GWuVxiCYdqiqwgtGB9wTJFjcB+F
	ixNQHFCJiT5yZwP0xLA0X0ix/gXz1sM=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=jjJH1EDG;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf07.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id CDDAD1BCA;
	Tue,  1 Dec 2026 09:09:13 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 502393F7D8;
	Tue,  1 Dec 2026 09:09:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796144956; bh=+KBaR9xdH42kwtvoV9c1J5cCqIDm9424w/5ZdQUaAzU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=jjJH1EDGz8wrTUmOXDUqfLDW2I4mjyuAsE0e/eWDFUB3TCXpb1U3/BG2M0pzSFxuW
	 DljMX9vMsx/F232nwemp96NETn3RmV7X61aXKlJ/R7cOe3Xe0+Z5qg+NjV19jKsGCB
	 sZRNjJN3smidzqe3vX3HCMRIaibiqN0P1hLuqZhM=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Tue, 01 Dec 2026 17:07:19 +0000
Subject: [PATCH v4 17/20] mm/pgtable: catch abuse of folded dummy
 pgd_t/p4d_t/pud_t
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-dummy_ptxp3-v4-17-9dec1da6a49a@arm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4817; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=SHhiXKXLLkLkt0HUYzwHQ/SSdTnePqn+kUp5/k8KuOo=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDv7Cb4k3PtYzMTw5k+OXYOcMskuHrnd3uCtv5
 aAOaB3/gWmJAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw7+wgAKCRBt1cPRWsUx
 M9rxC/wOm8X6gmAb5thJDS+NCuZ3vBnDEAOrAPpiYF5KIKTk3k1C+DK/Bdns/zwcznixv/UHEpO
 62PoKlGmzTLxwkaErHtQdU5ARQbw6jIFOCFxfcWhGCdEEA9RPhaYFUUBiMZLEXNtK7ErxFzPqSk
 Nm9+RVOA5rAlfeZLL0rDVLxl4PPVgG5KgDaECirNppf+uNcswfmdMMM7qKwkz6QJsR1c7P12uDr
 rya8qrCLXZOFq1gmjCHFDtuu/pQaYF42yf5F3YVGhfx1cuuwbN42jELw+4OzChicUBQ+s8raMNt
 UwDiKclIJVrap1pF5GRCRe4meMQE0KETWgu4zuW3la3VS6DOm7FchBGP0PFz2PPYmP0T1bhOwEQ
 U3Zdt9EcVvy91+3QjahIe9A6D3CQE5cPdrEkg2HP3rFfrNeDKIThQM251hvh7gRB9VA/ATRFktZ
 bZPtt8yaU1DGZ665Yt/qIIUeq7T9k/fWv3P1NinGlg0diV9U7E9+AQgDL2yIXuqZvJDuo=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-Stat-Signature: 9t8peui76upficzfk4yai7fjod7bfthp
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 6CE414000D
X-HE-Tag: 1796144957-443144
X-HE-Meta: U2FsdGVkX18RBN9jboF4DJ5VAerieWs7qnZd/iVEV5/8Xv4PbYWpC+joUWr1gyeHUR91/4Qlj7GDmKILoA+ezEOC+8MfUTW69Dm/0s7xtVPWI1N3FP/oiBH+flnHXGySMJz9AToI7+jYcahC+HC1JOwDfRW/l+Hpv/gDC8LTSXWAqAJrGiGJi8jNforK0lvhL7NIxwWx1ME+2wNkmKOdBvU7o0/eIsGEPPY1iM3WF2hnguMujphe7Lx6rApIKIZyBtvkS8spuOiECPXNT7DDE/UWyy2PmPkP1b0vFvxuW9v5yMW6CDII7vV5MzVL8YJdGMIAlgEXovFDKGgKWnOaI9eJaVUBQbt8pr/VLg/x0+OOsGEwuucQp+Fp5Cn+0ckxEDGJ5j9f0pgX8o1K8afE7gImvgVPbUJk7QaIaCqYvTOofLkxG7s9nWyUsmf2DQ0AowsUWcpieMrIHCJ3/tyeKNEfYHnGMyVbkAAxdr3up0kcQYWcOLJMmL+vSwnoItrdIqnQW3Tv05txPqgLX8yvRhpuVhAOSSUU2sWhZzYiWzwnv+01NGNKuQ7USA6TB9zyjw9Hw53T5Q2sCqZ4emyO9wo53g3vAhwp6CMqtlspEfj50YISRxAC6pFpcxcrFVaGb8K/F1z3DNIu/3t2aj9I9/M7XtBzD7MFxiO1zs99pX9LZBKCFbKHKMo/zpK3PI2nft+aPILFuC5TBJ6t2MqniJ4YXFMB41/Nof6JSf3+B1W46b4GFtmFwUbWbgT4CgokotWzZ564GvDuYZRcCd6O25KEq1vNfxPBi4zTbfAQ2t2e+lMFWyh0jUxiCiO5QfTrgZmsgkqpuvfKW4L1mPFhYLdxBG+8ZPhuOmAZooYUU2dRO/LO80drFXbdRdPlWYukiVBtnGVN5fOdcEkken+KufD7sTn1WaK57RNTnvtay1VMY14bj/Fq2Su0KkXoCf5QL7ALhIELv2cucpDjKDy
 JK6j1rje
 IVyldj7bZ0OK6G9+guZqMi2zmYVkV41UvGmOu0VRGjVhRelYLSXj8zv2f4Gx0u2c9Y0ARZlbmW4y722aopdFe7tQqbkXsao1w1YoHPy16dEPTjoWD9oUoJb0M+Jh8pjbeo7L9O6GywgkHXk8FTn6TKQoojf8QLZNYf+46hLg5bVk9D29tZ7Iv0+oWF3fj/Wur1Q0QRkZJDf2OkVxYJrsQH8r/N9a8JWL6yDz/2Vg5cwt0As68n5EeZOc4T/JI94FsLEKCeof9P58SC5wD1CZwBrjoxZKNKQsIYwurNiyFc9FQBmzUdy3GxvVIZ+isKYJdGPKT+jAueVbb8cb4J5SpKO9z9jVrIlW+mjvDwgc2OdBQz3/GykTJ0hntaLIwvwJUhuK2RmE+V/lTDDQMNNp8f/iwgANQScKG5VdP/ttVYLCNqs/Eq5uHsjJIG0MSb/dOMqUlbCVzLiIFJaQw0V85tUpYfOr3DF81aE9Pt5X1Dvp31b6d9dxp8fnFnwLrPN0+NQmjX93q5dZr5nmKEktTege2WCgFhcX/Oa9OzWxGs7Yhy+M=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "David Hildenbrand (Arm)" <david@kernel.org>

Catch and prevent all abuse with dummy values on the stack
similar to:

	pud_t pud = pudp_get(pudp);
	pmd_t *pmdp = pud_offset(&pud, addr);

While this approach relies on the compiler propagating constants, it
should catch most of the issues in practice. It would have caught all
the issues were found through manual inspection.

To avoid build issues particularly on x86, where pgd_val() might not be
around in some inclusion paths, perform the new checks from wrapper
macros.

Link: [1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c9@kernel.org/
Tested-by: Muhammad Usama Anjum <usama.anjum@arm.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 include/asm-generic/pgtable-nop4d.h | 21 +++++++++++++++++----
 include/asm-generic/pgtable-nopmd.h | 22 +++++++++++++++++-----
 include/asm-generic/pgtable-nopud.h | 22 +++++++++++++++++-----
 3 files changed, 51 insertions(+), 14 deletions(-)

diff --git a/include/asm-generic/pgtable-nop4d.h b/include/asm-generic/pgtable-nop4d.h
index 62dfd4920b19f..2d84fb1cdf3ae 100644
--- a/include/asm-generic/pgtable-nop4d.h
+++ b/include/asm-generic/pgtable-nop4d.h
@@ -41,17 +41,30 @@ static inline pgd_t pgdp_get(const pgd_t *pgdp)
 }
 #define pgdp_get pgdp_get
 
-static inline p4d_t *p4d_offset(pgd_t *pgd, unsigned long address)
+#define pgd_check_dummy(pgd) BUILD_BUG_ON(__builtin_constant_p(pgd_val(pgd)))
+
+static __always_inline p4d_t *__p4d_offset(pgd_t *pgdp, unsigned long address)
 {
-	return (p4d_t *)pgd;
+	return (p4d_t *)pgdp;
 }
 
-static inline p4d_t *p4d_offset_lockless(pgd_t *pgdp, pgd_t pgd,
+#define p4d_offset(pgdp, address)					\
+({									\
+	pgd_check_dummy(*(pgdp));					\
+	__p4d_offset(pgdp, address);					\
+})
+
+static __always_inline p4d_t *__p4d_offset_lockless(pgd_t *pgdp, pgd_t pgd,
 		unsigned long address)
 {
 	return (p4d_t *)pgdp;
 }
-#define p4d_offset_lockless p4d_offset_lockless
+
+#define p4d_offset_lockless(pgdp, pgd, address)				\
+({									\
+	pgd_check_dummy(*(pgdp));					\
+	__p4d_offset_lockless(pgdp, pgd, address);			\
+})
 
 #define p4d_val(x)				(pgd_val((x).pgd))
 #define __p4d(x)				((p4d_t) { __pgd(x) })
diff --git a/include/asm-generic/pgtable-nopmd.h b/include/asm-generic/pgtable-nopmd.h
index ae636260a2d16..03f19dfa8e1f3 100644
--- a/include/asm-generic/pgtable-nopmd.h
+++ b/include/asm-generic/pgtable-nopmd.h
@@ -51,18 +51,30 @@ static inline pud_t pudp_get(const pud_t *pudp)
 }
 #define pudp_get pudp_get
 
-static inline pmd_t * pmd_offset(pud_t * pud, unsigned long address)
+#define pud_check_dummy(pud) BUILD_BUG_ON(__builtin_constant_p(pud_val(pud)))
+
+static __always_inline pmd_t *__pmd_offset(pud_t *pudp, unsigned long address)
 {
-	return (pmd_t *)pud;
+	return (pmd_t *)pudp;
 }
-#define pmd_offset pmd_offset
 
-static inline pmd_t *pmd_offset_lockless(pud_t *pudp, pud_t pud,
+#define pmd_offset(pudp, address)					\
+({									\
+	pud_check_dummy(*(pudp));					\
+	__pmd_offset(pudp, address);					\
+})
+
+static __always_inline pmd_t *__pmd_offset_lockless(pud_t *pudp, pud_t pud,
 		unsigned long address)
 {
 	return (pmd_t *)pudp;
 }
-#define pmd_offset_lockless pmd_offset_lockless
+
+#define pmd_offset_lockless(pudp, pud, address)				\
+({									\
+	pud_check_dummy(*(pudp));					\
+	__pmd_offset_lockless(pudp, pud, address);			\
+})
 
 #define pmd_val(x)				(pud_val((x).pud))
 #define __pmd(x)				((pmd_t) { __pud(x) } )
diff --git a/include/asm-generic/pgtable-nopud.h b/include/asm-generic/pgtable-nopud.h
index a309434e2c006..1f81ade2c3d5b 100644
--- a/include/asm-generic/pgtable-nopud.h
+++ b/include/asm-generic/pgtable-nopud.h
@@ -48,18 +48,30 @@ static inline p4d_t p4dp_get(const p4d_t *p4dp)
 }
 #define p4dp_get p4dp_get
 
-static inline pud_t *pud_offset(p4d_t *p4d, unsigned long address)
+#define p4d_check_dummy(p4d) BUILD_BUG_ON(__builtin_constant_p(p4d_val(p4d)))
+
+static __always_inline pud_t *__pud_offset(p4d_t *p4dp, unsigned long address)
 {
-	return (pud_t *)p4d;
+	return (pud_t *)p4dp;
 }
-#define pud_offset pud_offset
 
-static inline pud_t *pud_offset_lockless(p4d_t *p4dp, p4d_t p4d,
+#define pud_offset(p4dp, address)					\
+({									\
+	p4d_check_dummy(*(p4dp));					\
+	__pud_offset(p4dp, address);					\
+})
+
+static __always_inline pud_t *__pud_offset_lockless(p4d_t *p4dp, p4d_t p4d,
 		unsigned long address)
 {
 	return (pud_t *)p4dp;
 }
-#define pud_offset_lockless pud_offset_lockless
+
+#define pud_offset_lockless(p4dp, p4d, address)				\
+({									\
+	p4d_check_dummy(*(p4dp));					\
+	__pud_offset_lockless(p4dp, p4d, address);			\
+})
 
 #define pud_val(x)				(p4d_val((x).p4d))
 #define __pud(x)				((pud_t) { __p4d(x) })

-- 
2.43.0


