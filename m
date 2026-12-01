Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AAD5B606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 17:09:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=vbTHIv5F
Received: by kanga.kvack.org (Postfix)
	id 641286B0668; Tue,  1 Dec 2026 12:09:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5F1BD6B0669; Tue,  1 Dec 2026 12:09:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 508236B066A; Tue,  1 Dec 2026 12:09:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 1D6336B0668
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:09:26 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 2E2FEA0F79
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:09:26 +0000 (UTC)
X-FDA: 85496050332.27.C3C1C02
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf05.hostedemail.com (Postfix) with ESMTP id 46099100002
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:09:24 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=vbTHIv5F;
	spf=pass (imf05.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796144964;
	b=V7goVuntRTTubjwxoOVcOYbj+NcpUZl0u4jYXC0GIDG9D8Ag4LcHGKK0V8ulqmUKWGUeO9
	5qKSKqci01wJN9ozdb1onMvJSwnpmvlGk133cbKqnP497FkswhGWaihjwYmgHnV28xGceV
	n127JKEBGn7vPkZNC/XP/fubrYqFSwc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796144964;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=w6Q5hOLXVjxeRbYqCU5SE+51fGuPFXOOhHvHmbpNXHo=;
	b=Yw5fvo1JBouPhyGN1a8WDdikeq385MxqWY+eOBPBVZnaYPab3Gz0bKV2zdLvs0gftV93CG
	o6r1aTFiRoN6x1JvxCt9xOKnEqKvl1SLQ/8e/WNuvtPAj0nAi7OJFvKXfI9/S/MtLuW0JK
	otXX+wcAx57D/By5YcGf812ORD33Az4=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=vbTHIv5F;
	spf=pass (imf05.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 8D44F1A9A;
	Tue,  1 Dec 2026 09:09:20 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id E85833F8C6;
	Tue,  1 Dec 2026 09:09:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796144963; bh=NWLpvYTeGOaqDuEEEml7I9m6/P8Ggb8cvIFClENirok=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=vbTHIv5FxPmmR3w8p+hzLZl0+P+8v9ozcPl9Q76AZa4KkSMGuiDcqFVcwWMfG9f6J
	 46nYxEgI2J5TPWlLICCDFZjh0OnmLbz9pPvkjlgEiHTPalJgXVmT1pUSDC9jkdqqG5
	 hjfeoQpY3+VWIoQwmwDfqsQ5ayYkec5qsgP+HDoo=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Tue, 01 Dec 2026 17:07:20 +0000
Subject: [PATCH v4 18/20] mm/pgtable: disallow pXd_page() and friends with
 folded dummy values
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-dummy_ptxp3-v4-18-9dec1da6a49a@arm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3413; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=X0YASUP0SPMteJF6vN5HvlysY2bkfoT0lSM9IpNVM8A=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDv7CWWk48zqBj7xLKWFuqr1N2RpK1gy9i0n/z
 XaPaNWySWuJAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw7+wgAKCRBt1cPRWsUx
 M0XRDAC+YFwWIKHpLWRvo6FnE7G1zbmChVRe/PfTIPTOtuN3SU/jgytHTEeCA6zPGglCQ/A9CZd
 Hcb2YWVbQvRDQB4dnw6R683y5eHiMMvQkrhHErkldEaqWqmZDDBiEAXN/FJZsy2smJ4tlqzWYUd
 YpOEjrXFiKaSeFQFrpFniDtJxKV0TBs3P6aUM764cP4E+U0iaJs90v5oNyC8Q9yVJqBaIlbWx6S
 AiqUHsDN2Av5oVWmzRL9iDmEVFheM2G2m9bjBTPBsh77OWJlOXLO2zeIaxfbEv/eIvGroerClEP
 iEet0uqKwSCN4+PjMfsgxNdJry+J7Glm/+8JFahhm/ots5IEX0Y4b0PZAQ/Tr2amXLpqnD5eq0N
 Yuid53AS+Jk3VpaOA6yI2QZDX6I4CnAjradEWkrlLCgvbuSFu9ae4mcQ0SxSPRwhijCR9mkPZAd
 Gsmv/a5JEnJ4qQXgtHeNDTvjZRzml4yBk/On2YH/vyu61Q6IGfUhNdeHL6T2gnYMRWGF8=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 46099100002
X-Stat-Signature: ymw5g3gi6emn7tf3bu1s47zik39gxs5h
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796144964-746087
X-HE-Meta: U2FsdGVkX19Hh/03v67nHUzHlN3N6wXbzRNE30pjtOTrd3hjSxOwsxFrTolxu/6A4NM4NcEcpg+K50Bt5NhviPqeqpt7LwTn97vbv9icLxZzUq4aeZ6UCTePAnaz0CHr7FipeSWcpcRa5/v9J6COhDRusXSSA0lQgUtbIfcXpQXRER8u5mQrL8m0egV3T1k+S/vsqsKEwHwc+/usYmygWieNx8rjVRaBzDEFKi9fD6hqluEcgyPymyG4NsUQSUKfDnVWLT6G5h4Ugg9+Pvq6+hpIvtUUHri3tQbc9WfLVnazBv2ZhtffLh7tWbaOWKmjxredUDfV5iy60MQ77pfS6NMvbw6aJB+uIc58sMCSPsA9lYlUDyl7H3uBnupm6rtQeE0lAVE7epHoveah7uRl5r7J9WLLXKw/10dtjCNyzVimcl9izK2L1AsrtTZFvhOuhEjj7X6tsCZ7v7E8lakcVUmy5tGTPFP087VVYSZVr48HA55ahBR3PPE/oPa8ZKCApfREYQ5ED8YtUkt+9ZdNYUgb7ePV54cgKKGDFMzi88QcxjD2w/RLxWQsU58YkXkucjmSXmlzfhByVAMWmdjahv/Xn9qqkmN1n+MndZdY3nfLNEl/DH/VaobbQLCH6jB1mmj9+iR4F3Zw7Mo/nVCEPelELPaPTcOXaV6d+va/vOQlSD9QZme5bg1pcuF7hQTX2lztSMyS29IweSJ97EPwigYQ9OoLdRHMoHKMW6nMO9/Itb2HNoK7yAvUfagSkNA1KBshxm5RQnFPCVx2H8iYBpOFubiXghQM70JkumTcNJIFwq2hTgk+ksTF57J1VDyTkIboV6a88XV/Yta7WOWsWM20WEEs5g6l1/Qtrh7Mtxzlpp3sheM/zU4z3UmloeQSKF/Bqbd6P4hqARhSOfUWz3dZk78+BfdaYuMxkcEzbFJIiUF485jD54gTv3L3k1jBxrSeadeUwreNwuXs4YQ
 IKA7CTOD
 ODf47SQBHYlY5jfGH1nToViZB6tyndZMcQ1aXlxS517YqelhPcKdEOFsaxn6hD3wTEsErnkzZwGFqWm8DPkfxR35YEafYJAEsTpQfEdgHB5Rzj27k/5T6RSlK2pvcJCk+Nu8qPSh+0ArPHBWgLn2du6YXdR6JIYP5g5U0KmDp2t5jRMLfyGQG6Y4cjglwxdC7Y7TJ5lAQK5knawsPY0T1njwGwKZl8u1ilmiLYdii9gcg5QpsqKC95ZLQXh/GbkrUNjJmrYWmubh4GgsBpTPLg2iyYu+5c+XUTwolnXD8TVI5E2ScPkTRLKxBSY3MUvqDuq0gWazOiyoMuJi82pstR67dtKAPB89wddoxyRkmO70UyQFA2f0+UHOq+LRnSJzI1+EL+80PcbvVL7DAVdL9ejaAPMSCu4JpXYTgpguC51wMK6eKA+mKm0W10gSAGSL/sWhqEcDj0ZufYIT3dudKqO97jKDIIVrcPXp1ATReK5z5IQ4xA+0aMpPZ9kVbujhAmqPo46lvhMNqWX5i+sMBKBnIwo5Kcz/1wj8iczK3PuGnw6o=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "David Hildenbrand (Arm)" <david@kernel.org>

These helpers silently fall back to the folded helpers. With e.g., pgdp_get()
returning dummy values, pgd_page_vaddr(pgdp_get(pgdp)) will now behave
differently than pgd_page_vaddr(*pgdp).

Disallow calling (pgd|p4d|pud)_page() entirely, and catch when passing a
dummy value to pgd_page_vaddr() and (p4d|pud)_pgtable().
This will catch most abuse of dummy pXd values at compile time --
so far there were none, and it better stay that way.

Link: [1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c9@kernel.org/
Co-developed-by: Yeoreum Yun <yeoreum.yun@arm.com>
Tested-by: Muhammad Usama Anjum <usama.anjum@arm.com>
Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 include/asm-generic/pgtable-nop4d.h | 8 ++++++--
 include/asm-generic/pgtable-nopmd.h | 8 ++++++--
 include/asm-generic/pgtable-nopud.h | 8 ++++++--
 3 files changed, 18 insertions(+), 6 deletions(-)

diff --git a/include/asm-generic/pgtable-nop4d.h b/include/asm-generic/pgtable-nop4d.h
index 2d84fb1cdf3ae..1c076c4dbca0b 100644
--- a/include/asm-generic/pgtable-nop4d.h
+++ b/include/asm-generic/pgtable-nop4d.h
@@ -69,8 +69,12 @@ static __always_inline p4d_t *__p4d_offset_lockless(pgd_t *pgdp, pgd_t pgd,
 #define p4d_val(x)				(pgd_val((x).pgd))
 #define __p4d(x)				((p4d_t) { __pgd(x) })
 
-#define pgd_page(pgd)				(p4d_page((p4d_t){ pgd }))
-#define pgd_page_vaddr(pgd)			((unsigned long)(p4d_pgtable((p4d_t){ pgd })))
+#define pgd_page(pgd)				({ BUILD_BUG(); (struct page *)NULL; })
+#define pgd_page_vaddr(pgd)						\
+({									\
+	pgd_check_dummy(pgd);						\
+	(unsigned long)p4d_pgtable((p4d_t) { pgd });			\
+})
 
 /*
  * allocating and freeing a p4d is trivial: the 1-entry p4d is
diff --git a/include/asm-generic/pgtable-nopmd.h b/include/asm-generic/pgtable-nopmd.h
index 03f19dfa8e1f3..f3979cd878bd4 100644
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
index 1f81ade2c3d5b..1f89eddf56943 100644
--- a/include/asm-generic/pgtable-nopud.h
+++ b/include/asm-generic/pgtable-nopud.h
@@ -76,8 +76,12 @@ static __always_inline pud_t *__pud_offset_lockless(p4d_t *p4dp, p4d_t p4d,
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


