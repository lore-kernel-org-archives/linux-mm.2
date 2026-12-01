Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 578ED606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 11:53:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FH+/P5Vw
Received: by kanga.kvack.org (Postfix)
	id 3F1F96B05B1; Tue,  1 Dec 2026 06:53:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3C9C06B05B2; Tue,  1 Dec 2026 06:53:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2E0006B05B3; Tue,  1 Dec 2026 06:53:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A8DC46B05B1
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 06:53:40 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 29F8C1C48F5
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:53:40 +0000 (UTC)
X-FDA: 85495254600.16.806C5D3
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	by imf15.hostedemail.com (Postfix) with ESMTP id 4E95AA0005
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:53:38 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="FH+/P5Vw";
	spf=pass (imf15.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.43 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796126018;
	b=trphwLFlhT+hvBm8W8CEw7CQAsqaNnWyxDoYLV2t2flPyL6S15eC4CpXw97TXlR/GlAToO
	4GXVneD1rUrn2g7CzZdUxzDa69yVIdlyU7NoxlVcHVQTHs3sR5ocnd+FHxX8JxBr0AK3/n
	cmFWk31QqGbHENDszqdvmelJJ8fVyns=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796126018;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=12DNwWtBr+4dQqIYdnBm2VjCqgsAdj2uSvISpF4ym9A=;
	b=bQRt2+ZIxoFnpaZZRL+6Cjm3CjGKkjw9lRm3UuDehkKHZrun1egNII98c+mhqWnvjNtLJK
	F67b8MXb4nzzku5dCxmNufK/xRGKPFFHmmW9Wy2tmscFH4CzC8KYysiuLjISZ01XIQ3KYT
	w8KfRUwpar/S+Lx+eMTwRpH0VdVAO7I=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="FH+/P5Vw";
	spf=pass (imf15.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.43 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a358881793so6213502f8f.0
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 03:53:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796126017; x=1796730817; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=12DNwWtBr+4dQqIYdnBm2VjCqgsAdj2uSvISpF4ym9A=;
        b=FH+/P5VweIqC7QFtkXbho3vvhCCErqKEvxbdiGgQ6/zKh5hzskTAOziRBxdZo5KvKW
         jzG2xA9LtgIjeg6TH1XXGp7RUvIioFyDUX0bZQuQiTEa5yJqjKyIh8pLoPhseJnEn1i5
         xTOuglH+wuSaLCr37zHhqEt7fIlXRozNU911kC0Cp11hiitILJT3FG77MiSpXxpTIY27
         OLQJX490+J0fU7u7HRobDjUxfPRrIlNzcoAGczq3rNOZn/xxCxiDtQm5IRF/fV+fnbda
         w7LPUd6wrDYIGEJosiaQvH1D3bPKnCZUpVshNb5oQlB18cpa8ZOy8Rbs45BaVGXoua6s
         YkLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796126017; x=1796730817;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=12DNwWtBr+4dQqIYdnBm2VjCqgsAdj2uSvISpF4ym9A=;
        b=ZKZqD/Y3vZ5bzjqG2xjRgTKPLxQ3gSnkUEyKQwhBJCC/4tDrkucNT8a1et3EfUdKMt
         OpqOeQ4giQ8tUDV0BjMp7L37iPbhAdspwuhl78LYGOZYXzjl+yG4B9q8KpfyDBv+34Kt
         eUdKJIoPJDztLQEV9MmytQxa7lX1CLRxwCPWn1930qv2TBO3HumC8YlJFFcGUtZSp0mj
         T0q9tcqp2Lktn3BFGqXqyht3DpoMa6gbjlOwtvVCiR8y+SwfdQg0vYeZ6JTLREug6wHA
         0IDiW5wzNdjJ5yuJt4lgQIx7hnlq4AVjrF27cBuhax0Ly789+b97mL6TUVQ1RsOgr9/E
         0mSg==
X-Forwarded-Encrypted: i=1; AL+hErFtTgRqOjqE99WeEuo7cTUvv0FsDwxYyLF0HTet3abO28qUxN5AMSsG+svFY2oQjolRzeqmGSF9hw==@kvack.org
X-Gm-Message-State: APuU4Z/j/r8/GyvE8PBFgxzb7H5b0bsHPpdz/27BGQTDcRbCZm7g38AC
	Fs/KphaclPfhrvVfHOFhUh9zQa+cx5fAdTDKSZzr5HbfqJ89s+OntWbK
X-Gm-Gg: AZFdTZcCB7ykWNu4S+Hp6GOHRxm3vDX1wjHaZkb6TFY+mqxNtWgxm3W81Iago858wxx
	mYTfbUKVvBmDsMV3nUhnizoMMyHuOikMNMPTcHTHSl9o66r6r/HOIyM2zIBi1iXeHJ7i9txHA5/
	oriMv/6N5oWzetqJkqXykJr+WVJAdx17MDliqvK8gGH+1XAFJ30nhZuKpOm93i86rpjzdT36YKz
	oW0h/cu7gEEszQIbBs11ohOGjeTTD9SKcdpfRikjubLOYBRzuSV/wfY9qVc8nx5YDwYrXRqpEnd
	nz/fE2zXYAFh3ZOJKniYgSFb12O/GrsQCYEmNn4zj3Nd/ctUgL04ZpI9mpsNrS0393dmfWvUkBq
	nPd8c5n6/hzxmEPLqa3N4MiswkIzFAkLQs9EtZkXGZrdHnpbwWmiyskuNowJ+bS8/kKAgyWlyaF
	v1A8xTLZ9C8pBMwj1r+SR42dX1qVVGhAslTN3omZ8AT8hVs0nY9ePj2T9PPWBItaAy33cq/LWi4
	PSUXQHFgPhSb3QGfKNfaUw6i9B6Zz4ojWbhcRNIAQqcvbuM+CQZ9QBy7iddMUD2i2EYapEzX8GB
	6bhX5TWQBAPYPmSEadbc1wh2S4n+5Gpvey+iJsTlWWCPVdE1Y5fHuHM5g/gTNscWkJ0=
X-Received: by 2002:a05:6000:184a:b0:48d:fd4d:7fbe with SMTP id ffacd0b85a97d-4abad6a42f2mr80275988f8f.2.1796126016550;
        Tue, 01 Dec 2026 03:53:36 -0800 (PST)
Received: from nobara ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb41f4sm68042085f8f.7.2026.12.01.03.53.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:53:36 -0800 (PST)
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
To: David Hildenbrand <david@kernel.org>,
	Zi Yan <ziy@nvidia.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Zach O'Keefe" <zokeefe@google.com>,
	Hugh Dickins <hughd@google.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: "Liam R. Howlett" <liam@infradead.org>,
	Nico Pache <nico.pache@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Dev Jain <dev.jain@arm.com>,
	Barry Song <baohua@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	Usama Arif <usama.arif@linux.dev>,
	Kiryl Shutsemau <kas@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org,
	Matthew Wilcox <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Rik van Riel <riel@surriel.com>,
	Song Liu <songliubraving@fb.com>,
	linux-fsdevel@vger.kernel.org,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Subject: [PATCH v3 0/3] mm: don't allocate page tables with the folio locked
Date: Tue,  1 Dec 2026 12:53:18 +0100
Message-ID: <20261201115332.88194-1-azpijr@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 4E95AA0005
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Stat-Signature: jpk8kk3hppajpbq6pwqxz5jiggmmhbqd
X-HE-Tag: 1796126018-864000
X-HE-Meta: U2FsdGVkX1/2XEdIxV/DDmHaU37xrQFB0LDRZGNJox8gh6nowPVa7Wl6Fn4N67fYVUD/TNAkrHxk2guxFreMwj4X4jUlv7BUwgSfRGbvtKgKgLeFuyNHJtjq4hJCKum4FMdIHX5ZQPJG0OqvjZUVphNn+pSluz/mNb7OJ800Ui525tWsOqYHUFhCMSX/E6WtAQiJK3s1ENt//u/f4hDqdc0eeAWR9ttT5xmLAdOCQj5ri98e8LClQgtKH2XuN9Jp1Ja8rBzWVAejpadW7AiCluiJ20+M5eyZ6yZF4hD7VgyhFuApI5f7Yy/GZd9GQGMT8V9KEU5JCrzzQOfOzVQACaTdQ+jD6Bg58L3tLJlAwphPY7bViKkjsXvOtJ9G4/r2qGXQrPM+dP+n4ISR6dBDy9fCsEsFjUcmarNi26ALO+wbxk/MX3w5sLT7zLYyYJb35XWOVGF1lFGi6Cm37gk+zNchque/fQN+uP3CrboV6FJRh3krmYzqrJlV838PElTod/kWkxJ4kUoktVW1N5M0sVLPMYFFoL7Kl5iZtIt5BnOKa+58hpbbf39YrbB0ZNk6y4KAJ2HRfuaxadvihFvE562fdv0v++O/Dw5mCOn4ENBbgsR3RjPIgllsDDFu69CytUH3B/YLfb4VY1KVKzJlBf2KWfyJX0QSq1tDHuYMHGHby08s26wrjMCrcrmWNPMJDEcVJ4j9kyUUWQcSqqshTmdPNEk+h4tagNV2aT3/t8mrWsrZjPhFtVjEMdevVRZDFW2sOkrUmTe6LC+pGujPtqMgftwG+Qc8JE6J+BeuqE8ascDyogdwPFz77vMndjN+8rXm/bDFuw4KninAzVRU8mnS4L+/2VuNMF5LICwVg1wXa4UnX5SSoJ9nGYOocaRNiCrpuIc1EuM/13KyBL9oFwmwyO5mwcj0j7WyzsB7z92/bNW87GQ+8s39jXz07qGoRux2xXyX/LZuMv0f5Bs
 67G+tp46
 vdkkPdUEiOb5573wz3SM5khCUQ8ocvtQzI067955fkkXb79i0RmEiBFdkflvHlGq8QS5YnD0q2Xn+oNKm5Acp/iC+qNLulUzOVavUHjkCi4PqnVXY6IQCmEGetMzB4QgNs7dNCXQ189YWoIvTHNGEPjtPhS+2Ixz6uTLHWU0GKfzjun/tGYN6bmKpWOt4qoU8JGFegbMOS19VfvzRVODz+YOCn9NH9dAFGTHjtsNqUGfxjlPR8xl+zwXLYNlVHelFXD9eDHLk7hyNW45tprbKHU689dBofyToo71BOPU9k5cp6IbJnM8yrdXHXvrdxUivC9Ppo//7KldQZ+Vx7QZVdr5jjGm5VZy5xugRH8g1tboa+xfxKdRdTwbG7WOKHKWe7/eDeicCHSFB2WASAf9sBTT3/DJ1ySeVmp6cDa5ISlYgP09i7eavQxFoNTtN3dI8r+JpQqG4ByrvICQPZYqVBNyVkqdh/5bh5v9A91xY6ZPZEXmCYXdhO+ny5lwIGzLd3Zw0mkdA30+LyoaOzjSF8eQe86wCvI02qTwF0aBLIBjx8zMzQZfWL0ZlTeIIfcbaVMEpk2xtrwIesEiYKTHpKLrUHKu9uggDRRr5FB7067IxxvGyYYY2Rz2C7DOtCaKgW+XNBJJkEYH6R8NLuSMcgQwIoQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

David asked for the remaining places that allocate with __GFP_FS while
holding a folio lock [1]. The fault path and khugepaged still allocate
page tables that way.

Patch 1 allocates the deposit table in do_set_pmd() in a NOFS scope.
Patch 2 does the same for the tables set_huge_pmd() allocates.
Patch 3 makes finish_fault() retry the fault instead of allocating when
the page table went away after __do_fault() checked the PMD.

Tested on x86_64 and on ppc64le with the hash MMU in QEMU.

[1] https://lore.kernel.org/66e5f9e3-17d4-4635-8919-c67ed562f9f0@kernel.org

Changes in v3:
- 1/3, 2/3: rename nofs_flags to flags, one-line comments (Lorenzo)
- 3/3: new finish_fault() comment, best-effort note at the
  __do_fault() preallocation, NOPAGE retry in the changelog (Lorenzo)
- shorter changelogs, memcg v1 example only in 1/3 (Lorenzo)
- collect tags

Changes in v2:
- use NOFS in do_set_pmd() and set_huge_pmd() instead of preallocating
  in khugepaged and dropping the allocation from do_set_pmd() (David)
- finish_fault(): return VM_FAULT_NOPAGE after trying do_set_pmd()
  (David)
- drop patch 4
- rebase on mm/core.git for-next

v2: https://lore.kernel.org/20261127091344.113688-1-azpijr@gmail.com
v1: https://lore.kernel.org/20261125100058.15200-1-azpijr@gmail.com

Jose A. Perez de Azpillaga (3):
  mm/memory: allocate the deposit page table with NOFS in do_set_pmd()
  mm/khugepaged: allocate page tables with NOFS in set_huge_pmd()
  mm/memory: don't allocate in finish_fault() with the folio locked

 mm/khugepaged.c | 13 +++++++------
 mm/memory.c     | 19 +++++++++++++++----
 2 files changed, 22 insertions(+), 10 deletions(-)


base-commit: 89b4b2b15b2063e1bf593e609c3c63313b7ff160
-- 
2.56.1


