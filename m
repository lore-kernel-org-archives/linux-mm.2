Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1C894606A6A1
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 19:46:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ibaZDMmc
Received: by kanga.kvack.org (Postfix)
	id 209D56B05D4; Wed, 30 Dec 2026 14:46:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1B8EB6B05D6; Wed, 30 Dec 2026 14:46:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 07F876B05D7; Wed, 30 Dec 2026 14:46:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D20516B05D4
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:46:25 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 33FE11C4504
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:46:25 +0000 (UTC)
X-FDA: 85601681130.22.C918B44
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id 8864E20007
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:46:23 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ibaZDMmc;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798659983;
	b=jegL+1mkHLPQAywfv6trfEi279ZKkmvy0wkYvhoQhg0FHxJZnftFh5J4w9Sps6gqS2kZ+r
	VuyjAVepj7lYteQYF7fzPgKqz309mI9rkQtgZv6R3YCzIgH28qJ/Zbu2pdB7DMGIel80Fx
	cLPF+VMAn8VgRyG8GTtHEYe/HFo3wQs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798659983;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1Wx69+EIQ2F/IIIyygkNQWUkpvYa5X6eDhSPCLTzwus=;
	b=ecB3Q7VBfCQEmtoBqmXy4Z6BMZtXYJCblGtZO7AFN2WFPrM0V/YkiG7k9lZLYkLeqWQ+ll
	NsbHHf+IEFQFwajQlPLvQykVgvgBWEx7J+cjeC4yenwQvVyN5bCubSi2SnaNpxu8TZCQJK
	1v+N6Opv0+3SPE8T/jOmJwN2NFfYv64=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ibaZDMmc;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 22D3461A0E;
	Wed, 30 Dec 2026 19:46:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18F991F000DA;
	Wed, 30 Dec 2026 19:46:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659982;
	bh=1Wx69+EIQ2F/IIIyygkNQWUkpvYa5X6eDhSPCLTzwus=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ibaZDMmczdOrzbVK6NermcZbYwWd9zmWaM3kBdSlqlOocjcpRJqmnK9NsONOwwMME
	 1U+cmWAor6/zYVLodxfReVYzn0L7HfUaMRpIFcvedOMzcG6kwfve4x4g2qKNBmiVNn
	 7YWMh+uHpigz/sPvPgfpaHDM4yp8Hni3nSRPm5zr7OSSJZ4Ar3lWbO/v4zUMHUm7Kw
	 hugF6WzwtTLGnSgwegQIYiV25vsOf0m/CYRsmwsq7nGNC6eYNoQyIg0A1Hcy/od87X
	 Q4tMwjCa5AJxkSM8QyGyAfsS3Oivk0393A/mqoBshw0Dhh1nHfxfjDI2jsM94WdoLJ
	 2tWdXp5uFNbiw==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:35 +0200
Subject: [PATCH 21/39] mm/lru: don't export folio_add_lru() to modules
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-mm-drop-unused-exports-v1-21-2b0dde337b57@kernel.org>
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
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: w4yhhgifq6cmonzh43aowp98wu7gdnch
X-Rspamd-Queue-Id: 8864E20007
X-HE-Tag: 1798659983-373070
X-HE-Meta: U2FsdGVkX1/AI0Q6AjhyQpvPU39a5gzN+w2HJpD2rankC1hti6ylnQaFzgOh3nhUFXznE7ag4Tv7LpBPGR5Xui6wH3csCLG7zi5uLfEo5TpI3wsAIU/+AFmK17MfY1wZlbA9LH2frsur3bvyka+6hnbAVqZg7RLzfswEvgguWVh7gT2IzMkucBHPSLZIXpo3jtkT5kSG9rL0f7xDiH2epG3sNvUi0W1xe5GP0VFFmYU72XwrOjGYYxGN22AkrjXQ5wxOfOC/71J3IIcdW2hM/LLf55/Jv38wKMTRvvj7Hgxxv7UPBR1A1L6OENTndf4XHdtd7MzsIGOxHUglF1QfwknuBsBAQYduUJWPAcw1FQsujH96t4CNjTK/+uJcrIeBncPHVSRr1dpWp9vI7jziLw//lS9SLBCs/9RLMLIcOc9jEMPogNvoGio1GctY4z+wCn+dJOp7Ks6Is2wraBiTMO7gB0HAWm5xyRg0mPaUcetP8LrX+C599xabWId1Riw8wsw1KA5W34oghC1sqTFC7GJc+x3YoovAEEuewxI2WzEY6icwzWJ96RpU4uW+6yDfbezj2jg5P9g0lScC6w42TQDb3cnb2eLB1MEKIfglST1LTVrkPTfaMDIrW28oDNp0vYR33x6zNfJKysgwUxRXubJqn5vRrxNdSoFB5mNeGDwXJn0CwL7K+/KpnYMBLAsVLB0ReLgIKAvw7/1vGZf40I0wWCewWhR5OUPtMmGGQHROki/2otBwoxP5FQY1JGKHmHZYk5T++wct2Urst0YnuyDB6o/IuSOf4z17WTOOCm2n9BVELl+MShydgNr/7lcw73yamdVy3n+bGPyoKOiMHXE5Hjvw8zzHu7/AzJ3hbhKH2G6JxDL4bN+0R2Nh67Ppb8BaUJTStKuQrK6GWCXjsPg+KvehuiPyxtUKQqySRy4CiGi0T/yCXnGE2/5Kge5xeT5Du24d8m8g/4Q55A0
 +WxwiH9K
 9F5OfJWP/HerReL9RYMhpAMnPTY6QviqcSIYHJ6nRiAdWrZfXExplLere98WwDciuKHoWb948aJavffEas+/n+sHKkRgXBYZtVPCDeGyvkvUu22DWM8hTQadFAd0/kbXXKCSRVQE+v9/JtOQZ6kZOKvC5bTSZ+37rOnKiPulJSQDEtZCOICMGZs1/xRA9S4N48u2wHLAzl7EHJGV4r/0jK1WT5NnDUC0Ucolx+niha301X/Tm4e9tsON2utbl63IaOEfmfQ7+sf2VzO1QnwjyC8piaKS7wg4pyyHpqM9TdF79pkwBoOeDQuRADgGWvSDTwgZmbiRL9ESTc8PAUvS56gMcgOGMIq4AqhGzqWYAODltds5te4IlZ4Y9mswewyxX5Lx2jLhBt+pa35TytXI7KTDFw+w1Gk0X6kqK8v2oPanvn6rRhDPvwo8Z/EQUhJrbKi7qj7Uf28KIgHHPHU7aV5ulOrI85aSwkXo1Dy5BDTGbh5ZEYASicTcYb5R8Oby/hFL4E0hRy/CQxRNrw4pCuFcd64nKP7g0Nv2rE5va9MlJz6JUcrE+BPP7v+9YSERcn/TmJmvR8ZuGjzvE5ahSXjJxag==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

FUSE was the last modular user of folio_add_lru(). It stopped calling the
helper in commit 80beb226de50b ("fuse: don't move pipe buffers into the
page cache").

Remove EXPORT_SYMBOL(folio_add_lru).

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/folio.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/mm/folio.c b/mm/folio.c
index 9a995c209012b..76ca20fc7685a 100644
--- a/mm/folio.c
+++ b/mm/folio.c
@@ -503,7 +503,6 @@ void folio_add_lru(struct folio *folio)
 
 	folio_batch_add_and_move(folio, lru_add);
 }
-EXPORT_SYMBOL(folio_add_lru);
 
 /**
  * folio_add_lru_vma() - Add a folio to the appropriate LRU list for this VMA.

-- 
2.53.0


