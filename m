Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 60A97606A6B6
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 17:21:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=GDs/Jw97
Received: by kanga.kvack.org (Postfix)
	id 721846B05CD; Mon, 30 Nov 2026 12:21:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6D2296B05CE; Mon, 30 Nov 2026 12:21:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5E8AE6B05CF; Mon, 30 Nov 2026 12:21:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 409526B05CD
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:21:50 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id B5DBA80B72
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:21:44 +0000 (UTC)
X-FDA: 85492452528.02.76ED55F
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf10.hostedemail.com (Postfix) with ESMTP id CD0A3C000C
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:21:42 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="GDs/Jw97";
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf10.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796059303;
	b=GHl8EFAO8y5E1/fk2CmB30jthE6MHG3vXsz0uIVS76dwc090HKAQed0CRvXDgbDQShOu/X
	OvzD5w8D8gThXM+bqDwOIHqUTbh4nSoUjKyMsxEQpR1OYUSt/L9WfgZKRJDjprxVYvptMJ
	GHIyiSuA0Ew0WlsPwfwxDjUmzkv5xvo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796059303;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=61mOQB/NPnyS6WFT1v6qj3vnbL64UK7nj4+n5n9dFHw=;
	b=2wYjdUrOjWDVRzzx36XHbbDW7F4w42rqfhu9ahIwB+9Omvt7OHezDZnJMCBsa85woFyt4H
	xxBewxsDC6WxlGc4d/XSxGnpYUmTb+f6HL6ki2mK0sf2v/ncgVUO3P0t0cioxQY+YRUzIN
	j+M6SkF3oLTy4ihQZOB42oZV9Of8qq4=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b="GDs/Jw97";
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf10.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id F07FC1650;
	Mon, 30 Nov 2026 09:21:38 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 42DF93F86F;
	Mon, 30 Nov 2026 09:21:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796059301; bh=fSF1q0uZ2D6D7eSotmHP8T3BZdnaiPG7UdplRIp/5/4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=GDs/Jw97DkdnbttRBYVdKEPTPTuyEOyZXKsOLSkQ8hZNLchKaxiBuVJunCUnyfOBS
	 5z/qAgaJANdj8RuJyX1gyI1wkJ/GFuf/ZFocezPIde1v2ULvYHR/cd+HJ17L3qXb4r
	 mmFVt/T1XbrYgM+1Z+cKzPEGLc2Kf40mk6EtPGlc=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Mon, 30 Nov 2026 17:18:48 +0000
Subject: [PATCH v3 15/20] openrisc/pgtable: drop __pmd_offset()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-dummy_ptxp3-v3-15-456081a8ed0e@arm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=883; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=HHmjFCiPkfuAa6Yg+gCAN1VqpmgkbnXOKSW8+pCvqDs=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDa/8iVeYRCsr+O/9YzqEocIGTfL8hto+llvP8
 IEBiFxOq8CJAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw2v/AAKCRBt1cPRWsUx
 M2R8C/9fANGJDcy9GTs03fTjfoQPsvzrzBE7UJxpaEWeDtRVHnpzwzanJYiJ97HDfJ171EZ4ApN
 9Hmbma9OER3CO21xFLLHaWZ8fYqBJibPngMwAdLDygAY6F/7aIBXHLr9XI5YP1bK8iVe0NSK6wl
 5dHS1uSg324TIfmO5UFKU0br1/UmmU1ppMb6A6sK2Ca2ZtMAI1GZ+AxrcS3Ym+59H3U5v7fUByE
 rKPd/SxCZ2gIDg5n1Nb8wjOwdAN/hJpekUbDI8HHh6+ClYlCVZS3kN11+CH2VA5piW2V0c3GDlx
 sy31R3NJjGjBKFdNG6nIvUZ3KhArRM73WcsRS6PAeFsE4VAfO/7tJUwZyAGoBdsmcvD1DzflBTf
 fqPfxsJv1v6rqaIXlI7pd83yErlhYDc2LxzvXqM0SWp0r1/X6psP2dcmTtGcdTsJRXG7jlsB7Vp
 cQTyiSi6BmGaSdzaGt+m1IORJYu+h+qS1Scb3UL4N7D2iqcTxhuxzLd6kEHh2QRaTCaT0=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-Rspamd-Queue-Id: CD0A3C000C
X-Stat-Signature: 9kgw5omu8w68yqpa9do8x9xzhgic8b1z
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam04
X-HE-Tag: 1796059302-279138
X-HE-Meta: U2FsdGVkX19RM/sR/yBennoAJcKEFtzUtMELlygz4EjFj72SJEchybG8APL/uTQ5fe8wUyF9qSSHoHRgxmUkPTkcvhlxmpmiB+WKkxHoa9M8bZAQjkddf4lzPlIVPKl6/587pbBeOB0+MMowUdDBPIB00AuzaeIobGQTCRabtNvRBaxcaSX1LNYGeYgRQqSlK0tIjHwjJefifOXRUrcTvog/wYd4mokrmegIQru7WqmZ4IGoKj0m5ErEi311p63d7QQhFD2wbdRUxVK6rvTgpHORCvkBLkc0bVsr2UFXYaEoo4T2XBkSOmpaRQPGypEXlt0illNyVe84tqcIXYgUvGrGeGMInX8B/ZSJ5NeLzQ2Bec8wCZeVeZgFClq6IacPnjksysy7VzpmaP37TNE5YJChPEffxjdwgrYpGjCKtz6N/TM82XPWioWMfLUZl6+jr49OIjpeix63c63jEQok2j7NumM0piF+3Oz2pW7AakDIv6inF3sCS/I/hw0Pm1Jb5N93j0DCHhUOxhVq+Jfd+HU4T9fyVa5bLC2+5vN4vWUgjyH7s68AnCMACYFlqEk56kntGs9RGDHCM4UubitDC30jFTYNvtd72DrlLQCoPq+5Szn4UNMUyWMueDxMzoKMmGur5kr8Pqq4HjdMpxmFt+B4rnxoci1Xz7dv5Q7zxQdRvlt9VwImd3RZK+9mbGcoqoidbL/tM7jFRl+nKRO/T5Atrja6Qid8fivnXNSjnrJEKHYMI1wu3u3Ksg6b7oJcQHrngjZbrDmp9LY/s0nrCq7q1zG7sPCgW3XqV6qEAysUhMe/tqDbZxzrCOYl7dFjB0fPJwiiFIknT0WcHkZORFQ4vU0uORRzWfcTDZ6OALqREgeGvnATS7EtM8oesW7D3dWK8Zd51evHTO2Qfh0xzMCteTymG0rzMEQytmLTKHIYegK+huYoALRWEwBs95s1fsjxtd0O4mTEX1q8CuZ
 iD5r9OS9
 +21QpAsYMnq3IK8CJenVJAobzEj8SLaBKYc7B5q7O//Z7yq3vgUc8ihsLLZfdlrMTNJesK6IEBdwvrI0YTCMT3KGKypMvLA44MVcve25PDf8Q20IdHO5nLpe5nxSE9NhOcsIRDuSiSABhySEx3LurkPAVbQVTeLk4RmbtqHnGUGc0agTcwEYLc7PtmFulHrlonCCKSRrTCZl9fp07kK3Z08FiQux7DcSdnD0P8SNfp3gGwR3eGO13B5Z48EYIDpoJ3EJHVPxcq4ouTuE3zVIgUhuJKyiD5VS29e5cP2t3hnJNoEXSrmmtR2IlLxbTBLEhvkg++yQEc7H7QaqyQYoIwxPE29NMKN+3CnFlk/JRrFrZxiE5pmc6cstWBxLjMvEX2bxCFdRhYqEFcFT3reGZwJcB2+kAuXPSQYjvrzsDQ56LV4YvFRwJvgnWS9AuHXJ9JXJ2Mjw/DXhGbDlaERJGjry6y3hSk+bZE0CkwLXUsGsEFVWcahedR2J/AA==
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


