Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 81AE0606A322
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 17:08:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=pHZ9fbtu
Received: by kanga.kvack.org (Postfix)
	id B6ECB6B062E; Tue,  1 Dec 2026 12:08:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B45C36B0636; Tue,  1 Dec 2026 12:08:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A5CA56B0654; Tue,  1 Dec 2026 12:08:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 385246B062E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:08:01 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id A42CB40F13
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:08:00 +0000 (UTC)
X-FDA: 85496046720.06.800B7AC
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf18.hostedemail.com (Postfix) with ESMTP id 24F881C001F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:07:56 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=pHZ9fbtu;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf18.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796144877;
	b=8XNTMhzA/rHHYDCFkma2HMrz8OI0nP8AQBDmPFbhlondwt3yUCoOkMOEbiL9a/N4laWvqn
	3wCTUM37Wte+7AkXur4L07pKUVaIovMenl+uycxQ0Y5cjE6Kcewb/pr7rY2IRLzqPuSrUI
	JWjP40JFTdpvXigirUal8fcQkr6o/rA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796144877;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NFwF/jtRAMTq1auJhPypj1Ccss4bZAvagBNmgH9FGpU=;
	b=vOtn88Bgy6PehayCkVppNmRvN5++xRYf0V1MsSzTb/pyjwYPKSQlAPU+fLQm1Z2Xz/zyJt
	Q7v89pV2g1aknic19IlzO+7J6Xm5PDGnKhXmhIU/5FAvNXyP47mRhBM4Inm0OOdfLhyZoQ
	2OKZP+dmSFhqPpDcM7+GfBNcsA8hZHU=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=pHZ9fbtu;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf18.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 862CB1A32;
	Tue,  1 Dec 2026 09:07:53 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 09AE43F7D8;
	Tue,  1 Dec 2026 09:07:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796144876; bh=0fBMuwHYaINnYx1+J7sj1BmCiwb3jFJ0cTx39rh2yb8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=pHZ9fbtulFYP09BnensPUWjK+GSOlPOhqm/fLYhRyvtZqk/VTGrWmkmuKVJU0w8e1
	 74M2NtqU1PcFo+r37GvmY/tbKvQEolR4xvIwWWalYRqNfnTLuWAdVXOZa8FpqadXK3
	 R5EDGAS14ecHuGOo2I3zoBpScmAqrI5TFsQOjg6A=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Tue, 01 Dec 2026 17:07:07 +0000
Subject: [PATCH v4 05/20] LoongArch: mm: define pud_leaf() only when PUD
 exists
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-dummy_ptxp3-v4-5-9dec1da6a49a@arm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1136; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=k72D0Ya4a1Y8njty2cEYY3pJSS8gc1HQypTtr+hLqrY=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDv68fBRPRz2sNagZJG3fzWXCi6kVZH2tcP3eW
 k1CP5jwYiuJAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw7+vAAKCRBt1cPRWsUx
 M7XUC/9QSRzL44mqhWsELwi9Xv1AMfqPZKU/SVbDfQxE9661+Fe0eZdcTyuHrEl+NHsDOau7hhY
 qg6YMh6Y4d1rzBjvDxp+8u5/jmjhtLzXN74bXTQkKLC6r6Yb9fLpKCptzDGu8427+A9K7UzxKDp
 fQP5vgf1atisXMLQW9DXDDednbHPAzhzvKGup7S0iBguM6HqpMpNkJXvhfdGdv+DUq62mO5tNmH
 0OSrACiRhccZp/KHNYyUPmt4vfayq21ravhQUADo3fdZPc0rMv8PUdeiBlaHNazhuiXmvHE8vsv
 yYldLkUIk00OpA7VXWMB6+hd0cqP5B8PaVzMgSNEwhe2R925hHM/ANxZhdFw672qD2X+uwhPegR
 b8K3KZg46Dwgt76SAu2/mOIAnFq24lz/yy0tqHRDr4/IXPSbZ1uwQ6hRtYiPHh4dnI7SvdAmOD/
 SXSFwNzRAEaMFbBLWWiDa8Lxu5fmARRQa3qjvnYOKgZO1P4/8HVpn8KBFUhxtrIyqme7Q=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-Stat-Signature: tboiouukic1u5p81sruz3ojhd9z713cb
X-Rspam-User:
X-Rspamd-Queue-Id: 24F881C001F
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796144876-536254
X-HE-Meta: U2FsdGVkX18r9Cmi3gYf5KCmQIOjphGku+04P3wgDwK+kJveyO4PHWGVeaFomHrGxWkyN1EP83r4PAms2BRk4eWMbbhuWKDjkPVzdIfJFemZoTC8pxRAxbt75x1Hy5vV0TaQrERz6Egx0IeyfjrfzfHzIIWi/cNaiqs69iFyWTCMX2OwYe7ax1D5OJAoBrrAzYA87T2KxhMAjlomIxONOPc9169WtND7TU+mDLf1aeEXVXmVqWFaGYQ+rMmAlP8sjGbiUESVQoyxNfDFL3519UlyAzdl7ul9jx3TQkhk4kiVuXDGrsFyUun7yk9rLr/vtJBh/O2BEEL7T91cZlgTdFOWmShorvHCl6cMdF+J/x0FJPJiUjWrIObdmOu7q1H0VQKoxHBEamqHs3npyGNEexUcQjIKIHrrnFp2vzqnBh+Kl8hKe+IEEAmfYdi68FCEQ+XqexBBPX4r3BJPHr7GPcZmXXk4xkAGtjIbdlsrRZZl896NIGKIUzytG2lW/vUymwVk/h3u6lFCCYQyr1VQnwwYwIbTOoKy4nN8J6Y53G7kbLIvKB6ZO8gYjUYo60oPLr6kZCNPIn+XbEwQEsVp9jR5GmR5plyJZUtFwENS/H3OHD8hiMse7RGH8tLzWqNBjTVDotzY4vhSWmMvVHOACFCzxvyEYMwGdqZ+BsrXTrAGrt8UYtMVuVlUfhSHEk0ogrKPTnRiQrN/ll4R+h3rOAlVHPjSBJicgGL+ftbiwIXAkuBxb8nJzo7i8IBIl18xNuOtsi7cIOLMxnLzVsk+DKTHhOoTylHZYLiU6nLDg7XLo5CMvKtrQ7U1y/hP+EbP+mpw89H68vO+liOErsBka4zTK1QDzIVx2bRoZqVFZZ99lAdqGhhAVmyH4xemcWodjH1FxjdjKXuIwJdCIxKboc66srrvPOerwIT1/rWx7l4/X8dYyfVzdBH4+1gUQaWJ9ftncX3BEHG23RFZpZs
 b65Ojl01
 h7b/PEBGcJw/TzvUoD/01yjKDokAWiLea7b+QI1R83kpmIrTv3aOvLvj4DdQQ0Zbjrl2Eo6tI1jpVviV+dnKc93fMuOPfsDvouMMxzYQn2UVIgWtIOCenx48k/j5VGVEX3oRVxWnQF7F36+g00WAVwk4VycywkfUFeIixco/SSSZsorjPHyE81WQ1PEyxHKmNf4xPw1urxpvyxoCwCG3CW30qNXWEbcdORZoFfejWQPVk9VJDjGRkoUBNkquyZ32sPxJ9QigfgNF+0k1Yo5UFuVBOJkXZA/tqs0ujMinYbRc4yuLOCPO3w4eL5PpDCiMBn8XyQSZyJ+ehlljjHbdtviiAGQqCKkn4mKVtMkY7Gh5B5GKakpGdYnw9Ht32IRCT+X/IkuSopQWxR2SLb7phh1bXpIOkaApQJ0clVubBJ2+hZsL2trf8oitD5gbECuSud7l78ghb05EApBZ7wPoPkRx8eHm5e/TAw54jZuvgJPlk6Vx3NM2878hmZ0tO38XrJVZpae6EGuvJ0E//X/K4h1T9v4IuvRryqL/gqDLsIe94dlo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "David Hildenbrand (Arm)" <david@kernel.org>

In include/asm-generic/pgtable-nopmd.h, pud_leaf() is hardcoded
to return false as inline function, but it misses the "define pud_leaf
pud_leaf" part.

To prepare for fixing that, define pud_leaf() only when
__PAGETABLE_PMD_FOLDED isn't defined.

Tested-by: Muhammad Usama Anjum <usama.anjum@arm.com>
Link: [1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c9@kernel.org/
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 arch/loongarch/include/asm/pgtable.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/loongarch/include/asm/pgtable.h b/arch/loongarch/include/asm/pgtable.h
index f876031351319..9a62b87c246de 100644
--- a/arch/loongarch/include/asm/pgtable.h
+++ b/arch/loongarch/include/asm/pgtable.h
@@ -631,7 +631,9 @@ static inline long pmd_protnone(pmd_t pmd)
 #endif /* CONFIG_ARCH_HAS_PTE_PROTNONE */
 
 #define pmd_leaf(pmd)		((pmd_val(pmd) & _PAGE_HUGE) != 0)
+#ifndef __PAGETABLE_PMD_FOLDED
 #define pud_leaf(pud)		((pud_val(pud) & _PAGE_HUGE) != 0)
+#endif
 
 /*
  * We provide our own get_unmapped area to cope with the virtual aliasing

-- 
2.43.0


