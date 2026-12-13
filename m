Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 10C2D606A327
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 10:36:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=YVL1tQOs
Received: by kanga.kvack.org (Postfix)
	id 36C8B6B05B3; Sun, 13 Dec 2026 05:36:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2F5C76B05B4; Sun, 13 Dec 2026 05:36:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1E51F6B05B5; Sun, 13 Dec 2026 05:36:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id ECB996B05B3
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 05:36:57 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 2AB12C0D08
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 10:36:54 +0000 (UTC)
X-FDA: 85538606748.05.26A28DA
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	by imf29.hostedemail.com (Postfix) with ESMTP id AF139120005
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 10:36:50 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=YVL1tQOs;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf29.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.216.41 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797158212;
	b=TPVGC8J2HB3F5nn9i1VJUVY+KVOXTsiJ+gv9j7y9PpaXAIFILxyAWKrVSq46tE+qyeeeH9
	4qUvocI/SA8lX0LjktA6jjL3k80furD9UFvQIwtEvb3R5OwSc2TfKAQPmI3SiKlu++bbhI
	raPkAnon1tpYjV9zEwR43+lx8CGJ/cE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797158212;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=zlxXs2zii7UyNgzPbtbpyx43OhUk1e9D+DyppL1FSEk=;
	b=1+lil5eVQPiUhZi+wbTFVzdhvIQJ3c8JRRsEY853Ejr26xbBc9AYmpIXb91hk220RKXGT1
	PURraG/kJ79zWYLEHDWyApqAzKzF9RSmzAiAyjByPsexRw8IGA3h1GOYTgv6JtFb4d66pa
	7QxuMRUTXullhd9JpYBw8LFwcxoLfz4=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=YVL1tQOs;
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf29.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.216.41 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b421e8d111so1483467a91.3
        for <linux-mm@kvack.org>; Sun, 13 Dec 2026 02:36:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797158209; x=1797763009; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zlxXs2zii7UyNgzPbtbpyx43OhUk1e9D+DyppL1FSEk=;
        b=YVL1tQOs4LPYI4B0iplRphVEeckmKfi0lMB71rijKOB/htlu9phZhQQ3wP/TN3fcL1
         s6i0PBiKpz1KQWfPEqzGsmidEiHod1oEnUBf2I1f4JdBVC8QVnKXNhq/LYaJR9aFJnQw
         rPqv9UjHOSzV6VSnIBrOkbWryA8wrOnRqvc4oYAMRI7ZlIbYHYdlouzKIgvOLQZfF86p
         kjZxbDZFB90bngWZ36Q+NTE/gjVlWGIj8AQhBuzCKE2+Im3dqOWzVGur4FWDxF36Rm5a
         mjxkt4rZpyM1+th8NThvBfbMfqv7cJlpE/hBsRqRGYYNc6zJGWCQgCdsN2ER3Kj2Hn/e
         gd+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797158209; x=1797763009;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zlxXs2zii7UyNgzPbtbpyx43OhUk1e9D+DyppL1FSEk=;
        b=vqcVpjRqic3lP/W0ExFy8sFYObRdP6WUSFQ5ZM8za4u/oTPzNY/GV6P+j6WYjNPry7
         vXgBOO2fxHBNKN+U5s2t5aZCdv66ue8XbB8KeTD1LB/4Z6u/P9rsN8LGghsV5aO1guv8
         H7qLK5LXCs8abTpuNEtdq9eFSgPbameOFf8hNRPGm/F++WVj697fwNttBWkI7+9FD7ao
         vV5r6Z8AQVjbFoTzGT0th3LSX3QYk/Mowr03ZJ3sMqG1FSsp6UuHIY2eV+jJDbCwQXgs
         41MQ2lowsz6tAZfxmagJInJKO7lr02YNn7LK6rFj1xKl1dxR1qmN9tF4HuEWu4vQRZxA
         m6mg==
X-Forwarded-Encrypted: i=1; AL+hErHxkq3FhBF/19bhBwjA1+32QVa3Fncec2lJEEI7wvQpu6QQGsqA2FI5ZBpCnei5TnOn9qBjBIoKVQ==@kvack.org
X-Gm-Message-State: AB4q+uEJmpjzw/SSIcDJWWD7xEbsrJvU0PufkDQ20ScTvP5MmUpX/ngY
	mBVQLFV97dpcCzHHscVt/6Fx+0XLMJOE7nDW3jPEPuAGahPDGcEy5pe52bsHh4YVIHg=
X-Gm-Gg: AZFdTZeg1nBiYn7lgFAxCyOfg5LCdZjfMJn8lG/OvT72o3T9q7RtrsDhyRZGgCH1iNf
	ZWxyIuJ4vnQxbwA2QQy4q7lEzRJdD0XZQLBHFZORHyZS7Mv4CTmALg79oc0hVllj69XGpJrRW7V
	3ej+A1yN+IUmqxDDuPGu6CSd+liHLa+pYyvW1lhf65/ICsA7F2vXvJRM2oTUGWFWL/2zK1XUWG0
	a7a7gjsleYBdUNpLJQ9MhpCED6RyJeOqFOXFs1zXFn8ohRwWA75utvdYGqA3F9U80sqRy7kWjcE
	6khMKfZ2AZnV7ViCLHOiJbh17V7p+dd85g8ozKkUBs7hvLHPmHwppykw/+gVIc+v9C/8/lAAGKo
	nyhs50N8z3Y1Lk//o2ZeIRhRsJdpEj0mkYTsUYu/RhFuwAHGfQrEyM6hGuESDc9AcfceisaDFqe
	Z0PGHAeQpaN6dzCNiNAldrvAg6q7WReIxYFCyTzBAxVg3+2xeuLb6/EfF1PsOAK1fGxD9sxzc/p
	fGvP+1Zud87AW/NxR6Js9eHC3U2hU6mfRX/bZG3XJckiv1UUxiDeSv6OS7TcjqW54OfjcvEAw2l
	IKDdufAi//L5P3YQ+Dm5ht/BnfyhTEsFsWNklKwhuarPxqsb6BXvNv4nkeM2X+bzMRH25fgO
X-Received: by 2002:a17:90b:5303:b0:3b4:1ada:3c89 with SMTP id 98e67ed59e1d1-3b8ea01c434mr2314389a91.43.1797158209253;
        Sun, 13 Dec 2026 02:36:49 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.103])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05aa35sm11371967a91.8.2026.12.13.02.36.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:36:48 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>
Cc: Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	Harry Yoo <harry@kernel.org>,
	Alexander Potapenko <glider@google.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Muchun Song <songmuchun@bytedance.com>,
	muchun.song@linux.dev
Subject: [PATCH] mm/page_ext: skip kmemleak tracking for early sections
Date: Sun, 13 Dec 2026 18:36:41 +0800
Message-ID: <20261213103641.857677-1-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: AF139120005
X-Stat-Signature: q5izwdsbydaeyeo4x4bbca1g4d7wtsqp
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797158210-106257
X-HE-Meta: U2FsdGVkX1/rmNllb2u4ezbWol/kNBjb3t8rxQKeUSVHiH2zL9KOc3t8/w5foqxeuJlvx+UK0vnaBM0bbQmed9aoxRsIV3dhSwv9N+ornw5GP8Et/cSB+ujsENdwuy7ylRcTj5K6C+3i56KEvFwF6Zp7z0tCX3nw/gBvJVynqRVtdCf2j1hUSiv5914bSv+COuJm3PKHjBJO8DXQlvuVz/BcxyEwWJxSGwCv0QsA/kCjpw7wQzGLpNVytHOGyq43a1ukdEqpDVvoHCui1JoKDKpOZaSntYsGz9ZVRpkcHtzraFplL2Qc4ijnJjbdUhqwNW6Kb0qlWeKnZKaqY81HiIvUWISu5QF9OOeP9xITkxsMsQ7UT6+2bpJz1nJYlKQ9gum0pLjlrVI3QwqxD+M8DXSulKa1R5ekXnlv1HrM2n1MOv+ACmnn7pGh7jxdKrzA1RVqcyK5sXeq21hSsw9XCBTDnWggAzFGssI3WHyJfvR9dLrBUMniiHO0qat8sht41QpRSniFjm/jC0mpD+PuTZ2C15lbt8kJGy4AhzuSqbnzyRBMhpQyYo1kLSFejGlDRkPmdQM21yGEDjdu8Uf7P6PmcPEA4RsphPwvL2O7XEgfNitWQ5P4HOXM6QYZolLJYea9YGywQW8hDEMDFwWIiZFjQw6Ogf6EgL8q1i0Vj4y9zW9aRelqa13ygKWz5hq9WUqDuD9BUEZiKk7QBmavUHAWbMCBWPiMxpLAdPOK1B7al2CRuKmpBmS7cUHdjc3D6M1uGpDpwXDr+Ca1hSBJJZ4WE1oanrGWiZPAs1fyBDnEPQsrmq3kNG6fkQNuWUWbxDwxZkOWCKeBZn6WRpZkh1T2/wr6QxXnNjy0B5aylb1NlGtJnzSIm17JInlzFKSh0BpnbrseKzLgY7ProQGeWySXd+v/SWM7faqY8qQeAnxSjdHxC0OZI/TpFtOI1wMm+aUi7SHnjU5hMqFNC4Q
 SKiyjGC8
 Ju2D5YobV096ClCnafa8dgpyjguPRTA8Du1njujV2lHHjC8PcR88Wvm4/7bWW6tuMMWdVVNoUChS8QH5cDwX4MopLfTnoItc0fmQO5yjFbjhJEBkKbB5ZiIk3CGl15T6BIV29TzgGtUFyHJBJcjZzD6RlqHpC1CS+HiQzCuZM4qqyU3vki4SyuFPU2DH4vnFEpT+0+rDmIsrdZ5pfbOfIQeIPHMaExMLyMN/NSTQ/a4ggdXYvb/lhhEnDEQELVZlE2UfsaeqrxtovfWVrtkKR241wgn89/QxQofNlufpHsBIplz0XGgXE2kN25jN7M31WTsxPXgAKKkRYCFh+pdmJJs2/AU36LbOI530vqUx0d+G335+RNCavG0MEPb0Et5gz4dCIUXF+r+izyis/3dCZhmWI83PKq6p+JJCvZ8TqRWzJg8yuvfLp+OQJSVhEXM3CXURtoySb8xWS7nP1pbXXFi9kOU3n1xFLwy+ABobIrIKoL94Kwm65vkQz8e+/XkIpjuCoqBtnlAe1ZW8R1C+oswjhnVKP0buzygVKTa82q7uGrke5mgoaB0QxLBvHIimuBGDNOMquY9h5XK8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Boot-time SPARSEMEM page extensions are allocated from memblock before
kmemleak_init().  memblock_alloc_try_nid() with MEMBLOCK_ALLOC_ACCESSIBLE
registers each allocation with kmemleak, taking one entry from the static
mem_pool (16000 entries by default).  One allocation is made per memory
section, so a machine with about 2 TiB of RAM exhausts the pool and
disables kmemleak permanently.

Allocate these sections with MEMBLOCK_ALLOC_NOLEAKTRACE, matching
memmap_alloc() in mm/mm_init.c, and drop the now unnecessary
kmemleak_free_part_phys() from free_page_ext().  kmemleak_not_leak() is
only needed for vmalloc-backed sections, because section->page_ext
stores an offset pointer that kmemleak cannot associate with the
allocation.

Fixes: e662086a66a1 ("mm/page_ext: allocate page extensions early for SPARSEMEM")
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
 mm/page_ext.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/mm/page_ext.c b/mm/page_ext.c
index 985595bdf4200..7dfc33205a62f 100644
--- a/mm/page_ext.c
+++ b/mm/page_ext.c
@@ -232,7 +232,7 @@ static __ref void *alloc_page_ext(size_t size, int nid)
 
 	if (!slab_is_available()) {
 		addr = memblock_alloc_try_nid(size, PAGE_SIZE, __pa(MAX_DMA_ADDRESS),
-					      MEMBLOCK_ALLOC_ACCESSIBLE, nid);
+					      MEMBLOCK_ALLOC_NOLEAKTRACE, nid);
 		if (addr)
 			memmap_boot_pages_add(DIV_ROUND_UP(size, PAGE_SIZE));
 		return addr;
@@ -258,18 +258,20 @@ static int __meminit init_section_page_ext(unsigned long pfn, int nid)
 
 	table_size = PAGE_ALIGN(page_ext_size * PAGES_PER_SECTION);
 	base = alloc_page_ext(table_size, nid);
+	if (!base) {
+		pr_err("page ext allocation failure\n");
+		return -ENOMEM;
+	}
 
 	/*
 	 * The value stored in section->page_ext is (base - pfn)
 	 * and it does not point to the memory block allocated above,
-	 * causing kmemleak false positives.
+	 * causing kmemleak false positives.  Boot-time allocations are
+	 * not tracked by kmemleak, so only the vmalloc-backed sections
+	 * need this.
 	 */
-	kmemleak_not_leak(base);
-
-	if (!base) {
-		pr_err("page ext allocation failure\n");
-		return -ENOMEM;
-	}
+	if (is_vmalloc_addr(base))
+		kmemleak_not_leak(base);
 
 	/*
 	 * The passed "pfn" may not be aligned to SECTION.  For the calculation
@@ -294,7 +296,6 @@ static void free_page_ext(void *addr)
 
 	VM_WARN_ON_ONCE(!PageReserved(virt_to_page(addr)));
 	memmap_boot_pages_add(-nr_pages);
-	kmemleak_free_part_phys(__pa(addr), table_size);
 	free_reserved_area(addr, addr + table_size, -1, NULL);
 }
 

base-commit: 91c799b464eac06d46db68f7c03fa1d05ee49e72
-- 
2.54.0


