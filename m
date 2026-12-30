Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 93FC7606A686
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 19:48:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TyOAOg0u
Received: by kanga.kvack.org (Postfix)
	id ABE676B05F4; Wed, 30 Dec 2026 14:48:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A6F316B05F5; Wed, 30 Dec 2026 14:48:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 95F586B05F6; Wed, 30 Dec 2026 14:48:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 75DF96B05F4
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:48:37 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 0F984A8A37
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:48:37 +0000 (UTC)
X-FDA: 85601686674.21.5EA36F7
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id 5C3BD10000A
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:48:35 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TyOAOg0u;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798660115;
	b=7QbrC4sZiIlTNd9ot1ETmDGfA4xd0JNpLqeZ8Aih+GR8gdyyYE9Dt6R90fHQb04ARRo9+B
	Bkud+Gbp6HrdgUNywrdAoO8AB0cq27hd8inemaxdkSeygO0M6nA0fkFj1gv1vmA+97NstP
	rHIQkDXVM1JgSueVi8FhDy63cmwTYWo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798660115;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=h/XlNdesk9l1Sbukcgs+Yd8ihZ2QqYyUbKNY9Lk1uT8=;
	b=oToWV18Zc8do0aMB33t38bQvi/IK8CrrXOToLt76Garjcd/bmyvmmc34ciiPfmF+aWfQN5
	v84IWpwXcTAl3E8L85vCXVG4xRgZLiAC/OoFyx5M4KGZOJ98NFmsPOmxuLZPu+6LN/v6GX
	NqGeokQB62G78F7VUrUDWmS58n+YpC4=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TyOAOg0u;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id ADDBA436F9;
	Wed, 30 Dec 2026 19:48:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D00661F000DE;
	Wed, 30 Dec 2026 19:48:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660114;
	bh=h/XlNdesk9l1Sbukcgs+Yd8ihZ2QqYyUbKNY9Lk1uT8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=TyOAOg0uMyO6qOg56+3sj+ibjNyUmgGB5nhbEW8b44epsWN/pLvHFUqZ2+BuG0pna
	 VWUihnRXSshTBGI6fKCLB+j9wzZZkizVQmMpsc7CDWUCPLTjyrIRDtL1PSKn3Rtufl
	 KUQ4E/dWY0/rOMumrSgq1VdGo1vu8GzwTwnNhWekKW4BmvRw5T9QeZq7grTGaQM2g4
	 sKbzMi77YbWB/xibXrH9Ct3ujDPI4A1wYRxAgFJLMNAkAX3ZHvZSpqS/vy/ILzHmy0
	 y/nZP/h73/SYdRnE1j8YMbBy9S/CnW3foD1oPoQn3sovAjSMRXqi4zuJdSiiIDwrJN
	 xX24NO/E3TYgw==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:51 +0200
Subject: [PATCH 37/39] mm/vma: don't export mmap_action_complete() to
 modules
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-mm-drop-unused-exports-v1-37-2b0dde337b57@kernel.org>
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
X-Stat-Signature: kk1oqj168u4acotny7zinjs9f6wwqmfa
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 5C3BD10000A
X-HE-Tag: 1798660115-980178
X-HE-Meta: U2FsdGVkX19fgeo4GXPSwHjd+xZJo/GwpsZ+DkvpIa1M+IMkNYgl4OYqnOkrhBc2Y2jf13xccqKhEJBOe8645QBF5EqDPGmauJtBAEYaiC5oT+nxtfUjUmbREzjnpLa7BRJLKyGPrDY/fFWoJFkkN/Pq/4Gq87wmqU1VIyUZs01LALB61j2TRvUGyjsUKGF+RTYq8n8cNkRKVtyvSnWY9kWRjAmRdCw7u17DvJDzQQnM/XR+fPaJh05IHj+pphcbvNGmpGyrEAt9E0RfA+Lf3fN0VxRuiMeSTmVGYTOmPTCdHhmMwu/Ab5xx+J6fCIu7KTFxG4CPEayvWMmo53woaHRJNTPwo9Z9jmGx4ZMDKEp05K6lfiAAXFMHI9zmN+BYzEsGtyjW7/LvE5UZq0WqTa3jDo+aRAE00sHEmEHUiKdECiDMcqFE55oH94gc41gP8cJHM5Bn82+Nc8MgBsTgOD2pZMUXXrQeTY10Gta2ZrJk/pQmKuWBFxCF7rD7Ni7FWMo9sCmK8MW9KNA6QoHg51o8MVtZAzA4K5FTY7PoDBE1QJAt3LaHXPgNZmcDs/51dEewsrbpWpcpIddlA6ZWXjh9bGbdGk65D01ZtSMKaAfdOjUamh02/TXcNrlWyTrVMYBjSoDBSpSX/08LheByAEI7R+PIoxVVHGOc2hplcRWhIs7IRf5Kybm6yAiuveK4B4h60+Yp/zS58AoKCoWGI7BY5j6UojdC5q0mfMrga+w9jh7a8hltkbumz8k6DzjZbkGDtsAUtLdSiuNfaNzhZB8Q9B6bJ8ZsAvzoxrHZe82oCOn9IwBO31my1hEO//D7VgQbKGeJmXrfAQXr3b7ZYXZySlLdwiMlA0e/AdnEIMXqRfneD0gM026zw8SDXAU/n2k/oUJztQXtCx7te5HvHSwxksmFgSW0P0ywet74G8q+YYoonYM9HGNV3sMgjvWSkY0h5oJzm7c/Oenup6j
 WbVu+cKt
 jp2+A2vieS5A3sPlGbhjbBox/vMfsC0t/u1DDweh82LubShwFagsM7pXOclNiP7DT2oDuBKjjhEK3T1m3doZPmG6gh1gmEY50akR56TGfydNXFxxquv/lhcfc+gA+Idqb1HyOipdQYpC9A7Qhm7dsK4l5cVXr5axVKdDzFostdI2M1wF2insULWGx34iFcdTMcT8hbYCwgtz07uKnxRPWAU2Zb3hllm4OGzOqQwaFwmY+BbsbV/5aTh7xZ5pNowjMyZmA65HnY0MQtlsgkXkoNxZBoQ0nTdvNItmz/qGzL0/qKOe5HdCUoYx+WukXBABaaAemiTdycBgvE6qOmdI2kRwdGWA8bqLCPqe5TiaEgnpaK0Y9QLUD7g4SqAWOXolZF1bKv4V8QYdyBUUjeqwJfb7W2ONrfZihu3iFJOkHyYXUYc79YE5jaC7jiGLeYqmiMPFKdPXHVcqbMIfkqPXusvXMcNVrZj7O4W6lR9qACzlD7/w0fM+zj7ACZG8GWhRsDq+7Wpizy2+2TobAH1HaslfoA9Nv71F57h/bJ4UskKY1dAZGF9dABPQ3FX95k7qEdscuNBeeC/Znlk0SOoKm3vEtdw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

No in-tree module has ever used mmap_action_complete().

Remove EXPORT_SYMBOL(mmap_action_complete).

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/util.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/mm/util.c b/mm/util.c
index 009d8ff85b1b7..563d88d1e202a 100644
--- a/mm/util.c
+++ b/mm/util.c
@@ -1597,7 +1597,6 @@ int mmap_action_complete(struct vm_area_struct *vma,
 
 	return mmap_action_finish(vma, action, err, is_compat);
 }
-EXPORT_SYMBOL(mmap_action_complete);
 #else
 int mmap_action_prepare(struct vm_area_desc *desc)
 {
@@ -1639,7 +1638,6 @@ int mmap_action_complete(struct vm_area_struct *vma,
 
 	return mmap_action_finish(vma, action, err, is_compat);
 }
-EXPORT_SYMBOL(mmap_action_complete);
 #endif
 
 #ifdef CONFIG_MMU

-- 
2.53.0


