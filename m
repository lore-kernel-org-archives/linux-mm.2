Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4CA4F606A6BD
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 10:43:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fgzhaMPH
Received: by kanga.kvack.org (Postfix)
	id 3CF126B05B3; Mon, 21 Dec 2026 05:43:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3A71E6B05B4; Mon, 21 Dec 2026 05:43:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2BDEA6B05B5; Mon, 21 Dec 2026 05:43:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id EAA356B05B3
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 05:43:44 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 36A391406E9
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 10:43:44 +0000 (UTC)
X-FDA: 85567654368.13.9390DC8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id 0B7D3140013
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 10:43:41 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fgzhaMPH;
	spf=pass (imf26.hostedemail.com: domain of devnull+pavee.zheng.gmail.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+pavee.zheng.gmail.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797849822;
	b=ra3DPcxBFz5+4GRnp9AzsRnjJ+WG7LYr6Ea/pSjrDEpIk5IPx+941e2uXuxrDpk2Cn5IGB
	Lt+z3HqkwryMbrxt4qRc5UjdXStlG+MtmdsXr57elgik8mFh0GcgbGwsEIfUSUhMT/rkNp
	azzlRrdVrrP9thOKs0KVMEw2hOaZ3wQ=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797849822;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=t0ivJ9yEKMixpBvlYwYUYfD3nypVfR7SxpI+ppOne4I=;
	b=bOIW7TMP5OUUVlwzctE3e0nXwAZMUT196Ts4agNid/y2KqSQ7b936PE21srBmFNZ4xZmlB
	D8tl+/BtFprgsJuv3VB07r+omuFMEDy+olP2EeVR/sBhWiuVRmipPV8wcpFTi3QpkwRETV
	teKG3ezf9l0+fVIEe75hND/b8E0rCkA=
ARC-Authentication-Results: i=2;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fgzhaMPH;
	spf=pass (imf26.hostedemail.com: domain of devnull+pavee.zheng.gmail.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+pavee.zheng.gmail.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 361A840B06;
	Mon, 21 Dec 2026 10:43:41 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797849821;
	b=RKSgMxPaXRcLMFyergkqTrU7cWYEqFp/MQlAZ8URvVRhPuejQLUX798hRlBk64ypXPwa
	 FtsF8AfNa/MCpmPPwibxp1U/8hZrCkPZL94s6CqI7RSxZw2oCYo63m3Xr3iNH99MMloyN
	 OB2zqJWbykgqVGr0pQ7Hb0MbuXGMO7EB/OYw7AsEx3LblGIIgkQd8KO/4OkQ6iDfXTSdn
	 8UP3HQTT0thHc8URu0ReJj/CpQVY7x4k5azqsh7wM/9CD9QsEiFSWDSaZzOX/mu3TTeVG
	 2M8dQiiYqLsxjByuwOvQ6VEN/RyaTch+iS02VWQmaQsbmLSfMxlswLWM3KHePP8+fow==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797849821;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=t0ivJ9yEKMixpBvlYwYUYfD3nypVfR7SxpI+ppOne4I=;
	b=sP4RwRN69sjK70vBIP57BnSGt/dqOBCaqfTN6oTxV6286gxE3tHzEiwl4fQTRgFW1hAj
	 8n2nEMFCEXvxBtGRDxakbkMZMSzsrj2SCGVPQLrJ5BY4QkDsAkO+c9uJY3jyMo8veIZMa
	 7Pqo421tE+6UGeRDgrJWmuU8zjjIgPRHK5TwYI0oxlLXZ6ZGwxHzh54RIgIXV+jBIn++8
	 AWpMZtNKnLggbCwWMy21YxKrF6vh8wycXJFr7XoRnxV1WcGNLdGk6o/DiXX50lJWW82CB
	 TX0pllUycfOM04ufAKFVH86T1ETpvpEjC67B6bpnzRh2lgqaTJ/DCtMRWW3OwlOPWjg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F3D8B1F000DD;
	Mon, 21 Dec 2026 10:43:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797849821;
	bh=t0ivJ9yEKMixpBvlYwYUYfD3nypVfR7SxpI+ppOne4I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fgzhaMPHNzi/LKpm4mKhJFST9ZqtBiBgKlYLn61lATIvR+dC2j9+/M7bHT2hNux3H
	 jIxZAHicsQdDleYyBrvfpo+aDeUq1dHCCS2QOJBqG7l7pt5hhTeK6KMjr2Dh91Yidg
	 tEnO4aBbH/Dnaeyr5HwPBXHMzqodoZtgiAsiol9tfFS01hvJIuaJ0Ll1ms94hHeKoK
	 NWoVYIOoCsJtXomKcgSlMnoH42sQAHLJjxvDqI/4TAiPsrSIMzWzt2ouRfV7zPEwJ3
	 FZ4mWpCFyPt3ZV8fjwTnr6a9JfLdrkndxfEmzDSI3fTCXkX3VeYTgB6oGjFCInLMoA
	 7+U19Af35pR7g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7A37C561B6;
	Mon, 21 Dec 2026 10:43:39 +0000 (UTC)
From: Pavee Zheng via B4 Relay <devnull+pavee.zheng.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 18:43:37 +0800
Subject: [PATCH 2/5] mm/gup: honor userfaultfd-wp on huge PUDs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-patch-fix-mm2-pud-hugetlb-gup-v1-2-ad2d165c88a4@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797849817; l=5073;
 i=pavee.zheng@gmail.com; s=20261203; h=from:subject:message-id;
 bh=G7oTM7myMn17DznFuB7Q052PNUwctG0XCJ9jjOfw4Kg=;
 b=rkkXSLQbXDaP6QCbQuvZk6tf8wBuNtLpBhks3wv5SPTVdAgyDn5jTD8SWmx0j8CnhMPXiYHpi
 DFyQwmww9AyCUtP2IM3eO+kmuV9EHOCdmkTkvFaoP7AY1ynRCkwlyOL
X-Developer-Key: i=pavee.zheng@gmail.com; a=ed25519;
 pk=tKWX/JHvHgKJscWsVefc3+t39eSysVDI8/ZkQl1Rlyo=
X-Endpoint-Received: by B4 Relay for pavee.zheng@gmail.com/20261203 with
 auth_id=1729
X-Original-From: Pavee Zheng <pavee.zheng@gmail.com>
Reply-To: pavee.zheng@gmail.com
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 0B7D3140013
X-Stat-Signature: g7dzu3hhqk1segauw77gs1x6dph3rdtj
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797849821-423360
X-HE-Meta: U2FsdGVkX1/r88k8X8v+Eg+Orq8I8+LbXsfvmNgyPCAs1fonYhCCYRmEb6bmtkZjs3qaX14ApKGeLsqmANgIz+TsMjeduPXdvK0kUG9rz7f1RqnhyVCq0XpAZHHuTaKlSczPFokToJBmHUohMsXyiztpZQnsvKGX/S2T2vVx9gMDFC99r7xYmvqF0QPEJtAuO1LaYPms9OhvgxsIy+9WpAYFx8j2gwzD0iKhkVqpRKcYPcPNfEZBS8bz2Kz2/IOD9lZ5AolPtMAUXBs3K6ZCh4mh3eGZaP4qqLSJr1We6Wp/av49nzySP4AKyRZTQW0XqRcqFHTjgMRaCqgMQHVOSj7Arzeh7B33wxu+5+UdIjS0kAbhX1fWaBe/EuTKcz5da1VfGTe+hpRKSitezZpfO7R3EzvYeHe4/a2LHzmgEpGThVwx6rLQDLRBuUjJep49/l4dSuLRiMgH7tAHrhKpsAAchKwRofWaWEK3PIiLbEhjA3dDjBWGNNZwsBLR/LC3GyeF6IoGAkO+0bTIGWWZo/9zuwiwAqGxBCZ4yxoypqeyzRQePIYlkF+1+r84kMsQBAfNzSV3o1f4F2wYVs3z2ywp9hceRu4UpYZ9RlsTPwpBl5Sp2gaX+X0+6iXjnB2zwOGv+KiCg0M0VCaNGPoJ6ziI5dvD6ksqiJ3OXBvmbBFdDWCBtBFT7343DzrDcCztdf9o59g8hzMO1HvwM+vYkqB9JdT0fwjG1NTY9HaH+Blg/21WIDaWlAfs6rpguODnI/VBxC+1H58KWPjmYqI8ltbHscwB1RqYJx7WeujkhWVJyCeXwkXlQsDo/zHbTdmHL0BLjN7ppuZR48alo31zuILh5Odm9xrxiM4ZSMNgaW80sL6FSrQ3z5V6etLmFnYHBlRKAodSp59K5VY4L1Erv58D2YwrbD8Bnlp/MrE20UuPSDiwC4NFPI6+UANvAnoTOGXmCm7dHlcm2g9xmr4
 /NsxHxUY
 bnFAl3lZJ29GvUQJOdUdADl9NNxGWwM9koCAxqqUNQZyzWPGtDcOohLn2+1RvbvNKk7f7E6uw4CETEjvwRX5yLJxgAqUy0GZl/kWn7kRpDiUkJmv3EQz8suD4wzSQGGnJTDjBuxAjktur8mhSBbHML8ZhC1Y4DRCh3pJJBxHMQdX1MItDH0jlMwMgc8+9AV0wqF0OMkol1yO5SYV7KYe3xRUj4Fd6brPCETC1XuJ0FidFEEafce8LNm5I4snUR2SbUmVEnrdhveS0DGquQ0m1zaxsYsfgVTWD2OnWV5cesOZE9AzdNYoGrl8qJUHGvRqeVUc3/0vwicAdyiGaCMqXMMemDKvMjQXh0JLjj3sBgYestxCtWNhj861jWS/lg5m+0taauywfk8saaY/D+I0igmdD5iS5/SHkSC4jRmT0MjHqEMltOHUOqUYVp8MM+ZTmeDoobIx5JczMwCxhDw9Ja1Oq2q6ZUS9K7y4dM145+0wTOpQVh3oiYF7haI6tJnHt5BS6y87ChrLj1ILL6fwd24v50e8iRsCKD95+2EgNlIDN+hHY3A6nBcl1JHxmkeUMZbVvmWrpOgZ54XQCl02v9dnFuk1LLsXX02CKeKVc0qL+vOQVxuilM3eXyAVX6MXzS3VKVB4n+amX4v/0XQa21nGOosQtPUkxL3YcxF+0yAYNt3rIF2AcesmaDbLsYewiUbvQ52aQQPrONGO1D8M8gnZ4B2gq+nBfjO8G4N0xVdRcM0JLS07w+9VDJLtNKiPqkbCidv7YRZ/fYbLDN2dcbNFnzIQZmFwS2gbOFutrdZRptMR390y0QTYkJpuzhOYCkl8GmRVhf8G/pHWgVIhVKqmeP5OmXM12NZ2HPBmRvRkkfVDZIZ8LCusGcJ3ekP/LKXXMOg0rhxMMZSSlGJNNysfQLkjYFbBiC3Qa1OybbNDuYKYYt8JS50uv2LSra5XN7oHTpvdSPwLxMXhyjvIehyMTBmAE
 C3QXKCYz
 s0vcrYsp2WDgzWyyq5P5azc0Qnoy2VhrJI+TAOJmoUthz7SJKPkvWIDaFlP2nthDJTDCOLCg+Bk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Pavee Zheng <pavee.zheng@gmail.com>

Unlike can_follow_write_pte() and can_follow_write_pmd(),
can_follow_write_pud() permits FOLL_FORCE|FOLL_WRITE on an exclusive
anonymous read-only mapping without checking userfaultfd-wp. As a
result, debugger or /proc/pid/mem writes can silently overwrite a
userfaultfd-wp protected 1 GiB HugeTLB page without triggering a
write-protect fault to clear the uffd-wp bit or notify userfaultfd.

Define pud_uffd() for all architectures implementing
CONFIG_HAVE_ARCH_USERFAULTFD_WP (arm64, riscv, and x86) along with a
generic fallback in include/asm-generic/pgtable_uffd.h and
userfaultfd_huge_pud_wp() in include/linux/userfaultfd_k.h without
depending on CONFIG_TRANSPARENT_HUGEPAGE (so CONFIG_HUGETLB_PAGE=y with
CONFIG_TRANSPARENT_HUGEPAGE=n builds cleanly). Check
!userfaultfd_huge_pud_wp(vma, pud) in can_follow_write_pud().

Backports prior to commit c0ffe79eedc1 ("mm: rename uffd-wp PTE
accessors to uffd") need the _PAGE_UFFD_WP (x86), pte_uffd_wp(), and
pud_uffd_wp() names.

Fixes: 052ccfbcc6cd ("mm/hugetlb: support FOLL_FORCE|FOLL_WRITE")
Cc: stable@vger.kernel.org
Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>
---
 arch/arm64/include/asm/pgtable.h   |  3 +++
 arch/riscv/include/asm/pgtable.h   |  5 +++++
 arch/x86/include/asm/pgtable.h     |  7 +++++++
 include/asm-generic/pgtable_uffd.h |  5 +++++
 include/linux/userfaultfd_k.h      | 12 ++++++++++++
 mm/gup.c                           |  5 ++++-
 6 files changed, 36 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/include/asm/pgtable.h b/arch/arm64/include/asm/pgtable.h
index 635199b5180a..1831e77f3aec 100644
--- a/arch/arm64/include/asm/pgtable.h
+++ b/arch/arm64/include/asm/pgtable.h
@@ -599,6 +599,9 @@ static inline pmd_t pmd_mkspecial(pmd_t pmd)
 #define pud_mkwrite_novma(pud)	pte_pud(pte_mkwrite_novma(pud_pte(pud)))
 #define pud_mkvalid_k(pud)	pte_pud(pte_mkvalid_k(pud_pte(pud)))
 #define pud_write(pud)		pte_write(pud_pte(pud))
+#ifdef CONFIG_HAVE_ARCH_USERFAULTFD_WP
+#define pud_uffd(pud)		pte_uffd(pud_pte(pud))
+#endif /* CONFIG_HAVE_ARCH_USERFAULTFD_WP */
 
 static inline pud_t pud_mkhuge(pud_t pud)
 {
diff --git a/arch/riscv/include/asm/pgtable.h b/arch/riscv/include/asm/pgtable.h
index 8c5baf3e695c..055267c6043d 100644
--- a/arch/riscv/include/asm/pgtable.h
+++ b/arch/riscv/include/asm/pgtable.h
@@ -913,6 +913,11 @@ static inline bool pmd_uffd(pmd_t pmd)
 	return pte_uffd(pmd_pte(pmd));
 }
 
+static inline bool pud_uffd(pud_t pud)
+{
+	return pte_uffd(pud_pte(pud));
+}
+
 static inline pmd_t pmd_mkuffd(pmd_t pmd)
 {
 	return pte_pmd(pte_mkuffd(pmd_pte(pmd)));
diff --git a/arch/x86/include/asm/pgtable.h b/arch/x86/include/asm/pgtable.h
index e239ef3e5b79..c321dc41aedd 100644
--- a/arch/x86/include/asm/pgtable.h
+++ b/arch/x86/include/asm/pgtable.h
@@ -652,6 +652,13 @@ static inline pud_t pud_mkwrite(pud_t pud)
 	return pud_clear_saveddirty(pud);
 }
 
+#ifdef CONFIG_HAVE_ARCH_USERFAULTFD_WP
+static inline int pud_uffd(pud_t pud)
+{
+	return pud_flags(pud) & _PAGE_UFFD;
+}
+#endif /* CONFIG_HAVE_ARCH_USERFAULTFD_WP */
+
 #ifdef CONFIG_HAVE_ARCH_SOFT_DIRTY
 static inline int pte_soft_dirty(pte_t pte)
 {
diff --git a/include/asm-generic/pgtable_uffd.h b/include/asm-generic/pgtable_uffd.h
index 30e88fc1de2f..8f6fc7a880dd 100644
--- a/include/asm-generic/pgtable_uffd.h
+++ b/include/asm-generic/pgtable_uffd.h
@@ -29,6 +29,11 @@ static __always_inline int pmd_uffd(pmd_t pmd)
 	return 0;
 }
 
+static __always_inline int pud_uffd(pud_t pud)
+{
+	return 0;
+}
+
 static __always_inline pte_t pte_mkuffd(pte_t pte)
 {
 	return pte;
diff --git a/include/linux/userfaultfd_k.h b/include/linux/userfaultfd_k.h
index 54850cdabf5e..447e33ce2875 100644
--- a/include/linux/userfaultfd_k.h
+++ b/include/linux/userfaultfd_k.h
@@ -234,6 +234,12 @@ static inline bool userfaultfd_huge_pmd_wp(struct vm_area_struct *vma,
 	return userfaultfd_wp(vma) && pmd_uffd(pmd);
 }
 
+static inline bool userfaultfd_huge_pud_wp(struct vm_area_struct *vma,
+					   pud_t pud)
+{
+	return userfaultfd_wp(vma) && pud_uffd(pud);
+}
+
 static inline bool userfaultfd_pte_rwp(struct vm_area_struct *vma,
 				       pte_t pte)
 {
@@ -390,6 +396,12 @@ static inline bool userfaultfd_huge_pmd_wp(struct vm_area_struct *vma,
 	return false;
 }
 
+static inline bool userfaultfd_huge_pud_wp(struct vm_area_struct *vma,
+					   pud_t pud)
+{
+	return false;
+}
+
 static inline bool userfaultfd_pte_rwp(struct vm_area_struct *vma,
 				       pte_t pte)
 {
diff --git a/mm/gup.c b/mm/gup.c
index 8d081a47f102..b3ae12ca0d1e 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -730,7 +730,10 @@ static inline bool can_follow_write_pud(pud_t pud, struct page *page,
 	if (pud_write(pud))
 		return true;
 
-	return can_follow_write_common(page, vma, flags);
+	if (!can_follow_write_common(page, vma, flags))
+		return false;
+
+	return !userfaultfd_huge_pud_wp(vma, pud);
 }
 
 static struct page *follow_huge_pud(struct vm_area_struct *vma,

-- 
Git-157)



