Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0BC5A606A329
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 17:22:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=hYNmkzbZ
Received: by kanga.kvack.org (Postfix)
	id D3CFD6B05D1; Mon, 30 Nov 2026 12:22:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D14856B05D2; Mon, 30 Nov 2026 12:22:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C2AC26B05D3; Mon, 30 Nov 2026 12:22:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9A28A6B05D1
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:22:05 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id E85A1A893E
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:22:04 +0000 (UTC)
X-FDA: 85492453368.22.2B6C95F
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf14.hostedemail.com (Postfix) with ESMTP id 6D98B100013
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:22:01 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=hYNmkzbZ;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf14.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796059321;
	b=7TlyW82EZiYKcEjnN5FxAl0/W6RLSiUuckkibgu6V0aVISdIp8D+MVyqxJDh3lJvDWaiJh
	sh414SRWv9hFDC7URvbMz/aLN0PBpB2q7CQXPOUR4UoCw+DdK1dCxtHiSceXctwLjT35rt
	KThT5izkGD49ozLvrZNC7xkqAXTkixs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796059321;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IeiusvcN//HYTYvtTON+UwfbtKPYQ1WsySCM+ju+JhY=;
	b=lFFUBxxyk4Xix0GvJJcB2qkAhcSx8ygGF5uSHZudoXKSvozAQszhxWCAw5jnZCqR+a4g1D
	aOYBbgpBEffNeOXaBMmV8/XPIBp130VZLsfS7aHj7sR2BGczHPW6++LpPX+3UwksdgsxVY
	GZLt4A3JS4A9xIru7JBhPaZv7hhl5LI=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=hYNmkzbZ;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf14.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C500B1595;
	Mon, 30 Nov 2026 09:21:57 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 415E53F86F;
	Mon, 30 Nov 2026 09:21:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796059320; bh=9p0dJer5accV7E9pXDd7DTUz4Dg0mJc0MW7cEdf4VMA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=hYNmkzbZUQORzQaA1o2majAkUP1IXe8oB4E0m2PrI6EBTjbBMRqlCxc7iIY7ujPBb
	 RB3WoHmI4gNSx4cMZZRc/jjlHc4dp/RlUj/tw269l8cUIX+FTzBeLipA/MCABJpW7R
	 FJ8ApH+oGvNYyWsRo4AK62F0Gkt2XW5r9l4HAvnY=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Mon, 30 Nov 2026 17:18:50 +0000
Subject: [PATCH v3 17/20] mm/pgtable: catch abuse of folded dummy
 pgd_t/p4d_t/pud_t
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-dummy_ptxp3-v3-17-456081a8ed0e@arm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5536; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=RaNq1OzclUEkYVVkonyr81I//WUCo0pQ53h1961FIzo=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDa/9zfMkg+mwlDVl2eosJ0/2Gx43lcVoYl3cp
 aIw7DG1CZ+JAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw2v/QAKCRBt1cPRWsUx
 M/j8DADEgJZAKof8bpNl2Q3iIVlsHJaCY/iaGo/WihrVHTCq6tdX12zU8HdAYKUvj0XSa9wnvSI
 toNQkJIBo1A8V4/mQ3zpG0wlYppv1PlM4Ge2l0vqJlRmjBQNbH7jVLnjlombVU2G4a3G5cnKL20
 Wt6En/Z6cI+v0us7wQRiMciUzA3sVvGWc03qySaxd2bG9m9eANyY3V1GoWe1BF5Ky3poaiOW3yB
 ip1GWdxeTsEM8r/yLVwaXMXpWA5E2x0VrOJMD4cDQwmXcpwTG6apXdVlk5JmEU/DIKsEjrJqQ0w
 UvFLZG77b7plMR0/IsGwt/DriVDNfHFoO6jRWiFPc4w+qexcSw+59L4ydnewahc+SrXLita30Lx
 nnggl0CHBwPJAEkL9nSjPuF+b9pNMTgrwQPbsjWENkEReRhCbbzX/gkMwUvitAXphQEUVXvZDkB
 JYNkTovubxShikVZx4mAJTKQRrwuLTmOWcYX4Vl7GQO4mC/FMhk9f2Nuqv3k8/tcMzH6M=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-Stat-Signature: t7xpnp5nkqaoq4kfmirhyw1z7daprsru
X-Rspamd-Queue-Id: 6D98B100013
X-Rspamd-Server: rspam06
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796059321-337718
X-HE-Meta: U2FsdGVkX19hunO7sj/RTUiJwsS/ttq//cfhx12PyU1QDagOaxu6nMDoURDzVrVtJAI6wvg8pno4bEP8Fmm/mGt0iquguW1UCj+CeMltJsOOkTSjQymDJhvnINVQx7NRLW6h3qTMbM/vm0PzwhnSkiCyHxK7tlO7rt4TRM0OqhZ59/Y5zr7A32Ss0OuhbvCkBCaaX4Tr3tOuNf11KQi1budqT2KY28DYL9BfnsjidXWZfWUPEonO1WXwobTrgCu7lrj3s12t6lVWvMypLjY+c0q1NOC4jPO+hgMwKEcetTygB/I1HLTeGSqSFoL+DzwZj6pNBLUZIkesNEqelZpulac6egKJohWAtx2KFmbK3MF0PHkWyn0CJPOvSRCCaDz5zuQo8mdrYfwQ7PYnyuKAc8pROxrvMz0Q566/SXUECwArNhQP1VcOIhE9yZwNK+Xy7siWnVzzE1eyHpY6akZSot3oKN7p/zoZITyG4fGiy17EenihK7nFpjM5gY0/TTxkTCeR7jRfAfS+jecvf1D2z5Jr6O4JVmpx/Okrkml6hl2FmR+aSI7elUZUizpWG2uT07IJVBqs/lDAMLhainomzRM7KkKcT/iwOjDbb1UnwSMIFINroNaRZN1vZ6VvbOIqe6RkFfArosDt4Ed8bdX2wVyTnbCV0/wt+8m5sW9a/+1k/pEq3MAQqQKlTEMpQv1/o7Wwl79cqwoxq03Gl7rC97qhI92gJpi3EvqQIRCKpdN7Kb0JkmRdGooPbqAHfacjgk2lf2IBpjDC4eD9tJWSL6kf5sNWkm4jL45DoVm/yyVrKDHV3ZxJ024S+U4nXGiQup91tyjThRfvnK0WwrlRyTL7Wn4l1Is1bIKwgycontN34Ry5EXBimkIv59BNcHCRkOit9HgyJWJ3AcZkeLYxmLKVfgRmLgX/ELJRK0Bz0XBGvLzgZwP8PXskSNgS8J9sUUbhfrZMCvEZpDsa/3o
 xuWrCGe1
 5WfT/GWRhk2JpTt8AgHK5azZdJkNxJi5rLNACSIhBliQDDMizbAosX6+d1Nsmj7/YlTS55zqQgEeWR33t/SNynMWuTXAKaRAaHeRIzsN0O37UYEWK3Od0ej2LX48jnCydr2c5fnsEYl1ulMUT/eUQTcCVpDv9Bpgazmk9gdWAQ9/wX2mpQmq/GuI8C7Sd5wNLtE4DCvEpCbH8Gsw8Cc92x1RUmoGpcCeE37+cfrWBeeoA2QvpEQKKMGs/A/jJhDzq63Fu4MxFpuIChFWX6PAwXPLgdS6GE2+bLY0oPzTeFvMwrvDy/zCp7Os1gZQHg0/s+Zz2ue6x7okHuzte/dGzzL/E3IFS8OrYboeMmim86DJJZxpUYLSs0CMWr6i0e6c4Vn/Y0gRv/LfAcaT9JYMxTSxhgdtkaZ/9c+YaT9F5xGdPu8kxw4GYu7AbYyZCIVwUGJd2c/ZPOoA4Ec6+5NkCBwrB5VPcfSsetBcLdce98TjtcAXi2FzriuOPAg==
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

Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 include/asm-generic/pgtable-nop4d.h | 23 ++++++++++++++++++-----
 include/asm-generic/pgtable-nopmd.h | 24 ++++++++++++++++++------
 include/asm-generic/pgtable-nopud.h | 24 ++++++++++++++++++------
 3 files changed, 54 insertions(+), 17 deletions(-)

diff --git a/include/asm-generic/pgtable-nop4d.h b/include/asm-generic/pgtable-nop4d.h
index acd62ee233536..2d86325235da5 100644
--- a/include/asm-generic/pgtable-nop4d.h
+++ b/include/asm-generic/pgtable-nop4d.h
@@ -34,7 +34,7 @@ static inline bool pgd_leaf(pgd_t pgd)		{ return false; }
  */
 #define set_pgd(pgdptr, pgdval)	set_p4d((p4d_t *)(pgdptr), (p4d_t) { pgdval })
 
-static inline pgd_t pgdp_get(pgd_t *pgdp)
+static __always_inline pgd_t pgdp_get(pgd_t *pgdp)
 {
 	pgd_t dummy = { 0 };
 
@@ -42,17 +42,30 @@ static inline pgd_t pgdp_get(pgd_t *pgdp)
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
index 9322f07ddf1ef..bd40d3a5743ff 100644
--- a/include/asm-generic/pgtable-nopmd.h
+++ b/include/asm-generic/pgtable-nopmd.h
@@ -43,7 +43,7 @@ static inline void pud_clear(pud_t *pud)	{ }
  */
 #define set_pud(pudptr, pudval)			set_pmd((pmd_t *)(pudptr), (pmd_t) { pudval })
 
-static inline pud_t pudp_get(pud_t *pudp)
+static __always_inline pud_t pudp_get(pud_t *pudp)
 {
 	pud_t dummy = { 0 };
 
@@ -51,18 +51,30 @@ static inline pud_t pudp_get(pud_t *pudp)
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
index 8f01abbb00503..7475d0bd0f2e0 100644
--- a/include/asm-generic/pgtable-nopud.h
+++ b/include/asm-generic/pgtable-nopud.h
@@ -41,7 +41,7 @@ static inline bool p4d_leaf(p4d_t p4d)		{ return false; }
  */
 #define set_p4d(p4dptr, p4dval)	set_pud((pud_t *)(p4dptr), (pud_t) { p4dval })
 
-static inline p4d_t p4dp_get(p4d_t *p4dp)
+static __always_inline p4d_t p4dp_get(p4d_t *p4dp)
 {
 	p4d_t dummy = { 0 };
 
@@ -49,18 +49,30 @@ static inline p4d_t p4dp_get(p4d_t *p4dp)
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


