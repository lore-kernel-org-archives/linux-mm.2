Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C9D16606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 20:20:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lk4yndQc
Received: by kanga.kvack.org (Postfix)
	id EDE816B05B3; Wed,  9 Dec 2026 15:20:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EB66D6B05B4; Wed,  9 Dec 2026 15:20:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DCC816B05B5; Wed,  9 Dec 2026 15:20:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id BF5656B05B3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:20:51 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 58C5BA014F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 20:20:51 +0000 (UTC)
X-FDA: 85525563102.13.F30F4BE
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf08.hostedemail.com (Postfix) with ESMTP id 947D116000E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 20:20:49 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Lk4yndQc;
	spf=pass (imf08.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796847649;
	b=NKmb2A776Hnl7Tc8IYcKFzLk9OvcUYEeJOZ76e6Z7P3scc5+yUSOjtjd7yCxCCy5qUZ3ik
	blTwBv0hI23xf+bLcD8oP2XseJOYZ6I5BZDydAohwqDrpFNoFiKIeWsC0Y/Nwjx7kXgvPV
	IOu+gXHs9Ok9HoSj/qkGgT5HTThULpA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796847649;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Jq9do0muuvKFUGgsoo/q78CBvtMuo31nugQrfqCs228=;
	b=0v/Hbxi7OCobtsi0xMS4udTB/9f9MV/4y/ZZtoyZDTI9wpRrPHPvm7becSSHxjFsp2SVaK
	ia99GPQ3z9gy1ZWuG9yuhzT7yA5E5URpplVEz1Cv86VIQg3aTtPNiwWvNbIk3n9unE6v0Q
	AMHjwTFs25s1hAFA7AhZZfLFdaiE41M=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Lk4yndQc;
	spf=pass (imf08.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2FCD361865;
	Wed,  9 Dec 2026 20:20:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF1AE1F0092B;
	Wed,  9 Dec 2026 20:20:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796847648;
	bh=Jq9do0muuvKFUGgsoo/q78CBvtMuo31nugQrfqCs228=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Lk4yndQcNaMqOcRx2ps/paU5oj5cDUtzZFdItajzS2WTaMy+OlRTv/jptz9MHeNVw
	 tgCQc/PEpRxpYxmLQET55k//1YBC7srw1c36epCVHccywyLqqV4EO6CQNoJ6oOsAuD
	 RT5H9B2aNS5AYYGmFCHU5q9JVyi4QwAE/wqRW+jqMd6JrWB9Exqv47wgpL20SxGxDu
	 CeOH+Cwo/g7W6FN2ZJfB+lirYP/wF9Iul09/UyZ+3LdJde0KdgoygG4Z2Ka/7w2VcY
	 EoTo9xNoyERflocvGmGPJP2ftlUwk7ZHnyS4iM9+Z+vuYE/gBYNLm8iiS0kzh85Jz5
	 ZUjsDY+sRBgHA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Wed, 09 Dec 2026 21:20:10 +0100
Subject: [PATCH 3/4] mm/page_alloc: call set_page_refcounted() after
 preparing the split pages
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-set_page_refcounted-v1-3-9608eebc4f7d@kernel.org>
References: <20261209-set_page_refcounted-v1-0-9608eebc4f7d@kernel.org>
In-Reply-To: <20261209-set_page_refcounted-v1-0-9608eebc4f7d@kernel.org>
To: Lorenzo Stoakes <ljs@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>, 
 Jan Kara <jack@suse.cz>, Kiryl Shutsemau <kas@kernel.org>, 
 John Hubbard <jhubbard@nvidia.com>, Johannes Weiner <hannes@cmpxchg.org>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Oscar Salvador <osalvador@suse.de>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org, 
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=775; i=david@kernel.org;
 h=from:subject:message-id; bh=JXIiS0ZMSWElp1awpu7tbUADde5EiU18H2R5wAWEWws=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIldzCvkblsYpd347RkyBK9vW8/rdz8i+vvC8NX9jm3L
 bvvVF1I7ihlYRDjYJAVU2QJCr5v8PLlutpqNz5mmDmsTCBDGLg4BWAiurUM/x0myLzsUPY5Mue8
 6acvS1+9qfH/eCHzxL4HG7TOGfzmmRzCyLDUeE5/d9fqtTYBNuX3b+hs6lXkuP377S+7O5e0Wlb
 smcILAA==
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Stat-Signature: gzboygesd8os6m5zhkzfyct6gmgjkk5b
X-Rspam-User:
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 947D116000E
X-Rspamd-Server: rspam01
X-HE-Tag: 1796847649-847525
X-HE-Meta: U2FsdGVkX1/XGISrvKuVzVAMSxKl23VNMw+42PfLy9q37ZuIs8A/NtkLEh6PzoaWyvKUD1xDO6e9LYWCsBKex/Ty3FFyvOeCjbHG3v0deCketkKxfcgtZ5I0DFYp40e9Dp7t/1wSfY3Z+lfusvnmJj9KRilRTrlBfJPfiiMySgPGThMFq8gpv0JAzk3MtEgA31it9JEu+pdTdLQngtDyzckLAXnuAsRzAJ8OFqjXI2qQ6Y1WcZgpzjd3UUcgnx/wPGlsbKNhfoRyXeQkh0PTWiCe+xYnyA9WRTNoMLfW2I47iBfkPOuIurQLPuiMcu2W2W17wNjlO0KTtjKNRyH95OFrj1DgIwyp2RZ7QezZGW8Vv0FqogcCcX6Ctq8VbDriyCJNhOt32v9+EnJEly3ieNguGPsTT7gC9E5FGC6/RZzydqCKoXGzVXRHQiNd+s/D5PEPsFXDzg6i38yb09fOH+FMQEFOAWgRI3wlVt6n1I+PjIttQalLAwDMVjiWxl4M0Nuq4qgI79LyJcdvbCZ3MWAo/ZIIjTp0GRA6GblHROtUuK2KsCIbTyLIWJJ/wYjIal42bJok/St0j9Q3tGdd4lgV1rKZ3ESZIKhQ6qVHFYl4dPTapFquoZVqAkAnnDE0C5YOhYS69/XDWf5mjKByrieS3mA2Covq1bzi+oxsvir0LVSZeQyyaVzYFri7OkIR8oxd+0d//v3UcH6AGMV3m3oOT/sE3J1FJhoMhWXc1pPRRFh42R1FnHWkbXAjUKhnawcYGDiG1Rdd4DCqutjYYpbGXPe6nDw60kUMyJ5R3xm7Ao699NL3319bFsp6YJV5EupGmPF3bmyvzxxRYzl9UWYfNPTEUDedLFWjZZv5xIo4oZ2fkN70/GbUPAd6EboeSPzhWKXvY1nTdB+2ET9JUemEUz8HzbxZD52cW4s6lqRndotPVPGXbPV3VL6lHysjKJMbaVt1e7wBIXoAWkn
 fnWwCryt
 3m6oxMgsN/Pp/wv8PjFSP9tR/OGY2OWkA5Xz0hukJl8XxU1xTt3m7byN7DuX8bbFxP+5WGr41NtvYYAE6yW3hrNOxx9M5YWRSP+t8AEFtxgnI5jQAr8k8Dr7TZ9osDVVrnYnJsB7gLg64iuLuHin1nqjCPC6BQfFmTPqXf0kS18DvA9n00TXliVBg0YOuACQt4wT4t2HdzpNHdO7ChoIAruX3yS2ktA2JjBZm0u3fcxtjkd6QnrV9EyMfiojy1W/Kyde2dbSUY7HpdG6cLRRzBehVuPsGFXBN9H4+tRyFGv7MMHDIsA1vmgjb4l+zfcuaUnp/UzVgcXK0A87h1xKW59hqlEnxFeb+RqB8cCXFRxFk7HqeL1VWiIuEqSYQQAHtepvjTdKGo+PxM1VxXX7p6MsQMpBDQ5iWS8/Mtpav7ItIvHk3pppyw7jB3PFn3PXx6dkqmWNF+JShQ3/LXoV/9nsJG9oeK6zGgMzBxHNrL3bQknqqv6o0fK1sibhkXIuDFr3Rd6FV4oHz+XA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Let's just be consistent and prepare the pages before exposing them
to speculative refcount users like GUP-fast. Nothing should be
broken right now, so this is not a fix.

Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/page_alloc.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 34cac2b63d0de..f0f2c53b97fff 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -3152,10 +3152,9 @@ void split_page(struct page *page, unsigned int order)
 
 	VM_WARN_ON_PAGE(!page_count(page), page);
 
+	__split_page(page, order);
 	for (i = 1; i < (1 << order); i++)
 		set_page_refcounted(page + i);
-
-	__split_page(page, order);
 }
 EXPORT_SYMBOL_GPL(split_page);
 

-- 
2.56.1


