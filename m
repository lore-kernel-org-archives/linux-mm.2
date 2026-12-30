Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BD103606A688
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 19:45:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=khGnAzdd
Received: by kanga.kvack.org (Postfix)
	id 7D7E26B05C0; Wed, 30 Dec 2026 14:45:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 780B06B05C1; Wed, 30 Dec 2026 14:45:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6701E6B05C2; Wed, 30 Dec 2026 14:45:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 45EC56B05C0
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:45:01 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 95669120B50
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:44:55 +0000 (UTC)
X-FDA: 85601677350.08.6D6BE0F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id E05E940008
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:44:53 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=khGnAzdd;
	spf=pass (imf07.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798659894;
	b=tBvvl5vFYFHtWosWiaiIsK6yAULlePHe/V2QxvVgLKFhWoeOgznSNicCfz8eMrMDbU8LRh
	DDiAorn8OkmTnqqjNGqquvd25qM0l04+M0P2dacEdeuMQmg1V0Bv0TkEihB0WH8manFKAC
	8sMgoEjv6HO+hNATj2Qj8rFSRRuasHY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798659894;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8mgsn/wuH1UGaHhXNL2hZdtd9HyDk6XJ0wqf5uEpwig=;
	b=Y3MVX+tj0X7vQy+jMtMJ5YzWwH8JgNKJ10DDS1d1Z96IuqbZlk12RAlV6WHx2h3UPdK9Kn
	LIbcae6UhOhYiNvgX5EAUAx619j6vadqb99zZ/JeDdcJWZgZTNl/uFGLoRtAMIk+mo9bDb
	PvImdpDBSGX+XQevTrzEgYYtslsM5cc=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=khGnAzdd;
	spf=pass (imf07.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5FD4443813;
	Wed, 30 Dec 2026 19:44:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 812DA1F000DB;
	Wed, 30 Dec 2026 19:44:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659892;
	bh=8mgsn/wuH1UGaHhXNL2hZdtd9HyDk6XJ0wqf5uEpwig=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=khGnAzddB5vNzTBNriTvZqo69V18zDgUn2f4GAm8ldDo7D3qJfMTBrQ73YTIiqUNj
	 XcOZ+OmoypRTB8/6ME5EiemEW6Cpd+qtiT0ihrQKXT5YGZTFFOQE7qg5tuB3g463mo
	 aF1r8xQfnhoK5J7JRlNRatdZVi1it/1y1HaSND3YpxbI69HPELFUSXG0T6EE8miyrt
	 jhfDeoaUqMBpPZ9J0SlVYFecF9Wnow9gN5CA0n3oFu4vC90L2DzPoe7Y2x0nzghWGg
	 V2cwL7OGv6+wnMVbVShhHaKQCnqwTWdh/e15g4Q1yqSgfwy+21lIErxgncqDkcPO2x
	 OX7HcW3i55gfA==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:24 +0200
Subject: [PATCH 10/39] slab: don't export kmem_dump_obj() to modules
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-mm-drop-unused-exports-v1-10-2b0dde337b57@kernel.org>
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
X-Rspamd-Queue-Id: E05E940008
X-Rspam-User:
X-Stat-Signature: f6c6gad8yqywza17b3cmz1w9633pxo48
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798659893-532644
X-HE-Meta: U2FsdGVkX19rrMKqWQV3lviW8xxtXRqAG6grvrazjyF4Kr87SK/3RRsSBYgnYSZDJrUhinu+9oCGEIeVoBtX6cF+vdcmfeOZ0aKYo6IER4r/WFLtbuss4RZvvpkQn0gcZCbwOHqnQ8/PTV1Y7MNlaQFMlNAtefBZ8YpQuHZukUAkjuZLADkXGopsC7MerKqIGQ4wdmIwEmkDzjI04sPnb28FMV2Fanw99OKrfQek1/x8TYMwTKKakOJz1DroKjst0w+xzAhCeSjZWF35yvMCiDSctjgb5vKnOWzaeQp6ny3XHEyeyDuPE5+l7V7LaCXPWWET6zb6r9WO+4URvY19rh44Ci5rb+uU8pPRamR8o61OZlXuLSZHRhER47W19kUaOKuejzknKfxlaI82dyBfewdD2w6tu9+J4VCFxz2TxSJKKuaqLxofbC8H+M7Ho+TCGenQzVzaYryhua2eOsLX28IFGpd1mkt6nO70iyQZLXfEKEJ7d+jC3AkExHIW/BfQuCk1LpXA2x76sWzpPr2unubCIVdZFg/eW2lsVZfT5lG0BjxD+hAo7mifyrlah4AgQvxeotWNcmMVPbYkjvr3VG+nL0/HvHaF7OYEaWbzoCPnoMKXok3RjKXntmHk3mcrbnKf0CzdU9cA+ZShHP4fMHCwMLeFutJYamZ5V/mu2VY5PEwhLMJTwwM38axCdnnSBy1MIA+VljPkUmM8VhQe2iCyTMeFG/RaPlmsDRVK7DE9GpeKxH2iyzO/vV5/+qQBMyZJYQvLanGo+06dAharCXLaZUnswkiXdSSmgcODVknp1nuQeJmWbNI2GnNCrWnxdQ1gSqvoRLPl9ZU20cOuNwzmUfje3eT0rUqYqVfExZP4RGxpOozpWsOWOXrjoYNhfNFL+MuVh4mXom8Hw0AFsVNrHyCbee1lp4yLfHRna2jUBLHOaj0UlLA8d61Ml0o2IAxNfNP/ebc1+f4cQIF
 4ixMvy8n
 hvA3pJA3nFN7SwGYcyfnTAeTcfOKsKPcWIxukof00R1JeDKpVvR8dOwy2EvlPoI3zOKgwV5JXjCEQRfCvR0vMq1qm3NMlaj0ppmKtRw9l9WTWevB/ODt5VpU7A5x5Ibz2a0s6KyAzuUQXP5ISWT8BfzlqPGFoAgNDa8aZUTcwv0TxqRq8BIRpBNMWI02JhpdwrU6EF8HCrBoLBMLsALrZgL6FmB2t0ssXpVxraZOAM9lH46Rg/DwUbZPHxl8QbYWauvP0DnE/4MXQbKKCmdml4cdTFsynnmH1yvUwKv/TFdmE2riCn6baJgy2/L5dLXfLFOleHnP39nn6zcQjmEcfpVr0crxLYP4PQHnZeq4xKqC3jcC7syT9Dmh3CFscWuUzsMM9clRekPEFEYvT51B5qN62mGp7oV2DkNbzFD0rR3guiy4BFV0Ul6e9/s9fPoNGhDAXXX9S8Fi0xuJWcvOsTufxD3ODbwQizBWGNwDU05Zu1cxDVj6XMaXFYYGdOGqo08+X/QIjCnqmmpGRehJ6HRgaWp7wwt7K9dtGPgKaBTIMTm4pViHGmCfEmvB8ikLerRoSvb0UER0t2baYgoXytmtGXw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

No in-tree module has ever used kmem_dump_obj(). The rcutorture tests
call the exported mem_dump_obj() wrapper instead.

Remove EXPORT_SYMBOL_GPL(kmem_dump_obj).

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/slab_common.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/mm/slab_common.c b/mm/slab_common.c
index aa173e8a4c99c..be7c24cd0c955 100644
--- a/mm/slab_common.c
+++ b/mm/slab_common.c
@@ -733,7 +733,6 @@ bool kmem_dump_obj(void *object)
 
 	return true;
 }
-EXPORT_SYMBOL_GPL(kmem_dump_obj);
 #endif
 
 /* Create a cache during boot when no slab services are available yet */

-- 
2.53.0


