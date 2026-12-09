Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DF7F7606A338
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 08:05:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ea4mX/NG
Received: by kanga.kvack.org (Postfix)
	id 0F0576B05B2; Wed,  9 Dec 2026 03:05:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0C7EA6B05B3; Wed,  9 Dec 2026 03:05:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 003D26B05B5; Wed,  9 Dec 2026 03:05:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D49396B05B2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 03:05:35 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id DB3D8140341
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 08:05:33 +0000 (UTC)
X-FDA: 85523710146.16.B8CAAE7
Received: from mta0.migadu.com (out-189.mta0.migadu.com [91.218.175.189])
	by imf12.hostedemail.com (Postfix) with ESMTP id 383A240011
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 08:05:29 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="ea4mX/NG";
	spf=pass (imf12.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.189 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796803532;
	b=V3eeXG1zWLDJl8KQNbI9wX/1PUZFVItS7koSta/RU083EYXGKso6y7MtAerpFyevwN4BDr
	+UoYfkyuGghd3kSqWrxCv1jYAvWUsNWs6GqT+EDDts623fzRRkyZgrzP2993/mq62nLbho
	2bXfiwsHdswOhN7F6uDXe9DOT6tPd0Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796803532;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sgqkIiAeMkiON1D1k3JkjuiLpilX0q8xlTrA2EwBPAo=;
	b=6tONVu7ryYnRECW4XLjRu46puY+uiH8YZrwXMJSUKysUF0RFnrxIlgPIleTMXstoN/CsLB
	xDDjYWzEIbBwPfL7czkMPpvprSuCLfVQIAdRnp+9E2WyV8mfguoeGVN1e4sfCfH9+48etq
	a53xBEYOMbAhpYOSOwQIQPRLd1W5bR4=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="ea4mX/NG";
	spf=pass (imf12.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.189 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=sgqkIiAeMkiON1D1k3JkjuiLpilX0q8xlTrA2EwBPAo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796803526; v=1; x=1797408326;
 b=ea4mX/NG/uqC0PUv/5h8QXB8JKcUugWzq11XEzsbypJ24hmjZt4xGzCqXyN1ICgwV/1A3Bxc
 YomvkuOGLo0dgvyiaJmvEDXx5HguzEZ57y23jEg9iOqNp+/FrDKjWwKVAw0YbRtYuvQ6OkWRH0g
 sRFzFago7pTRKi1o9vs8lRBg=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 9468745e2ef5d767;
	Wed, 09 Dec 2026 08:05:23 +0000
X-Mizu-Trace-ID: 9468745e2ef5d767
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 3/4] mm, page_alloc: honour PF_MEMALLOC_PIN in
 alloc_contig_frozen_pages()
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261208-page_alloc-sashiko-fixes-v1-3-ee7f3bb197d4@kernel.org>
Date: Wed, 9 Dec 2026 16:05:06 +0800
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
 linux-kernel@vger.kernel.org,
 Sashiko <sashiko-bot@kernel.org>,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <DA334701-548B-4D61-9822-4C526198FBA6@linux.dev>
References: <20261208-page_alloc-sashiko-fixes-v1-0-ee7f3bb197d4@kernel.org>
 <20261208-page_alloc-sashiko-fixes-v1-3-ee7f3bb197d4@kernel.org>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Stat-Signature: ezti6eb9rfpi7n8cx37ercmbatmkddph
X-Rspam-User:
X-Rspamd-Queue-Id: 383A240011
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796803529-493288
X-HE-Meta: U2FsdGVkX18WlLvpzotDo0BniHbrq48zKZQ0BUDQe5FGyS4G3dhuJM/yOHIKFJKg2/JB6AfVRcewjd81MxNN/P5UHawxkzvcd82PDgMSRwTZ1mDd/rhPLOdfVW91TM+mC3Z/a7drfFQvny3YWdhpd7qLyDrUSSgjtxw/GrxAk07jJG65/D0AlB7NOU2e1eRg375sjxhzwZtrNUNWrzls80R7xIyz6kMyzumgizXwfb/A8bLnAkYfgh8ysfvk4gOftrdDgHfmAlR1fXcQ+O7dnA2s1dWQAUlLBYG/wBEjKLMPtztoEpy1IHXMxBpJwMKnz3Dn2FxnGdVzQE+hCdcdqQVh+NN3c6NtcAut1rCERBEIcrmviEGMJjRQk7VwD6D4/peEVG/qZI0cTW0Uqr7xNjqitOf36U7zS8R/Eohr/fzFp6p91LC5b70WPL5NrlW0kkRGIBqJzIl+G9UVGb7z2/332/WHaThB2nS78hoRumTjooqRNbRPaVSrhOyY0Qbuwhmj5IXZkkIjKs88eX/PgxsdoHj6gfPAQfa1Cpt/wMBQeOb0PX6xKn/sZHRrhhwO7e3WALG5EBHD7vNqhgfhQfFE/WcAFG3jybe/cVQzRObltzNrJFGv+y1p2Qlf4S2ntxj9ymDgjXmI0PquLBiGJ6NpGuVhDmjhTj8MaDVifLaGoDIPdJkq+wIKEVYSK0AeGJ6bEJNdsBQyQJMqIJ5PKtoXaVVV0V8hyK02CTYsexy/544iS2RsiKc1FYrnaqXABPLOErOkn5S1f0mr98tmkeLrK0TBsGDLnUKRlClck7UgUKMad7NZqgGfUu6ILUdMS+Z1boJQYoGUIPubnr6AJiY8YriDfSCIMJJTnKTH9zafK9XrzODj2lN1DJAPCxCFOkDXa10zhjRgjxroV5c+/5JmLoCzJ7yA6BHMJbS75niRqXiXB8iOwHPco3qbFKNMLk4gcFfF2Ty3C/YOABH
 DLkoTnwN
 qV2IJOGTaVpnDwOExxTd05/GECMoYWc3Moc0pOeqxBZetgx3dDPK3zf4Hgbuli2nOrLRxpJ0TmrDRuSVBar5Ql82EO5aLtZf89ptdelQcIg2/LUN+Lx2/6Ht8AhQ57w4JyNE3QVGI54vfHkjfIXA/wi0WBxj6/C1n6tg+p2AoShkRhIH9wNOkXBtU12DWh3lKCSgA6i04LxkP1pamj4f8zrO5rGz8+ABJDWJh6Zy6g/qgBT0xAr+XtuAfcG2Z56vk28P9afIq7v2ui1stGAyjsVVU2fSbgsM0LKdYIt9QG+W9maTMhGxI9z0MvwA507BcT1xasL0Ph+Jyv9HsCnnkHfEQYf3biWTxXutAAIeY/P15Zzx1SHXnJ83Y5MZGPxGGmy+biwudtGDWpAhb7JiZa+Cc+5BbXXgnyMJ1B9Y4UHekc4d4Hw5ycrfyVY4By+D3luMHuJ0kqdSKcJRRcTrR0DcoCJ0goRIurjO5Y4pjLAfBTuXmNxlzJvCL1Ha9dNI37mrBfNTIJYqrLZqnUI3KPfVn9P+rfMrHI5jYiJ15FeGWReCTHbRMilhTOH/tJw+BHph+5oUSf6yohFlyi6BY1Ra2QJmPJRG09gjO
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
> With ZONE_MOVABLE, gigantic HugeTLB overcommit, and the
> vm.movable_gigantic_pages sysctl enabled,
> alloc_contig_frozen_pages_noprof() in mm/page_alloc.c ignores
> PF_MEMALLOC_PIN during zone selection when faulting in a gigantic =
HugeTLB
> mapping under FOLL_LONGTERM.
>=20
> This can lead to allocation from ZONE_MOVABLE and later fail
> folio_is_longterm_pinnable(). GUP would then try to migrate the folio,
> but alloc_migrate_hugetlb_folio() does not support gigantic hstates, =
so
> the pin can fail with -ENOMEM, even if contiguous pinnable memory is
> available in ZONE_NORMAL.
>=20
> Fix this by applying current_gfp_context() before gfp_zone().
>=20
> Fixes: 9e80e66ddaf7 ("mm, hugetlb: implement movable_gigantic_pages =
sysctl")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: =
https://sashiko.dev/#/bug/linux-f06466c2-0ceb-47c6-8d67-87e94eb01b8b
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>

Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.


