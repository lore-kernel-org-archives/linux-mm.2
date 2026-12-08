Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A993B606A69B
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 16:35:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ARG712Y3
Received: by kanga.kvack.org (Postfix)
	id 76C566B00EF; Tue,  8 Dec 2026 11:35:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 71C296B05B2; Tue,  8 Dec 2026 11:35:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 60A836B05B3; Tue,  8 Dec 2026 11:35:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 15E6C6B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 11:35:50 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 1ECCC40144
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 16:35:49 +0000 (UTC)
X-FDA: 85521367218.25.E43FB75
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id 198A91C0011
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 16:35:46 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ARG712Y3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of kas@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=kas@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796747747;
	b=4zamPjk8WeCpwuhNEcHYQ+nyjyJNYd/p+e8zNU8xkc2PTznalpthb8yeMVVTAWRZYNNEf7
	parxN0xOlL+STZd65OLTeUr7JbRJg8BtPBJdZ9IQNe99ufuHiUU5BlQsChO7lmvfqfd+7o
	v2uaYhO71f1G+EoMeXXrw5efeLp90u8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796747747;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sjzAx/MWfhtmOfjoLp+8pTXpW4NNkN6Yox176oySovQ=;
	b=jvB17ReytwgZ1k5816q0btW3KDzCuJX4U2p3+JlPZF3P86l29U9BpAxknVN2WFN9KPiUQ0
	cweWk7d4RPcDtdRSyMtfb5gSbyPYoBmoo5eOM7WDEyPRZzmvDvDVJ7SGZrZGRgQG10WNXd
	eUFJG8M8h5AuoRrgMIgSnpPneHpwUIk=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ARG712Y3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of kas@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=kas@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8528E626E0;
	Tue,  8 Dec 2026 16:35:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F88C1F00936;
	Tue,  8 Dec 2026 16:35:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796747746;
	bh=sjzAx/MWfhtmOfjoLp+8pTXpW4NNkN6Yox176oySovQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ARG712Y3kFpECcEq78u8Ia0hZAGzYEhkmSK7XO5gDpleOJYpMQFQKovEbvwx4IsW+
	 HyKbq3DkLOGTKEkidURF9uZiEOuzz/pWXClpWBfXSqh/bzaVjJw+U7doPr6Pvj/DSx
	 7LfGgbI0l+LZT+N7RkFkFBxzPewuNZOYUm0gXEXnl/8ty97sthC/37LZZWDKNRuXNF
	 e8uMbztpDf481TSGR9aukBMcjtud6Xn/R5mcr6pXShBMpgzfzBV39R8bvoJVMUt9Y3
	 NlDecH+SHq0TTIBKGWGDr8mRhVmXG37M4aNfkLfBntAZ4xXBkiDs9EzgE0ENJJdSRi
	 WjxOSDfyWUdzw==
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfauth.ams.internal (Postfix) with ESMTP id DC473198003A;
	Tue,  8 Dec 2026 11:35:39 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Tue, 08 Dec 2026 11:35:42 -0500
X-ME-Sender: <xms:2zEYa6s9IU81R7tI4_GiOMJJdSqrthBGkp9pjdXynIMTmagXhYyLxw>
    <xme:2zEYa60CctBKKMFWpSdakljTUGaV8aPHBOnZd3Gb6JaLHqQop1eWiODEq06fSiVQu
    GA_4q5zNumTdFeHfoXNG-2JkpaDggixryZril9qCghI25UlCEh9Dzft>
X-ME-Received: <xmr:2zEYa_KXH9mZpGAKmZfO96doGKs8h0VKfX7VjaEKrfNxMOgaF4SrsOuU6XI>
X-ME-Proxy-Cause: dmFkZTGn14oXAA7kN6P26oGVZeXtV02CWCTW0A8s3A0Uks/AJ6hIAx4vpJZHSOmAbfOrzv
    iX89cfb6PCFqW3fgnkoOO0oH1IcalmDE+QkTbJtL8ls5uRJ6XMWFxmKfUhhIikSwTAfEvO
    qa4PyF1YotgzFC3hkZI4uA51Y3UiwhaGD9O0laVwDzbcoEK6SzbpyD5eUtGtHtC4+DdmEZ
    Mo1jJDIoUMK1C7nVupl/t7M3VmxcHom2rQIH7byikIbMAmwMUpKbM/tJPB1JVC96YARJW+
    9ibB6NB2OjGN8QCK6Ai12YAKDWlhdtK9cgccAWqjeBRV7aSl+E/jq7fGPG6GrnMHzbDGNJ
    6oKDxUnUtqh9ZG3xO2QK4/5gm6El22AoRPTa5Yi5RQT+5byuDqF9FEOiGsvYknefLoXEz9
    B1V8HEb4yrfTKPsCev4MMTFAUJ4jcGxM5zHnYQyDfZtpdewwycRIj5am8CLL+tkQhNoA12
    6AOvqmPgPY2/ePVZfZhQ1LMRRrGCsZN+1E3gONoiTaPeTec8CXfQ0fTYOtJRgGKwzGdgpY
    2ZkyyatgG3nF9TKZMoi7jS4cF57NCAmx90z4+v5eTbXO+v6hWADvRkjhd8ohHAHg16d0Oi
    NgyuF7AF8GOTFMIq9P2Ou1u137/ACGshvBgTRGJXuNB6asDBQWc340Devrfw
X-ME-Proxy: <xmx:2zEYa89lejcNQhxlU3h6joxp8hghX2qOUVRUy733fQluoczYfAzRlQ>
    <xmx:2zEYa2g-EvkzW1XZmhLHoC8qr01C6Ny-24ngMcYLohP9l6c-Wbj0wg>
    <xmx:2zEYazwsG8eJBMqzXyRdfLItjZsO-YnuDrTKHEe2DRfKtK3_ug5QGg>
    <xmx:2zEYa9qHwcfFxiNSocDB2ts58XH-Kni5UlvJw5fvKFpiFo-yBXxW4A>
    <xmx:2zEYa34O0QnXN7seiWJpMOqEK22zufH5Ho0bj3_mBHzXFe2IMDuGP23w>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 11:35:38 -0500 (EST)
Date: Tue, 8 Dec 2026 08:35:37 -0800
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: Zi Yan <ziy@nvidia.com>
Cc: Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Dev Jain <dev.jain@arm.com>, Rik van Riel <riel@surriel.com>, 
	Qi Wu <shijing.wuqi@linux.alibaba.com>, Harry Yoo <harry@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Brendan Jackman <brendan.jackman@linux.dev>, 
	Mel Gorman <mgorman@techsingularity.net>, David Hildenbrand <david@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Mike Rapoport <rppt@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	kernel-team@meta.com
Subject: Re: [PATCH 2/4] mm: page_alloc: make compaction_capture() honour
 ALLOC_NOFRAGMENT
Message-ID: <axgwtyQINYREl4M1@shutemov.name>
References: <20261207182441.2810512-1-kas@kernel.org>
 <20261207182441.2810512-3-kas@kernel.org>
 <561A9649-888E-4DF9-956D-817010DD0FC8@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <561A9649-888E-4DF9-956D-817010DD0FC8@nvidia.com>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: sypdcciu3oxbo1oyy7kgikb5ya8e6s1i
X-Rspamd-Queue-Id: 198A91C0011
X-HE-Tag: 1796747746-210538
X-HE-Meta: U2FsdGVkX1+QP/4W06MUqM+mU52E0xcu8lbQOxE2IgciS6FIlPrrvRLvhqDIcC/UzWbDDpmyomHMjr5tI9tm4bpLCR1quOA4Q4lS6WstK1yfdqcL35OzvhHOk0xFoRGrZiQTAR4gw8HiqfBQoNks97vIs34cDWTZPDkWNTu0h/UrxVQ1U5c1NkkxdYFv/4uadbVTqHlwWDJj91Z72zseE+ff+suVodB1mJRv5AunNx7uoJcxAOBVtgt47yZMjBXpVaM0U8grrEx4hw7BwdFNlG+pl6CCifiAPOYtZaK6Zs/FcEcHrSav5jNNKTNx7kiXBqxVLvnmDmu0GNpVdtgDwO84xWmGv885AabCJJoTmAzgt15w8MKiJ5FF3tY8XbStIVAGr5dmpY+1dnLVwncFYqV5LluXSiYWheidfeeg41tfAg1abSxEsgSEsN7clMIPssBL+hIWo7NU7hbgdrJml/1tjOSx/6oyj2q8+YRjIB2IIpog/ndYnY0+cLcOEPyNiLiA0eyLuqH6PuK9d2OXxCyT+j3AHk9l/ZAw+iXq5mMxwbu0EXEFiHGkqw/hP6IK13Rvvd8CDv6MGqXLmZEgI+3KYm3ryZXZPwMFN3/DRJdJfy+SCQeBF9pbypjH8qC5nto/4319W/wdx5dBzcn0+JIUy8MfOEDBuI1lg6MbieCGNWP1elIG+QWxXAhfEw2B+fPtMePYm+THDPYJxMiiFF1SNgYxmcqItixOOCk18osbmsxijHrDmUQS3pa4t85W1x9sONo2KR46YEuQmu3Tl9p6fsLmiFr9zFgKy8DQZ/LKQkO3rXmPjTVMVUXy5g4TRqR1zbEIXbNkFq6FfRLTkbGas2rAjzqRmkzCbveEeF9gYfI/Ab2iQTOi8bY/3csdpNALF/jgvdBpcQjbqzneDwAr+TRqEFYo/Pjl3fO3BxLrUl6HLgLII8DjaYWbAEbspMxm2B+/9djz6ga5Yvc
 69Rg6XXf
 QE6p40YYvvycGNDHq/uJ4evPhF+udri77UFTs3RAiExcxvwTS42WocR88o0bv9X4MJONDk5VNjxw7C9l2e9HyBawWIVNLjkiY3icd72+uDMSOe1gB3jLcX/Mrn94cK4u3TA8L8nLMEPbQIoSASi79jvQ6V8wDlUwNmtPErvfw/LdOAdFMpfXKpb3qA+zCtU8luAfmdbgg3Q1kXyyjHp2neztpU7XDFxzk/chvNYE8AsPmJ9P5/kuiZlOxdPLZviqqDwFIVuy+mK5f2xgq3rQduOCYMZ2b67O4YjH2C8uXdP/z9z0WzA8s6RZJLWBQY8t+dr1p+qyHIDL0SvWKojYYJ9yg5IFPG4zbsf1Of2cW6l+WpGlCEUEmD54CFnwGkle1branhQ35c1aBxzj/W+HkpbsHjnm+M9Jeh8P/dZGiZ+VjWRfY2tleS6yjCigTZotcrbMUYowgYy2oXgOsUk16tBxEPWUpx24/XbmscHoX5JRrN1QqvirypM7zBBDAy26dMOtiEC0c3OLC0at4YmpLLdZV+z/ClM56poQ8
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 04:49:41PM -0500, Zi Yan wrote:
> > diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> > index 0d637b993df0..0bc2c81fe8f8 100644
> > --- a/mm/page_alloc.c
> > +++ b/mm/page_alloc.c
> > @@ -739,6 +739,15 @@ compaction_capture(struct capture_control *capc, struct page *page,
> >  	if (migratetype == MIGRATE_HIGHATOMIC)
> >  		return false;
> >
> > +	/*
> > +	 * Under ALLOC_NOFRAGMENT the freelists give a request below
> > +	 * pageblock_order only its own migratetype, or a whole block to
> > +	 * claim. Do not hand out what they would refuse.
> > +	 */
> > +	if ((capc->alloc_flags & ALLOC_NOFRAGMENT) &&
> > +	    order < pageblock_order && migratetype != capc->migratetype)
> > +		return false;
> 
> (alloc_flags & ALLOC_NOFRAGMENT) && order < pageblock_order is used
> in multiple places across page_alloc.c and compaction.c. Does it make
> sense to add a helper? No strong opinion about it.

I tried, but I struggle to find a sensible name for it.

own_migratetype_only() is the best I have so far. Other options I
considered: fallback_too_small() and whole_block_only().

Any better ideas?

Something like this:

diff --git a/mm/compaction.c b/mm/compaction.c
--- a/mm/compaction.c
+++ b/mm/compaction.c
@@ -2378,8 +2378,7 @@ static enum compact_result __compact_finished(struct compact_control *cc)
 			return COMPACT_SUCCESS;
 #endif
 		/* An ALLOC_NOFRAGMENT request may only claim a whole block */
-		if ((cc->alloc_flags & ALLOC_NOFRAGMENT) &&
-		    order < pageblock_order)
+		if (own_migratetype_only(cc->alloc_flags, order))
 			continue;
 
 		/*
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -755,8 +755,8 @@ compaction_capture(struct capture_control *capc, struct page *page,
 	 * pageblock_order only its own migratetype, or a whole block to
 	 * claim. Do not hand out what they would refuse.
 	 */
-	if ((capc->alloc_flags & ALLOC_NOFRAGMENT) &&
-	    order < pageblock_order && migratetype != capc->migratetype)
+	if (migratetype != capc->migratetype &&
+	    own_migratetype_only(capc->alloc_flags, order))
 		return false;
 
 	/*
@@ -2413,7 +2413,7 @@ __rmqueue_claim(struct zone *zone, int order, int start_migratetype,
 	 * i.e. orders < pageblock_order. If there are no local zones free,
 	 * the zonelists will be reiterated without ALLOC_NOFRAGMENT.
 	 */
-	if (order < pageblock_order && alloc_flags & ALLOC_NOFRAGMENT)
+	if (own_migratetype_only(alloc_flags, order))
 		min_order = pageblock_order;
 
 	/*
@@ -3692,8 +3692,8 @@ bool __zone_watermark_ok_mt(struct zone *z, unsigned int order,
 			continue;
 
 		for (mt = 0; mt < MIGRATE_PCPTYPES; mt++) {
-			if ((alloc_flags & ALLOC_NOFRAGMENT) &&
-			    mt != migratetype && o < pageblock_order)
+			if (mt != migratetype &&
+			    own_migratetype_only(alloc_flags, o))
 				continue;
 			if (!free_area_empty(area, mt))
 				return true;
@@ -3724,8 +3724,7 @@ bool __zone_watermark_ok(struct zone *z, unsigned int order, unsigned long mark,
 			 long free_pages)
 {
 	/* Serving an ALLOC_NOFRAGMENT request needs __zone_watermark_ok_mt() */
-	VM_WARN_ON_ONCE(order && order < pageblock_order &&
-			(alloc_flags & ALLOC_NOFRAGMENT));
+	VM_WARN_ON_ONCE(order && own_migratetype_only(alloc_flags, order));
 	return __zone_watermark_ok_mt(z, order, mark, highest_zoneidx,
 				      alloc_flags & ~ALLOC_NOFRAGMENT,
 				      free_pages, MIGRATE_MOVABLE);
diff --git a/mm/page_alloc.h b/mm/page_alloc.h
--- a/mm/page_alloc.h
+++ b/mm/page_alloc.h
@@ -64,6 +64,17 @@
 /* Flags that mean GFP_ATOMIC */
 #define ALLOC_MASK_ATOMIC (ALLOC_NON_BLOCK|ALLOC_MIN_RESERVE)
 
+/*
+ * Under ALLOC_NOFRAGMENT, a free page below pageblock_order may serve only a
+ * request of its own migratetype.  Taking it for another would mix types in
+ * its block; another migratetype's page can be taken only as a whole block.
+ */
+static inline bool own_migratetype_only(unsigned int alloc_flags,
+					unsigned int order)
+{
+	return (alloc_flags & ALLOC_NOFRAGMENT) && order < pageblock_order;
+}
+
 /*
  * Structure for holding the mostly immutable allocation parameters passed
  * between functions involved in allocations, including the alloc_pages*
-- 
  Kiryl Shutsemau / Kirill A. Shutemov

