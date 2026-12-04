Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DAB0C606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 12:58:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HpjEyjVP
Received: by kanga.kvack.org (Postfix)
	id E8DBE6B05DB; Fri,  4 Dec 2026 07:58:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E65C86B05DC; Fri,  4 Dec 2026 07:58:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D7EAF6B05DD; Fri,  4 Dec 2026 07:58:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B97426B05DB
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:58:06 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 5918D1C3748
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:58:06 +0000 (UTC)
X-FDA: 85506303372.24.6C5A887
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id 851A480012
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:58:04 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HpjEyjVP;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796389084;
	b=RVO60E8zXLDffRDaqoB6iTY5TBoZZdf564znxzerEysokM9FxO2jIiqSs1KKvc1KValLLe
	1xzhRRjs+gcEBxRc9CDHst+Ue7ha9HZEDWhJEATEesbFo6BCsOZyKU2+lhZlJuE7+DbM0f
	xpdSNF21F7L6FsCsmvvqsQklDPhwwQE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796389084;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/5MRb1r4i4K6s9NcGPy3MZqw+RuyhZyo9TMFGMva3os=;
	b=WfB/7WYzidyoZAz/yIedc1g2rdHHppP+FlemTn9d6oSDHvElIa1L+s4nkPLx+H2EnZ0N0z
	Youa2PElPzz1GMv2Wbw2DS3mIdKWJaBEG19LeCwghgEiiNW7v0MU9+oPJvY3HR+gXiTlSm
	RqlQdlI2GQBQUX9OX7gD6hF4ZyGLaPE=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HpjEyjVP;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0C96C62902;
	Fri,  4 Dec 2026 12:58:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 780261F00931;
	Fri,  4 Dec 2026 12:57:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796389083;
	bh=/5MRb1r4i4K6s9NcGPy3MZqw+RuyhZyo9TMFGMva3os=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=HpjEyjVPEQLK8S/MG//En2uButZwadm8l4gc2yTEC9sm1QQm6dbVnZEZ/lg+E2scN
	 qGRFXIDllVgSCFxrNCw8OVwc0+JDSnaJY70UoX+8JcZlMg4+0scKYiFRM9aLrQaVnI
	 l+w9Vvm6U+SaTPJD2nwrxfGS3iy6P7yw2hrsevCUubX2owvHYR6xsPTP/2y1JsHHU7
	 Mw5DMoNAIndsrIwesfg6bExO3uh9GQLsME+mrDmFel2C7Jc++MQWef+RKlV4mpXq1f
	 cGydnWC85mfRLzi2KFOgAVzsaH33x0A5zoJwz+56QU1+HQDSJPDnaEDLfJ2jgMAd9I
	 zA4sXAs8RC27A==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Fri, 04 Dec 2026 13:50:16 +0100
Subject: [PATCH v2 25/31] mm/ksm: look up the folio again in
 cmp_and_merge_page()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-fixes_core_3-v2-25-9aad65727632@kernel.org>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
In-Reply-To: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
To: Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
 Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>, 
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>, 
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
 Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
 David Stevens <stevensd@chromium.org>, 
 Kefeng Wang <wangkefeng.wang@huawei.com>, 
 Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, 
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>, 
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
 James Bottomley <James.Bottomley@HansenPartnership.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, 
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, 
 "David Hildenbrand (Arm)" <david@kernel.org>, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1662; i=david@kernel.org;
 h=from:subject:message-id; bh=VWAjoizusvd/qCaOWqizRNyvGJdNVP38ifvDvTcdMuE=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKFtjO8eN9+x+HQxJ1fxGVX6Bd37NFfxhP38MXed5vV0
 5snrH2d2lHKwiDGwSArpsgSFHzf4OXLdbXVbnzMMHNYmUCGMHBxCsBEFt1iZHhlMb+G79HPU89O
 qr7SaVjb/PX/eVP3XftND9a4VR9fqdXO8E9/P4ut3CXzT3rb7bfuZpwbys75bsldm5LwvUnL3Kz
 sHXkA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Stat-Signature: ybnum33gx6p4gbjsnkdiy853omoh9fk1
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 851A480012
X-HE-Tag: 1796389084-969403
X-HE-Meta: U2FsdGVkX1/vvexpPYAS8Lof6xbBpcINFRIuzZ90ZhbBjEYTCHfUB5wY45m1ojBZiFvDur7v0qfx3XWjoa+QcmO32cKsoeP9bIICyYHubLRxqb7c7KQxKQQFHXCS9gd3k7goOIrz0KtEX8aULt+lS2sKipXTAlSvGMzU9uu00JfE4Mvn37h6spbwbNXNkE2sKi3QrCIjdyymQOa2hWwWJMXmCHqMdJMDOTLIeUov0RrbXv6q/LjsHroByWxyztFsCZzE1gNx5iy5CQkLPtdvmxgfdRbWrAjpYvBb8MEY/upQ92YyN2bR5IOWA48DxxvT+aNYR/PZcrzMhd8z2xC5GrwSOPdG+G5x0t41ZM1OPSaL+o9bXhyz4C4vd8J32D9qM7tJCM3b9CfOdzm5oiQvMeMIdkREhbsrCp6facZDXk3Di32h5Gs0O6HNBg+utZ9BkBXIuUgPEHSZKMU10TJP/RqpZtK8viXeWXh4560ukjpwUBYc6Pt4Ovce45o0zNoZ79LR0DvLdD7u8dhwnsxHqxjt98t5f14fCA/nWWTZvScxGbUolOmeyiEJCu5EahpHacoEO3xj6umB1EiK7dIy9aqFuL0UxWEXAb805CzIA8SpkDArOpgojkUypGEhye0sAiiaFn+UV0Yre2+YEF3EfERpTVxwyxQkLP+v8uEx6DU1UoCRMrQYArPbSHcIaSGPvlvBKX6DJb0NRVxoTgITcdbwxdDw2isti1tsjAgfCuCMpCMmjIhr9fhSLgycqvdBdmUqLL91aPUAT0pb+SQVs6TUo9wNFan0kxUKitrYkwBZDMRfjjgKsgTtciy49LewBqR1xEYO1p70Mc0Ifx0nPV606Cu81acYat87Tvi8s6E1U+8o7g9CqiZ2mcO9VclLtzRhpN8ZeuLrChGCAC5jeLj13AWW51AVFtYVtBnnuap8I6qbFucPg5ivQReo4EAUFSfX8EAHTTjLD7fQpoY
 Wx0yNMtA
 XXtwXjJVfUv+kkCPtOAXpr/76NQT1je8oWPsVTRttHmjOLkod4U2ksBPUA0ydZrg5n4WbYVsboerLqbG/AQRBF20ZLswY1dzceLqPaSIYHW9TYpp+LCa4X62xTYRP+idV0OUYw0+EGB+8s/nG+n9Z8bsX5ZcuacEsnXNMF6Dio4/Y8m5/De9PpeoihOP1aCckxMFlSINI1GEPn0yMKyDrilTxNkrx/+3QwuLoV6n/JyOqCe+EAvZUFevPqSVjlegZMVzJU+CR7oj1GdlLVY4sabtNMqc8OE+RkooXM2zx7zWPGgSgeFDzwoHyNYKlEzNvDRKAgpdH58ajJn9kQ6/rXtynijE6qJnQbaLO5Qc/u+nMTdeJNOROo+2C/LSOStoFLBDrO834WNLoOp8cvPIgUfz11TT+iycFUdaQFQ5hbVf5cyN8ZE7NuRjcwhD+SrIX8GJI+JqPJkPAVIOy5J+ssG7R6g+j+wkPdR/C8+gyDbUyXLT2+uyFrY143axmhuk2ZwIUcucjT3gRnedH6hioFQrj/Ao5b15rAyMVOfiz9jicwJfCC//GLy3dJNIpgUedN8V+LTlM8lpoP60kfDTJh5W62iJMBx1X3qkZIQbszrkqWYKq1Et4EdpflKQn3MwIos/JRNxRRl7AcVBlt5J3NIPSIQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Mason <mason@kernel.org>

try_to_merge_two_pages() gets a page (not a folio) passed and can end
up splitting a large folio in try_to_merge_one_page().

However, cmp_and_merge_page() does not look up the page's folio again
after possibly splitting it, but compares the stale folio against
tree_folio since commit a35d8872dae7 ("mm: remove PageTransCompound()").

Consequently, we can end up locking a folio we hold no reference on and
never unlocking it, but unlocking another folio that someone else might
have locked instead.

Let's fix it by looking up the folio after calling
try_to_merge_two_pages().

This has medium urgency, as ksmd can leave a folio locked.

Fixes: a35d8872dae7 ("mm: remove PageTransCompound()")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ david: simplify comment and description ]
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Xu Xin (vivo) <xu.xin@linux.dev>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/ksm.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/mm/ksm.c b/mm/ksm.c
index 444bb7bb62cfe..90cc83275764d 100644
--- a/mm/ksm.c
+++ b/mm/ksm.c
@@ -2361,6 +2361,8 @@ static void cmp_and_merge_page(struct page *page, struct ksm_rmap_item *rmap_ite
 
 		kfolio = try_to_merge_two_pages(rmap_item, page,
 						tree_rmap_item, tree_page);
+		/* We might have split the folio. */
+		folio = page_folio(page);
 		tree_folio = page_folio(tree_page);
 		/*
 		 * If both pages we tried to merge belong to the same (large)

-- 
2.56.1


