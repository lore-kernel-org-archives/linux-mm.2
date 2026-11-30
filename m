Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C888A606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 17:21:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=YSIzyqXU
Received: by kanga.kvack.org (Postfix)
	id A06666B05C9; Mon, 30 Nov 2026 12:21:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9DE7F6B05CA; Mon, 30 Nov 2026 12:21:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 91B8B6B05CB; Mon, 30 Nov 2026 12:21:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6225A6B05C9
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:21:07 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id D69EEA84F1
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:21:06 +0000 (UTC)
X-FDA: 85492450932.30.172F501
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf01.hostedemail.com (Postfix) with ESMTP id 0175D40010
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:21:04 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=YSIzyqXU;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf01.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796059265;
	b=IpkF3IaOCwgeuImp46kCGTKotILEUDqNGGwp4T7eVOunz+/+roixtWNYhPIIjOm4h/xBiH
	znGW49Xye4/+4JltkSO5q0JMcOmbb1iYTvpuL03E2aCGLyqixEoJlZ0cm4joFlkIbJbMqy
	F10XEYPFSHAM2IZJnis5v8Ql1nGk9gk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796059265;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+8utG8rE8g8VPv2VDwKQCrGpBoIv6uhLep2ikuzIUKI=;
	b=RDuCAHhpjdzyBHculC2AjaYr19ualCyBK3blH2r6SqkjADR9Ap9ZGTWO0hBKYsLJ/ibaUw
	/sCkz+rmfsmek351lNA+PBkfm4QwAkV0ZNBMAycHK13yCaAj2ccagD9rj4RtKgeKleRQoQ
	LBTOF2sC1fu11J1xxpO3ngntmo3vl1k=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=YSIzyqXU;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf01.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 692241595;
	Mon, 30 Nov 2026 09:21:01 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 3C9EE3F86F;
	Mon, 30 Nov 2026 09:20:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796059263; bh=v/MnJDmsC2dmjzefmZx5eg7YIplamH7fESN9seIgUIc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=YSIzyqXUhsOtHToX89U+3CcSDw7Ew8VeR00s3BVnD84ntYBDC7zcokFtPXCDfP3t1
	 hP6mYHm1rdsQVnqeXPHsY/lFqsLRNeDFRIygUs+/ttMsTGSSNusWyGnGJXWqhL2ySY
	 AEFm0JhupNPMN/Bv4Gv8Sp8oSjOSUMvSsLoq6uQc=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Mon, 30 Nov 2026 17:18:44 +0000
Subject: [PATCH v3 11/20] mm/pgtable: redefine PGTABLE_LEVEL enum with
 ascend order from PGD
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-dummy_ptxp3-v3-11-456081a8ed0e@arm.com>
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
 linux-openrisc@vger.kernel.org, Yeoreum Yun <yeoreum.yun@arm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1282; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=v/MnJDmsC2dmjzefmZx5eg7YIplamH7fESN9seIgUIc=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDa/6sE4QPnWJjtEFNEQbhwDpa4n2cBFnzaHpT
 ffS4zHCtHCJAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw2v+gAKCRBt1cPRWsUx
 M5crC/wJsv4nVkT/POKHXSaxPSZWriIN1llHpjy4480AlSscXFUAjkSBP9J8tRy8g1DDmJHleYP
 gsSSyJkYSzd6QOb9ONLEd9czmEWQAiQW9iHDh6hhlC96LUwCnc6YRlfaDlYt1yCC4s1y8c0Qe8n
 PBgOlH3BZ3JEjulMwYjuJrDrhY1RzhLGDdtdqGgHTjrTKmyNE7z2nIqwtkX2uxBtkM5MmIE/g+c
 w9uOa57ZSrB1euIgsHBmQeqY4JbkJ/OC+LcJw3djYeIl+WL96cwwgYBnXf3R4MYqwv7OhFCSrFV
 Y5NMQmN2J3jtYo9/5IfxRvfyBBKkzpHLFlBTlQAAMKP+Si99obvmsGXrh+U3uMh26trsqbA45YG
 KNw88RaMfKampWw/cgMckX673CGKjxHFygHhQVD3Jag7E8j7cjoVv4ragY30qmqgXhycI6eiphM
 0yoO/p3NiuE4cSYoliaGRW0foGrj03PCfkbE10Rbla5ei3hgA4OWyuolTeTs7EGvTX+KY=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-Stat-Signature: st6uespau9q771b3jqkmq4sad36jd4h1
X-Rspamd-Queue-Id: 0175D40010
X-Rspam-User:
X-Rspamd-Server: rspam03
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796059264-808287
X-HE-Meta: U2FsdGVkX18uvm3/MPSyhiafexlnlkxth2/0XcdaRnRKZ22PTH9fK02obek08o5IXbOKgNasbEpbpy/lgB7L4cguw6k4lXwIS51cdiT1/ySHyiUJXgNlBv6VvNZvRIhhDeWgIXerY03YvAPDtqN3rIR9lBsZqqLBDzTB1LtZVsPe3YtHOorV14Wj8aZbo/xGJmzVKCeVwO0xw/X8zNAjrd+amwTvUBe85p5GvL5+PlZWQttYmwxf+U6saxegmYTDgM+3H+CEFAj6qTnXs58VUc4Kgzaz6cP8LmSttwY81Lv4h1uVhr3sdFOru/jWURhyaQJNfDt9clTXKTMOItnv6BbgrUXhQHBI+MbQB6A2Eybm/Ui9uGF5nFZ61nmjqmGJeumo0yLGGFMhIrlfKcNKzZtOcvGFoInaVddmCoTIsYqODOXsNh7TVuEFNYYIVGkmqiEcupaCvZCsbF2Mv34JQKNfS9YjSDJnV5lLqXJnoueerH1ydnPhec3hS/uV+5YeNxZeqm4cjKITOVHmdC4pA0uF6EH8O9PVyiIBhti0PX5Lf7u4MI3By1sG2MxfBAK7tYEa7YwXK1Mz2CGgGAImZb4vqRhtBAEsKm7UYlHz2MCtaJkoyYnKO385uK8y/WRLDxUnpFA7SErcJw7XW4MmKhMI5W7NX6m1qI3XRwDOs3O7cLc9tLyKiPHmRzf4pAMJAlV66aDCmoowsEJ2FALPBZwCpJFY5tm1df9Wev8N/viTCDmQbJt1HIvve6qtMeFxA4gscsZWC01U3K1jM27eWcA21Hf8UxKipAVTa2rwGmUZX48Btq//S5pPXXS7ml8xVWxbRyT6TNvKScbqfkNzEcuZUOA+ZeHqXE5QZevO5vmT1dRrk2yH2j0kA/uke+D9ltJcYQwSRep5kFk7UHmSk53SkanCpcwzx8MGuvZ1UbAwRtWFYSFSMFDD40JCoBtFAgUdfZY+ddztgA1LEc5
 y5hk78Y/
 d33L0nINiYgviNJPq9/DMFW47QN2iXoBfDAp2HUkpwPE+ujB1lPWTAUNBA2Z2Hlo0sYYEOOl+q0roUmIBhj6JgvvbhIkqOEnE8TdAmZat3z3n2kAW9XJObVyGONjVbAWyqJAtuEtH3u8BGoMF7rthAKE7QIrUiUHnd+CTPXMiOBkrmHwgS23phILt7LhVrO5oo19W1PJ6RJByH8ZQdk/VIABnZmcbX8jzdc3s1T/510iI+YMuC9X6SF4GM+CULHnr0E64q48mGhUQk//PYH4fXQkHzz4epnIaeDNrEFwvGoNIIb8iht0jJjMGtfcGhKc5ssK28sA0oN2tEWO3ZOwhY99ebyscRk9CGrMRXVpAp7caomp22leVwuUVLYZIGOt96SXxjDq2gWYYWDWo9saU8tD6UOl7kObw5hYvtMfdKNLQ0fw5UdMrFX4R/Iw5SA8p5Ju77gCHOD4ax4DsCcIC8MVDL91q1Jks7PvSvi/uh8ilvHA1QLP7lIx1YEcky/vHbwrSXlUKtNjAX9Vq0VrvqM0DWclbpgjnjXrDYpx6+Tzhkn0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The PGTABLE_LEVEL enum values appear to be ordered in the opposite direction
from their intended usage.

Intuitively, higher page table levels should have smaller enum values,
but PTE is currently assigned 0.

For consistency and cleanup, reverse the enum value ordering.

Since there is no current user relies on these numbers to be ascending from
PTE->PGD, so it can be changed to be ascending from PGD->PTE, in the
direction of the page table walk.

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
---
 include/linux/pgtable.h | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
index 66d369870a740..abe14728d280f 100644
--- a/include/linux/pgtable.h
+++ b/include/linux/pgtable.h
@@ -2312,11 +2312,11 @@ static inline bool arch_has_pfn_modify_check(void)
 typedef unsigned int pgtbl_mod_mask;
 
 enum pgtable_level {
-	PGTABLE_LEVEL_PTE = 0,
-	PGTABLE_LEVEL_PMD,
-	PGTABLE_LEVEL_PUD,
+	PGTABLE_LEVEL_PGD = 0,
 	PGTABLE_LEVEL_P4D,
-	PGTABLE_LEVEL_PGD,
+	PGTABLE_LEVEL_PUD,
+	PGTABLE_LEVEL_PMD,
+	PGTABLE_LEVEL_PTE,
 };
 
 static inline const char *pgtable_level_to_str(enum pgtable_level level)

-- 
2.43.0


