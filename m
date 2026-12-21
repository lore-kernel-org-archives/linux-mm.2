Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3B0EA606A332
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 10:44:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XiRXVnFY
Received: by kanga.kvack.org (Postfix)
	id 110206B05B7; Mon, 21 Dec 2026 05:43:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0E88B6B05B8; Mon, 21 Dec 2026 05:43:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F3F576B05B9; Mon, 21 Dec 2026 05:43:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9BBF06B05B7
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 05:43:47 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 0F4C4A9608
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 10:43:47 +0000 (UTC)
X-FDA: 85567654494.23.3619C7F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id E42F44000F
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 10:43:43 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XiRXVnFY;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf17.hostedemail.com: domain of devnull+pavee.zheng.gmail.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+pavee.zheng.gmail.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797849824;
	b=lUxHhe3d3Y7QK3If8kfn5Q9gigBHm1OjQCdr2yHcCPl0aboXDR0mdXgMQzH7KAVB5peTq/
	7bSQYaggY+HHsUC09I4J4RutyQveZe3M8SmeS0pd8GXwDVHl7Q0rkL4hWXM7b3PFg+Be63
	JivhxLWwmQgpeSkcNH1DXCmBd7CimAY=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797849824;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0UpKSoNTb3sJWMFIN1B7E0aZD5pugGKiGih9HJHF//Q=;
	b=kvxvvujNjWF7BU2AJoBudFS0/GmVgxJBIIeZuiRvHW1HZn/wbTBpgtF6oS5JJb6mqphTlN
	wzB+K4GXo5dfQCDnTqbOUL555ur3nOGwRbQrgRTYYSYRSG5IQIBdX+xRr1HuWfdMs1aiBQ
	Wzl6WUQoYiTaHbXyQEYzQRe/3tKk3tg=
ARC-Authentication-Results: i=2;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XiRXVnFY;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf17.hostedemail.com: domain of devnull+pavee.zheng.gmail.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+pavee.zheng.gmail.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 954DA44EEF;
	Mon, 21 Dec 2026 10:43:42 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797849822;
	b=LFucHlYkgHjMKMEfzHNKF7Al0AI11RiHVYTX7QT9E3D53gKoAmze//M5EwgFuvRgLX0D
	 rb3mAMHYCpIzO10NG4y6yPvvYVLl9MlZBlz5Ce/9PrkJmkmfYeAR1sSJxFW83CENmIg2a
	 dX6i0A63XTwI0S2+tFDC5p6Rm8jlzlRPgbOF0/vCFaaIhuCgzJoxFM1xWoDEg4H9DGety
	 UKUuzoEu0D7J0qAxly5iaVKhPqo3QQ+OKhF7NwxgsyfRO7bSvYj8fgAItz1YN1omCyYX9
	 8DlvrKemMtaWBVeOyBCgg0uVMXxH/gQYsCrN3tLVrJ0c0WgEjDthhUwaS/gCuvlP4kA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797849822;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0UpKSoNTb3sJWMFIN1B7E0aZD5pugGKiGih9HJHF//Q=;
	b=wBwyvPsspADY1S5loV8DnPY4Aq9z21PM5wxty4ejb7pzeV+YKCeR7kAEn+knMXXemSsn
	 B9tkN6IokeYFqtadPvAmi6mR/BS3yl0dUIbRvP1P/hgK/8MnK3+pel/iYnc1gN05jkDUr
	 oF80aOgfGHTJgaZHIEr2hNZ7oIuiI1onBPziNSCMdPERsNqGRmUS3PpdFqKZnUJWOMxWS
	 xiKRCArR3GnQPxiPw0XVY3dDb+KqeH0hBpQPT3i0XSKo/dVqzRbBqr17nPqZmapuGv/CA
	 yKKTtERara5vrodg+C0jdMu0UE1X940HwSnk1kuhj5EM2fLM6ezlkYKy6WmoVYYi4Fw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EF3261F000DE;
	Mon, 21 Dec 2026 10:43:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797849822;
	bh=0UpKSoNTb3sJWMFIN1B7E0aZD5pugGKiGih9HJHF//Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XiRXVnFYCHWFrpmgTTMoP5E0Wh6ZkXYCZ8f1pvTJkBnIecGVf1KXXQzx4coNGC17z
	 9mR5ta0C2tk26o/ai2BbefuiJQZeI/0kSRRrlWgKZFqkwjHm0uIVgaEVi9qqAlJisM
	 Bz1UPlq56Ow+jxslm/h7gggHT8Tv1LwHxzssVyklehmFZVZk9jN9gq+0MHCfnzh5iz
	 cWSAGq860XmIquH0AOxZ3x76bcPivA7TDTfwZhGhHyjRhXB0GkTmpG19SEYWpS7okm
	 2YmFRHBVIvtMh/lImdKXUYL4DQxN8PNruF3YtyMMpq7WvHQ6bhJyQ8e2dCggMH36/4
	 HLZpOEBD12SKg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B622E561BA;
	Mon, 21 Dec 2026 10:43:39 +0000 (UTC)
From: Pavee Zheng via B4 Relay <devnull+pavee.zheng.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 18:43:38 +0800
Subject: [PATCH 3/5] x86/mm: treat PROT_NONE PUD entries as present in
 pud_present()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-patch-fix-mm2-pud-hugetlb-gup-v1-3-ad2d165c88a4@gmail.com>
References: <20261221-patch-fix-mm2-pud-hugetlb-gup-v1-0-ad2d165c88a4@gmail.com>
In-Reply-To: <20261221-patch-fix-mm2-pud-hugetlb-gup-v1-0-ad2d165c88a4@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, 
 Dave Hansen <dave.hansen@linux.intel.com>, 
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
 Borislav Petkov <bp@alien8.de>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: Lorenzo Stoakes <ljs@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>, 
 "Kiryl Shutsemau (Meta)" <kas@kernel.org>, 
 Guillaume Morin <guillaume@morinfr.org>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, x86@kernel.org, 
 "H. Peter Anvin" <hpa@zytor.com>, Catalin Marinas <catalin.marinas@arm.com>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>, 
 Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Shrikanth Hegde <sshegde@linux.ibm.com>, 
 Alexander Gordeev <agordeev@linux.ibm.com>, 
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>, 
 Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, 
 Christian Borntraeger <borntraeger@linux.ibm.com>, 
 Sven Schnelle <svens@linux.ibm.com>, 
 Martin Schwidefsky <schwidefsky@de.ibm.com>, Arnd Bergmann <arnd@arndb.de>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-riscv@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, 
 linux-s390@vger.kernel.org, linux-arch@vger.kernel.org, 
 Pavee Zheng <pavee.zheng@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797849817; l=2387;
 i=pavee.zheng@gmail.com; s=20261203; h=from:subject:message-id;
 bh=z2qJKY3oiAzVnUD29W/KARciQIzpSdIgYt9kWzG5isE=;
 b=ZhE0+35o3uGyBcG8WSgSxPD13L7kjsYtUG77FhuYLsqRpyQCaydwmQHL6KhvN5WcSdr+12Cin
 MbkSGsBm/bFBTPmvuHaLRevradODs4WlN5gKwrCG3deL7yR7QNxCRS2
X-Developer-Key: i=pavee.zheng@gmail.com; a=ed25519;
 pk=tKWX/JHvHgKJscWsVefc3+t39eSysVDI8/ZkQl1Rlyo=
X-Endpoint-Received: by B4 Relay for pavee.zheng@gmail.com/20261203 with
 auth_id=1729
X-Original-From: Pavee Zheng <pavee.zheng@gmail.com>
Reply-To: pavee.zheng@gmail.com
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: E42F44000F
X-Rspamd-Server: rspam03
X-Stat-Signature: 1c4ui8oked76nekw55j1js1fptjmewhq
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797849823-983054
X-HE-Meta: U2FsdGVkX1+AdZKT2poIrNkRMXDLe7xp96xZrbE7m+z1gd5LMAfFU+du0ImHQg8Jcx7YeiLHuqkQHGWOe0mUHPoFWut0GDNIYybLcJHX85uMgJGLXPh6dRzXFYaTcp7wRMFbOYS9NyiNMRWcghdI5ZEizYy5v45RTOv9lzs29VNGSQs9KB0RaFux/o9+Mwc/t2J+jIeMwPQy62BotWpJXf5+A5Z3HfMcJOJgxE9eTkxGPNbf4hJhxVJZ3SSvk3ZGQD9I5/5IVjWqlD+2WKpa+zXW6Z6Bc4S1firMwS/IM8BaYJQZGMxDc8uT+LPtCYezMdT3O5+CtKOu1TxbYjeIUp0Xl1ESOfM5f/XoZVIsh4Ll8UMc1uOm/TALGSHLXpKa6zYdNfIUNus0WdSShLR99YI9b41PnvPUcoDN269/8VK0COId47kzrO9tZSUGWlzLB040eSbbqDXICy7XG5Ja2+RKakRBFXrPd1JkSLkzEMtCYDKa/7aSWjlT97N5L7kl+RFIqTKVFPnB6W1Brksei+8a/padnfcyLQKgRcrKEE8SQg6TKMarPiMTeKgFj37QglmCPen1aCpXFyew6TCYWAmkDJPqdGzYhd+o6FIC2/uRwow5qy4YIVI7zlI6yzeK7L9cMN2cgvEjQqeMxc3IMHSo3+pxu3vE+qK3kq8t60/YwsVSWyz0Ae1zwrgBi5hSfl/DeYpbm/YYXp/V1J8mQ5Yrxf7W1p+TACCwoi+1+dRRlwNX0gb5HHnH/QvOkYO44BjX5/yWimjjRX/509e7GusjI+JClyqMjh3zqfMEWCTh6T/6py0/G2Icxp08XtL6hOIdCd8+SJ21LkQVGsMpzM7ZIeMQubCPX0L6EVOY1gBWFxgkTVmynr8RKSotK4QlC/5j0YMXfzfadfFp3xOrNOeaHxiZrte/+0TrrSVsdIDmjEKYyljP/IEOZqdUxYP1cDeMnRTexumBpxMY2ls
 kSC9OAbB
 s2Ckzh3tzMjJJU0N88XA/VT770yfTjtazNDvKVXtZQdyjrk3YmLolECPvvHW+7AfgMC90LwO7VIRLkfldYyyKgLjZP6c+7AhKVR+9GcdUcCSRyHLOqPSJst/QrKoy+BLfxwbenc/QYHHpK1VowggnxXQM39/u54CwX+Mmaco4olgh884462T28BA3t08mzKDKhtZHvqqJERhqZFQppVIFbx9pBkT3TS55iTNCnUvl5qZ+QOc9+GjcijQl0DpPk+x5Kim55ht2DlN66UJTx382ifbm2S1nkCcRoHn/Vl/0KCqan3y6aUlr05DaZaUa/L9iFKZHd5G7Gp+nPzIu105np1orbDD+8SOcuGN4yGXBYo0NWIl6BHuOTI0U0umUlZPm8MseJMw446AElN4dnKwVAZ1ptHGrDv561WD5uTsHNZLWbBxOQmSSNeum7v9tULi+ujY9rJtat0Al9FSgX1ERsEW0gQmiM0GyBe1uLk0/zNWTBfQ65aU4jK+zXjGvgpWwUuNElfVyxmWTnTjMZtulx+IP8/hBIb/SoubQ+wR9Iob0ekjasBYuFYzBw75DSwCEDFnNLYNZizbApSTL742Dlx18MEGth9l46C3yznwPljnozIFtQvNnfdgpZFIYwHQQPwzdr/9hrMlk5jYrcWj5qWmyt6HwjdrbHgXpaFuZ2E+Xgf0RukLc36pRCBZ99woQT91cacUPfeED4rJWXEVWFQeBYtornBzsFV415GH6mRLlrvMurABT8QbWaokSaAcIkU3+kmhylQpZ9SzNmDS03YNr7vCgW1b/Lb26jIDr00Bg7p87YZFoAqKl6GT74Mu31U5Nlt7LYetMt+qRWaQu5FjVobK2SW/09l8elOqD2S/xprg3zKhS1xhJp2NIbn/Kqd5RXIK2InoWQq2fLwIiMHC1nufOFS/AByQ3XjfTnhIlDColVoDjh+c9tRfIlZywQRN3zAQWPzV/vz+2fGUl4LyrEQg8
 rIGTImGJ
 GGmlS6eXl8U6TtGgakAeOI/wk1IHsIZBhD//fz/HdXk0dxb7Q3ISSA2t8NSqz+gJ+yhVD719Vcw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Pavee Zheng <pavee.zheng@gmail.com>

Unlike pte_present() and pmd_present(), x86's pud_present() only tests
_PAGE_PRESENT and omits _PAGE_PROTNONE. This violates the generic
pgtable contract documented in include/linux/pgtable.h, which requires
PROT_NONE leaf entries to be treated as present.

Since commit 9cb28da54643 ("mm/gup: handle hugetlb in the generic
follow_page_mask code"), 1 GiB HugeTLB slow GUP walks through
follow_pud_mask() using pud_present() instead of
hugetlb_follow_page_mask() which used pte_present(). When a 1 GiB
HugeTLB mapping is protected with mprotect(PROT_NONE) and accessed via
FOLL_FORCE (for example ptrace PTRACE_PEEKDATA), follow_pud_mask()
returns NULL because pud_present() is false, __get_user_pages() calls
hugetlb_fault(), hugetlb_fault() sees pte_present() is true and returns
0 without changing the entry, and __get_user_pages() retries forever
until SIGKILL. Similarly, pudp_invalidate() and zap_huge_pud() warn on
!pud_present() when operating on PROT_NONE huge PUDs.

Include _PAGE_PROTNONE in pud_present() to match pte_present(). Unlike
pmd_present(), omit _PAGE_PSE because there is no anonymous THP PUD
split racing with lockless walkers, so pud_mkinvalid() entries remain
non-present to GUP-fast (while CPA and swap entries already keep
_PAGE_PRESENT and _PAGE_PROTNONE clear). All pud_present() callers
across x86, KVM, KASAN, and core mm either operate on kernel page
tables or guard sub-table descent with pud_leaf(), and generic GUP and
HMM paths now check pud_protnone() before accepting present PUD leaves.

Backports require the preceding commit ("mm/gup, hmm: honor
pud_protnone() on huge PUDs").

Fixes: 9cb28da54643 ("mm/gup: handle hugetlb in the generic follow_page_mask code")
Cc: stable@vger.kernel.org
Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>
---
 arch/x86/include/asm/pgtable.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/include/asm/pgtable.h b/arch/x86/include/asm/pgtable.h
index c321dc41aedd..526d32b69788 100644
--- a/arch/x86/include/asm/pgtable.h
+++ b/arch/x86/include/asm/pgtable.h
@@ -1054,7 +1054,7 @@ static inline int pud_none(pud_t pud)
 
 static inline int pud_present(pud_t pud)
 {
-	return pud_flags(pud) & _PAGE_PRESENT;
+	return pud_flags(pud) & (_PAGE_PRESENT | _PAGE_PROTNONE);
 }
 
 static inline pmd_t *pud_pgtable(pud_t pud)

-- 
Git-157)



