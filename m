Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3D47A606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 11:21:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OBtuYbC7
Received: by kanga.kvack.org (Postfix)
	id 0168D6B05B1; Tue,  8 Dec 2026 06:21:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F098C6B05B2; Tue,  8 Dec 2026 06:21:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E1FE56B05B3; Tue,  8 Dec 2026 06:21:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C2E496B05B1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:21:10 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 5330C1A0AF3
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 11:21:10 +0000 (UTC)
X-FDA: 85520574300.21.7ECF9E1
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id B4AF8C0007
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 11:21:08 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OBtuYbC7;
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796728868;
	b=yBO5Q7W9xoyV778CeELvQ7qWevLWEF7XiBkP++7MISZfDuW5AwYQ/fACsKCnBPriXIPbC5
	l2EhM65TbD0FyWtkeKwRyZR5dvyx6QTIvZabB7dpz+xb3dgZAUsPUyoeOXOqveYachnGrl
	uVhsUDBaD3lMDf9PA5t6EBt4q0MWPLY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796728868;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SJdX4fq98nM4b1USsD40o9ucGeZxH71c3DW+6aI1vBk=;
	b=Qavf8W9zMzs5MgH8Wk26mZLL8b1cVfKUpvuVRZzsnvlIrm2CPQunygfA1T+ENHPFOqNUDs
	Cjsjh/Nbrk2IChmRLtX95JSIahxxnUbUWeL+Rlo2Ng3Txns0DWL9e4MxMINY6ufluTATR0
	vImtP4fmXC3AmTKhSAWDTJ43Hed+pEE=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OBtuYbC7;
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 624BF6254A;
	Tue,  8 Dec 2026 11:21:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 506431F0092B;
	Tue,  8 Dec 2026 11:21:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796728867;
	bh=SJdX4fq98nM4b1USsD40o9ucGeZxH71c3DW+6aI1vBk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OBtuYbC71l3Sefmc7cS1diYITZ7WY4nj8+js0sM+3lOXzQS4sVnea7b8Ed/3O2OKW
	 FSRV9xg//KbONE2dgF2Js0Tctn2Gq8346lz6e5noa5TlNSuWVVDYi9Arex+ehRDZdK
	 k8Y8gVLFPYtqFTg4oHUt8CJrX1zQoG61nG+QAfRB76EBMwZPq4Iub3Bs31NBBdg7yQ
	 FEy8V1UNIjvBNNq2ZG2Wilod0mu/5eJun9b0qJbhzds7BQMAwbWZJTB07eGZVkCGf0
	 SJh1gAuA9CMXOUS02QpQL/p70VcJrHe/s6Yvq9ksQgqZnVguhr23Nedn5tm2CesATG
	 xaQI5h9ejRaeg==
Message-ID: <sashiko-outbox-256263@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] mm: page_alloc: convert a whole block taken by
 compaction_capture()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?S2lyeWwgU2h1dHNlbWF1IChNZXRhKQ==?= <kas@kernel.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Zi Yan" <ziy@nvidia.com>, "Dev
 Jain" <dev.jain@arm.com>, "Rik van Riel" <riel@surriel.com>, "Qi Wu" <shijing.wuqi@linux.alibaba.com>, "Harry
 Yoo" <harry@kernel.org>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Suren Baghdasaryan" <surenb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Brendan Jackman" <brendan.jackman@linux.dev>, "Mel
 Gorman" <mgorman@techsingularity.net>, "David Hildenbrand" <david@kernel.org>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Mike
 Rapoport" <rppt@kernel.org>, linux-mm@kvack.org, kernel-team@meta.com
In-Reply-To: <20261207182441.2810512-5-kas@kernel.org>
References: <20261207182441.2810512-1-kas@kernel.org>
 <20261207182441.2810512-5-kas@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 11:21:05 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: B4AF8C0007
X-Stat-Signature: m5dgdhynax7ddrd3r1cchqp6nxabzcm9
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796728868-385694
X-HE-Meta: U2FsdGVkX1/kDpW/WYuQle/kZSBuX2MrT8aabyxa12CkWLE0MowCWm4QlZl4YQmjsz/SSyIGUp+xku2UF0XFIHvcuWp3eL0jjx03jSnjDVt7jcTyT9D/oXvOGYbwKB+kTVt4hF08uLRIM9vbqaE1Bj50vKnPytNw41C44rRGvlgOo5QAEpwV61nKwaIgc+o0zZv+phwDsSSg98ovMpxaDXA7n8rfNqCm8KNPQ4a1PhR0Dx1yOL1xm92x5PQX/ZALvOspKaOdTdSwmSDPvliIaG3gsvW9dqnP08HcjjfySHnOm7RM8q09RFnGrd2YvCS2uNjqe9BeOPITLQnUQSuB2fT2M4oZdTdM4rA3iwEIs5Jog7I3NdKF+WHk/Tu+6lhbZpRHTl93tf+MNASLGl9I9rg1HEKhk0V/2Vt6T9yaYJS6asaxH5GnnoOoII4TnQveOj0bxGEDiLShtEmxED3QBQD+GcThaALJ41LW7PNly99E1lBY2vwr+L6VbumFl/xOqCMx4y50D3ZXkEYS6ovZHx4GBxNqhIqFgb2KRv2eHhfZA8dLl9LAWgz6apVCcShWSLjGC/Samb23YSL/uwUY/XQBiNdrUQj4u4hcUmjd+mmx3RBysogp4vA77AkPJsyAOObPej0/IAiyMSN0vpltADP3vXBHDDMjJ2lVUXbt0Y8aFSo2fH+apXL2fTPFVJgBfN5cnddniY9BOg4Od5I0kDa5DsJRoq3Gaw97kmRxJXxX/7OpYfTzy3Gjvwo+G+8w+U3XTfYudOeHg4i0iXvTS40qcOTBPnxgsmZIWcMrh9fNF7f5f2+f+qb7l0z/CAZxyEgp+AvJHLDomWvZdoajco5XcNYNzpVX8yDoFCnJKPAleBZHq8S4xqYXOloGtPz5zqFfAL+qY+dqWLFuixvg4vnHDWsnZ7cbsyNP9YsbDnKVZew6wVYGjRP0H7oLVqu4v6uaZQoqVK3LYo3LxHo
 mw1jszbl
 uF9h9TlGMiliWrmjP6x/yhhBvAV9VUcPuNR0aS+G8N/4kRY3HmUuH855vGl1kxl2KBl5F328bUNrf1U93P2/xI+A3e55lpyBFQq7BvBBSF+VjkRuk8SF6boNbuZSrBNLJhE42QOj8JOSPW+oqh2GfakvMzE4UmwXOBc9ouHgel7e+/X+gbAIcpG/RF+s3WWGC1gqK8Jpw/1XvcSEi9Val8BU22qszc7J2/dWSS9N/Fuc19YLFb7NSZCH4KIC97liGQ9xduOyoFQcdm6IDEXYeJYEiHilIW8Rg/l+5ElrhsgZrogPyw5LVApvl/0cjF4q6EtGuIwj0Lvm/rWG7TFCBuvKoiAdHbheismupstFZGoDVonY4lsHZb8Ae1RD15FGvgxo6RqO5iX3bqL68ruHN/+0KWlvjWSe8w9zHqhrjFQ+i0OPze0fDfk53YsZzqeRrktKHKIVkYz9SgZSnIP6g+zKLUlH1fLZaQUm0RcWXC5xRwHIbvk+tqsRzUZBq63HiGFdmGoEAU2p6U66MNJoUxFuTzik+1T8Xdbn3llLo3DNLwe8SJzrPdrOaPyByl1qhq2a59CC2OJV2jPbxVsAGR64haQaLz5VGwKf2O2rpxKQPs/oYHMJvHBJf6mJCRI7mH7ylDbVPXhh/dnVAN/GGTX8ER6vp6XLJImdzaIePvS/KK66ExcyG5n5jBJ4iF6HlPzq5f3DIRval/vWTov6A050coZ95b0nxjYJhoojiV0t3EidOaGfNaQlmy+fuWuvMUOitggBOhtDdHUn2V8PA5xAMaQhR6ss1kRCpUMI1B0RHwPpD6HJQr8FEjM7/MniZ4r/j5SSU5e7OVTPmfKodv9rgFa/ayxztZQnN
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: compaction_capture() traces extfrag before converting
  pageblock
--

commit 1c3a639e35903a88d2d63420768ecb832d505598
Author: Kiryl Shutsemau (Meta) <kas@kernel.org>

mm: page_alloc: convert a whole block taken by compaction_capture()

This commit updates compaction_capture() to convert the migratetype of a
whole captured pageblock to capc->migratetype when it differs from the
freed page's migratetype, matching what try_to_claim_block() does for
freelist fallbacks.

> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index bcd984d4ef700..be4f1c07b5c22 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -774,6 +774,14 @@ compaction_capture(struct capture_control *capc, str=
uct page *page,
>  		trace_mm_page_alloc_extfrag(page, capc->order, order,
>  					    capc->migratetype, migratetype);
> =20
> +	/*
> +	 * The freelists convert a whole block they hand to another
> +	 * migratetype, see try_to_claim_block(). Do the same, so that
> +	 * pages freed from it later go to the right freelist.
> +	 */
> +	if (order >=3D pageblock_order && migratetype !=3D capc->migratetype)
> +		change_pageblock_range(page, order, capc->migratetype);

[Severity: Medium]
Should change_pageblock_range() be called before
trace_mm_page_alloc_extfrag()?

The mm_page_alloc_extfrag tracepoint derives change_ownership by reading
get_pageblock_migratetype(page) at trace time:

include/trace/events/kmem.h:mm_page_alloc_extfrag {
	...
		__entry->change_ownership	=3D (alloc_migratetype =3D=3D
					get_pageblock_migratetype(page));
	...
}

Because change_pageblock_range() runs after the tracepoint,
mm_page_alloc_extfrag always records change_ownership=3D0 for converted
whole-block captures, unlike __rmqueue_claim().

Calling change_pageblock_range() before trace_mm_page_alloc_extfrag()
inside a single migratetype !=3D capc->migratetype block fixes the
tracepoint output.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207182441.2810=
512-1-kas@kernel.org?part=3D4

