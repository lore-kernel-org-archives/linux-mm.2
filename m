Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 34298606A320
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 17:20:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=G1VHz7NJ
Received: by kanga.kvack.org (Postfix)
	id 327306B05C3; Mon, 30 Nov 2026 12:20:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2FF086B05C4; Mon, 30 Nov 2026 12:20:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 214B36B05C5; Mon, 30 Nov 2026 12:20:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id EB8D76B05C3
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:20:29 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 7F79F140B43
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:20:29 +0000 (UTC)
X-FDA: 85492449378.01.CE04B59
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf08.hostedemail.com (Postfix) with ESMTP id A63C3160011
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:20:27 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=G1VHz7NJ;
	spf=pass (imf08.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796059227;
	b=GsLQOGnuvSJvgoQq35QMu7RrL6q8UgtmqyyFifINZmvrRQ4IU+balZ37B+APdgT+Vww626
	FTnMpICVSUNtgKpL/6d8mHD+6YH+7ij/7t/isfjaP/cZnwsuiyQMqEut8aDZzpZKt3NAf9
	WEKYLoebhjyVl1IWRu/U91HNpkp45lo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796059227;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=k7hw720ofjdZzjZJb9WCfH/p8FCJk+RRBNLgHNWJ0R8=;
	b=b1cY4Lc0uDkiD0MJ/rU/b5OOj7dUscVR4TwEZ7ggI3XHgtgEFIv5uXOvuLgJU2EetgFFTC
	fX+EsB52gK5TwTZsy9v33cSmaRBt6A40fC2gwNpHTKxJTA4xTdr/58QWYbRZiGfx3qVcdh
	1hOdB6EJxgjiDFyz9ya9fiVZ5BvNCgQ=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=G1VHz7NJ;
	spf=pass (imf08.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 0000D169C;
	Mon, 30 Nov 2026 09:20:23 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 432A53F86F;
	Mon, 30 Nov 2026 09:20:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796059226; bh=uxUE0+YMV6AW6Sj21DufVEBnIXZ326JRKxInQ30bTaU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=G1VHz7NJ008+0dPmevPGPnd91acU3HieJpic3qa8hTpu6+sHRQqONxr63x/D2aZeg
	 qTT2c+8waG9KYvfL0ZM906su+TA3AdqkYy8a/bEHaJRgR8WwJdJaeSz5Hs1R+PhBiK
	 l7UkpLonwFhHPnUZES3MtTw4vO6rYniMw3SmNj5I=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Mon, 30 Nov 2026 17:18:40 +0000
Subject: [PATCH v3 07/20] mm/pgtable: define (pgd|p4d|pud)_leaf() for
 folded page tables
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-dummy_ptxp3-v3-7-456081a8ed0e@arm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2651; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=Levykjbl1pmjYa93j9/w/7SGe6DMco/qhh7ou+cpfVI=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDa/4YPVokstbpqKuKsLSrkEEBWkqe3QNvV3oc
 a+SddP/Ww+JAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw2v+AAKCRBt1cPRWsUx
 M9R6C/4wyRJ5yJDuzsRtF70kAwfX5DCEoCeL291ZI833tnZqTRo7nx3pd0Malle9yJ5pNqzKpjw
 SgCzmRlp2GMyVncZqNDlhKpb5yz5yLRV5qjJF3CdHavPfUiolhA3Mt99Q+a3kEMjLcDfYZJcIkX
 rbrxqqe6r8qTXtb6JGmmZZiY1S5majUB2OUPSJ6dBZFPwRmyRZmlUR9MGd36pAHcA3T4sZPr0Nk
 UscomOsx0hKStiPojulXXK7j4eZFsDAO+LydKuQzMVXS8ptClkEx0xNZfllHy9BkvH/ik5p655z
 uM/QuzVMdgmfpAvNSrXpZL7vxMvNiGplroazD0wX2Lt5maqd4wSiFws+RegXs5kIM80WyHbPQSI
 bK1vxCMN/7LGb5JjkK03FznzdwyvV4NMsdzhEtSPKnyonC4Ij4MLcAuyYWd+wwM55KLZjU/+tMX
 tfsK4AbW6oQ8E4v3NfzWgNY0Ed2YNnvzI7Wmh6lySGEhni0wJj+JlJw2SemLy1/6nDlpI=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: A63C3160011
X-Rspam-User:
X-Stat-Signature: xtcj5fc6sa3ca7s3f19g8j1p6yr9uqe3
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796059227-679744
X-HE-Meta: U2FsdGVkX19CT0N430xV+E14H3J63Lohxyh7ARHnLOp9kEyuKKDMDZmQt3EeaESeXUOcY23EL4MRoscy3A50ixRSNebCj5YdWaH9930QZIdJauwCw1TpkB/n6iwDi1+5SuDpOrF2lCmoxlqTfwilmSodTJOvHg/fakPxDMIybzS60yMsFa6KckB5RucUWNE4o2wJsM0CKql+GFFN+fqLxVMxnYjU8OgJ6dStdCRLdbVNAgq2bSFMDW1Gi3831EpboAyYnFLekQmvhe4yM+5vp2RE8YsqH6UtezvHRmq8AHI+AD4Fk3lnPqvJ5MjEuo0mGEOxRPELTRdqf1p0t1QZ7ML4+MH4k8RQFuWBlHhE4Nv0ig5HamT1NgjEH87gbW3bGDWgUTMxYSop17X99CQfjamg7z1rOFboNSwT2ww2qZXbqXL/a49t3cuNfZyJSGGqFlHZ0uO9QL8DpsE0V3o2xqoy0dvjS0nNpl+xvZZ7gnsygrne6v06heQ+2CnXXugUp1qWCcIHCzM0mB4LgokmYg5Hdx9sLrWjDYdsC2S13Mc2RWgBmmz5i9aA8NnriqlY4wJVHXeaUGA0MoxnipjJl9sXQ7561L1XWKBO3C4QKmSOspN2lCQwl01z5Vrd6GB/XCZ9tXtR4c+nYUSsjLiJC/f6ZFXIqhZuB+P5gidJT2uV+FBBxL8Zt1VeEZekZnKH7uknqobn3W6vH0piKETOVQktjX3/BOYdAdNrKsnVvhZa/vSpDml4oNWyRZgFxLIMaPPFc6sKz/sfnxBj+8E15g4Ow1NaH4rpf5OZdsFPapu9bTkSsIvagHqRr4cI4lYe1zK5oIJ7daSsVUHlvAZIwFXt8zwzv42sSg0EjeoLfrwAhkgYFDn/2S8t9j3pX7Gac/dcqC1rnW+P5L0sD4W3zP7RiSCWeu4d1lqHfeGAN5lJj1KU5Ah2mfTbVGx3aRZ0kxfqgTvXvY9aBGvkhvE
 SumMntb2
 kM7gPDAH5z+XWV4rld5X92zDSevYEBRH3g2QnbucjaAS2k0JOL7ZN0Bj1PEjCgRR66lZ9rJNkSUXmzUp/xqpyK7ZUsjABmr4rkSRv5+yJEKItPIYmNhxOPJAvou7JWfFlsk0UawWmDoSPcOKHe/WpYmUmI5sOUuWhmsIRIONIPwXIcBWM7Qpw4eBspY+3XpNKm6k3LNWS03g1mESzWklD8AdOx6PaDqJ56OPEL4j2Ih9snIrVKP955fqXzuqdmvyIPvkrub0u3BhBss1NAAq1KJrc0OSR3BrSKpoigmMY6F/Ij+eY0kokck2GwSNY6rXTAvcMDg738IcelAXwASA3EgvligM+EQ5HqquS/pF7DSX0O5lJh3mu/SiODIUjdRDyNtqMXAIbs8S3SpR4pMXmfeb0qi8MNpfYr994eMHcFdSX8nDOV58XUZmahpEtLH22qjRwFnL+PzrhBzFjrKJ6Wy5sfIB1JFmPD6abUVR2zwcMJclv1v2O4s6jaA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "David Hildenbrand (Arm)" <david@kernel.org>

Define (pgd|p4d|pud)_leaf(), hard-coding it to "false". Note
that it's missed to define pud_leaf() before, allowing architectures to
unknowingly overwrite it.

Still use static inline functions (type checking), and while at it, just
use "bool" as a return value.

Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 include/asm-generic/pgtable-nop4d.h | 3 +++
 include/asm-generic/pgtable-nopmd.h | 3 ++-
 include/asm-generic/pgtable-nopud.h | 3 +++
 3 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/include/asm-generic/pgtable-nop4d.h b/include/asm-generic/pgtable-nop4d.h
index 9a912545a7b92..019c3f074b771 100644
--- a/include/asm-generic/pgtable-nop4d.h
+++ b/include/asm-generic/pgtable-nop4d.h
@@ -22,6 +22,9 @@ static inline int pgd_none(pgd_t pgd)		{ return 0; }
 static inline int pgd_bad(pgd_t pgd)		{ return 0; }
 static inline int pgd_present(pgd_t pgd)	{ return 1; }
 static inline void pgd_clear(pgd_t *pgd)	{ }
+static inline bool pgd_leaf(pgd_t pgd)		{ return false; }
+#define pgd_leaf pgd_leaf
+#define p4d_ERROR(p4d)				(pgd_ERROR((p4d).pgd))
 
 #define pgd_populate(mm, pgd, p4d)		do { } while (0)
 #define pgd_populate_safe(mm, pgd, p4d)		do { } while (0)
diff --git a/include/asm-generic/pgtable-nopmd.h b/include/asm-generic/pgtable-nopmd.h
index be7f6599d24e0..1dd5b165234be 100644
--- a/include/asm-generic/pgtable-nopmd.h
+++ b/include/asm-generic/pgtable-nopmd.h
@@ -31,7 +31,8 @@ static inline int pud_none(pud_t pud)		{ return 0; }
 static inline int pud_bad(pud_t pud)		{ return 0; }
 static inline int pud_present(pud_t pud)	{ return 1; }
 static inline int pud_user(pud_t pud)		{ return 0; }
-static inline int pud_leaf(pud_t pud)		{ return 0; }
+static inline bool pud_leaf(pud_t pud)		{ return false; }
+#define pud_leaf pud_leaf
 static inline void pud_clear(pud_t *pud)	{ }
 
 #define pud_populate(mm, pmd, pte)		do { } while (0)
diff --git a/include/asm-generic/pgtable-nopud.h b/include/asm-generic/pgtable-nopud.h
index 68df1a06b570c..5a2b0a81ae197 100644
--- a/include/asm-generic/pgtable-nopud.h
+++ b/include/asm-generic/pgtable-nopud.h
@@ -29,6 +29,9 @@ static inline int p4d_none(p4d_t p4d)		{ return 0; }
 static inline int p4d_bad(p4d_t p4d)		{ return 0; }
 static inline int p4d_present(p4d_t p4d)	{ return 1; }
 static inline void p4d_clear(p4d_t *p4d)	{ }
+static inline bool p4d_leaf(p4d_t p4d)		{ return false; }
+#define p4d_leaf p4d_leaf
+#define pud_ERROR(pud)				(p4d_ERROR((pud).p4d))
 
 #define p4d_populate(mm, p4d, pud)		do { } while (0)
 #define p4d_populate_safe(mm, p4d, pud)		do { } while (0)

-- 
2.43.0


