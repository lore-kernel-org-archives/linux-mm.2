Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AE47A606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 17:42:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HL+b/lYf
Received: by kanga.kvack.org (Postfix)
	id 405A86B05B5; Fri, 11 Dec 2026 12:42:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3DCAF6B05B6; Fri, 11 Dec 2026 12:42:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 31B3E6B05B7; Fri, 11 Dec 2026 12:42:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id B79116B05B5
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 12:42:22 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id C5351120AAB
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:42:17 +0000 (UTC)
X-FDA: 85532421114.25.AF263B2
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id 0A94E20007
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:42:15 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="HL+b/lYf";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797010936;
	b=CY31wce2pCPjiCyQgB2OkrRc7VW7ZI2tlbwlDJbOok0j/bt31+YTcO+YhkIizCVrMgDoV5
	LhXFOpYtiJSUyyhnoZY8mKepKyPqQ02qHhpye9dNPkJb8i+0I1ffetIbxujfzG/YABxB9y
	mY32snVhNR0snV9DCXdj+Ff6G9/P7gg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797010936;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=g9XS8U+bVQ4z08jbTDmYB2qM8Qpk5ARQHBsx0iGlcXg=;
	b=ueV3V8ISpxCS+YadGoqeT+UzbXvCTYL8b0Jh8jNBlRjLOIvlTjmG7mWw10nMIVeIDwYCl1
	ZTFFcoKSKk4QnI6NqzllBDnQfNjhduqlvfEFC9xuC6Sbd2gqxY83DEscxFliMqRhRLjo7h
	yTm5f8IGAEV9jSpElGpYndhFi+8VMIk=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="HL+b/lYf";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BCF4B618E2;
	Fri, 11 Dec 2026 17:42:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 855A81F01564;
	Fri, 11 Dec 2026 17:42:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797010934;
	bh=g9XS8U+bVQ4z08jbTDmYB2qM8Qpk5ARQHBsx0iGlcXg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=HL+b/lYfcKppilVLmnEkz29PQJDZg6I4NQDU98gmxGrPGLu8vv4rRe16ebQfDUoQR
	 NEC9ymRuOyMdI9EfPgBv5xoPbbVF5GKG3sW1ttaBkzY42L5Dc5rJOViKQPuHoWUbrz
	 DHrM8sbJj4ux5fST5uL41O4d5UB7UiD+4rAJWFjD8kNu2SEfMiwsOmPbCRxi/LEvBF
	 6TGgRJsRBbLzaTNc9VyLfzwZN9g+pwMgs319uvNU2WOhYa4VAptKJ389DD732yoLGL
	 nG2SWYRcj1jKTnwO2bx8KTycZfabB7GR8rgAB1zU/h62CGWh0Nj4r2mkOKIndORlQa
	 x983GVc8z6XVg==
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Date: Fri, 11 Dec 2026 18:42:02 +0100
Subject: [PATCH 1/2] mm/page_alloc: uncharge non-compound pages before put
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-pgalloc-ai-hotfixes-pt2-v1-1-37c5a6be380c@kernel.org>
References: <20261211-pgalloc-ai-hotfixes-pt2-v1-0-37c5a6be380c@kernel.org>
In-Reply-To: <20261211-pgalloc-ai-hotfixes-pt2-v1-0-37c5a6be380c@kernel.org>
To: Johannes Weiner <hannes@cmpxchg.org>, Harry Yoo <harry@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 David Hildenbrand <david@kernel.org>, Oscar Salvador <osalvador@suse.de>, 
 Wu Fengguang <fengguang.wu@intel.com>, 
 Haicheng Li <haicheng.li@linux.intel.com>, 
 Andi Kleen <andi.kleen@intel.com>, 
 Christoph Lameter <cl@linux-foundation.org>
Cc: Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 linux-mm@kvack.org, Lorenzo Stoakes <ljs@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, linux-cxl@vger.kernel.org, 
 "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 0A94E20007
X-Stat-Signature: 9zyxg8bntowa3s9fgiun7x7f8zedxts9
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797010935-594151
X-HE-Meta: U2FsdGVkX1+eMlIhjDAbmL02VmbhJ2b2v5Wm+mgxIjFhXPZs5daUXaKqLqQoi+N8wCjwIW3hnSE1fAS/5+vB9H2cr1bqmD7Fg6NDLF51eOR0fh+uonNCNplCgDgox9EWbMZRhDhK6G0OHMm7O7wfP985GMQNyiunuoFp3bN+C8Kh574xY8lP6+J0wUlfHQleKPCUd5sEjDNAM1y9Yc/O2o/mkzU8Tm+JOx8aYgSMKIpHLlrMcB50bZvWFFLloHQ3FskP2jUNzlRDfnV5nf7h1gkDgjDTl+9s8CKnnprwPsO+Tt5sVwcJtXxu5cgwBA0THL46n8u1Q8nIGW3+gGz9uCBbF/+jBdVKgyIf6hZej8nTL3LdAmCn0t4bqVysTNwrlAvhtM//CMrcvvoqfNqDkCzwwXsnradsC1/pGnazWJz5ZHw0iT5+lv5amZG4fjd7qJuvnwPOy9alJD/TYOhxArjteVQjYMFjINw4ZUjAaYYEOCNnzP3vgszJATGsXF74XOkJjx8p08/kLfdbnIJwbueje3qgd8lQewlpJDKKhvS8fcOkhjrc5ywJU0WcezNsrR5WwLO0dPTa5k8qUzN69Kc2gNlxpjXWAt9Ck13JS+/HVXBubeRqmE0q1qx36VvSpLDGRLTmfyfTQWEiYOpFnObcPp3v97lqoAgiyUUsCDQaBF+9CZIdhBqzAOc4Zy7zoc6VmM83YPmQ3lGAO9m4fwiJXV00b2jOHn8IXvYgqcFzZtB9DNTYHnZ4F+DkzH97MqEWzfaZjUyoXo/kKybcB4RrMwNotOVhcoqhanYi8V+bFyxE8go6X/1uE5N4lpjecuPvLlrVRxs7JRAmC64PI4X88q25SrHN27v32SY5BhzBmgjZQAVdsGJDk53BmnKTMT3ONq+Lky8ckoCwVX+AxCFIK14OjokutIZonzXxZwz4Rj9vJBCep4DzQzAvfptC8eHB7Vdo/6VBaXDaJl6
 N/nTowIi
 4TqfsUzdcH0YRzqyEFjBKtwFMbnA1A6qRE4fQGr/jTTOuVM31f0NFdEYGRyJrg26mSKVcE5fJlg6BS4LmVJCQaYrSPns/lcfM8HViwhhsfAO2wWmDHx9g4a7L8iTltLSJg25y9Olb/rf6pMD2/iXAy6FM5s5cMn+4xnEJQl99k6IkdEw5M7WXQ8V+LFDPkiAK2o0JAL4tmNV/023btQxQPT5F0kTvbH8odcXDGRYw/+OPXKhSFg41JFgv3vD+bnqaDXlRpJFodWQvIq7hly5dt5TogPtUG69ppUBlIF2pzxlglnIQ0eK1H/z91TIkQmPhlAP+g7xlozRtTDZVL/QvSTUexxvntvmX+blBYB8xtYeF/86MK/PXOy6oFSkDopBVOL+QxxYJbMjpw69upFwMhk2G1Gu7AbmUB2Kczom5HH0Dg65dwZAOoagIpQJYs8dyDOMqDbOdcy4bnLeW6E95KTjG3MbP1hvti5YTwOXL5oZWO0QDrApIyjBejUXH09lOoIIjhZSq7UPoQjI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Mason <mason@kernel.org>

__free_pages() leaks the memcg charge for all but the first page of a
non-compound high-order page if it doesn't drop the last reference.

A __GFP_ACCOUNT allocation charges 1 << order pages but sets memcg_data on
the first page only. If a speculative reference makes put_page_testzero()
fail, ___free_pages() frees the remaining pages without uncharging them,
and the last put uncharges the first page as an order-0 page:

    __free_pages(page, order)          speculative reference
    =========================          =====================
                                       folio_try_get()
    ___free_pages()
      put_page_testzero()  /* false */
      __free_frozen_pages(page + (1 << order), order)
        __free_pages_prepare()
          PageMemcgKmem()  /* false */
                                       folio_put()
                                         __folio_put()
                                           mem_cgroup_uncharge()
                                             uncharge_folio()
                                               nr_pages = 1
                                               memcg_data = 0

The fix used here is to uncharge the whole allocation in ___free_pages()
before dropping the reference.

Fixes: e320d3012d25 ("mm/page_alloc.c: fix freeing non-compound pages")
Cc: <stable@vger.kernel.org>
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
---
 mm/page_alloc.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 2fef4092c913..01d3b0eb76b9 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -5599,6 +5599,10 @@ static void ___free_pages(struct page *page, unsigned int order,
 	/* get alloc tag in case the page is released by others */
 	struct alloc_tag *tag = pgalloc_tag_get(page);
 
+	/* uncharge before we drop reference, put_page() assumes order 0 */
+	if (order && !head && memcg_kmem_online() && PageMemcgKmem(page))
+		__memcg_kmem_uncharge_page(page, order);
+
 	if (put_page_testzero(page))
 		__free_frozen_pages(page, order, fpi_flags);
 	else if (!head) {

-- 
2.56.1


