Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DC469606A683
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 19:45:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hz0lnC8T
Received: by kanga.kvack.org (Postfix)
	id E19856B05C4; Wed, 30 Dec 2026 14:45:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DC3106B05C5; Wed, 30 Dec 2026 14:45:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C63996B05C6; Wed, 30 Dec 2026 14:45:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 9E0306B05C4
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:45:11 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 2A62A40CAC
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:45:11 +0000 (UTC)
X-FDA: 85601678022.19.59A4F74
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id 6B54C40011
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:45:09 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Hz0lnC8T;
	spf=pass (imf17.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798659909;
	b=N2EoPYscRTxZboKMSD9SnJiH+moCRNAlmR3Xp2fIZXm/JjyH7eYJmN7scTliqShJuBfMnM
	CnHsVDEIquXvC5YaScv3/X5y5AJjMAhT35yGdirT5QvdgTyWD+Ku1FV/wuVf/K0Ka9we5M
	qZRW6QysyyJUvJnxekI9CvQ8JRbVDdo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798659909;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CjE1ZUSiYyy2SpT0C0C2E/D8FjjpT1H+CxXk3ncFyYo=;
	b=5u7P5YBzgp6BF8pHUSpX1YeibMZph8dq4AO9RhfHpmCEF+fUkMtoYDOOi3FIzkCZJm3cDQ
	/41mkzoAHpXQRqmyVI2xbn2TxNXliGVAF6JQ/GxS8R+Mf1GE18bgFYV5gKUkXo7C8VTh65
	gtKhn1uwdukxkNkHNb/Hac2zGc1Avxk=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Hz0lnC8T;
	spf=pass (imf17.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0996D619F6;
	Wed, 30 Dec 2026 19:45:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F40711F000DA;
	Wed, 30 Dec 2026 19:45:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659908;
	bh=CjE1ZUSiYyy2SpT0C0C2E/D8FjjpT1H+CxXk3ncFyYo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Hz0lnC8TQKAMuTduFNH4sX7PvtiiTh3LQgnT4boxoKwTm7cnAe8ggvqNPRpN0HxRr
	 JzP/uXQVut3SHiY4ScV99AJWJeEQgNmhyJ0LEXm8tYdFxpDM24YgllTjkOeof2jf0e
	 znfgn/L+wl3ASV0c+Kk+/gXN6b0ww52diirsaI5SUtX5PcK5ok2pGexVt0lVP06+vO
	 A/G4nX3cG2nOx+w5opSYi9GIVc9kfiCjPp2mby0PCf1yl8P6QDn9BOv3z1h516xINb
	 C5k3Y+vA5w8DnQDaCz7Z52m5/wCYruk9n5yx7efBLgkjqXwIHwPS5UClYtOIeI9S5v
	 l58SXoC3zuAbA==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:26 +0200
Subject: [PATCH 12/39] mm/filemap: don't export add_to_page_cache_lru() to
 modules
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-mm-drop-unused-exports-v1-12-2b0dde337b57@kernel.org>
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
X-Stat-Signature: r8ytdzagdryifmzybre1wp8iqfjjw3gq
X-Rspam-User:
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 6B54C40011
X-Rspamd-Server: rspam01
X-HE-Tag: 1798659909-544111
X-HE-Meta: U2FsdGVkX19sHT/BHUuBbrIgwCfi63jcdH4B/+oEIs1pDZBzZ5dfkRT8pyrLS36PGEXuuPXx7sj/HjNzIDwYOXFM5F7JOqGgqjwIm9P3jMukc0JM//rV5bmZbJOZyfrztK3+wR45/KU5oq98nou9p8HxM3WNr9OtCiKtlq1DLybCehoaKeCzSpbJwzOHada8tDQOdityZbt5XUgS98VhG5EN8y412fXIfPS+qq94W8Rd8H3LXDSMNpYugCCLEyb19cDCa5MbqmM/E9BmyKgBCL4hBykTqSUfVs/QUF1l1QuLZOZPEk6aPZyY2J/Fx9N7H9rT53lFoBm6qdkqK1puXCF+cF04g+w/iNOVWBPODAwWlGClao5ait4OmI+FQCVD1FmaGZYQMAQDAHdI96JozQuVrBiZNu/OlsYb+K2xphtMkWjGJFyKaI8ucSRBN9bl/kYePM9ejN/hqdX1Ze9Z/ZTlczeMy7u3J6Nmt2zt6KTrepMjQGjF8xmslY448CjRNL2nmSfSYeL7BDOl9MkZ3sIO23zj9yziqN/OjTLeg79j3eHtYQXKNCisbT07rHYm0Z01EsLGUbmzK1pQE3bV8Y+DjHMcDKQ1j1qAA1QYu7+zNCDmzzTMVOlWh0jDFPt86lhrUQyTsHt2iAAKW5q9m25XAreW8Yyb/QwjtECU+6U9QPHQc2OB9DcPSlqGYyr+qtEl+dafm11/CMrlMkm8nrcxVl9MOe10ia87j8FlQTwS9cDB/jEJJMCAQ7irhtcFBItXYIcaE7LjilPZRYPW1pJyuoUAqJa0vfyxWRom1Y/k5ANNVUAUFP9yL45SIIkpuFLNYwNR6b+jSebD8lzjr+vG0HsRIkEdzQJx/L5J/jmA9of+5aOSE8EeZre0ze9Vmydrc9QEhe5m8tYf6aT5q4J9QgDqGpXCi+8TgzBY0wa4kLhMl74bT1kyKGB3pHwDCSDmdSAwb7LewRNeauT
 e2xyeV9s
 JBASaMOMwBDhz6hWyY7Z7FQeN+U2/pvAEIQwWxnN0RCJsFHB3Pn9piTo6gGRGnSeZurkG6B49wfVsjfRn7wqrseXIit9iU3uhAc8auqw07O7p4gqnsLUN75SBOXAzASwySoANF3hC0Qyrh91LnrQAsyRLJP6jcVjsq9BoDhJc0iOWklJPyOYmgC09Kv3wBXLM+Es4aMuteU6dDYuptPvoKbuS24aaKXjKv/WDPXxNnQ+NNT/H4+hs5a+2FpbsM3C6q+5jSMqrB3UqeNWalsCcOpxkxWaBZfM4/UaKV5IqvoItmt9EKmOiPesi5IkQbViY3g9Ebu8FosG5gu3lnQRoTZStMKsoe9j178ISY3ungRi5U4aH0xYPvF4Xpaxh8PosQm+lCUk9hHJnYR+X1kbtT9i4mHiF5ddy3eDKrss/AoK5i7BZqRLn/YqDqN7Cp62dSlbMJfM8A/oKNMtiE55Hefas3fdDY+nNK0tc7MO2pwNge9YWQzSskzriA1bs07TQa/y0r4hHlSjvzYX/7ug8yWTDPt3hiC8ZCVV6iTDua8Suv5B71Xd1Cq4J8BiPdcZUKd+hkNUXoLGXbMnSJuF/obB9+w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SquashFS was the last modular user of add_to_page_cache_lru(). It switched
to filemap_add_folio() in commit c9e3fb050e9cb ("squashfs: use folios in
squashfs_bio_read_cached()").

The remaining caller is NOMMU ramfs, which is always built in.

Remove EXPORT_SYMBOL(add_to_page_cache_lru).

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/folio-compat.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/mm/folio-compat.c b/mm/folio-compat.c
index 13d4d39e18961..90c4e5681f651 100644
--- a/mm/folio-compat.c
+++ b/mm/folio-compat.c
@@ -54,7 +54,6 @@ int add_to_page_cache_lru(struct page *page, struct address_space *mapping,
 {
 	return filemap_add_folio(mapping, page_folio(page), index, gfp);
 }
-EXPORT_SYMBOL(add_to_page_cache_lru);
 
 noinline
 struct page *pagecache_get_page(struct address_space *mapping, pgoff_t index,

-- 
2.53.0


