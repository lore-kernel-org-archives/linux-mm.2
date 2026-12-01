Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BA27C606A32F
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 17:09:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=hL7j7Xqo
Received: by kanga.kvack.org (Postfix)
	id B240F6B0612; Tue,  1 Dec 2026 12:09:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B024B6B0615; Tue,  1 Dec 2026 12:09:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9EA576B066E; Tue,  1 Dec 2026 12:09:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 69A756B0612
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:09:40 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 99B5B120F72
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:09:39 +0000 (UTC)
X-FDA: 85496050878.03.285BFE1
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf01.hostedemail.com (Postfix) with ESMTP id A7C5E40003
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:09:37 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=hL7j7Xqo;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf01.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796144977;
	b=69oMXzXTfTrbv8cKGzE2K69gHCNWo5PfBOX2i5+Q+ikO1soRL4Mpf2CD2txVPU/mjXdosN
	DdG5J9IFw8AhpZ3rTXWmxnS4MWQ6dqp6A+91ceLOeqqxBJTMIrSoe7K8uNhbQPH+W19jE5
	rr4pr+X7rNh7uXC9n7k/whx9zV8iaKk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796144977;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mHKosnmVfMefelwvlH55fIA7MIFhswWE7kSf+qYgPfY=;
	b=z4smJUGRP6oFF3OELb7adUNnC+frNjfG+P8IrdUJF/Jcwp300q9p4qCIvHCDv1870BIaDM
	2WyZY7Gv1O2YL8jSbF5w2EOWubWUMv9/e8vpvaOvSYaf/7SdzeG4lXXyfjTJvZEEGM1YLH
	T2bHOPO3rcIASwOviukTHJ+R1SISqWc=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=hL7j7Xqo;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf01.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E53081BF3;
	Tue,  1 Dec 2026 09:09:33 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 687393F7D8;
	Tue,  1 Dec 2026 09:09:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796144976; bh=aLdBqKds4tgyBiJoiw/wl9JHRB5jSu2VEl2H3XDB/NI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=hL7j7XqojfEqqMsalZsnym5CKfFNk1zlTDTkigecjmJRtWb53E9jyLaO79fhp4ArS
	 UENtA/wPiGpCMApRkWeoo85guZYa3Hy0GFrzVC/PDLSd+tFOfLOXA4fHngFkfvpB+4
	 wVsXE6YgsY0mupK8lkwXrGnLscvqC3XnKWbUlwaA=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Tue, 01 Dec 2026 17:07:22 +0000
Subject: [PATCH v4 20/20] Documentation: mm: clarify behaviour of
 compile-time folded page tables
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-dummy_ptxp3-v4-20-9dec1da6a49a@arm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5395; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=UYxLtTvW6WFn0RnVq2xKiwnnvfSRx75/7GTZwYwFk2c=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDv7DUTr7znNg9FGH2l+ewZOHqSnvyN4jnU23V
 TWGYcFpezeJAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw7+wwAKCRBt1cPRWsUx
 MwNpC/9aTUgWWX/RW0RVevd0keTcF8XPE29rKAUDWflN1SuPz4gD75d0wpWlIHSjumW35mSbkfb
 tFqhJjR3XNJKiOpN/T35cNaJXrPD6mzQpr/UZVQ7t7wbe5LN9veXB2psu9ufC/Wc1PswORNC0or
 q3lVoG7DYNqd1//jt4o+yu1tfWF9Zcswmrm3u2gH/RbX3YjLTVjqKcIEV9H22JlHG3gfpT/w3Sf
 6/8Xp7qf1lbUSn3t1PfPnWVExc3Q0k4+UCRww5+rZCsVBKa+xBFNVD0EujXJOE39sbiyJDdyURL
 igSLZQpQbxEgUm+CMNA6XuDiY/JS5rdcr8Cmb4Pj2dGZovX24U0UGsSAhqa+Vq1w2nte+AlSw6n
 /yjuCmZKSzvaunbJnwruiGypd3fK62Cp9B8F7tKOnjFq1f/m6aBP2w2l/IhGYYZ8sKgXvMEcoXU
 Rj4FoukhjPGCxYq3WcNB/vbBnY2NP8rG1tohrbWZdshVv/WWJI2x9HYpsQdbP5TSwLuCI=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-Stat-Signature: n7uxyxn1hcuspqo3madzi5oqah8843eu
X-Rspamd-Queue-Id: A7C5E40003
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796144977-178619
X-HE-Meta: U2FsdGVkX195Fp4UZOuojVABiRUBDez26uXlNRih+FS9HwkM3Gp9mfnoJBoogMyo5D9tsFUE2jj4fqcnz5yjSmtxcQjn0V0IVAhH3jNI81YdSTlw6H23bHZVmHfLeVnylS4p+lgJWjIJqrkjteMgbrNcO8pfSXNkNz3S9DkOfuvy2tLLqRcdILmD6W2OQATkD3gVCEv+orBuMoFxFY0PoxYlej9EzylaZyeucSn40wGgrCH6g315UQksuXewBvXDcvDfQA/t1KxqDgpmYm/E8S/EZr5/b4d+JjYYTCIu5URGchsob8KVm+mgAEBode1qPO+C9LZ8dkJaj4vD0yL7FAuOj3pQfO7RNnWRi36V98x7UyUFdZMUg7WUn9sbqGpPy0/3EjYi+7LgPTOrNb751MvUK8Kbak7JRq81EEGg+3PomfwS7ZX2Q6F/YDYsFbqpzTXCqVCKNgrKPe+FsSxeDrUaSMr0leWn93ouN0N8jIhlMxKQ9KecUj1kZLy4+P95K9IaHqyE9IVgjnTBXhN1ulYeJo6JoXalsAe+9ccpp0Urs8hvoQnyQMMLyqu91BCFQiRMLl9PfT/eFuIhOvPchhZknMjRrNEapTNy3vXjwJf2uz9N75OC3Y6k82hnGcjxzWYLm4abrWveKa5dYES6XvfH3H2APlHmkqJu1E45n7yLAJwSb9YvSXcUdrXpPsVlqKIWSyocyztmBdS/ecDG9UBfRRBHaQQqQ6bsXPgZeOdXEKKgQamNd36jLHMdZ1jb7TZGWjy2aYukugDbXt8rg0GldJM2SdJcrpdL5rcYpCLR9NdSP76dGOq1byzJJx9PeBwBUjdemSd81XetQegeJzXlnNjmKaLHtQjQwDtwLH4IP/EAFJxkkW2JgJ+mB7d+tE93czz59TiqHGG0aOrAJfQuRM9sGIrco+D4M4FPXRGp8LjgcQJy2XKvAY/yWQ8rqCjgOtJ2jUCr4T8xy+S
 56i5chCL
 3QjB6aYWMQ/LstUON4Xkc09xGTpdRe12fFisKBymkzjYaEAKxeVYleioO5UOwQypNO8XjTmn/7Dce6nozUm1qdXdfcd68F3P76yo19TF1EeOvjKLe09as9Pv6hoWrjMoVnaZdlATy/HqHPK1LvJdm4nZmIRcRvB0H8/dVqedpUyyAhErMYsu+mRuXB8h7oaaBhdZl4JOh2imLJ3+JRGAX5FMfCFQfNo4khhTolxrz0gH+YcsuGIA31Esf5OAyECQ6O6Dx+lROwPoRrFbYx15+riwKVQShmHPg+7bjgQv18AVD0FbR7p9bdJJnrzTvuzDc0uwkZiojDm9t0Dt0dypSDi7cyqYBWwohsZ2fKDtej22giOpFT+D5saqtLN8B5Sq0IdGrYLPA4sFV+jMoCb2iHjc2ARZe4AKDEJliddGl6yngEoPSElWMF1TccVoPATrMYhTIMvY17Uu8BzwAVeigtg3qiYUZKP+DBnkwQIb6SK7Q2IX854R51JsZOXfh+416+0MPGD4UXsRgPOOvQnnnYdamzuewqsjeIjxt
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "David Hildenbrand (Arm)" <david@kernel.org>

Compile-time folded page tables are not necessarily easy to understand,
and even people that were once familiar with the concept might need to
refresh their memory.

Add proper documentation, including a nice diagram, for the current
design. Mention details about dummy functions, including the recently
changed pXdp_get() helpers.

Link: [1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c9@kernel.org/
Tested-by: Muhammad Usama Anjum <usama.anjum@arm.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 Documentation/mm/page_tables.rst | 84 +++++++++++++++++++++++++++++++++++-----
 1 file changed, 75 insertions(+), 9 deletions(-)

diff --git a/Documentation/mm/page_tables.rst b/Documentation/mm/page_tables.rst
index 126c876282509..d4f3e2e343ca2 100644
--- a/Documentation/mm/page_tables.rst
+++ b/Documentation/mm/page_tables.rst
@@ -143,15 +143,81 @@ pointers on each level is architecture-defined.::
 Page Table Folding
 ==================
 
-If the architecture does not use all the page table levels, they can be *folded*
-which means skipped, and all operations performed on page tables will be
-compile-time augmented to just skip a level when accessing the next lower
-level.
-
-Page table handling code that wishes to be architecture-neutral, such as the
-virtual memory manager, will need to be written so that it traverses all of the
-currently five levels. This style should also be preferred for
-architecture-specific code, so as to be robust to future changes.
+Not all architectures support 5-level page tables; while for some of them
+the exact number of supported page table levels is known at compile time,
+others can determine the number of page table levels at runtime based on
+hardware support and address space sizes.
+
+Generic page table walking code always assumes that 5 levels of page table
+exist. To make page table walking code not have to worry about that,
+`compile-time folding` and `runtime folding` of page tables are used.
+Compile-time folding is mostly handled in common code, whereas runtime folding
+is exclusively handled in architecture code.
+
+This description focuses on generic compile-time folded page tables; for
+architecture-specific variants, some details can vary, however, without
+affecting common page table walkers.
+
+When walking folded page tables, all upper page table levels up to the supported
+level are skipped in page table walkers: this is achieved by (a) treating
+entries in upper page table levels as present and pointing at a page table; and
+(b) having page table walkers cast the entry pointer to the next-level entry
+instead of dereferencing that table. From the perspective of a page table
+walker, the entry points at itself.
+
+Assuming compile-time folded 4-level page tables, to achieve (a), pgd_present()
+and pgd_leaf() are hard-coded to indicate a present page table entry that
+points at a page table, and to achieve (b) p4d_offset() and
+p4d_offset_lockless() simply cast the page table entry pointer to the next
+lower level.
+
+In the current design, this is further modeled by having the P4D have a
+single page table entry::
+
+        PGD
+  --> +------+          NOP4D
+      | ptr0 |-------> +------+           PUD
+      | ptr1 |-        | ptr0 |-------> +-----+
+      | ptr2 | \       +------+         | ptr |-------> ...
+      | ptr3 |  \                       | ptr |
+        ...      \                        ..
+                  \        NOP4D
+                   +----> +------+           PUD
+                          | ptr1 |-------> +-----+
+                          +------+         | ptr |-------> ...
+                                           | ptr |
+                                             ...
+
+Note that the arrows from PGD to NOP4D represent page-table-walker
+transitions, not pointers stored in the pgd entries.
+
+Using p4d as an example, `nop4d`/`p4d folded` translates to the following:
+
+- p4d is considered folded into pgd; both are operating on the same page
+  table.
+
+- Most pgd_* helpers are hard-coded dummy functions that ignore the passed
+  pgd_t values entirely. Exceptions are pgd_val() and low-level helpers
+  set_pgd() + pgd_page_vaddr(), which effectively translate to set_p4d()/
+  p4d_pgtable() to keep existing arch code working.
+
+  Architectures must provide p4d_* helpers (unless further common
+  compile-time folding applies).
+
+- PTRS_PER_P4D is hard-coded to 1. Architectures must define PTRS_PER_PGD.
+
+To avoid reading a value that will never be used but cannot be entirely
+optimized out, compile-time folded page table code also makes pXdp_get()
+return a constant dummy value.
+
+In common code, this only affects pXd_val() when used for printing page
+table entries for debugging purposes. As we don't want architecture code
+that uses set_pXd(), pgd_page_vaddr() or pXd_pgtable() to accidentally
+operate on dummy values, the compiler will error out if it detects that the
+helpers are used with dummy values. For a folded level, pXd_page() must not
+be used and unconditionally triggers a compiler error. Architecture code must
+instead call the helpers on the proper first page table level: e.g., set_p4d()
+instead of set_pgd().
 
 
 MMU, TLB, and Page Faults

-- 
2.43.0


