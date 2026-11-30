Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0DB62606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 17:20:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=SO7RFm4l
Received: by kanga.kvack.org (Postfix)
	id 1C7606B05C0; Mon, 30 Nov 2026 12:20:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 19F136B05C1; Mon, 30 Nov 2026 12:20:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0DC056B05C2; Mon, 30 Nov 2026 12:20:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 89D466B05C0
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:20:21 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 09B0340749
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:20:21 +0000 (UTC)
X-FDA: 85492449042.30.4FF6EF1
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf25.hostedemail.com (Postfix) with ESMTP id 1E648A0010
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:20:18 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=SO7RFm4l;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf25.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796059219;
	b=47tkR2goPuCWu+NlqhYzw499838CUPlmX0XQCuW1QCGHMipza0TZbcBSHwRNpvAocGwdzu
	2cEfte/n3BjB5jtqp70PUZNR5Woi4LgsRDmt3kkZ/Pf1dYxNl/YNnsYSSIyVug1Hf/CQQz
	GMIBnmt1Prcx2QWPybhKnSsO/OSbs9c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796059219;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JqJcyBohCCmTzbrZNGYTNNTZHJuSiPVln17AJPhHdQk=;
	b=BuFToFocyuEDsQI4Ije/fjiGakUjcStvBvUXHDzBN5oZr52u+CzRxPFN/GyuscwG6QwpGR
	FmhXOwiR9s8j4anhmJjiLbEcCeoLB7Mam2ZMfnjcvM8OcJ3gm4B5ZZL+31tWVYDf0xaCNb
	RFoTONLFae8Ug7TySujUBP2g5Jxv4zk=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=SO7RFm4l;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf25.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 6785B1650;
	Mon, 30 Nov 2026 09:20:15 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 21E613F86F;
	Mon, 30 Nov 2026 09:20:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796059217; bh=t0SkgFkvYDykWTdwPClx+wiQRsFxgewU3m4qBQArb9Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=SO7RFm4loR8o6XSGohLltwgblNR3XXXZvGTX9ki4h4khZHK/ddQfNpVItxzdwPhg4
	 k8q8eNsrDTulcauXlTU88e/j/z2H8ItwTpQKU5MMymC+c1cnQbnf5s3wbFGSZiFLGF
	 60VzkhAyWNEJVG48XrSnNP1ltOpvSEPBjZQydV40=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Mon, 30 Nov 2026 17:18:39 +0000
Subject: [PATCH v3 06/20] MIPS: mm: define pud_leaf() only when PUD exists
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-dummy_ptxp3-v3-6-456081a8ed0e@arm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=952; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=yLp6pLFkEq1XlBsrO8HJPn9OYitILCqfI5l0JaR3PzY=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDa/4LqXUc8/O0ehsC0qWe39ezReW1tBnrIIn5
 c4pKI0APFqJAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw2v+AAKCRBt1cPRWsUx
 M+ukC/wLqGS83M/8WbqjyCyRpWk8JnO9XSn01JPRz183Crxx39B55/2D4W5E8RumJdhc5oXkE5b
 h6nPJ8yjX2RyvdGTWYDQG4LNfL/yh6L06jt9qo/WVd5SNwHoxIH8rHUx6Cxdxwzy1t2WkmZXalI
 VqroIWuA8A+SQbwAD89lK0sAZTEOFIPjmchDePOg2nlzO59RmB377xMta7jjzR2U9No6wTC7C/2
 DDZ8us3+Y6iEbqwTN5wqnTiB83VSS+O0uZb/aLIFXKrInXWeIZdywHnfTGdbulem/WHMDSeOhtD
 msSxzJFf5AZ6sVNkiLoSXMhSuGmQNLwkQ+gwdm3Yoh31Hp5uEFoqx576INYz7VrYxnQteB7+lKO
 h/PKRbKsggsON2CDvAj1WDEZXnQkZN+MDhUyMx3PPlPgVXfzuf8oeLLiKpMaJX8PkrbbhJgIwup
 AE+rJHdJLjhRgvRByLOXbGQddEowRb+0wYlc6BmNaQ4emGBO0bpxqE6dqCDW3/tXyBKvI=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 1E648A0010
X-Rspam-User:
X-Stat-Signature: xsen1p9sfeax364sscrwac75ten6iudz
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796059218-934269
X-HE-Meta: U2FsdGVkX19VR1t2RpEoxoEc029W5kh5lu5Ic8gOPfISQjpRkzvklvsw5P30DRSw9tue6sSLXb4yUF0jZyPBd7I77IvcsfupPXLUjmUTE+CV244x9qTZLwVfcHsKyNMLsG6nRL36/1mCFj4L8AAGZdfxiNdKIIff5gHaFQum7RPDqT/hWQ6r/V/DpxHZ9GRDhK/XhCBomPoXHECFcHMEyqiDtUKY6P3d3WcNh5nE83WNFjrfzmt1UUnUJhwSaIUtBdwVu/B2bXhIinweRTzBKf3pzV073s1wnGky6LOpoCoML3IQ7IhCYYj0ns90DEfvrMxF+04HSC4OTqClUOj5ZtSh7xwvqbOC9GgDyt4ODBQy3+9yDFLetwC8Oze+C8CIev91EbHqfgeOTNzzkufW0NbWAHfAT8G26E+G7MKdRIeMpk0oNCrS9F4AngiGnEmYj6bVGTMknKxQKxGsUKdfdCecV4exB79tQsPOmWVt8s2ILgeC6U+/lpSItbBjuRhHUrPb6GBxnmv2t78UZIve3RpGAcIeDSrnGfPbYreC76kRk3u8wyjhzkWmRw5zgOGGaFQWjWh5+YzspfbBPkkOKrDcRgz5oUvI++iEE61VznkZBS/TvhY1SIOqyCSMXCGkJBF/R9VA034mq2Q6M4Fz+u+H4RYQTW1+wc9bZtF0T2B7AiRemuoNHrkLbmpY0mDxBFLb3uD2SCsk15eiSL015BNRYrUp5JOadlVZ5mbPO0fGJLAvJhnId3uJn/U5aFW+8PftXDRZI1q5D1hyw5APGoPLe6HDBejHzVJXNNnUEbpmzCYnh0hyeLpniMEd1vC2750gd4FHzjdXbRrxQZO+Hu0Np0HxsH8JIi5BPCKeCE5j/P//DTqke1PzAihuOwmhOWiKdwB6e6ZSzI/zF2UV6w8axZ4a6U20+bE+tWniOftNhTHh7wKF6U0lJ9Aj9HW9NTtHhjlA9R7lN6hL2qD
 8tMmz8sc
 5aVNCS+9EhgOlFD0NRnXMUd9NQWH5UOk11yAvOvBknASHTqvH/bLECES9TG+2hSW7Vvgc9WKiBHORIilt17ncNL8oc6OZr8ImAD1SBvqOf4RsBw8IU/FuRaRV/yWobDqiyswxRAeOZ6PWEfHnpCKmdvKwBSe4NjO+IZVcQc1F3qLVAL4EAdlMJ9tA4KYYa5M3iZxRWgimG4A9u9xiciGjo7PnD3tymFGvnzmCW2Qr02WtZMqM3841NuPZScDb5Am0127USk8b4lfh80H8UD0UMNHrM+LTPAtceNHVHMXmcFW1Km+1wXYLFS/J1A/hDJVwvch00OEtisrFFxt45t+AwObzGqZhdsgytTKvsDDf7Omjz9rjK4cRz886onoUSB86325bW9yNW53DtviKCI8UjMqajU9HKIIwkgFJ0bHV6KQE7u7LX4KyNPRYY/0boQTcMRrfWbt2A6Tj7JRjLha3pwtWhHndt3wsvr4RYN43DQaPwAfvXbIdn7Tsjg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "David Hildenbrand (Arm)" <david@kernel.org>

In include/asm-generic/pgtable-nopmd.h, pud_leaf() has hardcoded
to return false as inline function, but it misses the "define pud_leaf"
part.

To prepare for fixing that, define pud_leaf() only when
__PAGETABLE_PMD_FOLDED isn't defined.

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


