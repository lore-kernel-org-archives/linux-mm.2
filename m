Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6B191606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 03:11:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y0kU0hEx
Received: by kanga.kvack.org (Postfix)
	id 814946B05B3; Thu, 10 Dec 2026 22:11:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7C4896B05B4; Thu, 10 Dec 2026 22:11:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6B44F6B05BD; Thu, 10 Dec 2026 22:11:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3FEAE6B05B3
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:11:44 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id AC36C80912
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:11:43 +0000 (UTC)
X-FDA: 85530227286.29.EFDC44C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf10.hostedemail.com (Postfix) with ESMTP id 01148C0010
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:11:41 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Y0kU0hEx;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796958702;
	b=GrHOn3sweTffw/NBIJSyhEdYUmjfVjnV4CMu/LjLoaiTdgTpkTQgG2cWqV5eUSNi7Jd9RR
	W2jjIfANLDNWnwu49q0+CZPWb+bsmxqubjiLEIlXI7w1OHKFeSScJ0VIL3gMZcHTuO2fVj
	bwLF/rowavoAKZe2RLTc4DX4SbRlCy0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796958702;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XyLLn8b1HUctLpi4MQMBBjcakKYybsPxBUxpfePqS2U=;
	b=HGvBjdOoP7+wxwRTH0MnV7a2o4aQRvoXQmEJQsLmZDjMQW3h3KS1svwYj2ICBC4D+q7Bzw
	L/3Z1LwlAQu4u/EU8e6KcEHcQCD5JsgHwLXYWlWeeY7HjLi99ohrCfuMU6WOT1MVyDkDuO
	8EckbnyRqFQFnNsO/t+yCHxg03vYe2o=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Y0kU0hEx;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B8B86601C8;
	Fri, 11 Dec 2026 03:11:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 953351F0093B;
	Fri, 11 Dec 2026 03:11:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796958700;
	bh=XyLLn8b1HUctLpi4MQMBBjcakKYybsPxBUxpfePqS2U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y0kU0hExyp7EheIcwp+OHi5tC7oLx0597QXAdu4iJI+qAjunNt2JOz/0bZZ9Chw32
	 fcJ/JCE5Rm5tJY/Wyzt2XPXRWsvql3KKaupmrfB0w1LVL4efAeFSl08FPUeazZgz5I
	 Wzy3S5oULO+mIiXACGjsHNnh6S+p3MsBYf2CGTqG+FGy0MpUW1Ivwnsh/s42Hxfo4P
	 dYeJiiTdvj+G0zYFt6ZUoaTfXe009btO3HhV0u+UunXP/mC7Uufw3sQmtmOgVWggZt
	 63NisT+c/J2RSAs0Ufj1c3po4NCzqCa1ExmCYueqGwSV9OCcB0H89sAnerU17SPqzf
	 Yuvl9r0Lv4Klg==
Message-ID: <sashiko-outbox-262427@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] mm: vmscan: honor the page budget in scan_folios()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hui Zhu" <hui.zhu@linux.dev>, "Andrew Morton" <akpm@linux-foundation.org>, "Kairui
 Song" <kasong@tencent.com>, "Barry Song" <baohua@kernel.org>, "Qi Zheng" <qi.zheng@linux.dev>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Axel Rasmussen" <axelrasmussen@google.com>, "Yuanchu
 Xie" <yuanchu@google.com>, "Wei Xu" <weixugc@google.com>, "Baoquan He" <baoquan.he@linux.dev>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Hocko" <mhocko@kernel.org>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Chris
 Down" <chris@chrisdown.name>, =?utf-8?b?SmFuIEFsZXhhbmRlciBTdGVmZmVucyAo?=
 =?utf-8?b?aGVmdGlnKQ==?= <heftig@archlinux.org>, "Steven Barrett" <steven@liquorix.net>, "Oleksandr
 Natalenko" <oleksandr@natalenko.name>, "Brian Geffon" <bgeffon@google.com>, linux-mm@kvack.org
Cc: "Hui Zhu" <zhuhui@kylinos.cn>
In-Reply-To: <632c83459906353d482dbbe35f7dcc2d224feb8e.1796872040.git.zhuhui@kylinos.cn>
References: <cover.1796872040.git.zhuhui@kylinos.cn>
 <632c83459906353d482dbbe35f7dcc2d224feb8e.1796872040.git.zhuhui@kylinos.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 03:11:39 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 01148C0010
X-Rspamd-Server: rspam03
X-Stat-Signature: nick653y3faotjicf9kqnbafnmncx4bm
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796958701-474612
X-HE-Meta: U2FsdGVkX18IgXC+zHDifjbq2LmduCex8MZFg0tckTkh5s0Qv5/ExndU2HgkIAQi8z5Ot53UHeOW2Lv+gaqyJIHdUDxlqXdGueawAEiQ08fvIMsS8iwInUYopL+SEqqFw0No0We6TOdS58OOWXqUfcqZIgpfxHOiaGvwT2ocewmB+++rYU/GgICjiLxY3FoQW64+muTLzcCXeoVxrpTx7AObT+noV9781uqph62mBFVP4MVfQs9d2IEn/pGyrNTUJsDKAk9SaDmvLPuOJEJ0jh+6KzrLhc7SkPOPcmvCezRVhLwJ8UgOAOiLuRXDBBiRj0XuJhqQxArOJFz0p+q2k1u2Q+pgqLhXY/DXBcUUeWGZN/djdPBlEfWoIqQuhGxR9QPtYLSpnyq+65VLeYHNxDUkcHEWCkZlPMe+ZcJJ13FFSjFBSnuBCqOxFXV3I0UhbP330Gp/J0gg3cvmHWgsj5ETIeoNWBvsb/iJysbmRMeVmpiYUGNmLKAFfIaeeaWA6EvSevXUlv7GnUxodh9sPpfPkCeSvtikD0Nxy+fqSZZUcSHOVmWYqJc66/yz3eMudXUF95B3JA6mH06WgM9Q+tZlSwacvDGTbartmWpbc1h0jy6FoM7Wmqdb3ziFHgHD+xwMbAnT+MmXLjyYv46S88filnlkNXw/haLG57k2lLeUfc1dZcqUq5rcTFkUvauI4b5QCh+T94S92ruPAgF1mBFRfewlmrPjecTxAFWgmf8aqJMBDoc9Ny39BeCbUKj5a+YlV099FgAAzrnQozyRN7EWNr8AypYlgvIo40M5UZDbrye92ih0fV1h2V0niy+ZU0GuwIZ3NFftL7ItbQu7Up9QeufAEMoigaKOOnfG9QKoXnQVr/7boRwqc+/USGITDMG8apVEg5wtRr5zAXvvqEL+qMSZg6+9fgrAniqP5i7SHlnAm0YnzNqVZKbnprOPYWYT3pAiCVb0rSg1EP/
 y6CogH7Z
 hIQPlEPvv2wRY6V0gIDiwhCNOYH+vMQs854AcrkfZzJlXexmURdJBSd+m3YX/oxytpM2OEZ5+CcJobflRp63lnRF1IkjB34VOE90jKpND1wkCB9xASc6XhdOjjIJXbzvVnCxlLTPfwAzVVXU2r/Q5DNOMe+gYOhiAOxkhS9mdw6OGzfwqLk2lsMMTxQqugYaFqp4H66YBvy503oKOpkXMpqW0Vgvj7PvXhuOH8IkTYTypt9GL2sVnLxduN+WOT8jS6Is3Y1mImJZAlyyc9nth89EYnxpvn5JOxEPq37xaXBGJUduNMPW9hvrnzbDAtKv6JN/jcPVcHXSx3Lv/pXSkRGLsdkvOk6+OcY+ktaY29gdbIm67rooP4aNTMS55e/DUKvpcbJIMGd+qcPChFj6xerDKvLp6MWJil+QIy9BdGUaItoqeBn1umCmOV1hv7iGdK32T79F7Xe0Vo3qFtvBnEqUQUOwhY128Q3U7MxXZG1v4kGZLOvwrJJrZW7qXJZSHyORFoETnFpATLoh1mzeCQpqppCz/LXsejHgFrudreReQ/H+IdKgIHseDytUBJBjF9wrlkwok/9jfpCgVECd3ATXDKTn0KEw+bep+kWFjatMaBmv6JyL/9xX++4VTRqYSPP4SpKnLWODBg9iK5bGA3e4PkF7DVPTTBJNYWWffvvxrsR4f5giCj7M9xMVn5UPpasPB7eWeXRZKGyXomUW17gn2Ao7F3c+lELe3GkshYnHcpr+4Mws04TrPbwaG5a4uFv83w9YVTNoEf/hGXGgIf1Ju4aWJ0GdbP7DLHIJ+zi4foUh6KZryLz7ovqnvzTWqMBUdInjB8CBN/mw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Critical] mm: scan_folios() makes folios larger than MIN_LRU_BATCH
  unreclaimable
- [High] mm: scan_folios() returns 0 on lazy-sorting batches, breaking
  callers
- [Medium] mm: scan_folios() deducts skipped folio size from remaining
  and aborts
- [Medium] mm: scan_folios() delta <=3D remaining fragments reclaim
  batches
- [Low] mm: Fixes trailer cites ac35a4902374 instead of af827e090489
--

commit 4a55f8f19d38f0a4c52458dbbf3c951ff487956c
Author: Hui Zhu <zhuhui@kylinos.cn>

> mm: vmscan: honor the page budget in scan_folios()
>
> scan_folios() decrements remaining once per folio while isolated and
> scanned count pages, so a batch can reclaim more pages than nr_to_scan
> allows: with one page of budget left, isolating a 4-page folio still
> reclaims all four, overshooting the debugfs lru_gen nr_to_reclaim limit.
>
> Count remaining in pages and skip folios that do not fit the budget.
> When the budget is spent without isolating anything, return 0 so the
> caller stops instead of rescanning the same folios.
>
> Fixes: ac35a4902374 ("mm: multi-gen LRU: minimal implementation")
> Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>

[Severity: Low]
In ac35a4902374 ("mm: multi-gen LRU: minimal implementation"), scan_folios()
did not take nr_to_scan and debugfs run_eviction() did not exist.

Should this cite the commit that introduced nr_to_scan in scan_folios() and
wired it from run_eviction() instead?

  Fixes: af827e090489 ("mm: vmscan: apply proportional reclaim pressure for=
 memcg when MGLRU is enabled")

> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index 11c430ccc4289..26b7058544f47 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c

[ ... ]

> @@ -4888,7 +4888,7 @@ static int scan_folios(unsigned long nr_to_scan, st=
ruct lruvec *lruvec,
> =20
>  			if (sort_folio(lruvec, folio, sc, tier))
>  				sorted +=3D delta;
> -			else if (isolate_folio(lruvec, folio, sc)) {
> +			else if (delta <=3D remaining && isolate_folio(lruvec, folio, sc)) {
>  				list_add(&folio->lru, list);
>  				isolated +=3D delta;
>  			} else {

[Severity: Critical]
Does this make every folio larger than MIN_LRU_BATCH permanently
unreclaimable under normal MGLRU reclaim?

try_to_shrink_lruvec() caps nr_to_scan at MIN_LRU_BATCH (64 pages on 64-bit,
32 on 32-bit) at all priorities.  For a 2 MiB THP or any folio larger than
MIN_LRU_BATCH, delta <=3D remaining is always false and the folio is skippe=
d.

Those folios stay pinned in the oldest generation, so try_to_inc_min_seq()
can never advance min_seq.  Reclaim then exhausts priorities and triggers
premature OOM kills while cold large folios remain unreclaimed.

[Severity: Medium]
Can this fragment reclaim batches on mixed-order workloads even for folios
that fit in MIN_LRU_BATCH?

With nr_to_scan capped at 64 pages in try_to_shrink_lruvec(), isolating or
sorting a single 4 KiB folio drops remaining to 63.  A following 256 KiB
folio then fails delta <=3D remaining, is rotated to the head of the list, =
and
terminates the batch with only one page isolated.

That multiplies lruvec->lru_lock cycles, shrink_folio_list() calls, and TLB
flushes per reclaimed page.

> @@ -4896,7 +4896,8 @@ static int scan_folios(unsigned long nr_to_scan, st=
ruct lruvec *lruvec,
>  				skipped_zone +=3D delta;
>  			}
> =20
> -			if (!--remaining || max(isolated, skipped_zone) >=3D MIN_LRU_BATCH)
> +			remaining -=3D delta;
> +			if (remaining <=3D 0 || max(isolated, skipped_zone) >=3D MIN_LRU_BATC=
H)
>  				break;
>  		}

[Severity: Medium]
Should remaining be decremented when a folio is skipped for exceeding the
budget?

When run_eviction() passes a small nr_to_reclaim (for example 10 pages) and
the first folio is 16 pages followed by 1-page folios, remaining -=3D delta
drives remaining negative and breaks out of both loops before reaching the
smaller folios that fit.

Sending budget-skipped folios through the else branch also rotates them to
the head of the generation list and spuriously accounts them to PGSCAN_SKIP.

[ ... ]

> @@ -4919,7 +4920,11 @@ static int scan_folios(unsigned long nr_to_scan, s=
truct lruvec *lruvec,
>  				type ? LRU_INACTIVE_FILE : LRU_INACTIVE_ANON);
> =20
>  	*isolatedp =3D isolated;
> -	return scanned;
> +	/*
> +	 * The page budget is spent without isolating anything: report no
> +	 * progress so the caller stops instead of rescanning the same folios.
> +	 */
> +	return isolated || remaining > 0 ? scanned : 0;
>  }

[Severity: High]
Does returning 0 here discard forward progress when sort_folio() consumes t=
he
remaining budget?

Because remaining -=3D delta counts sorted folios as well, a batch of 64
promoted or protected pages in try_to_shrink_lruvec() exits with sorted > 0,
isolated =3D=3D 0, and remaining <=3D 0, causing scan_folios() to return 0.

Callers then treat the LRU as exhausted: isolate_folios() skips its retry a=
nd
switches LRU types, evict_folios() skips try_to_inc_min_seq() even if the
oldest generation was emptied, and try_to_shrink_lruvec() and run_eviction()
abort with cold folios still behind the sorted ones.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796872040.gi=
t.zhuhui@kylinos.cn?part=3D2

