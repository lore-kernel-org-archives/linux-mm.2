Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AD6F5606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 14:04:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iSo/Bmrv
Received: by kanga.kvack.org (Postfix)
	id 7FD536B05B7; Tue, 15 Dec 2026 09:04:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7D50F6B05B8; Tue, 15 Dec 2026 09:04:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6EAF76B05B9; Tue, 15 Dec 2026 09:04:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 40B0E6B05B7
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 09:04:05 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id F3CD61206EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:04:04 +0000 (UTC)
X-FDA: 85546386408.21.53EF8DE
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id 45A154001D
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:04:03 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="iSo/Bmrv";
	spf=pass (imf04.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797343443;
	b=DT39tBDVFMuQW8F+7zQwjv/GJgMFz049SDCG3Ql2PhgsSsA2OEJGFjsSGAuoY7grM73gmn
	VbTg37dP6nORBgGV/CNEHlHkccrFD+1KU8NY8OTdhedygF+HN6VqzJHcnbq2tQ2ZQTGDIv
	Y8SDjfYAH7GXDklV/j1Tn732gropbF0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797343443;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lrmMMZwbhLHNVJjlzTiXciZpANC+Z3E7ObdBYBaF/Rk=;
	b=PbfBJlcbtK2byB8Ah+yR0vhbdmEVbfickPsHFcwiIzpDU9DRlzJJHJDyvfQqnqullMbYwt
	9CK+f9PH3JqZr0oxfsvuuFiH12/5U14FmpjXeuh5SBYLlqd9+rrY4CZxDcBuSa4U+hSPSU
	1TQQ/cEeSO5JnrKDDHMYVEMcs19pXs4=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="iSo/Bmrv";
	spf=pass (imf04.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C4C51624D2;
	Tue, 15 Dec 2026 14:04:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50FCC1F00936;
	Tue, 15 Dec 2026 14:04:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797343442;
	bh=lrmMMZwbhLHNVJjlzTiXciZpANC+Z3E7ObdBYBaF/Rk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iSo/BmrvxPA0yLe7FsagaMMmOsIMnFcbciKevJzDuzFd97aAOynr4aityyNg65nZB
	 naG6lcju2Ad+nCWc8+SgWVVC17Ix+Jq5ZQGAPU7cQ4AVCspNCnQ1WtBvSXLnumsP8k
	 /r0kM/d34JtFNem9aXY2ym0ASeA/B7MuK8lE5LHtoC6rWyRI2vCsH6H36XCPWo2q5o
	 Nghv+HKEvfjTN9OqaNXuPHS2eM7NrTfDxFn6r2AqxomPatyScHUBM1KE6AvtqZCgJf
	 Aov25Wio5an8t0tS155LJviPxmZdMNjeVd83ma7rkdtm0qyXzbymUgRSgrVKhQyalD
	 XwyszN3jVK7iQ==
Message-ID: <sashiko-outbox-270754@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 06/11] mm: page_reporting: support host-zeroed
 reported pages
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "David Hildenbrand" <david@kernel.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Brendan Jackman" <jackmanb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Suren Baghdasaryan" <surenb@google.com>, "Jason
 Wang" <jasowang@redhat.com>, "Andrea Arcangeli" <aarcange@redhat.com>, "Dev
 Jain" <dev.jain@arm.com>, "Geert Uytterhoeven" <geert@linux-m68k.org>, "Greg
 Ungerer" <gerg@linux-m68k.org>, "Gregory Price" <gourry@gourry.net>,
 =?utf-8?b?SHVhbmcsIFlpbmc=?= <ying.huang@linux.alibaba.com>, "Lance Yang" <lance.yang@linux.dev>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Magnus Lindholm" <linmag7@gmail.com>, "Matthew
 Wilcox" <willy@infradead.org>, "Miaohe Lin" <linmiaohe@huawei.com>, "Zi Yan" <ziy@nvidia.com>, linux-mm@kvack.org, virtualization@lists.linux.dev, "Liam
 R. Howlett" <liam@infradead.org>, "Mike Rapoport" <rppt@kernel.org>, "Brendan
 Jackman" <brendan.jackman@linux.dev>, "Johannes Weiner" <hannes@cmpxchg.org>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <1c2c52ea64dad1bc839dc217b7a471c2f7e44754.1797256779.git.mst@redhat.com>
References: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
 <1c2c52ea64dad1bc839dc217b7a471c2f7e44754.1797256779.git.mst@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 14:04:00 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 45A154001D
X-Rspam-User:
X-Stat-Signature: 9obk5spucxr8pp885yzjhbqpsfbwanyg
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797343443-232102
X-HE-Meta: U2FsdGVkX1/D0XOGTgtOBSFQbe6B2qUoeYs3V0tq0SHVsbt6cc3Ad1p4su8LLkfUYJGKCsmM0k6qcp1Fj98mSEsvcsBCCr5K9f+tnEPtMGI3wcDg38w4e1OIKMWL4hbwi18Qtp1yuuTlba4m8uE4LRDJFZuCoMiUuz854r3GMWiuZLPhGXht08epdYnqMEe1c0Ci9AcKwe+6cnw5zX0LzeuATdEgxIBuAFmWmWBJxUhCDLgXRVo5Imltu7Hey3zgfeV1lbQJE83hcLsI/GxEZvUgNvmoN5xVWQpW2xjZjBKKysKyVTvoZWL2uPhgA5O57ML2tdgz7mn2siEOYZGWlYmYn4F7oiGg8bgdRYgdS+kDoakX5tgZMSQe4algB4Cd6uY+s2KpC/b1orQw6X1nixvrrF7aN8k6E8ZLnc44l5Qcvghh7+/8luXzE+O60eT52bZvGPwpTtGIaACo5PTX430q5Qa/RFY8vs5HFy61kmc/ISRrFtBuz6IhVK5hudU8Q/GdRRgN8XyjS1UnVWV/KK8RUXqw3Rvm6uj8omylUYyGvdzcoX2pu5dcsixyOp4FJtL44q/K3MfAUz6u+O4T2+FIfXzfMgstzt4M5CyhzopyPd7bLJcKJ3wDqHDWSOu6SIP5C+DlO8Cz3aXj6NrAEqY/JR06Gj5VSLnqUrJuXrAwkG5MQfjfIFzQH/S8qWsQgd4At6brR51G9mbT5SPNfyDZ8wmXnpw8jgvwv65Q7JspoBQ0I5E+SFXl53rErkfd6axxSg5fFGfpoHC3idyxl8NvIscQb9BI38fF1IOKIP+8PhpXTy/rQHg9zERCoPXODoyxVghV+xI26ygENWG7seKWYqdC8ylSHwCoaVpIwNEZw7EwAd8zlAmWumgzrTh9D/l8HUke6YrrihT0aU08VVX1SOxp0ratvf/qxUOxupIdmxBtZiFjMtcutyey/0AJna4J0oD3au23Zx2CS2L
 OHtxJ3P5
 aDab8f3LvIbGdUgC3IGAmwVK7Dyui0MxnQLM+BsDK4q6C0a6eYXPsI/C5nnRtbs4EAblEdlNnbDCDHv6t43mNDzxpqLxVXIPlczaQ9b7QJQ7fYJYTDwaTE2UeH0FuwERFEBInlhU9h8z334tZ5K3LzL+n+Jxt1YyuuRGJHuTnGeUTpw2cL3Dd4eKpDLbeW8R0t7OJuwXp9mo5lEZW+qerHid/HAVaMAcyTfJCDP5OMkXyLHjomlpcX5g7c9dZtdpbvObEVKdjPxzpdjcYqmt5yOLgpQhz/JsNDxA9qymaYXnP+axUza/8wIKSH1uLkKaf4QB4Z7MEnXlN65OfpXb0GwEzSZeyXkD5igzrbH7eMXxJWmgliahyD5DtJ3mUEi+ydCvsxSAfJ6yPf4X1gB8kHkV2OwxC3HnXUuXjoY8JmjTQW1bWGoPpIUkUe8qsVpqNkkDzp3hGzpb9eMdekANI+9dBecxz9Mx72V9nOYV1Rlt8v8LuzIYPTtQr6gpifxgTWF76W6zbhub3UkI0+ZzBE3YP21IkalitD4SlAwDtB+FoJjhK9s+WnBtLya1x+dPgtGVA85BqyDc0QH+ydWzDNUWC+9V3JrG3nii92wa6PodTKuTfmrkRjNeB5UQrxAUypBNMYmCoOX0fgDJULiUpKllzjwQAJrpPKPGEAHvgOBSnsJzKv+9JLRu/9MGSyM6szrnmy24RjkjUuJGJRt6G3l+le9BAZSDSaFJ0mm+o43/WRQjt6DV2TiGNNB6ys2UGb/9LEO/CG/ieYvt9xTvjBqxevpq5MijRhM2mgFwyR8Rw1pHRLmgwtd4ARykLIvklQ5HvLSEDsDLPcIjdSUoSGlEWhZZytCe4MQb/
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm: take_page_off_buddy() leaves stale PG_zeroed on hwpoison
  and guard pages
- [Medium] mm: non-atomic __SetPageZeroed() races with
  TestSetPageHWPoison()
--

commit 196f57a4165f467d4cb88e64fa2f64a3a4dee581
Author: Michael S. Tsirkin <mst@redhat.com>

mm: page_reporting: support host-zeroed reported pages

This commit adds a host_zeroes_pages flag to page_reporting_dev_info and
marks successfully reported pages with PG_zeroed in page_reporting_drain()
when that flag is set.

> diff --git a/mm/page_reporting.c b/mm/page_reporting.c
> index de587be178010..841dcd64777d1 100644
> --- a/mm/page_reporting.c
> +++ b/mm/page_reporting.c
> @@ -127,6 +127,9 @@ page_reporting_drain(struct page_reporting_dev_info *=
prdev,
>  		int mt =3D get_pageblock_migratetype(page);
>  		unsigned int order =3D get_order(sg->length);
> =20
> +		if (reported && prdev->host_zeroes_pages)
> +			__SetPageZeroed(page);
> +
>  		__putback_isolated_page(page, order, mt);
> =20
>  		/* If the pages were not reported due to error skip flagging */

[Severity: Medium]
Can setting PG_zeroed here leave stale PG_zeroed flags on pages removed by
take_page_off_buddy()?

Unlike PG_reported, PG_zeroed is preserved across del_page_from_free_list()
so prep_new_page() can observe it, meaning non-allocation buddy removals
must clear it explicitly as __isolate_free_page() does.
take_page_off_buddy() removes page_head from the free list and calls
break_down_buddy_pages() without clearing PG_zeroed.

When the poisoned page is page_head, PG_zeroed remains set on it and
put_page_back_buddy() later returns it directly via __free_one_page(),
bypassing __free_pages_prepare().  A subsequent allocation can then skip
zeroing and expose non-zero or corrupted contents.

With debug_guardpage_minorder enabled and target !=3D page_head,
break_down_buddy_pages() can also turn page_head into a guard page with
PG_zeroed still set; hibernation neither saves guard pages nor clears
PG_zeroed on them in mark_free_pages(), leaving a stale flag after resume.
Clearing PG_zeroed on page_head in take_page_off_buddy() would avoid both
cases.

[Severity: Medium]
Can non-atomic __SetPageZeroed() race with TestSetPageHWPoison() and
silently clear PG_hwpoison?

__SetPageZeroed() does a non-atomic __set_bit() on page->flags.f under
zone->lock, while memory_failure() sets PG_hwpoison atomically on the same
flags word under mf_mutex without taking zone->lock:

CPU0                                  CPU1
page_reporting_drain()                memory_failure()
  lock(&zone->lock)                     lock(&mf_mutex)
  __SetPageZeroed(page)
    load page->flags.f
                                        TestSetPageHWPoison(page)
    store flags | PG_zeroed  <-- clears PG_hwpoison
  __putback_isolated_page(...)

Because the page is still isolated when CPU1 inspects it, memory_failure()
can exit relying on PG_hwpoison to block future allocations, while CPU0
returns the corrupted page to the buddy freelist with PG_hwpoison cleared.

Once PG_zeroed is set, prep_new_page() also calls non-atomic
__ClearPageZeroed() with no lock held, exposing the same race.  Using the
atomic SetPageZeroed() and ClearPageZeroed() helpers already defined in
include/linux/page-flags.h would prevent losing PG_hwpoison.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796055726.gi=
t.mst@redhat.com?part=3D6

