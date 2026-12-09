Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1A4BE606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 06:40:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=v2vdNZB4
Received: by kanga.kvack.org (Postfix)
	id 363E76B05BB; Wed,  9 Dec 2026 01:40:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 313876B05BC; Wed,  9 Dec 2026 01:40:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 229496B05BD; Wed,  9 Dec 2026 01:40:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id DE5DF6B05BB
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:40:31 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 98D91C022F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:40:30 +0000 (UTC)
X-FDA: 85523495820.02.9C453BB
Received: from mta1.migadu.com (out-206.mta1.migadu.com [95.215.58.206])
	by imf14.hostedemail.com (Postfix) with ESMTP id 7A77A100011
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:40:28 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=v2vdNZB4;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf14.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.206 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796798429;
	b=OW6Rdw4WeXOxA3ci1/TfRD3wxw6n8KVcVFkdHVsmtloLqMs7TKfcEaGCOBlN4F4zL3yMyU
	V2Zu7ERAk2gKI5SIA/YsI1AKkJixUUzqO3WafalLb5/PjfVuRqJ4/0Ok2bUfMpMzmfdGXa
	AaH0Pjqb2LD9FTqTA+SermlMteswJ/k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796798429;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RZiZ52AdSlx0JgdAkXxBnTTMRALQ3Wggnti29sv1oXI=;
	b=P0+JisjzEA8x/YucqkIqTmB21x8eOVt8WJOmtreUKIXA0MudA5TpbAJJYmoxJEdMTTBTpJ
	XRXvHFzRKcBvuiEBrWdiJIwFJhir5C412aAnBBic3PtaieXD4UaiIN+nHB+jmcU+/xNxjz
	k4rjFDeUHVwB1GjwuelqscVq2YvDR0w=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=v2vdNZB4;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf14.hostedemail.com: domain of muchun.song@linux.dev designates 95.215.58.206 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=JN1UjwCJQndfG5PV0i2ex7iy0ZecjhLxsEGZI9aKuqI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796798426; v=1; x=1797403226;
 b=v2vdNZB4y7uwG106ZE8CyYeJUyelAnn4kWn1RVIAuOgG5BV2kpaq0DWyLUeeyE/30c5UBLxb
 p/yUj22N8A4PsLNky5t/6WJGqXdKsaNrAoFiHySZGcLVKZY8OT1K/mw7ZofWHZtnIWCh+gpL5o/
 ijXbwB3SpRQovmzsm5X1ZuUw=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id ba1303b91c387ec7;
	Wed, 09 Dec 2026 06:40:23 +0000
X-Mizu-Trace-ID: ba1303b91c387ec7
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH RFC 4/4] mm, hugetlb: prevent allocating hugetlb_cma folio
 when pinning
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261208-page_alloc-sashiko-fixes-v1-4-ee7f3bb197d4@kernel.org>
Date: Wed, 9 Dec 2026 14:40:00 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Alexander Lobakin <alobakin@pm.me>,
 Mel Gorman <mgorman@techsingularity.net>,
 "David Hildenbrand (Red Hat)" <david@kernel.org>,
 David Rientjes <rientjes@google.com>,
 Gregory Price <gourry@gourry.net>,
 Oscar Salvador <osalvador@suse.de>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Kefeng Wang <wangkefeng.wang@huawei.com>,
 Usama Arif <usamaarif642@gmail.com>,
 "Harry Yoo (Meta)" <harry@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Zi Yan <ziy@nvidia.com>,
 linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <6B320ABE-A8E2-47EE-B8FF-5066ECB52BEC@linux.dev>
References: <20261208-page_alloc-sashiko-fixes-v1-0-ee7f3bb197d4@kernel.org>
 <20261208-page_alloc-sashiko-fixes-v1-4-ee7f3bb197d4@kernel.org>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: rgei4cgjgh3cqdk6bzq9oboztbj17dy3
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 7A77A100011
X-HE-Tag: 1796798428-659749
X-HE-Meta: U2FsdGVkX19Ug6d7jBBBaG8psi81D7pFTaVbRm3I/v5LArXZRdRU3PSuuoYPBSZNgVH7VC7U8E21amcsGpQxD88hmPbnkqUY/dW2p5Eo4uS2tPLgxr77s34EtDfln/6YetzuyFR0sbpKB0kG833EAfWhtUn3TENHENNjU6xCaNEy/BGESsXsLa7do5Kdttge1GyF8XHRc7KTPdjss9qB92OMbZEA+SKlBUS38G3OSw9Y6JaI4zS0CUH9eSzyLFw/B4ITZsX3WiviWtLxeZYeNzbJgTkEh7PMfx7a7rs1mpHRQRK91wX7+kw2fL+O8D6Vw20PjxnLZ0Gk4Os3jAfetcNxXohSU520HYFcQ++jiz3igu/WvK2XQM8g8aS40FCDn5NJbuJ+Km7nRaFURfCcd2hYOyfLb8M2JMFb+FFhP4Bq1AqWCSD8tz04i6B3/CwbNeAOeYoM/APVsYGNiqdRXjIj4DuAs3hkbCk4IR0b59RtowVJHAgmKMPlBqJnhi/iJTmOWGhqiyRmfch82gBVd4gaiFtwrUMtIijAA8490+wxrsMfsBx+RrWeP7MKavo+hfbdEJXhs87T8ub6CeNbCumXHDBKft5pREj6biX3yyDqSbqhuuDCJqZXeAo3btqTj8w5tzdOrkdhUKOmt55R3qmzXr6j1ZhPfuAJp8JJBBFOtrqtz4hSoOY8krnNMXP/PenpqkidNLM4sYttBJjJJtfbTA66IXuGp5mMKFno/vp9tb2j0e07Zw8/MbcEkL8rxJ83BVyVf7RMHf69c70aOsFojnUdF5tjUfXCucpcJWtHfc8xWHLdGdxtwNnw7zymN/TfwwhUTg3dyIZqRXqB5G0rUOXwYomsm3SzWrGcL3RFCU9Bqj4YvSWYR/U7w+1ZEHBQMI516R7breihl/qruNE/w2339sr+oq5bRZCCJmZ4mJ3E2JRJ0dc1FTS4su7SRUzN+JIjOTZNqf+xJUz
 xZtTmpki
 l6QIzj6ltWDmSxWgwoEqDuix011w/tjUQfrcZd+SKjs3vPL2K2SQOfe0FGP39vaaHkvW27dxXsM7eIIg9rOdMJtKsiyH4ptNajzrGkAGnSDtQ+/Nrl97rEhvP5QAuup+JUNjaDofBGn5WhQtESAdUVml8jEKPMU7Durs8dRAcpuiKAznIWIxDqaQO4MmQMcX8xyNQbLCxJzV3N4JOxzRzK5s7DPxEOG+Vho4JyMQzd8TYqqfHgnpD9y+ignEE7OtJ/WE1H59eVaXawZmMLbFngbjeftLFBQmiX0H+Og/E7NJqrbJL6z9kXeiT5wPBLXqbsfPy9h1cfthHqIWUNNjocj54Aqk8Dtvl13fGFFrR3Z63zuLrJmd21X2fUIENJ7LaTgAUbbL+WmRFrdeTzW8+wH2vGPkQgPidFP3mLfbXz0cRqa2+1I6fCEGe2VMIezOuAhUu3wq2y+/laf/wLCwe8+B0dtJsy1XeBaH0b42m5drIpfzjdJocQR8NSetyrtPPamNzM9VD2afzX2hT+/Q/7ehtUJcud48mr7RB4UpRvNSaUYaE7nESmnO9T7b4L3GbYTVJ/KFQa2C7vZ26r+oRbIklPwYaR88Uh+zU
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 9, 2026, at 02:12, Vlastimil Babka (SUSE) <vbabka@kernel.org> =
wrote:
>=20
> A local LLM review of the fix for [1] flagged that with hugetlb_cma we
> can also allocate a folio using hugetlb_cma_alloc_frozen_folio() when
> pinning, but these folios are not pinnable.

Hi Vlastimil,

Actually, folios allocated from hugetlb_cma are pinnable, while those
allocated from other cma regions (or MOVABLE zones) are not pinnable.

>=20
> Fix this by checking PF_MEMALLOC_PIN. If the fallback to non-CMA range
> succeeds, the pin also succeeds instead of a previous -ENOMEM.
>=20
> This however doesn't address the case when the folio was already =
mapped,
> so the pin will still fail in these cases.
>=20
> There is also a user visible effect where pins can now fail with
> -EFAULT instead of -ENOMEM, when a non-CMA range can't be allocated or
> hugetlb_cma_only is set.
>=20
> Furthermore, in hugetlb_wp(), when the owner of a MAP_PRIVATE mapping
> fails to allocate for COW, it calls unmap_ref_private() to unmap the
> folio from child processes and then retries. The comment there notes
> that a child may be killed if it later faults.
>=20
> Before the patch, a pin-triggered COW in the owner allocated a CMA
> folio, so that path was not taken. With the patch, when the allocation
> fails, the children lose their mapping and the owner reuses the
> original folio. The pin then succeeds only if that folio is itself
> pinnable.
>=20
> [1] =
https://sashiko.dev/#/bug/linux-f06466c2-0ceb-47c6-8d67-87e94eb01b8b
>=20
> Fixes: eb02f14c4a2b ("mm/hugetlb: allow overcommitting gigantic =
hugepages")
> Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
> ---
> mm/hugetlb.c | 9 ++++++---
> 1 file changed, 6 insertions(+), 3 deletions(-)
>=20
> diff --git a/mm/hugetlb.c b/mm/hugetlb.c
> index da5d04edf7c1..664bacc41d59 100644
> --- a/mm/hugetlb.c
> +++ b/mm/hugetlb.c
> @@ -1364,9 +1364,12 @@ static struct folio =
*alloc_gigantic_frozen_folio(int order, gfp_t gfp_mask,
> {
> 	struct folio *folio;
>=20
> -	folio =3D hugetlb_cma_alloc_frozen_folio(order, gfp_mask, nid, =
nodemask);

So the problem is in alloc_contig_frozen_pages_noprof not =
hugetlb_cma_alloc_frozen_folio.
We should fix alloc_contig_frozen_pages_noprof. Something like:

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index aa1ed599c7c6..589ec20791a7 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -7614,6 +7614,8 @@ struct page =
*alloc_contig_frozen_pages_noprof(unsigned long nr_pages,
        bool skip_hugetlb =3D true;
        bool skipped_hugetlb =3D false;

+       gfp_mask =3D current_gfp_context(gfp_mask);
+
 retry:
        zonelist =3D node_zonelist(nid, gfp_mask);
        zonelist_cookie =3D zonelist_iter_begin();

Muchun,
Thanks.

> -	if (folio)
> -		return folio;
> +	/* CMA folios are not longterm pinnable */
> +	if (!(current->flags & PF_MEMALLOC_PIN)) {
> +		folio =3D hugetlb_cma_alloc_frozen_folio(order, =
gfp_mask, nid, nodemask);
> +		if (folio)
> +			return folio;
> +	}
>=20
> 	if (hugetlb_cma_exclusive_alloc())
> 		return NULL;
>=20
> --=20
> 2.56.1
>=20


