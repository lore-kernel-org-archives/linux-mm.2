Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9BD9F606A69F
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 17:09:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=TKUOEgMe
Received: by kanga.kvack.org (Postfix)
	id BE5446B0660; Tue,  1 Dec 2026 12:09:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BBEB26B0661; Tue,  1 Dec 2026 12:09:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AAD696B0662; Tue,  1 Dec 2026 12:09:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 829686B0660
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:09:06 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 12D26C0FDD
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:09:06 +0000 (UTC)
X-FDA: 85496049492.07.62DE3A1
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf15.hostedemail.com (Postfix) with ESMTP id 42ACCA0016
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:09:04 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=TKUOEgMe;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf15.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796144944;
	b=JgHNrVmUEo3doxkR60xZk5riH9M1OgHU38gTu334eaPDgh5rraSNY46eHDdbEJxvcAoQXN
	kw0YLBrBdBfrOIVAl9NvdIF48pH8fu42yKWFWaYDzXAPcBS8/bu0d9g6w//XdoU5zzMN1y
	0edzBI2kP8VQ0kLds+UZoJtsKZB76vE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796144944;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NVu+WJswwHFMQ6+1XR3rGo1PgQT2QhprI4uArj2uxzM=;
	b=bnURPO6pV5sk9Sqb1VaC7qum0IGe7TtzFotxBt8ErAJDj0Oukr4cqjo5JiTBJ/JUbepij0
	nIbswWJacKVhzNAuUHXIfJk43+KB1k0vHW18sFp2HsaTDoVv0z9wzYAxuDX55ab8JQmknJ
	PiBrmJDuKhWG9YPs35E193hfurEZx1I=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=TKUOEgMe;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf15.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 92F0C1BD0;
	Tue,  1 Dec 2026 09:09:00 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 137963F7D8;
	Tue,  1 Dec 2026 09:08:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796144943; bh=UonsUyHHY7j+8g5NxSBkP+8/Mnkkgl6e1InbEhRzgm0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=TKUOEgMejhfyp/lsDw2RM4nVT1pqIrVHT2Th6n7RnCSn5wk/sVYpg7MQktRtWS9we
	 A0xUiC05mqGRm3niQRkgbvOE4ru0WmPStYYgiZxO6HW2qDhZbSQd5iF/7xStZtFF6v
	 DAZH1fKlkyKI+xofqC5uD3JygMqNHPZUUBRKkvWM=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Tue, 01 Dec 2026 17:07:17 +0000
Subject: [PATCH v4 15/20] openrisc: mm: drop __pmd_offset()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-dummy_ptxp3-v4-15-9dec1da6a49a@arm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1026; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=SoGufEoUfWpHm7STbWU0raxpcvUQp4m2f14PoiVtw1Y=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDv7BHf5rFPjBJEprL5PNwuBQNJW6IrFAnA6cI
 VZYSJ5y8+qJAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw7+wQAKCRBt1cPRWsUx
 M3y2C/0dPDd0sqv5qXafNXkXOlENHRMWf1r9hgjwfnz0Z9Z54rrxMVkuoFlKvw2BS/VtQ8Xm4qU
 FDc3DWU7WPzpPtSfzXuGwkNTL8KUsfGvz1DAjlrEDeA31hrqEA77rBnJVXjYOYrgt1mfDYgQQCI
 AFSDspTgnlXotrH8KDgLLvnqk3/jI98DZq2rPFwIOSf36Al7lki0ZIB7uc16B5gC3SyduydrPuu
 yuDFw4sAsrv+CooyCHN2D6u+x11ee5LOqaM8JhnDWJid0/ZHy2lTV8XfglBdA08vKgrf79i8JVC
 nSI9D0zIFWKDbkByGqsu0waA9e01ZyoznqI6AKAxPmT/+D1Jh7Jz8Zs0YdhqsH0agbhN+E0IZS8
 OzSEUBkqutEWM6nDnmAu+bcEuypGIvXyg6YN6GvSAZHKgcpl5osa5A3Ih0JAlzXdpDSwoTQUoH0
 BP5HI7HjGmkCkW4cuhzZ8iFsEpo709oVuI+aG7aVt2UeQaRfc8UUZuGAsPGaMv6WeceVc=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-Rspamd-Queue-Id: 42ACCA0016
X-Stat-Signature: 9nxcgxykxigfigdq7k7iy16u3i77ubia
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796144944-533158
X-HE-Meta: U2FsdGVkX1/rlNpz3u6cNBskKQiN6aF0KWX9ap5qC1yejn71cnIwY3KdnYvm5UPkkFHbBgHi/AbraeLZa1InQcAFCPb9Jp9d05ASAxSJm09IuJ2C+vmLxfL2tzuna7XNSuHCU27ch2QziGaPzucCI0MTRG042NxnvLyjvSfCogIqc+dAjbfPy+z5NAUig9ifv5F5Jx9opkKj0xebZ3F20vctzlRPwTTp49BquNHd/CAZLuJsJ6BrXdzZzG9wNrKW2P98EzB4I5lnQeOI64kqRfTJjZCGpM2td2fz6/HtNdTeLIUOLvoIPTRsPye1GWplC3CgBPeKXdfkcK/0Pkj3UkpQGktPsDMBAV/Sy/tvm2pDyuxX+CesyaYoHBH7gJ2tHZsLMtlRLBWm7Cu81hIIcKyyDoiTHkYqdE4OWsy6CzPDocV+2viAw4YzGyaxhwDhzzyPnywCsfbt96f50oWJi0uVSUbAOUj70rK7DiO0g7O2N4KDgecZZPfs77WVP9C9oNcSXYVbwZnvUaL6dBMyj9ZpCLzP/OCmZZ3g9+C0d5gFS+Y+abJqQqWhgJlH3pK0RcJQ003CpEKVjqD00JnQf7BYuqjqnRj8OXluwngOJP/Xa4yCFXtBTKDl2SEBUNf1ybC9qorZp3jW6Z45DON09SRA9usteqF/siQTsaQzogOvr2s8WN7Vaz1UQybVDmU9Elf4NnhxlZk66hBfcz0e3xaoUwRanIh/GbEJOfY63VXr8QB53W+4gVg0oi4QYjX5YAK6I30K3YfzOX3OE9+qYBP21yPovhDScxzfT8Z9UZex/rPMncg68+J00yDh8S1YbR1bnBO/P0Ckyay35JbQKxFvvZQdzATJjYNQOtYEMu2/ZPUiaGkRW8x/HroukN5rBX7NjFG4f8Az1KsBh2M1u+2dwBVNAgs1oTZie3RdKtDnJWekd9Nlak/bnKKGyqK9QRjZfwf5jylecHmzAoR
 ZCwBU7t2
 zgcoNhQZBKxVF3Rpg5pH0jzEMvBlqSR7xTtVO5G0Ddln4++Q1+Jfg4XA7SJuC90kELNGz5c2GlmDSS2lCf202Nn1R+d2EkdUdTJIspOdXN0fWDSjlgablfAQ8Fnlh7ngijvfFMq8hdMqALexTjygqzi06yUN1tn/iKN4tuycdRe9C3l7vS5NVn8cYQ+L2SDZUloa6MpdRNcFQIRoAnXduLTI8cXJt1d8ggj0sWu7smJZzNbazdvc3i2h2v1yoWYhIFRbo1K6PGBUUIfejH8QL2H9a9BuKenA3Qa/Lv34ZCH73nmbVWkDymw7LOdTorbzLsW+xKUgcM+sAGmlGL/Pt2HPyqk5RvMW33l48gKMEyNpP1Ow7ZfidRawtzALlIHswf1nPV01y9kkuYKZjTwFSQQoYkZUxeFvl+F6I7S0IaVgR0GQAFF9rwEfur3Yx48Z7qHobWnnXrB+ecDo7yLn1FU3ayxEKQ1Ka8wtcf/JI81E7E8aZF+Mfy5XIi1y3tYyxZ7aLPOMq5ckd4IfxhnTM4JV9Yc5smyx7QCtB/GjnO4gyWAs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "David Hildenbrand (Arm)" <david@kernel.org>

The macro is unused, and will collide with a folded page table helper.
Let's just remove it.

Link: [1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c9@kernel.org/
Tested-by: Muhammad Usama Anjum <usama.anjum@arm.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 arch/openrisc/include/asm/pgtable.h | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/arch/openrisc/include/asm/pgtable.h b/arch/openrisc/include/asm/pgtable.h
index 13afcc0bd8631..7fceed641610c 100644
--- a/arch/openrisc/include/asm/pgtable.h
+++ b/arch/openrisc/include/asm/pgtable.h
@@ -331,9 +331,6 @@ static inline unsigned long pmd_page_vaddr(pmd_t pmd)
 	return ((unsigned long) __va(pmd_val(pmd) & PAGE_MASK));
 }
 
-#define __pmd_offset(address) \
-	(((address) >> PMD_SHIFT) & (PTRS_PER_PMD-1))
-
 #define PFN_PTE_SHIFT		PAGE_SHIFT
 #define pte_pfn(x)		((unsigned long)(((x).pte)) >> PAGE_SHIFT)
 #define pfn_pte(pfn, prot)  __pte((((pfn) << PAGE_SHIFT)) | pgprot_val(prot))

-- 
2.43.0


