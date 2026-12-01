Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4E13B606A687
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 17:08:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=mUIH5lz5
Received: by kanga.kvack.org (Postfix)
	id 665686B0656; Tue,  1 Dec 2026 12:08:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 63D0E6B0657; Tue,  1 Dec 2026 12:08:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 553536B0658; Tue,  1 Dec 2026 12:08:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 375DE6B0656
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:08:11 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id BC9D880F6E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:08:05 +0000 (UTC)
X-FDA: 85496046930.02.D9176DD
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf11.hostedemail.com (Postfix) with ESMTP id D363C40015
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:08:03 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=mUIH5lz5;
	spf=pass (imf11.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796144884;
	b=RLaOZVL3iphx76G5gfG1CIZEGbmUF9Asf/IeCfTOV46J+Ym7/g+KeWlp2nRLkVwbCsLWd4
	Yo2LvTIjR7lGwswgybe+RewO5veeSAU3acy+qfCbLGKG/zrdiuzhdBAjWCEf63b7qhQCql
	+lmmJqSeW7hsenXi5TOZM68PKiVTSpw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796144884;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ebl72zPYJnv83zT+ROHmd1+UaAlOPlznTwGN4WO+q3E=;
	b=SHM5nV4uPi1Hs7oonl2YElTxJvfirgcpg8cNUk1IhR7cGq3GHLBYxqz7adu9Q+O5InLcsT
	Mb3Qx+qXvWrm2bbdsLWQCNzyF/Q95Cc5leh2zQhQdONt/lNI/uGlZEa4AzDdGo89SJkTIE
	GNOIbIFXagdsjA8npzHbL2+kpbUUTF8=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=mUIH5lz5;
	spf=pass (imf11.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 26D8A1A25;
	Tue,  1 Dec 2026 09:08:00 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id A20EC3F7D8;
	Tue,  1 Dec 2026 09:07:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796144883; bh=kz4ZXhjUZu9J7WxShRFcv2duyuRCErBDG0WengZMfN4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=mUIH5lz5tkbV05VWx2jA5v8c9ZhWae0Px/skFZAalSNW7/mkhUcxjmHULTuTQ/exM
	 pFYRHUJy08JUcFi/hmGJkUZNDei+g1NK6rx7M2gSKpDdC7Dne2Hfk0gkgS8H9+Q4De
	 Yrh/QnC0yEY0df+cW+zHq4wLMix/19yYf71cMGi4=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Tue, 01 Dec 2026 17:07:08 +0000
Subject: [PATCH v4 06/20] MIPS: mm: define pud_leaf() only when PUD exists
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-dummy_ptxp3-v4-6-9dec1da6a49a@arm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1103; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=JkzSTe3Wy439uNFBDxLZI0rDydAfYFsUV7B9bYqv4oI=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDv68rn2Gv3Lb2XUa3/k74W74kEQK5IXxywmzB
 y5AhxapiraJAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw7+vAAKCRBt1cPRWsUx
 M6qzC/9cwOG/6/EGVlsMF5Wf4QMiwqWFqzC1Oo517AbmcOhcFjV6I3YdppwBi2umrhPwsSixIan
 h5U//fFn+7tiWGzgQZRPXcdRd5y494FjcoS5w0jnfrgrSMOGrazOTdKHgLcuvyMrgyLdUyfvNd4
 hbJX+L1y4Yk4hLHeFhscFPnu3YkCrUCd9PxM5Xzfn8VMGwAKnt+NXLh96NWo62ZBDGnG0y+k2Iv
 gJOC7heA8PmSC68SowScggqjY75+xE0v/lrMP3QiL5KJLU57shQzeZ7W3a1s1LzC8J+3atBwILN
 chB9uaD3jqVRqPngfOwx+rw7jrdee+sqQS71l03yd5IqKjxFwRx0lLmjClGYiE12MvRkuQzYT4D
 jTp1Bd+MTSf3w7Q7o82SNo1SK2l9Av4TZ0CpO5DYZ0nOIO5ggNo9Imls7pTzkxm9QfNEam7eNXx
 iapHtUM0j+afV96WFjmafqOSkrK5b1zzgONFPquSEnLlXh3Xy/5Jev65FNZBPlzC1DIMc=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: D363C40015
X-Stat-Signature: u1g1kzpzmzcz59x1uzxrweibga5ffmnj
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796144883-704360
X-HE-Meta: U2FsdGVkX1+KHHdAzA4aU2VjGg6k0Fzy1Ev4Ftc8f9orI4xHUsXqaBAcrJwcgtX8Vm264nfYCX0dQeymgPY0v4InWUc5LF/SKZUk34wGHonFwsacsbxF4ukA4NH9zq1GNF02NvR3rrtzmjJ6I1BIquoU1dcEPUmzoCbUKQUoeqtaQFana7/dDuzLTgjsn7BCmFKh5YSfC7AkWkq85CO5A61ND2M0qTEJY/+BscUHk6Ln/eA/jNLDrQI/wGKCmC9MLeWNmXrkXT9Tk443LObQ5GdzuwQuuWPvpYMMGjKxpu6FpFQ1qzhx2jVBiPCY5FN9YjgqHa5tlZIri61KJTzz1IvgGMlEoe3tBpIx7PqZrk9h/c/F/T+NF6+JQKLAKwqlrw3iIYYinfItUFWZZEI+RUFke9VdQe2EDeMUS+pp8GRYlKdQX5dwbM7gcDu8Eyi3G5zOg264uUmaiMG9+WkLZ8avSiJt/9hNHqS5lCGnOo5ZybyC94JJNS7U8DFI+0ghGPo03Sq0wu5Exk4Qny1PvWt4AD06B8ybN1HdYJFBpAdxOsek5CaccjQccbkplMuLWBHRUXQvwCM9NefaDRHA9bzco5MzmVOqndUG5VYkz/TPyM+CnT1nBNuM+qpT2c44SdbuQt4fUrKTKLRDv+1LbA8gEKiqn1dfTKj2gU6Mp27ExuilcHH6bqQJZMzlxPifTMqKaqmeczqMqJ4X963hcTi/2F8Crq7ChbRgwuzUFi9qaHkLaqgEQn++caKJjMxwL9Z21AVC57Vqm0zoBWkO8PD/YUI4pVxH6JTjapK1oQVlaESRZ1ZgPqVX8tdhGbxg/6xDg7ScAhTXIc13VY4N0fU8zJSkCQxio0jk9f78PlnxaBknyZ3zlt/qfg/uYalhzDj5nsEqf+0R5NUSOunLJt91SGtzybuA2kNo45C97GdXlgbB1tyhTEDCObeIZOApn/kC1Bz6XW2YlAk8ugI
 Hl2KmW6D
 2Qq549TPB7n837zQOX8T+KnaWFGKUtu+ateEcMZ3Z9j+zl2ApQFrvHWgDmvCUKHjKSmnUH+jpvdwC0kD0N24KtbbuTsVufkzaeFhGLhLvAysFiIl2FIpLl4hwHsFtXvT/M8gy6J5H18WS6RFshDc6Bcq+sYMgAAT2/ZLVE1qeo497v+6AHMU7hso0ToF392ay4LWFVu74FpOj1u6Nx8hBxY9pmlUyKjhMOFU90YikXaSBB3NR+9mUMQY6cqN1iIZYqlGsTFsgHnX8Jzj1+ofvSooXtuLh+lYKTBKBgtGHXfGFuxfKrnsrxV3pqzBYz7sEPcYPv2g1pGOKglQoqMD1rnT07gk34dhTuW2btWJViSSaKd6FKtyQe3SQBJdOiKiTyQud/rFRm7kkYFu1dFDiiGok3uVM+fseh/sVQ04gnTphL92tF1ta0w/B9DPe1eiCF8BjR7MkCSNyaAfiPeVsADHiuX5pjgB+MHUNhA3aLh5gF6S5DivFouNN8zPAp9QyCPv3ZKwsjV2NSC+1rmQWsYNkF4ajwiGw6Iwpfd59kYOYtFQ=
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

Link: [1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c9@kernel.org/
Tested-by: Muhammad Usama Anjum <usama.anjum@arm.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 arch/mips/include/asm/pgtable.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/mips/include/asm/pgtable.h b/arch/mips/include/asm/pgtable.h
index fa7b935f947ca..151f4d15bd12b 100644
--- a/arch/mips/include/asm/pgtable.h
+++ b/arch/mips/include/asm/pgtable.h
@@ -745,8 +745,10 @@ static inline pmd_t pmdp_huge_get_and_clear(struct mm_struct *mm,
 
 #ifdef _PAGE_HUGE
 #define pmd_leaf(pmd)	((pmd_val(pmd) & _PAGE_HUGE) != 0)
+#ifndef __PAGETABLE_PMD_FOLDED
 #define pud_leaf(pud)	((pud_val(pud) & _PAGE_HUGE) != 0)
 #endif
+#endif
 
 #define gup_fast_permitted(start, end)	(!cpu_has_dc_aliases)
 

-- 
2.43.0


