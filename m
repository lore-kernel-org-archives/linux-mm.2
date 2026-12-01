Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7DC34606A6A0
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 17:09:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=k2Ot72mT
Received: by kanga.kvack.org (Postfix)
	id 88C6B6B0669; Tue,  1 Dec 2026 12:09:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 860E66B066A; Tue,  1 Dec 2026 12:09:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6DD386B066B; Tue,  1 Dec 2026 12:09:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 467E96B0669
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:09:33 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id BB47B160F69
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:09:32 +0000 (UTC)
X-FDA: 85496050584.25.9E5E65F
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf26.hostedemail.com (Postfix) with ESMTP id E73BB140014
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:09:30 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=k2Ot72mT;
	spf=pass (imf26.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796144971;
	b=8enZ2X4HIKaYs/Xf6NKArvyGv80TSLckolPmqOooIMrCcuLHALUAhzmoOkPIbGDQOgM9kD
	C9bQNj49flDbVD2lm1qVqFTvnRT6y+C0hQ6x/0RCPgn6ybKpN2MLhUUnoOU9mXpSqVeNbd
	paUpFMawpq06abO6Q+DERmhWvTr+C2U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796144971;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=D3cdYqMOy5gSGW+C+sJhiaOyugjNBtyTl/Ge+hnxSNM=;
	b=F0m9uYTy6hDM5x52HQIUIr13pTi1nMuvSkwZWof3ik73cffFq0zDifzyJkEA9RHwrwhMpU
	gnZ6hPqwg9GPjtIk1jQc5+UjAuyBMsxFEXAa+NVHwFND7hkAvOdIEfpqpx/qqagC8bXVNY
	lm0SSD98R6UMCnw1YBm2VXK0ItPjB4s=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=k2Ot72mT;
	spf=pass (imf26.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 4E0BA1BD0;
	Tue,  1 Dec 2026 09:09:27 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id A7ED33F7D8;
	Tue,  1 Dec 2026 09:09:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796144970; bh=R9bRCD5m/3D38nug2fd2gxDlO7ATHYUeIQKzY8uKVrE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=k2Ot72mTm5zL7584sJFxIyIOPO9hFiNEteeg4ObG9vRknzWmbvt/yO9P6BE9AHH/i
	 XNht/2nhpf4UJmDUI6nej4jp3xUV5roE2m9eEI7HIoSnbKNN8VloCgL4gpy2A0kjLp
	 NKh4aWG5BMve+9/dqi9x7z7FNwVX+TPRD3Ob2KMA=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Tue, 01 Dec 2026 17:07:21 +0000
Subject: [PATCH v4 19/20] mm/pgtable: disallow calling folded
 set_pgd/set_p4d/set_pud with dummy
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-dummy_ptxp3-v4-19-9dec1da6a49a@arm.com>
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
 linux-openrisc@vger.kernel.org, Yeoreum Yun <yeoreum.yun@arm.com>, 
 Muhammad Usama Anjum <usama.anjum@arm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3491; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=gy+Ej7FtQpsh1KLyz6rA9EUVpynWMS+QLtgnLzOGdd4=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDv7DIXQmDyuI9CDEGpDd6fPTNjfgS2QQ8KRP9
 p841mpoqPWJAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw7+wwAKCRBt1cPRWsUx
 MyFgC/0f3MFT7yyakcYs684xfm8JvOY6YoTe0GjEIFACXSAOI7aZvwy29pg4qq4oRzOTyEtbQAK
 /VPTHYq3VboVIREcIL16t8zMO87dhocgXDLZZEyoG8ClyVwc2t3ip0bpMagKHceGbRXBp6Mk9E+
 ijKGVMqlMuUkD4N+JliWSuqRbgvpUzDveG0yjb95JKC3xg4huYBcsSGiZ+60p6TvwmmNfte0AWJ
 juTk8T0lKItUAnI2wrnXoRuwRDnr6ZwHA+HYbO3ZhwhGWBUq+fqQZxRk7alLi1opEZBMmcwaZNF
 u2q3xlfqQncKkxBZzAeYZB0d2oVXWXcTtd5t1qeDIpgpekLNuy8pLzoNuvEqVgPxjybMZY5z6l2
 74lEbHr4trrprow9ILiX3F2L/J0zSJMEUTw1+tK70zOe4rJ/hAZB5rd9GZ61auCl9ies/XyBxL9
 68I/LtESI/HoTkVTyE3XGgeDjbt7v9ImGAeuYZ7Xr7e+yYCJUlzIPj5Qzu2oPYzvJhVFM=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: E73BB140014
X-Stat-Signature: 7oog437ptf18de1xqdfdiwzh6d4xncgm
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796144970-695970
X-HE-Meta: U2FsdGVkX1/vV6K74QFl/GlpDicnKDPek8CjEna5sLPB1lvuShUk74E+Ttgx4I0qXOdZz2QKGx/COAxOhj7R/7ALiAdOfpQHPzP9GH3gaKy4YvTrfnSUE6J6p5Df94M6wjfSNjCW38waRTUp+rLstzAxNxcHM6iTBnHVyas0KlIHuiVfeL/cYZJBEDvZkSxjkC6TAaGeDOKJOP7A28kdBuHdLJHzFMrbyxLLJPPoRhu0ASheTgkPbvd86axHcy0ybCWA8aL4Hz60NG5JWdgzHMq8HyylvBwWd9KqNHsnse8lJ0bq8mLZOfH0ZBYna8NQu79kLTJzzT3/uv4K6w1cF6x0vtU6bUovjnVw61pxWbjbhnDpAwcyC14xoTx/vKwtOBI/FgTIOQGNaRRQo1hDliCNA9dk9NgEhyBiucJgZant9ZPYLL/iQog86/h0FmnSZgUp31XxMQGkbEk8S0QkZO76xVXs7aSp2tAnuU5MvKKcwy4bQfbLqyFKw3cWuN7+jyCNqfBpJyYvY4CT03TrRHfH+2bKZX4Y4ekmEBCx4c3RmB4R4Osc1/OGfZOFCJgoBDHeXRjYVufJVTA6WdrqAgkd7+EDfplWL5Kb0qnJBAlus9QcC+pBXZuztZMHxKMHc06WQOBwkvpO66dKbofjtziuar0hK3ObUUglbpc65/sdejNr36dbiYheiVpIrPla+RUpPdu9ILunoCHTs2kqoBSC/dLnUv3yE66+HKrXkC0EzWIcoyzzQCAf1oVg/r6Ass+k5isiCPSKcntserOj9hKJKK6Uscmgzxb2LMlAVnmvr1eNKrjyP31d8m+yB2irgmH5VPKWyL8pkc2xBTlswnzN8QoORnYLAbvIo2Lk+91Wb7aPWHLawKQm7EhNBCLVm6LM9J23YSQgrCJH2zGU/p8WccdihZ3WV4F8TZD3qStlby2vLl4Eqk5NNY2gUSCSQc2eWSayeTH2cQ97zKG
 Z8P+mpo7
 5lNEKyOExf5/bMBqqDKbUd9N+4FNEhD2u330fPk7rr2JokvTFNSyvdOBl0cwqdQaqPzxg5ImfnhQ9fw7+zDiyKvP7n1Dzdb5uUe2KzNy4j4ZqXU664JCH4bPQ0R3ibmrjYOnfnA3+B0zgmxxwrU1XKU+lVXg4cMeO5NtyC8NbmITKsTzoFnyNnf7QqjtnIkOXU0sBm5EOvw/hxvGt2rqOx7oZ/VgDUkwWP58XE7sJ9hT3q1pqin/VXE/yv3zo2lBmz3WUd278fwDRSQTA/9li6IPW0b2cZKMF7MTHCvyvBSmTNQXp0s8YqgcS4uRc4s7O5LPog2MTGcvLwT0YIYXcrR4DedpZFouRdL2iI9Tu2k/tS+8xtAnHzj9cRIe9bdnGysoBK47D8tszBQrS5dzfBjPyCJ/hlDbPHvmqJaXGf2O2jJ9uETVje9bxk9UXaOH4Oq40Ov5u5YKKw+6PkUH0ziP6OpfhGjwS0eB7GmDSkuSzq3Dlc+6TZvyGXMiKCHC1v+dLsZHxaohOoonFRieKGv+vbQ/aL0nPCb480TS6aVJz1iw=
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

Prevent this at compile time: make the compiler complain if
set_pgd()/set_p4d()/set_pud() are called with dummy values for folded
page-table levels.

Since there are places where set_pXd() is called even when
the corresponding page-table level is folded at compile time,
drop the incorrect comments for set_pXd().

Link: [1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c9@kernel.org/
Co-developed-by: Yeoreum Yun <yeoreum.yun@arm.com>
Tested-by: Muhammad Usama Anjum <usama.anjum@arm.com>
Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 include/asm-generic/pgtable-nop4d.h | 11 ++++++-----
 include/asm-generic/pgtable-nopmd.h | 10 +++++-----
 include/asm-generic/pgtable-nopud.h | 11 ++++++-----
 3 files changed, 17 insertions(+), 15 deletions(-)

diff --git a/include/asm-generic/pgtable-nop4d.h b/include/asm-generic/pgtable-nop4d.h
index 1c076c4dbca0b..c40b78de5657e 100644
--- a/include/asm-generic/pgtable-nop4d.h
+++ b/include/asm-generic/pgtable-nop4d.h
@@ -27,11 +27,12 @@ static inline bool pgd_leaf(pgd_t pgd)		{ return false; }
 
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
 
 static inline pgd_t pgdp_get(const pgd_t *pgdp)
 {
diff --git a/include/asm-generic/pgtable-nopmd.h b/include/asm-generic/pgtable-nopmd.h
index f3979cd878bd4..ecae9c8d94149 100644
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
 
 static inline pud_t pudp_get(const pud_t *pudp)
 {
diff --git a/include/asm-generic/pgtable-nopud.h b/include/asm-generic/pgtable-nopud.h
index 1f89eddf56943..d955ce0769856 100644
--- a/include/asm-generic/pgtable-nopud.h
+++ b/include/asm-generic/pgtable-nopud.h
@@ -34,11 +34,12 @@ static inline bool p4d_leaf(p4d_t p4d)		{ return false; }
 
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
 
 static inline p4d_t p4dp_get(const p4d_t *p4dp)
 {

-- 
2.43.0


