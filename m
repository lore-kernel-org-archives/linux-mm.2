Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D9013606A68C
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 10:44:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IcU6MP4H
Received: by kanga.kvack.org (Postfix)
	id B98146B05B6; Mon, 21 Dec 2026 05:43:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B75566B05B8; Mon, 21 Dec 2026 05:43:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A84C76B05B9; Mon, 21 Dec 2026 05:43:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 868FD6B05B6
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 05:43:47 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id D8C1EA95D0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 10:43:46 +0000 (UTC)
X-FDA: 85567654452.19.4F1BF37
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id BCABC20011
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 10:43:44 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IcU6MP4H;
	spf=pass (imf31.hostedemail.com: domain of devnull+pavee.zheng.gmail.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+pavee.zheng.gmail.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797849824;
	b=JFxyXIRTIz/Qru0JoKFN6ULWVZLdFn3L6TbrQMmnSEw2GMgqk9oklN0b9p490Og3Da/AYl
	WhzNzLpIA1nTeTSvdj7Xo/791tzrZLVP0yqIuvPPWsY7bECG1bb3VJxx+1yh/Ctld9qAcn
	+ECcQxZ09q+H3JGQR2cBhZUH7+W8Fm0=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797849824;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SNs2TzEQsbvRl9rYggQChntu2dRxUVME33+zJlvqFiw=;
	b=zsLd8kWVrGGEh14S2nxtwIrXCVJ6QqYAYcdpo8PdIuUJBfjW7F5nwM4b/RMCANRk3M2h5H
	HoUjYSJfRHSYK/QLviGx4L66Fu1Xh910ervgCs4RDJ7It/2YGuutgbE2bkSU/zX7uL7qYz
	OSoJRLRXnZvE+RN2EPUb89P2sYCKQwk=
ARC-Authentication-Results: i=2;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IcU6MP4H;
	spf=pass (imf31.hostedemail.com: domain of devnull+pavee.zheng.gmail.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+pavee.zheng.gmail.com@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 228FD40B61;
	Mon, 21 Dec 2026 10:43:43 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797849823;
	b=lQAwJw0OxzWM2gzWcrtG8hMgxAQbFt7xkRWPcWw4xBhoyY3D1Agav9YD1dpRcmHyj2HP
	 jQkQML1GxGTACNdZd8dFRna4fUHfBaDwwSPWzhBwMc9fLgleSk7tRfiEisd41RoeIYfMq
	 ILe1EGgvrSocC2Q4LPHIDFOvH0aLOFgokTNwJrKByf9KSfayL8NSkFL6iRcXnEUyY9SLu
	 F28LQefPpvNxfCkHi+nXELT5V0T/n2bscPjZexeRJVKsc3YhYLQ+AjNz0JqUrxr8yhnhY
	 usTRKYrGrQVtFVOl+RNEWvyqLAwEZA3gSzwn7xlEP3EX4LbwekHmxIeu8j6/avjhK+A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797849823;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SNs2TzEQsbvRl9rYggQChntu2dRxUVME33+zJlvqFiw=;
	b=h19hbpV95j/EpOSfPLKc3BVmYTPnzlX5Xy1uLL0vrY5GotShfAoMsVcgtwnu1YbdHWrO
	 Oq+dYAonfpMGE3BrI4v36+N0NCxtOUN+Devm9a9yVWsNWUM7HqTR5YXUebOTCkAidv1hB
	 MWz3FFdYN878HhZzmpDD8lfQLTStSGnGSwaq+Zjjz520TxnIEUizHL66xhzcGqp/CxwoL
	 fl/41oT5Pek4ypnzHfsek8HoyxqZlEAYHzn3yj9fxaezcYyFPE6WbhJSO7BphlPhl07EO
	 MPBIRuQE166nMXxl+dySjyagJvH0K4hcaOD4mMntI3xfXOvvHu39zBHCIO8dTh2TJjg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2A1781F00AC4;
	Mon, 21 Dec 2026 10:43:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797849823;
	bh=SNs2TzEQsbvRl9rYggQChntu2dRxUVME33+zJlvqFiw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=IcU6MP4HH67dc2vtGFOsk0mA0/yWS4AfSEs4XR7mgULaDG4yER5ECTXTwNds7AQCe
	 Zu3mK44Gb6Ad/boTgOd9TkTyBSv5AuRhPr6SIi8Bw1fP2PwMECRGqcUjQ76anGgDi7
	 /+lRZd88hq9DUZWq6spG96ztP7KSeh8fIBZ/sKMZ+Tuu6NFKGNgvQfC69ByltIy7+v
	 tcx3EhqSsoM41YhaYw4b8l3IkJWHcx+tzjxL7gVmOsIQ69HZ2KmKyE11Xkcfv3LNDW
	 HvkdrUZf7kdRwYRjD3PXtCoC3pouB20G2mor4jFeh7S5GiyuvdvwfL1mWev1aZh8S1
	 0Vj6I1e5oC88w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3A539561C2;
	Mon, 21 Dec 2026 10:43:40 +0000 (UTC)
From: Pavee Zheng via B4 Relay <devnull+pavee.zheng.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 18:43:40 +0800
Subject: [PATCH 5/5] mm/debug_vm_pgtable: add pud_protnone_tests()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-patch-fix-mm2-pud-hugetlb-gup-v1-5-ad2d165c88a4@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797849817; l=2015;
 i=pavee.zheng@gmail.com; s=20261203; h=from:subject:message-id;
 bh=0U3T0iu5LLMZnNQeKAeHUBWbOYRppgESX8bZ+L5XZRE=;
 b=KmCnqu36/31VydkFMi4CWAVArLqE595dYXZtjU9thHHEeCTxt2qvA0vrYA915ekG8bPZM/YM+
 JfbYicm2tMRCzF9239DZO9x5oQKtiUDzKiNw4INqsvJce6ZTqvr0YiO
X-Developer-Key: i=pavee.zheng@gmail.com; a=ed25519;
 pk=tKWX/JHvHgKJscWsVefc3+t39eSysVDI8/ZkQl1Rlyo=
X-Endpoint-Received: by B4 Relay for pavee.zheng@gmail.com/20261203 with
 auth_id=1729
X-Original-From: Pavee Zheng <pavee.zheng@gmail.com>
Reply-To: pavee.zheng@gmail.com
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: BCABC20011
X-Rspam-User:
X-Stat-Signature: 9hhrfgg68aiwpyohs1imcdbubemx89sp
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797849824-804035
X-HE-Meta: U2FsdGVkX18aXMCzGsPnMfMZx0X7Lh/q6OsEe2zqE10zw+a0catFLWD+2DtLg2ghRI4Ty7KIkCOph7Ln1A+BzE8yhJbOKZwoMZ6us+Wkr2/bH72vAaNsSKqZmiA405hFf4csMj9YnROtvcolkCJGYJnaSTgyvKD2VKScDjkrGen8xjteOs+v05heRV1X7t5iqc4ExjFbwytC1uj0ZhOljeKYmgpLAOw7J+MfwYAF0oOW3gO7vj/VLkiTdinTg9LBQYcMT2U0gR11qhrTOoBp1zxnuPKX/nfVL0h5EK/43CXIwyvjOuq1AvHxkc/PgBvI3mw4nUSfEkVqLfEBOPdp47oBq27uNOBHGBuOEFwOk5oQeGapY2SMtLRSGz82Hv09LpkC7h/0ZWCik4DEfwWhhCNRP18V2JXz9HrrDhkkmk1YhpFFL/+DKlf/MOL2pDfI963ICvK3O8lGYlpZsSnnCOF91i53cumgvYLOz2qdyAR2ARpvdTddP98PdfKuEAoeyEM58WpRPoaYa1j/vMm9cyP+XuiEVIMOiVt3vMR83pdJdFGZ/sbtDTTJopYhq7m6+OkmwIPE+F5vN8/kQ1r7Ubv1BA1qKWVcCjtdA8nmo1hy+RihNACuyKvVPrZYj4G4EI1dKRBMAyBYYsgS8NEb8BnehJTtsDR/UGPd0qxS7N5e2IKjfEZQl+fb/SJrF6FwuYh51lzv/dzAFa45xkWTI61lgRHKW1h03fDqlLaUk8iK6GeyLAIe0ZstWiteI0YMonM3ev8iNUuofx0JS1pfVHw0hASUMtEQY5AK5xXuKPd/LjHikOByfbt8e0jirGNpQBsyJYmBaZ2zYB4EwLqKMtnBKUtglfWGijPB3/lftJ04/9Qo8YjB9j0pR8YKLhKzIpBoxjnUe7OAUCkhklOlGlR1jCPJTrNvKAHnfc5jjDnWZRkroylVbz2coSW5RQMMnKDFgbN1ImIxoMF3Hgb
 tNR39IwF
 LwMc6yiw0SRt39/qnqTt/jE2kEV4RJIPEhsQy78QNrxA9QgvJLsTobNmz6RZmKEUJL/lPF4GtmUmXW1YrFC0NUW7hifHI5Bj8siuHM4P+f+Ber/9hpj9jgF0NJwWlApflGKSKCGAzdGOafoA0E3y+cqAK1kOA6FWsqnZUgr+qTFi5T9jRmD656k/vq5qtz2h3s9C7sGlsC2ZIxDuGr6WEn6iuPuFRecbUhuVXi+fe1FTwnPhdGnPRPHWSUA/B5eL5tRqQ5dMSmACe6PKjqsu+DGc8lTyQRm5BeMYkjh/MKHUqRhCL1tIcKp6Hq3iK0NJYk429OeTVhBnlbMrOkkyuOgawkssPOHQqZkBanS/cGQsahHRehmPmGNe0u1iOKqWNDoTwSWpvuTXd7M+wzg/t8qBifcmVyd1GnIIH8FxgfWoBTbxNIRt5wGTwYMReYqLUeZuIZmejDGg1Hd8ADY7RXJftXJ88WrbBlIJEExpvduHIvNxwBbo43bfHFPVrk44SsvX4Zuwudv7R4W5yTrabgqANx2LSc0esMj4edm5lJxXUx9FCfGDiiDdKLuSV64Mm4ZxHX6ZGf2b3sb6BK7u7jt3UPqnRhssbmmS0I83bR95dlBa6dXRxL6H3QxM885NKZSw+JAw7qSdZKXD91nYoNKYbTujTXbWbcRoRlVsByrHr0TmZPB79lJQ5BK1X/l5pyTTrggyRXoOtVePrYkwM8wxaOovLqbKylTvBVyC/UFppiVoomiwj5MzcaAzeQt5k2/ON8H4HcKIYkKJj+FjPw46CZObDuXoYHtMQXR6XWnW97uFEgmc0A9FXq7/xLon+qvU6ztAM4qWS+g9EKUV/01AAGPdAqTtVSDX0y3BhnoISaTBwt9fP5xlxePaqGSK6btO9/h5Ijgc8Q7KspOsS6eykJUd4uF833cEE7lBHxQY50+LUPAFg12z74VsFSAEaPKKZnf90wQBp/PoUL7N35ZZMwtli
 YnfFB74k
 aOfDJ+dRmxonAaFR1A1+Gx4WUMpej2X0HAtzyGxhAVnd6bhElCH5AA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Pavee Zheng <pavee.zheng@gmail.com>

Add a boot-time pgtable helper test matching pte_protnone_tests() and
pmd_protnone_tests() to verify that a PROT_NONE huge PUD entry satisfies
pud_protnone(), pud_present(), and pud_leaf() on architectures with
CONFIG_ARCH_HAS_PTE_PROTNONE and CONFIG_HAVE_ARCH_TRANSPARENT_HUGEPAGE_PUD.

Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>
---
 mm/debug_vm_pgtable.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/mm/debug_vm_pgtable.c b/mm/debug_vm_pgtable.c
index 2875fd22d7bb..403894df1c28 100644
--- a/mm/debug_vm_pgtable.c
+++ b/mm/debug_vm_pgtable.c
@@ -696,8 +696,30 @@ static void __init pmd_protnone_tests(struct pgtable_debug_args *args)
 	WARN_ON(!pmd_protnone(pmd));
 	WARN_ON(!pmd_present(pmd));
 }
+
+#ifdef CONFIG_HAVE_ARCH_TRANSPARENT_HUGEPAGE_PUD
+static void __init pud_protnone_tests(struct pgtable_debug_args *args)
+{
+	pud_t pud;
+
+	if (!IS_ENABLED(CONFIG_ARCH_HAS_PTE_PROTNONE))
+		return;
+
+	if (!has_transparent_pud_hugepage())
+		return;
+
+	pr_debug("Validating PUD protnone\n");
+	pud = pud_mkhuge(pfn_pud(args->fixed_pud_pfn, args->page_prot_none));
+	WARN_ON(!pud_protnone(pud));
+	WARN_ON(!pud_present(pud));
+	WARN_ON(!pud_leaf(pud));
+}
+#else  /* !CONFIG_HAVE_ARCH_TRANSPARENT_HUGEPAGE_PUD */
+static void __init pud_protnone_tests(struct pgtable_debug_args *args) { }
+#endif /* CONFIG_HAVE_ARCH_TRANSPARENT_HUGEPAGE_PUD */
 #else  /* !CONFIG_TRANSPARENT_HUGEPAGE */
 static void __init pmd_protnone_tests(struct pgtable_debug_args *args) { }
+static void __init pud_protnone_tests(struct pgtable_debug_args *args) { }
 #endif /* CONFIG_TRANSPARENT_HUGEPAGE */
 
 static void __init pte_soft_dirty_tests(struct pgtable_debug_args *args)
@@ -1315,6 +1337,7 @@ static int __init debug_vm_pgtable(void)
 	pte_special_tests(&args);
 	pte_protnone_tests(&args);
 	pmd_protnone_tests(&args);
+	pud_protnone_tests(&args);
 
 	pte_soft_dirty_tests(&args);
 	pmd_soft_dirty_tests(&args);

-- 
Git-157)



