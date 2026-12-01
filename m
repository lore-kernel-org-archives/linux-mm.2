Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DADEA606A333
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 17:08:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=oucjcoLF
Received: by kanga.kvack.org (Postfix)
	id 26E086B00EF; Tue,  1 Dec 2026 12:08:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 21F4B6B0642; Tue,  1 Dec 2026 12:08:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0E6BF6B061F; Tue,  1 Dec 2026 12:08:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D5A9D6B0658
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:08:12 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 587ED140F6B
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:08:12 +0000 (UTC)
X-FDA: 85496047224.26.2E7512A
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf20.hostedemail.com (Postfix) with ESMTP id 69CC01C0013
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:08:10 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=oucjcoLF;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf20.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796144890;
	b=KO1mADWbhEkQlG90/Bj/fMG+THJ0pPAWVJa+FryGC03ucgIjAtf6ZsBvV4LnPNyqTQd3Vg
	WK5P4RYBkcOqVAvuU6VGJUh8igz2aWJxDK5FbKUOOUOvLddEhBGcqYEMs/VOguw3gzfoKw
	OpzfLMtifLFtINlN14LfR0yvbTat4sg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796144890;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=58JGN75X9d5/tbJqgSjueP1A0blVW99RkrVmcWKvObI=;
	b=k2nkfRPBUT1fje4Xk3pLyImJaliHiXVKQHubl2ARJH+PDNdP2ZZwwmeCuhpjuv4DiIkFwa
	B4GlSC9LM+D2qXnfTT62keLegOaSTXN5gHueUrAmC824UT3Ur2fwl+xGkYixX6mVRNYrhN
	ausYmEcATNuFjpjfhcy1p3J7h0d6NsI=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=oucjcoLF;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf20.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C25CF1570;
	Tue,  1 Dec 2026 09:08:06 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 453D83F7D8;
	Tue,  1 Dec 2026 09:08:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796144889; bh=tAXVa9jSWvhf/R6u2WWvtSTtyNDe5OybMZCKb9rEI2A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=oucjcoLFdqUgM3s8oioWqtX6XzDwAiuBeReWl+oKnxWbUBfRZvoiZOyegS0bLvT28
	 7IJ3GX/tvaD3FMOSP0PBElV4uatfgAThuwBlw89omGtFMHh00HA+08Hf6rnfMu0RJF
	 zTG6SOk/v3uw/BxDHnAbiKKYVOdLQbEKIZxyaqlE=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Tue, 01 Dec 2026 17:07:09 +0000
Subject: [PATCH v4 07/20] mm/pgtable: define (pgd|p4d|pud)_leaf() for
 folded page tables
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-dummy_ptxp3-v4-7-9dec1da6a49a@arm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2701; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=9BapTUMq2Oy/MRKVLr33dRm8i4ryW2jQRo1L2y2NqYQ=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDv69msqy+tqLpBv5AjeA39Qpc9ZeQr1TwlQIl
 oxmzzdrfwKJAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw7+vQAKCRBt1cPRWsUx
 MylKDACIa/HQtITUHsUCMrugXDCxhx1ejOLLw5zBo8hAkssupLhCgjSCbW82T9NkqzIpp+BLJy4
 eSH7nhYZ2jIBM/Zfd/UZBNNIXfLchLNFkYdrpUoCUpk2QS2A9xDvvsiCm+OMYYTRoMi9IXCUzH8
 yCcSgK31p0I/bYQhBryO3E+Prr49UFvbn4S6sgmjN7iFyxE25niRE+MPwZx7lpi48bEZSi1+WxA
 HrN/As5LRS3bzsSCoqgm/z3YqcbhXCOXL4+xoYE6OxVb3oN/ootDxc2qLkZpVrXt4g8G0a5/2YZ
 2qkmfVX899/5SLkFwsvkbCtr0YPjTBcbzvIq0CacMHgALkyBtWWgXc7HEFFbJsV2OWNeO6BWily
 eE03n+V5ewS/sk+Dkx749YoeD85mO0BoetHxetiqzd7IY0/C7d4MuImNsNTrc9ZO3/CM+1pQGG/
 Z55fNL4pjfXlMq1S6Hh16rdg3fJcwkh7/fxsEIijg3gjpDRYXPJOnChz8RqEJy7Lc5qMI=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-Rspamd-Queue-Id: 69CC01C0013
X-Stat-Signature: pr9rn1qmb164dkf14arwpszpmh61wrpd
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796144890-213588
X-HE-Meta: U2FsdGVkX1/7Hj1I6f9CPj195nb6YIFX5hfy57BhDYKtS6mz0xjWqlEUXJyZ9ddBj1Xm/8Jph/lEh7XaRr32ixqyzxT4N/AZ/F7Z3oQv6k7cQzrHVIfkkbjtYB0coiy3DDM0fxQ7t4NYbUJ6OM4D08vYzHkdS1VnW5pL8Vxpk90Uj8DfXwTZ1Xpn4dpiKCR3VZr52Lmm36Zsvh/0lavNuxhKYb3T6xLlfa6yrUG+QzxqSwOm07CWLUNnZCYufANzr/Kn9sOMxXzDd1VRuS05Skhbnzs9Xru2ymVooXWGP09FMJv47dRbNE/2o0qFZvndI/vKSIwxxGaoVcGMakU0PDyIJR7tZdBmzdIOgvZM6bEFdhyPY/qdtNTEuSkeNJcnf1IXUO1Q2LZYFI55DPeafroHn9PyaAt7s/hVYON1WGBLsqg4vNQLe9U6BMU6C50mpOwjznDJwOsDqKEZvpq42WIP1f3u5c/uLG4eTeqyfsu1JvOPBVqqFUDIv7ei0VN41AiVA6UkpVs+RVMTpPag03Brd0Z2w2kQJoKuVtYIvjzwM+L7p9lgJ5TMIYYQPaYfj/fQ6FeZI3A6lJgdtt14K7tNoPkNebCh3oEFGl7vinO6QpFMo5YfpnZgWFwlJEVYgbVygMQOZeZkicUQZ7Ejv6vL5JGDql9j2JAIgyl5Grh4xwaq46wgeUVV5bfTUDZ/hfdxqFGbKyKCXS34inS1/DN8o2vcfY0SxqBqKPJ5/gE6DWNM+UDlyl6YjLUjK6IcB7U6D/NhSAlTQa/72I76JuslN1jKpm2hRKoE196bgO7YJsts/s+f+0FGHEl2jBiSHN8dYr8EvZRlozJxN0YvVAQuFzkHNddcvDYf3QG2TfSx1vvXUgrIjwhZ7E6FLI2Vgs6FqRrXqC/72L7FL5nuuRG4UojBpeZRmU4yoeqgmk/GvKR7e1iOFUKcu848jePOw894j8Iamu3xU8kT0ci
 4QfGpgyx
 urEMzERndeU6ZxWcCtC/wY6lVviF0fj5xaMvThoOqqnzd75FmqGJVlbfYXGWbCdeYkENayYBShAXB9tXELdLIEd4Id5L10bJqGlnOlY/IHnEQPQ+3IhqMwltDL8EqbTqW1OhlGQoi3VfvbT3uj3gU5VTnVVRGXOg1MVOIi406G82l9+Z4w4SUXwEf4OYWtoU3nyGy+Nd2be4IlAHoTXb/OSqwIeUaSEJ6fkKD/q6DUTSsZE/XQgWGdDDp8fLQbZrXaPDAlbsrpLuSA4gbYHuV9H+WKlXF6evSd5QdtVCIumqF/DBt53dUmHAtULW2S/T6f+P11R61TJ5lA/R5pTIkbTZZHBaTWkcb0S6+HAyfdBItz+6alwSQsN0wheOdT1prl8XmGVjRJ7rQr4Kd/F5AUuUyGYRJFXn9nGLSDRqvaM42LvUR5v8v/DAVZF/pLxq1BXXhoN1C36kIlUnhZQUltZdQxha8P/bQc4HzYcTwtJqBC/h2+xopXr9x8L55Uy/kFtlaH9v8yE/9pXvLxdQ0PjXayA8ulzBThVjOeyf6LRK26i0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "David Hildenbrand (Arm)" <david@kernel.org>

Define (pgd|p4d|pud)_leaf(), hard-coding it to "false". Note
that the "#define pud_leaf pud_leaf" was missing before, allowing
architectures to unknowingly overwrite it.

Still use static inline functions (type checking), and while at it, just
use "bool" as a return value.

Link: [1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c9@kernel.org/
Tested-by: Muhammad Usama Anjum <usama.anjum@arm.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 include/asm-generic/pgtable-nop4d.h | 2 ++
 include/asm-generic/pgtable-nopmd.h | 3 ++-
 include/asm-generic/pgtable-nopud.h | 2 ++
 3 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/include/asm-generic/pgtable-nop4d.h b/include/asm-generic/pgtable-nop4d.h
index 9a912545a7b92..2613d56a63cf3 100644
--- a/include/asm-generic/pgtable-nop4d.h
+++ b/include/asm-generic/pgtable-nop4d.h
@@ -22,6 +22,8 @@ static inline int pgd_none(pgd_t pgd)		{ return 0; }
 static inline int pgd_bad(pgd_t pgd)		{ return 0; }
 static inline int pgd_present(pgd_t pgd)	{ return 1; }
 static inline void pgd_clear(pgd_t *pgd)	{ }
+static inline bool pgd_leaf(pgd_t pgd)		{ return false; }
+#define pgd_leaf pgd_leaf
 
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
index 68df1a06b570c..9e63e4c96f720 100644
--- a/include/asm-generic/pgtable-nopud.h
+++ b/include/asm-generic/pgtable-nopud.h
@@ -29,6 +29,8 @@ static inline int p4d_none(p4d_t p4d)		{ return 0; }
 static inline int p4d_bad(p4d_t p4d)		{ return 0; }
 static inline int p4d_present(p4d_t p4d)	{ return 1; }
 static inline void p4d_clear(p4d_t *p4d)	{ }
+static inline bool p4d_leaf(p4d_t p4d)		{ return false; }
+#define p4d_leaf p4d_leaf
 
 #define p4d_populate(mm, p4d, pud)		do { } while (0)
 #define p4d_populate_safe(mm, p4d, pud)		do { } while (0)

-- 
2.43.0


