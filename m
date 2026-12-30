Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 715D6606A686
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 19:47:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n0s8Dhtt
Received: by kanga.kvack.org (Postfix)
	id 258D66B05E1; Wed, 30 Dec 2026 14:47:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 22F6C6B05E2; Wed, 30 Dec 2026 14:47:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0F8C46B05E3; Wed, 30 Dec 2026 14:47:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E1AF76B05E1
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:47:39 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 7311D160BCA
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:47:39 +0000 (UTC)
X-FDA: 85601684238.19.ABC2871
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id BE03E40016
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:47:37 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=n0s8Dhtt;
	spf=pass (imf04.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798660057;
	b=fn4yrARgWklf8J2yMgrzQqw3R3zSM2OULu5grsR0ByGJeKn/AZ4hPr78xhaTlo7nOr/L5q
	CG7POo2nYJX7T5BXX8Z7wOhMkl8u4ZDi8yQemce0ggEDry5h1WfwHl69i1AQzOyDtGyDCx
	x1mouHK/va9mCdspTcR8KoHhqBGTAw0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798660057;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ezu5CO4huVG0ZC4fEADYKoeU/uG0DVLFzMyx73InfXE=;
	b=O9p4t1adxuNQY9Ue7NQAof5Wbk00d/YY8k1nijhtV7Haj/WbiKD+6mj1roDMToeMn6EqMI
	jOWFZaIRaiVfPddkpaqCOpkq8uqmJuledb5jHpfs5xU/8HxBwPWAYV98rzRVmEuYMFO0rE
	lftGma9D8gTto3go5yMYjtLNK+m/mXw=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=n0s8Dhtt;
	spf=pass (imf04.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 105C540D81;
	Wed, 30 Dec 2026 19:47:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31EB61F000DA;
	Wed, 30 Dec 2026 19:47:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660056;
	bh=Ezu5CO4huVG0ZC4fEADYKoeU/uG0DVLFzMyx73InfXE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=n0s8DhttQRbqXImORj/w0d05j8SWJqZxdPsZHxsbGpxcuisBkE8Ea95xgX/nWeNC/
	 y6pkIeQe/0+3BvvYsEOfzUaw87RBHWguoYrcypX2+SbhmbzqtJHTVrVOjVRNDQynWH
	 r3lbX+dlR0eCOyebPbVs3AwfDR7zCF969uDyl+IWO9VUCenkfPdRL5pxC0ezaqROwS
	 m8vEL1TQ4h/8+N6+QzIqQL+eqPvnTkKHhcy2bErw2Wm9hg+4YMzStjiRZZHVogovhn
	 r8SZNNJ5IX5+6C7A3c8GsiRImHIFvL5lFnhFiLAFDjn4xgPOKulAvmv4ev6kwREVOR
	 8OQA6dmS8VeIw==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:44 +0200
Subject: [PATCH 30/39] mm/memremap: don't export get_dev_pagemap() to
 modules
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-mm-drop-unused-exports-v1-30-2b0dde337b57@kernel.org>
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
X-Stat-Signature: kazktkdmftoik84ighza9tamj5sjg7k6
X-Rspam-User:
X-Rspamd-Queue-Id: BE03E40016
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798660057-592740
X-HE-Meta: U2FsdGVkX1+HiyUwiX0+bGVS0MRP8xaAepola5FHeh3JPXQAJBQ3K3WEp4UwGN81O9KYxsp1e/0DR9EO1SRgkjEWYfTHdb0lsb1LiiyxmwCBQQ9d3P1G70u91i6eD6Fybc0Jmdc5tujQYF/sm0LIbJmo+w+TMUJB5T7jmTChXdHtoCnJ5Kqd9d5GWk7i5wfyNXsCbOARufuR5ay5zmh3iW/OJgypX+rDWtvyKDWvi9egxRddgaP2ZNSSEJGI4Fx0FJX0LgCeBWuk+eSf4V25WBwv0EazGh2Uiui19aN/ymrZCd0Y6RsaMYRisjKdOuJah9nihHSVP4S3ZO0AOWBv0l1O1CjQvdUOoG9wbEscQV5WPlS/3UYJNxykQ3GX/tr8gGKjQR9/slZbfWgadFQSg8j3si+4qTyqcgvfQaUzz2G5XDKpmo4bIJJbsyfDOR5JZSmwdfR/JiHgJqZdcHknHszHqXo/x81cdJuePw3kwGH7NjfljnAmwTpozmxoaxafTSnr/IXnhBwzgRSwtEUozSh5KTVr/k2BmxGR0IZ8X7bmDCIb5hyrZVOJ106y29npvdAfybrfLzWrgYNLKvZKcdSKVvSoyb7N7taMLrPt89ugHn0Xdgt0l8EIIFna5DwxlZXBaBzPc1JYXETfj/a7sxJGocPMU/FM1F24HgnQzCB0Ao6sq+Ng4RqokFATDOou52BYpM5g7pkKsdhvuC4Iv1a2rCWiQYMaopPPjWCAoQ40dwjbe9FkNvM3rJSIFssz2SMLV4gqrZdWGlTE/++75Y8ERTo9mCCaz7Vs9EhToYJyPvhdgMnUYciW+Rh3V0fJf/yKje/H03dTg3CS2Tn6+jw+py85t8TpflmhXTO5n1lnWmn8mRqXkBmEXkOedUZ8alGyGW9WC9Nt13l+T1tfLvJDnAVyfLqW1kYHeCC7A6UiniCdVO2rqEoxASaP3LIUibpgY4NIb0ZPCG2PObX
 fz78H4gK
 p89P0OAYOa+l8q51RBDAwsFJzyqILfwVdRJYq2F3mdwUEkHWb62KbNBZn9Nbxu8SfqAQdJs439kK91oOgRPEpWEaet+YFvI88MrGlayKvr7ByB8hJiV5NkgMH3zgVpVEDrHqxArvExjKQIIFA+TNEMF8/1p8uMKnwqHw9FsolmglB0nVPLUQ3Qo4Hms9gN32TU0g3TSBHMTCp46E2UvR0EiguaAfqopW3tJjVby1wQAAXFQvqy2PKeORP0ERnpG9aCYbVRIiUTo76GRLHId3tVodspZXhRsCRJ+UZQfR5H9rA+GI2LTgtjYsrb/FvdvpkfHQUeYl9GJuZJwTlow+t8QRq9Dx/Rq0eZZ5YdlHr0A0s22vatw4B1YJzWycI6NzwV38hFQx0tULQLOb8oVts/zl0cgY+c5ifryTu4zrjZR4/qV41YZ6YjHDy6D45n5Os4dYMIGu7uczqpubF7ryH3PZpTtkDJyzp5C+NyiUbJRNQpnXPup72725QW0aF9w+xYaERhBdt5R6S/BWy48xfMEeeRawxDdWmj60PWrRxmmhFZWYeumTcigBmnMfYE7pit/6XQpC8lKb2B+S4Wi0YJAiRYw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DAX was the last modular caller of get_dev_pagemap(). The calls were
removed in commit 586f61682816f ("dax: remove the pgmap sanity checks in
generic_fsdax_supported").

Remove EXPORT_SYMBOL_GPL(get_dev_pagemap).

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/memremap.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/mm/memremap.c b/mm/memremap.c
index 11d1746077c5a..f705b604d7cbb 100644
--- a/mm/memremap.c
+++ b/mm/memremap.c
@@ -411,7 +411,6 @@ struct dev_pagemap *get_dev_pagemap(unsigned long pfn)
 
 	return pgmap;
 }
-EXPORT_SYMBOL_GPL(get_dev_pagemap);
 
 /**
  * pfn_has_dev_pagemap() - does @pfn belong to a dev_pagemap, dead or alive

-- 
2.53.0


