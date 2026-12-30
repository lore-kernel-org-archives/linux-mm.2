Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 20C8C606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 19:45:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XVsRu26u
Received: by kanga.kvack.org (Postfix)
	id 33D7F6B05C2; Wed, 30 Dec 2026 14:45:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2EDC56B05C3; Wed, 30 Dec 2026 14:45:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1DC226B05C4; Wed, 30 Dec 2026 14:45:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E932F6B05C2
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:45:06 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 6B5E6160BCD
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:44:38 +0000 (UTC)
X-FDA: 85601676636.23.6DC46A7
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id AC296A0003
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:44:36 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XVsRu26u;
	spf=pass (imf25.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798659876;
	b=m+EczG3lW61+XNzW5e8utvuNaTGVITIAyqf86e57Cm8FZ9ciIBZH7w6R3O1IKDmOWDmckc
	S2i/ZUOcQ+cxdWOSvoS53c6IgvRR9qpRlu/gqYq1BUwLRvwwc9GYKFZbhtOzHfiAZm5Kxm
	c9fBw2ywb/Lo6xgqCWoF0wMj0abKd1w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798659876;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dP44tfohm5nBB27UpOApH6xV2SjkCgpJVV8GkcNkqcs=;
	b=ZHR04sXxsGUMPppACtDqLnYoMuPqaqeNDWA42EnK06yXd1wclImvgbfn2hfCOjA4dl7Muv
	uWFlNEbrV4a1O17dZW2AMeo2WENn3zg6GwStOu8uEK+k87wnWTgW2k1wg7XyPicGOC2QZ1
	1H2yH6XEb51HHuuawruBuhUfDhNbkgU=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XVsRu26u;
	spf=pass (imf25.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E30D641937;
	Wed, 30 Dec 2026 19:44:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 109571F000DB;
	Wed, 30 Dec 2026 19:44:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659875;
	bh=dP44tfohm5nBB27UpOApH6xV2SjkCgpJVV8GkcNkqcs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=XVsRu26uegeAljgLa6A6VKZ8ZeMeEDDBSjmPuese83JbJeG6RNIZvubaXpc6F5lyO
	 KLdIbQeImSjbGMmHawahuIw2plCur54ooyRv8aA6IHSSGlsHV98gQ647Vs5EDKdDfE
	 gQjGIMghivl6HFJm79p3valwbvaC+ZeO3C1EYV9ZH8p30/UICXXY4QYJrXQcDrj1lV
	 h6PFisq+YaKpUm++RiQBIAXGKDVWZuamrDwGnBR2KZeboLN1hz7I2yOu19KtJaT5fD
	 IjVmBao4Pd6/3CikTwYcTtrDdNTeuF8RpII+/LPl7dBk25r2MBqNCtHz4kNIArTCGh
	 riIYA5FqDOvFw==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:22 +0200
Subject: [PATCH 08/39] slab: don't export kmem_buckets_create() to modules
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-mm-drop-unused-exports-v1-8-2b0dde337b57@kernel.org>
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
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: AC296A0003
X-Rspam-User:
X-Stat-Signature: u5i4heumaec7i8758u351y8acba8ia14
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798659876-373899
X-HE-Meta: U2FsdGVkX19+QDkDB3Y8hYzGpmaqT79V4AHT2AOghT9uVoqJFIIvTJXeEFywjaNFUnEUCfh0wV9Jm/lXNSKo6wb+KgJIEnQ9eRNV0yOc+c4jnfjPJrC9YOfwAr+kuRZyJ4XHLn5ubanUQtHy/j3+/GPIyEUn8n5/yd5T1OgsZaat4JevB6H8q6xn/3vdxCSjAsTJ73VcOs9w3j3rfLWW984ho/I3VDvwlcgo0E7NzBPj3Vopst253oAjARD66xHw2X7IDiLgGxK+pMxUWzvsCIR7OOlaofGgsx3GNBWWd3VI4n3mW2pyy4/jnoWTfDl8YYwSSZphyL0XkZ7PhIMCKvnvKnfV2toARTeTv22EXlp5rov+lGeMvf/QGPaeHIUoFobQuWnrFSY9dl3rHBeE8iApL+Q5zpdn+AM/Q4keNltsJhnsguhIYUc1qhuzZ8VU89a5exc5U74mED9bbddXuAA+W1+1NoykPZpUtiv6e4oztt+JujanPy+l7TyJbXvOMzkZLCWcgZB+D50UFjKaMaATx9whT4Hye+CepFvYxuowJzOVyY8VaTX2JuG0IVQXzAecxKDQJ4A4MrEZ6R09+wU85VXwaAkAtPB8ZR/KgIKKmhps8Wxg2wcjuzY5+6P70QXnkFk+usBNumRY9KseIx5ZK0XU5GZk49zzbbMIKV7QJr5k5iSBB7sgx69C1TuxYhLvY7IsYZqNQ53cDJsFWdamlmWzVSZ5MiaQxkITx17pnFoQHjopp0VkxJjue9hdpet6JhXxIIz3kNGnb0rIciHuiHNL6u641OlU/9AI/e5u68pQJT8K4OhB6JiZ7cQsVN+3PcUSrTAjFFOlffJG+bLKJN40DGrgxFnefTk4E9tb8Uf4iRWchvxQzg+8HHOz9LfFsuDTtxt46AqLRL8Bu2jtP+qjVJghcG8THZV2q5ax4hBn7vvH4WoKqZuz58EqzmIIttd9LYQVIzMFRGn
 n/ilZdhV
 d0S02qjzv9qpojZldXZQERZpcuhmiN4MS6Kymj8RbykCy239eQdDdyDAuMabJpPAD/VeYAwSoC8cZFgkU+LuoW6VyhQOn2Qjlb94Vy/CqOVKErdZ0mSGcEc7/Q/16UlVZqSoz+pVQrnTo/llsenqT581T3hZeTr8pLnuTPnkfGLx0siMtExufu3WxK/tDUu14+Iot/g4UCkGDMB64wcLpuM3k8aw3TEMsjlf+Xu/NPAIN8fL1lV6zmkdHqX3hN9GWzMzifHSu+02Z8GKxOvNqxMyR3C8l1+zUpIJIgIOq2t7NSTW+JUW9RLa2ChjgVkxoQyuKOqOu3CCfTk/Epsu4CJt1ZfE2cauzH4HoWvGkoT0lEecHALcN89TM9ZO4w1WDEeA0Oy3oeN8I1dBFyjvi079MvKfPkxj7EO11ZSCcwnjhivcwFG9i9/9jPifa8mI+lQBcUtVW7jy2531yA999x2+LldCcT5AOs1XIybVjkEnNKHVdQmBnqqfZPL0CW9sgFUX/0EKB5hbfcOSGKM2sG//1kPBmFu4T7uCWkdX78l8Lr4O4Q51qPJemVMARG2Ocn10AMsj1Px14V79IaxDMvUcnEQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

No in-tree module has ever used kmem_buckets_create().

Remove EXPORT_SYMBOL(kmem_buckets_create).

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/slab_common.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/mm/slab_common.c b/mm/slab_common.c
index d4f1649c36bc1..aa173e8a4c99c 100644
--- a/mm/slab_common.c
+++ b/mm/slab_common.c
@@ -537,7 +537,6 @@ kmem_buckets *kmem_buckets_create(const char *name, slab_flags_t flags,
 
 	return NULL;
 }
-EXPORT_SYMBOL(kmem_buckets_create);
 
 /*
  * For a given kmem_cache, kmem_cache_destroy() should only be called

-- 
2.53.0


