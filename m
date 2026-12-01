Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8A0EB60A2601
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 17:08:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=I0yGdOdS
Received: by kanga.kvack.org (Postfix)
	id A37646B0622; Tue,  1 Dec 2026 12:08:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9E8556B0623; Tue,  1 Dec 2026 12:08:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8FDE06B0624; Tue,  1 Dec 2026 12:08:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5DBB26B0622
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:08:53 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id D028680F65
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:08:52 +0000 (UTC)
X-FDA: 85496048904.06.B143701
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf16.hostedemail.com (Postfix) with ESMTP id F337B18000C
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:08:50 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=I0yGdOdS;
	spf=pass (imf16.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796144931;
	b=mhQc+BIigltTETjwBNXsZgHUbsG3ILQkSrLErXHiAnk4Mvoxsrwf7n0M3dHi6rsw0S7w17
	trcIJbwzlvMxTrzF8SIJ5dt+3OJbDfkZqB8b2U0YIX+0rCG+tE3VFLWPREarigYQW6j6Pu
	6wTsg0+fr190DjFu/xQ2qEvPTeFOmKk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796144931;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/agqu0GgUlytCY8Ns/j1PFhbPtJTUXxDKgeihgGRYVc=;
	b=vhqJnxDI2HhuG1iuwdKtxn5t5h4ab5dtnVTiQKwMuBrmJoap1HsDQw0rU+DyfpSmNPvGpN
	3YW0zekJuQfaRopP3WQglwxq541hZ88PybayGIj40qBQOBcg09curVT4DAzVrXnFamh8FL
	0fy27kuXMWvCXNZH5hLnvzSIKjNy7cQ=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=I0yGdOdS;
	spf=pass (imf16.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 3854B1BC0;
	Tue,  1 Dec 2026 09:08:47 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 926EB3F7D8;
	Tue,  1 Dec 2026 09:08:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796144930; bh=CS7S4qyDEY/ym2/jNhqB1KEfzImwEZdl1mbLKXxYkQ8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=I0yGdOdSRNtYt3zSBTl2x80BWKArq+oYYkjctUibkV60dJKfnHSbL3sFiSK7bu750
	 XuqEDcCidpFiZShBrCmV7fPBaYUZiNmH8kzcB1yjjuyT4XcFSwVwSo7cxShnppwMct
	 rNnPROPHFRg5unBQzFT06HVRnSwm3wQeVYGTjtBQ=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Tue, 01 Dec 2026 17:07:15 +0000
Subject: [PATCH v4 13/20] x86/mm: Use pgtable_level enum in
 effective_prot_pXd()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-dummy_ptxp3-v4-13-9dec1da6a49a@arm.com>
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
 linux-openrisc@vger.kernel.org, Muhammad Usama Anjum <usama.anjum@arm.com>, 
 Yeoreum Yun <yeoreum.yun@arm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2640; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=CS7S4qyDEY/ym2/jNhqB1KEfzImwEZdl1mbLKXxYkQ8=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDv7A79ZYuoF7R0KrxXEnMxqK5rwgj0BBwSrgZ
 5OpuFrpCNiJAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw7+wAAKCRBt1cPRWsUx
 M2TODADUeeLbdb8YsKX/gzQd7Y6kbLS7V3e8l7RmxlUgALCGJRnVPRZ0Ybmcdsy/drQX2qafnuS
 PeVNz4CzhxktS1jlfpAVBkPVIbSlV0ltRtI2px40mDb/LqxkNtpjTE6tH4wUUCiAjX6HamU1EHY
 4WGOTZIJt4jxB+CO1wBFXqC7+68I+5VFcwylGYpeIN8qONzOOk6ZqB5k7DDz2Gu/yo+ccOwcs+l
 ibjAWjpS46I40A5/flaAWFTSn5TmBzVwA0ThXbsheYAb5t99Cwu5O5eFzSuWxaipghE4aIWG3V+
 /kjZ+FH59ENHjaOG4W8P+x6xZa16StYJNoXKhpNXUr+W2Gg13lI474Nr/0T3Gws78mS/3rxvl/o
 APejGMgWuCef2sGdjaXHVfMwYei1RJ2oxA44vXBmY+OeNPXWkjwI4Ubp/kcmc7q+akMrY+iY4Wp
 CVrN59sbd1gihktHGWmK4mCCwRh3cm2NzjM7EvRtUo0r45D4Ab6uhDdOozs2vjzJRxq/U=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: F337B18000C
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 9zy1acb833iyxhh5jmpctjz9ebcy8gu3
X-HE-Tag: 1796144930-358364
X-HE-Meta: U2FsdGVkX1++GhzcW3fUK7W5Q7fR0Thruq9MH4bwJUdU3zNpSM//l2l33KVh4NNm8vSdbXHYHsgiRu2KxWgYT91vw56UzXhIiweEV+4/9iHwz5h8IK1epqihjqwW5K3fJkp5mt5broJVnc45MIIOJ8EWSq86iw1rz59ozNOqOgeYtN+Ws9ikSiSLOvLP/W3TDxGZrRlHL70vYlvse9DllkxDV5h3KtgL0nwNv+QLtkjiZYXuylHKP336NGeirGeYwGapUO9i4ikWm37kHMM5mBiYarhxH0hEUkkllMXxHB0xPdRvAPwUeHszi0WWgBgS5MrBqWUaf6LbDDTAuYciitBP+RajCnPMKbR8xmTnduzeyNczdOk/dcqTcPnDC+8RkVoFJhAp7h2z6dwKvnCnkgxf8XC0jo7ihLf1XLqcEpmm8iSwANsyP9/FsinaFlo8yaefWQoNoMs+SW20pe2T4ZWB4y1gYqCjGEvHQMY8hcZoViioqSrSCKmHygPJ0ydDQhTtIRrwP8xgtktE/0UQABMG9PQM914xqQetCrdJfkcNqbE0wxxzTIGf3FjW1nBej8qjXE13c3h/OiuuKwi7OBy/ziYyBmCSEUcjlX2AMDuglmIexB23x38ENT+bP+9oj73twYr6ehZKHyrh+qZ7vKmW3YAeZguJa8WxTO9FDXr9W5zAxZ6wTdVS7Ldq8Ig/O44jlsycyah33hsmrVbbJN4kIJLk6Mpi5Eo1IOt4QBuTCZY4B2hp82mqOgIWcmE2eJEARrphRW1sfsABwvOygEajdNPXdP6qboR5v6fN4MTLJILMURiFUBzrwYUEpOnTuhIsteGd5+Lz1GnaCyYdXyw1AccGHwp9Nwm6zBEvyW0zyBYiXP5hgKXVdD5ESWUEgd9BmOc637miU9bAZfeXfNZMkxjxUymA+ogvFF1Ev6XodQWLo1nd9DvgRrnEniElJlM+1bKvkn3pram8rvF
 RohTrLaV
 oGwSaExyazFFKTJ6nY31duMANj5dWl+8YFmz4Tj5Dj7VwvnigRScfIG5D1WeRWgsKjYE2FtadAFNjRP3Y+uWidRB+YItVuTc9cDIP4buY/T1dUorqMWH/jKUo15yBqpXIFRbcdDgq0dfYht8iNOm1hBAxaIfW5+rqfA9iopcDwRM3oMnUpukGyYK3XzGHM3PxUQm2njDbJI6YAG4FtngC4AIeGCS7QJy3eLS8VcttFs2PzDGfu1WSIw4UWH3nZwZ25s0c7cjGPCPynsrDlfke9us1yf4e8Kp0hD382B1N1J1AwW8siIWqjGCE6qP7A2RrPVQozXqF+RYnsd/vhozJeZb0PGDcANVRjtXm5ldnl+P6PIC6GHXhBOrFyBTA4GTmOTeNqbnuGwQOQrX+UhCPbPK+R+j3mXWUrEVKhTIE9tPNBIaubYo35x8niKF2YpmRH8jH6ma48oAGSsWZfexpXNZ6zR9P3naysXBzqwy+/vXQGL9BYub//eIPSQwJCG66A78fLkSgZhATo6RX0naCPrgXyy9vnGqLcqMLjNFdeQ9tEtNkBKB7VMV3pYjhW+E73y1jFBXuArxyG90=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Instead of using hard-coded integers in effective_prot_pXd(), use the
page-table level enum so that architecture code does not need to know
the numeric value of each page-table level, while also providing type
safety.

This also prepares for using generic MM helpers, mm_first_pgtable_level()
which use symbolic names for page-table levels rather than integers.

There should be no functional change.

Link: [1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c9@kernel.org/
Tested-by: Muhammad Usama Anjum <usama.anjum@arm.com>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Acked-by: Dave Hansen <dave.hansen@linux.intel.com>
Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
---
 arch/x86/mm/dump_pagetables.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/arch/x86/mm/dump_pagetables.c b/arch/x86/mm/dump_pagetables.c
index 2afa7a23340e9..a18a61e732c3d 100644
--- a/arch/x86/mm/dump_pagetables.c
+++ b/arch/x86/mm/dump_pagetables.c
@@ -248,13 +248,13 @@ static void note_wx(struct pg_state *st, unsigned long addr)
 		  (void *)st->start_address);
 }
 
-static void effective_prot(struct ptdump_state *pt_st, int level, u64 val)
+static void effective_prot(struct ptdump_state *pt_st, enum pgtable_level level, u64 val)
 {
 	struct pg_state *st = container_of(pt_st, struct pg_state, ptdump);
 	pgprotval_t prot = val & PTE_FLAGS_MASK;
 	pgprotval_t effective;
 
-	if (level > 0) {
+	if (level > PGTABLE_LEVEL_PGD) {
 		pgprotval_t higher_prot = st->prot_levels[level - 1];
 
 		effective = (higher_prot & prot & (_PAGE_USER | _PAGE_RW)) |
@@ -268,27 +268,27 @@ static void effective_prot(struct ptdump_state *pt_st, int level, u64 val)
 
 static void effective_prot_pte(struct ptdump_state *st, pte_t pte)
 {
-	effective_prot(st, 4, pte_val(pte));
+	effective_prot(st, PGTABLE_LEVEL_PTE, pte_val(pte));
 }
 
 static void effective_prot_pmd(struct ptdump_state *st, pmd_t pmd)
 {
-	effective_prot(st, 3, pmd_val(pmd));
+	effective_prot(st, PGTABLE_LEVEL_PMD, pmd_val(pmd));
 }
 
 static void effective_prot_pud(struct ptdump_state *st, pud_t pud)
 {
-	effective_prot(st, 2, pud_val(pud));
+	effective_prot(st, PGTABLE_LEVEL_PUD, pud_val(pud));
 }
 
 static void effective_prot_p4d(struct ptdump_state *st, p4d_t p4d)
 {
-	effective_prot(st, 1, p4d_val(p4d));
+	effective_prot(st, PGTABLE_LEVEL_P4D, p4d_val(p4d));
 }
 
 static void effective_prot_pgd(struct ptdump_state *st, pgd_t pgd)
 {
-	effective_prot(st, 0, pgd_val(pgd));
+	effective_prot(st, PGTABLE_LEVEL_PGD, pgd_val(pgd));
 }
 
 

-- 
2.43.0


