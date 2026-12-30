Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 60007606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 19:48:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DsvR+mYf
Received: by kanga.kvack.org (Postfix)
	id 762A06B05F2; Wed, 30 Dec 2026 14:48:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6EC446B05F3; Wed, 30 Dec 2026 14:48:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 58E7E6B05F4; Wed, 30 Dec 2026 14:48:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 327FC6B05F2
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:48:29 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id BEF51A0C10
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:48:28 +0000 (UTC)
X-FDA: 85601686296.06.D9470CF
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 2046A80009
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:48:26 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DsvR+mYf;
	spf=pass (imf30.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798660107;
	b=A8QfFbOSt/eRPI9W84m8L+yWPFjLdODZBcMcwXsNhBrO8CRGlxPPL/x2TfKw80UZiS51sv
	/ib+YA14wPjzSFshTO2xYjpP8OQNa2Bh4jKBxDOt8mGctadHCbT8Y5OmLopDlaQSbjr3Hu
	QRgSIGwpcDi2Q5yLOvXdUfi0046ENpk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798660107;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=H4Db8Ng9wNuU4mw9luIv6wHsb9kMK2YCnu/LOw0fiWE=;
	b=zuugtLXleV9bUFdnpQe5oGaMp82EBLjVjDKhrGZkYwNvXotBGoNzA27FT7ErPCxMYQR0AY
	fxbAxkp/5ebqbDvl4UQU+FAUXc4oZK2d174zbXR1VtvHRA05IqR53idzzmFzxeGCrZzNFh
	5syaX8ZpFB61PiCqUoZgzpNUL0IsOYU=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DsvR+mYf;
	spf=pass (imf30.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 75EA241102;
	Wed, 30 Dec 2026 19:48:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 972891F000DC;
	Wed, 30 Dec 2026 19:48:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660106;
	bh=H4Db8Ng9wNuU4mw9luIv6wHsb9kMK2YCnu/LOw0fiWE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=DsvR+mYfKoZutEGen8ayZRU/V/MBa1+JMMD9bACfaj80E3POpVXh8I8iMKg2mzFmv
	 qwtN8rM16wv+A85F8M21BdaI3U0LlvGH61GQuE4FJWe/sVvMOVNS9xK5Hrd+KuMdw6
	 qmCCPkM9XamU6yKTdyKJHW18CjYQnXFa1mxTj4EXAKVtNIP/2Rk5PZ2js0jZP/GavZ
	 enGZI/oopeDt5yw6/GUuJj5qe93KAS2RsNBNbw/3X6Qu5jDSzD4eMVrO5FgHgaV7L9
	 e2YrfqrcRwuzm/+6fFOWPYUaub5PKjUri2Sh1ewDKLBZBoT4WruR7BbUuEngeadmkC
	 jbwVrfLdbTdJw==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:50 +0200
Subject: [PATCH 36/39] mm/vma: move mmap_action_complete() to the VMA
 header
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-mm-drop-unused-exports-v1-36-2b0dde337b57@kernel.org>
References: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
In-Reply-To: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
To: Alexander Potapenko <glider@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Harry Yoo <harry@kernel.org>, Hugh Dickins <hughd@google.com>, 
 Jan Kara <jack@suse.cz>, Johannes Weiner <hannes@cmpxchg.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Michal Hocko <mhocko@kernel.org>, Oscar Salvador <osalvador@suse.de>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Vlastimil Babka <vbabka@kernel.org>
Cc: Alistair Popple <apopple@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, 
 Dmitry Vyukov <dvyukov@google.com>, Hao Li <hao.li@linux.dev>, 
 John Hubbard <jhubbard@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Marco Elver <elver@google.com>, 
 Matthew Brost <matthew.brost@intel.com>, Mike Rapoport <rppt@kernel.org>, 
 Muchun Song <muchun.song@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Rakie Kim <rakie.kim@sk.com>, Suren Baghdasaryan <surenb@google.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, 
 Christoph Hellwig <hch@lst.de>, cgroups@vger.kernel.org, 
 kasan-dev@googlegroups.com, linux-cxl@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
X-Mailer: b4 0.16.1-dev
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 2046A80009
X-Stat-Signature: o8x756be74koxbtk7s5i7ohjifnyf6f6
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798660106-50343
X-HE-Meta: U2FsdGVkX1/jlYSyeXYlPrI1z0aQEoqcezWMSykiCv3NkmOWLdUBUVCZGbL98vxfy5oqqu3fT5bZyIKszzoNBwJVSdi3kqfqgVpqM935AI4u7RpA43dKYTDfdEcUcSOnPLXsIIL2/x/nAEVZAbnNvWS74LzhClHEcRB2tFHbeAJ6jBQ8yfpFkucsefLAbFe30znclwnDXEEuAERUhk5qZ1Pizar1t79ssX1RwnyjbdYeYRDWCW9MhA1ALGkH9AWvlwx78ohrNu2wrj7cIXTg5075WoEjUNnbCk8hFxaz+bKhR7BgfWXGYYOAhjYIeYqkPhJLJyzcq8IeD6qHbYxH9/TMGSJuJpUKVTQpmNaDF/9pbYIYFukDsISF0al3HGNtHpExWBQ5w5Pk7AMD9OBjK78x0liCKixA54qwZXTqiuUti4GriQoo4xPZVXKVa6ZhBzMbjZrxqiemWwhYB72vYksAVG7QcUx9n9i1YazQp3SsToF//lQ2iP5OuV7BD7G62hNFoG0kpm+ohsuEH4Wxg2B2Z5qbWS9w08fHaADYJ2Fvh40vJ5Wc/zelVK6t8GJdDjpNy2u3rvO6JSg+IxKN20CmoFNR1IJcy1EyoWiLuSnblauoj4y8ki3ERFOGbZSNtzYO1JtRapZXvSru7WOR6pTG0jB613oAqdovL12Lxmx65UoZq+claIlIwmvXMvEYdg84fQXVd2qaus06Tc21/i0ptQZT1yC/Hb1JZxQbtk5QP4QXEq5IMUEvzYtN0K5jHKfalOTqMP0SudkwpZgeufbauKwKEmk4Ixgxd5Pbvdxkzj8aMnh26fkyWkMXKPVJ8+7nNYQFeqmulo407VfbCXcNOu9E4fh1P3THgY9waeUf6YtpNCrpWysGLzfS91tTHWJ6KzOX86fmUs0y8HGLInM5mc0ybO25Tv4ZuweymtgwUf6Rj0cudz9uTtDzPVbx7Ji2kyPtA8vwYpzwbrR
 4BNnvAD3
 bsXm23guhEMqomPg7H0UjHEpoJVE52aXq6C4WvHSQZwcUhYRpNBYLI2TZf+Z789KLNJC3CFnASBFoaB8t1tOFSaTtuK8tgIzSU0z/UaEgEi1YjFeAby/lovu8BNHQ0n59zX3eg8iab8QIh/VzwEjMHLPH5eeMyw+JzYjEulocZW43KBoiYeK3Tu8usVs1S8UM6T6Bqe+i+Bc4soxjj3LRXBYi4AqOjhs9JxcxuI/au5WmUGW1uo8p7imFxCr1AQd7sW50zR22v36DRrpeCmMAfMUHevXRwxwDx0OeCXIGMQ0Hj9lEYMXxFf1lrCL+M3Fd89gT7ZQGVt2rk+Wd0Jx6gZCLDRGqOhKRhltiFyx4WHX0K1p0cWT8wBFU12PsWrY05slyjFyckxIv2HVlF9Dzuc1N69q+n8AMD5ge103dAHFYmFMh34oBDjYu7jRtbSPwTQcadResQM2wzLzwWeu78pZfaTJv9JDdq1YFDuCEd4pjewZfQtCx2R45uv2VVIrRb+g3ETbBNxvtP1JX5NMrU+ia769fjiczkOVIqRvcz4I9SupC9iTYJ1EX+fGAu9GT71yhLM5vGRyIgnYWuFi1gXsK5w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Only mm/util.c and mm/vma.c use mmap_action_complete(). Move its
prototype to mm/vma.h, which both already see. Keep it available for
both MMU and NOMMU builds.

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 include/linux/mm.h | 2 --
 mm/vma.h           | 3 +++
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/include/linux/mm.h b/include/linux/mm.h
index f5c95195de03e..2ee8f4b6ed2fb 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -4923,8 +4923,6 @@ void mmap_action_map_discontig_kernel_pages(struct vm_area_desc *desc,
 }
 
 int mmap_action_prepare(struct vm_area_desc *desc);
-int mmap_action_complete(struct vm_area_struct *vma,
-			 struct mmap_action *action, bool is_compat);
 
 static inline void
 discontig_kernel_map_abort(struct discontig_kernel_page_state *state)
diff --git a/mm/vma.h b/mm/vma.h
index f6168ad29490d..2ae1478db3110 100644
--- a/mm/vma.h
+++ b/mm/vma.h
@@ -817,6 +817,9 @@ struct vm_area_struct *vm_area_alloc(struct mm_struct *mm);
 struct vm_area_struct *vm_area_dup(struct vm_area_struct *orig);
 void vm_area_free(struct vm_area_struct *vma);
 
+int mmap_action_complete(struct vm_area_struct *vma,
+			 struct mmap_action *action, bool is_compat);
+
 #ifdef CONFIG_MMU
 int mmap_prepare_validate(const struct vm_area_desc *orig_desc,
 			  const struct vm_area_desc *desc);

-- 
2.53.0


