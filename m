Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 636DB606A68E
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 17:22:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=frfeyiil
Received: by kanga.kvack.org (Postfix)
	id 723E96B05D5; Mon, 30 Nov 2026 12:22:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6FB536B05D6; Mon, 30 Nov 2026 12:22:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 59C176B05D7; Mon, 30 Nov 2026 12:22:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2F08B6B05D5
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:22:30 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id CDCE91A0A9B
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:22:29 +0000 (UTC)
X-FDA: 85492454418.02.63788AB
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf10.hostedemail.com (Postfix) with ESMTP id 00E37C0012
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:22:27 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=frfeyiil;
	spf=pass (imf10.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796059348;
	b=vnhIwhreGUInOKsUgn/oSVzfvinTNrWrD/tjD2cyop/zbJUjTRMnYP2KY5B+8g0F9fkqjq
	xQEoDoDQV1QAym/is7L5jK0tdYQh/ObrNlUi4XnSJP0jlofYRWUbG8xOijMjqxabE1AhYi
	Z2/qZDRVUuHvjOh8LoA749xkf3rDryI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796059348;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9Ysg6MEwVS7VKLwJjiHL7ib19j0E2bn6/f5G51dOAL0=;
	b=57toBFPrq1m2nb0IFBOxaAGiihFkjANzZp7rx0jKfPtKA7/PbCpI8JrQDtsGjVMyhzSA9V
	Ps5UDt3VRcjYUD19JzHAmp0I1u+8FcNt8i1WWNVtYwfGCqPGuq0q1orLnveH8US5Qt9um7
	XypZdnmIKQYdkWI8wq7bga8+aBj5wLk=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=frfeyiil;
	spf=pass (imf10.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 78FC81655;
	Mon, 30 Nov 2026 09:22:24 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D0C8D3F86F;
	Mon, 30 Nov 2026 09:22:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796059346; bh=iiExwLtobXiDRkDzhCd4KbgedHi6eyqTW5J2A3p/GoY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=frfeyiilUgOjiOSnKx5kO6WVytJfhok2z+1gNw1kmRbBUFBHtGgNmGK3/zwa0Uivd
	 UsH2HIRS6o1sX1ziIx1mmB52rCcm0l24Mp5DjbOkHcrgc7Vm0P6OLZ5MWOviCfgTbY
	 8kfdKeARdoTIAmqNV5somcvHy7g7Edsp/C4CTBpM=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Mon, 30 Nov 2026 17:18:53 +0000
Subject: [PATCH v3 20/20] Documentation: mm: clarify behaviour of
 compile-time folded page tables
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-dummy_ptxp3-v3-20-456081a8ed0e@arm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5250; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=we33pLaWTEXUzxN2eli55cmCuITu+4r4z0c6wIrOlvY=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDa//HRzqzgBKYI3BA3FHFrivGoiwrzhLx4E5d
 YoKz/bIjuuJAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw2v/wAKCRBt1cPRWsUx
 M14XC/wIuYGXE9On0UDBkS4ecQsru8eEavEpxzawDSDz9zgVy4mAun3mHwiQ6pTp9EalVxKWrkm
 eAM2h45WMudipgLQfJ3jRtKWjEikzlyUteUp/x5bwOOvEKA2AKgc9XJQV/u8jPhVBl3KQLbPfx3
 j6q+H8vLqwxJOprMe+q87VmGf9sLUo52FXO66RJFnoazluDySroIhUgDbxhd5w2bOQy4i5Yvs8M
 +Pwq113ByoKRzJJ0PIQ1uO50F7tSRKMR5nCR1hBnRSeETGkDBbCP1rFYplxsDdyrRUHNtVwjrWf
 6eejbpISNjRsiLgWDi0e/jSDLq86AqyAZXsZQkZq/2+tOMkK/r/4kiNUQDX24ZHxN8vBWoaCuu3
 7fE7vhePBz/AOjEg0O9mY8YqGp/XM00IDjh+Lzhw12+OZ5jwWUyjXrbiaS6qIk1mgEsvRfGvqxi
 FkfwA8QS+oEfIoqfMVBpG+QDORJKjzF03qOBQj35ue06XqkzaGfr9o2Q3N0oqHZbsMW40=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 00E37C0012
X-Rspam-User:
X-Stat-Signature: t9onw634y5fxpnddzpxkg9nce9ux7qcc
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796059347-635760
X-HE-Meta: U2FsdGVkX1+CT62U0IbCqvkSt4KmlTUrQSRkFobj/GH4lXj/L0JG1ansfmi34d9g9v+4GwQO9wnz3PhyqrY2+ODwJPyBBr4it4pe1KtfJGiMjkYumzVHfva+NMZebWLw8/r8rwwARE4qBw+LTqGZpqasRBuRZ2eDDwhm45rqkzGiUr/pQDCBh9lbaQFkBJHLNi3Ni44QSMqJP0M6ooshgDABQMlWFDy69ciyLAS183SozAZNoZiBSglGjhAyoK/wFArB4KwOKSxdcOWq4HMEAjaRxHqAhlW9JF8zBtivrADFhLKv60fDgc/pJpJPPd7rfaHK2ub//r7wUQWZZ56P9kTwYef9Qe3vbGx5qjiGRjwwMqUyfkekaoIufF2eVCgX5VEoNMJ4nhlcuxTf315QvUHY59j2yzMCzO1GDjvY88IypKl4XVIwb4Vm+2fE64anwTX7dsrQC0Yvot+HzXZJJMTNPLXXA81Deu95HdrabWwxbw7zxOi/vE5JocJd83aTJOxopN2Lj2YUAkiOWIW7ob7GoY3bpG3njAr010IoImYnxa8ACrGF5/v+rVvFlAZ5B9/A7rtK9xCM2arJ8+jAqBBQoO4pwMgqeudG3lWVJXcE+TmELtVt9btXkYUJr5hpbLsfNQH/YvlD9kzAX6Novzv+4uZAW8zVmc9/PfIPGhGomUQXUItF7lHfi80LUwHAtKMyyNYZ+yRib0OkYgLhSLU7iw+i69Bb3dtJpKQs4Z5MO1ssKLqsaIWrUNnL7bs+b6PfRg/3HPmdoqQ5lh4Kbdjeb2wSuAKHzABCMkel4AFAqQ7opm7F7RCw7f4DGJo0paKe/S8QTBVbZ2cGcODCitbo5UkzNrbGmZk2AThdXHQ+uxx+8G9RkdcHER1tGMOPOJWPOVBXDMBf9VoHgh+6nKLOBppdoOMHD3aisxCMnRQJHAgwJezu18yZxBWpIQvosTvLShJLm8ApmIU7zzE
 LBjgZNyC
 ie7oBH5Ej/YiJojVSmvye+BJquUCLm12aomSFaFUIl2ZxFxGHzFW1gFepkr5h6ZzOr2on7k3bIWAadGOXnS689BxqYeJtxrZC8RLsRK0oVexv4qpKAs3bwuDxb80ssGHSOgwOKK0++MyVvVmWNQ4wWdRm3JhFbwaCbx+EovNw6etn8Phb27xlcVxoR5XZSNWmYPduwIMskr4BwbYP3sKgTP01Agnx23AfK4lzOfTxf5U19oHmvJYgCwDwXFsqeSr+OCLH5unxojxQtYSAw+5t33EWsiy02nzHNy3IKD4aGQE4LYGCTArC8u+LeDiUrND2afDMcImoXaFrjPqP1uCexJHN/MmvenY0kh0NSFwWv0dcgV65f7HNLwdVa6tWJ+2t6nsPjaMNK0CwQiUv05Qg8e78PK85TMldr9f+WSyaJqIc5EuvxVCWoDc4AzXoK/Q4wATlmxsPFfkIAnlwxphcftkV8GahJ9fd8/lL
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "David Hildenbrand (Arm)" <david@kernel.org>

Compile-time folded page tables are not necessarily easy to understand, and even
people the were once familiar with the concept might need to refresh their memory.

Add proper documentation, including a nice diagram, for the current design.
Mention details about dummy functions, including the recently changed pXdp_get()
helpers.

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


