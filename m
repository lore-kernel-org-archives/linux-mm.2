Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A60CC606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 07:59:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I9SDYILN
Received: by kanga.kvack.org (Postfix)
	id 62DD66B05B7; Tue, 15 Dec 2026 02:59:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5DF2D6B05B8; Tue, 15 Dec 2026 02:59:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4D5956B05B9; Tue, 15 Dec 2026 02:59:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1EE836B05B7
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:59:48 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id A375D1A026F
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 07:59:47 +0000 (UTC)
X-FDA: 85545468414.21.CE12F07
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id EEF7BC000D
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 07:59:45 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=I9SDYILN;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797321586;
	b=Nc+LIs6pSRnFBWwPlibR9fgSnrvBQbPDXqKhoC0u5Mgq17mIUkmB1gQijvBjZx60JEvz78
	pX9TXwaZk1sXzL5nl4JT0IEa0WOHMHjCV5Ai7ruiSGIAXjVZqKB0AXelVdSvPansbGpCSW
	NzwuuKCJniLx4T8g5Gftc4oMtkwIWBQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797321586;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OkZRJUtblQjFfvK51dFIxFxQa9CQtlRMmD8818W0J+I=;
	b=KAudl79xJ6EnmboaDM2EIvFoiHfoJXzaFLFWG64wCAeAGsnaWhQdkkQf0+0BTiyaw0zkkz
	KrJI1eg1RzFZDm840r7xrbu+O2+eN22qzQOu+FTxZBmH3ddi6ycG0KVOKpdT0FaM/ENRHg
	zoCEEFyaNx/Bz7L2qjvZ8740ZOpHL6I=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=I9SDYILN;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0AF406060C;
	Tue, 15 Dec 2026 07:59:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 115951F0156E;
	Tue, 15 Dec 2026 07:59:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797321584;
	bh=OkZRJUtblQjFfvK51dFIxFxQa9CQtlRMmD8818W0J+I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I9SDYILNNSS8fX5NOamxkerUQ0JA1AJQHjbKF36r4Jn3rDrA8pW+95kI0WhqgITwA
	 hi+2gEbY9Vn53/QCT607J9VTOx/nA8pp2qxOmjB6XGqHcGg5gC+MNyneoJvw3EViad
	 ynnWYu5rTHasm9BZOE96Syf/RKMdBN84GdJhclrQF3TPnUmthmGS9qBLjwodXPOoX1
	 qnx9nSDtoFSPD94ce25czTMMHYndyy5irpknjUKHbZAaUnAo7+IZ9g3BRWMwiRLc2r
	 z59wrc0qwkJpf6vRY8Fhms41AA6g2gdd31V9lUvxhyeh1H6TYQV3dPG28qq2xCH2PB
	 h2xsZrircTngg==
Message-ID: <sashiko-outbox-270154@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] mm: vmscan: honor the page budget in
 scan_folios()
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
In-Reply-To: <c047b200200f7ace9cb14d7cd45d4ed5b684edc4.1797230276.git.zhuhui@kylinos.cn>
References: <cover.1797230276.git.zhuhui@kylinos.cn>
 <c047b200200f7ace9cb14d7cd45d4ed5b684edc4.1797230276.git.zhuhui@kylinos.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 07:59:42 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: EEF7BC000D
X-Stat-Signature: cq4rrr8fji5teg3mpjj8eh3fjqj1a349
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797321585-977015
X-HE-Meta: U2FsdGVkX19t+x6yAhCJl3c0dbrs5wzipUfq7farSskYcqgYo6vyRs5mfqmlOHAGpSRkqZnpxH06xR2FTcBz5tni1PyiUbDa/fnt8jPN7H0Ya8yRuvgDnCZ4vdpwKBT9JYMFLFIXjg729q2XnFNwe0okN/V6AYvINI2/0cKs562FzJmhgHmaeBnjBOiMY9m2ZqXZOHESC/GLhZ4ZWC4oMHvjmQMC1dyWrp1sM5Ai3EtPRT5jiftKKITjsRz4Enuagl/6m5kXN/62Q+fQaHcRT7a1McsmSY/MAtFK8J0tFWmufocNrHGz91BMlmg2f7OR06Ppbn962IlKTHdBkHEJ/cLc4IdVGiSvvY7CY0SkFd5hoqFrawC+zYEVwDDd/o3Q2EhfmrkYHJjqmZS6rQVYCpKwcI1BmNdnX5dFMTDsG+Zg7zdG6NlO9rQ63HNEjAx/PM6YlVmIxLHVbsuFunBXPj9G29JF3/bnVTow3n0iaKwXTqwkN3Q5j83og16e316wJF6HV+h7+bc7ft+HDgk0stMxHLRvLV6tIhapMX2h0NqzfCvSCUpAlmABCIqoAbgob5dQn9eBH96qMLbdhc3NzCfLfTdSzB8bTy/cKfYi2Zay1Rs9KECejBCXymynNY/dXsPOZ02C5dC0a8JdwV712p6N/H6uzN1Mfa0R9GDudRzymZLgXIev5EhPVZWa3eHi1Ns/FaD2CiFAX1QEakqbSKI/IwNqeffZALc6j/I3h9rXI2scig6A9DPC9x/pI+b+klt01AM50r6I553fzfg5hLLjd27TUilPrKTsIK3XJSpwEk20w+HidPrhvgPJjKTPSKCLPY97M30QLpYjAsUwcE4C128P/YHPXmhFtex9EShC2DfEvSTN46Ez6dB/vruELhw6DhkwOBoFohEtK2atmKeg9EjQeQrUfy0u2Hy3NutY46yzYQzXrFs5Cc6l9hA3a+IepM3bDzC+aoLGcaB
 qsCekVzj
 1biy/jt2D+xHOuVQLlXzE4N8/ZR0d0inWwUX4uksEXK73WqnYWT7s68cPnosNxyELpc3RQN9Sh+JKJ57hfkF1BONsjNM8yM7qMH9btY0tdhzYa2feOJBU04wth84bPiWlteVEB6SnD0BsjVtcap3iiPFSstbgdLF/Ro7RQH+WNiWJHlp2IlVu88lcEdWYMVk05mWX4AqCKx/jd4/OW2vFPgxbyLoBW2m4lCXGbyBJOetcBUrjof6ETVI56Q/EfjqujDVTtLZTN2FRzy+c3JLDCT/kKapyJhPh21QZiSnEq3scPk2W02oIi68NPRrgq62j0liGzjJabo7kNXkRKme+4Tx3inoXXOH6huKY4uJTTkJhAVBa1yinkyYh8U2t5Kr/SrMj0fv74T8OQCwCJzZ6lzVUiRvhwUlF4cDgf1E6eZzpCOpG6hYDaC1ksVTPzhh8cXSaqG4Mt8ay1aDaJJHulJqdy+tK4MAZ+pE5D3JBMFcb9PozbIUlFnAbvYWknIUsTy6qgoI5TUwymzteuLjMnZhYHMPewbmFnP6OBweaP+eQsEZoskS0Vt+ZjeQDWDa+wMl8kqGGlAHPdz6uz1pdxS9bf7Ir2vkZvWwgjGlQmF+548uwDOAIweO70VkY46kWgFDPZyBGERRduzUHK+h+CPb37eL3AL6LuymCzLlsxh7w0BlKK3FweKl6y5f99KQMDXJ08ey5nzM0NzHyxS8tMmFmpPYzeOnfrGKzlbSwpY7NBKjr6XsO3vvKSom63jjRJLwG1CWn/symYUACLOyRMvQ298P28KbdvMr8tcXWO2M56Oe1IR2lF1KkdKH1Rs22CHdBovT3ocQC11A=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] mm: scan_folios() sort_folio() budget deduction collapses
  large-folio batching
- [Medium] mm: commit message contradicts scan_folios() diff and
  behavior
--

commit f4b7ed576002c501bb27c368896a755d5b08ed8f
Author: Hui Zhu <zhuhui@kylinos.cn>

mm: vmscan: honor the page budget in scan_folios()

This patch changes scan_folios() to track remaining in pages rather than
folios, subtracting folio_nr_pages() when a folio is sorted or isolated.

> scan_folios() decrements remaining once per folio while isolated and
> scanned count pages, so a batch can reclaim more pages than nr_to_scan
> allows: with one page of budget left, isolating a 4-page folio still
> reclaims all four, overshooting the debugfs lru_gen nr_to_reclaim limit.
>
> Count remaining in pages, deducting it only for sorted and isolated
> folios rather than for skipped ones.  Remove the "delta <=3D remaining"
> guard so that folios larger than the remaining budget can still be
> isolated instead of being permanently skipped.  Always return scanned
> so that callers correctly detect forward progress even when
> sort_folio() consumes the entire budget.

[Severity: Medium]
Does this commit message match the actual diff and behavior?

With one page of budget left, a 4-page folio is still isolated and
reclaimed in full, driving remaining to -3 and still overshooting
nr_to_reclaim; the second paragraph itself says folios larger than
remaining should still be isolated.

The second paragraph also refers to removing a "delta <=3D remaining"
guard that does not exist in the baseline, and to always returning
scanned even though the return statement is untouched since
3a72e078b4a3 ("mm/mglru: scan and count the exact number of folios").

> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index 90a594538077c..b5f15eef8b9e5 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -4909,7 +4909,7 @@ static int scan_folios(unsigned long nr_to_scan, st=
ruct lruvec *lruvec,
>  	int scanned =3D 0;
>  	int isolated =3D 0;
>  	int skipped =3D 0;
> -	unsigned long remaining =3D nr_to_scan;
> +	long remaining =3D nr_to_scan;
>  	struct lru_gen_folio *lrugen =3D &lruvec->lrugen;
> =20
>  	VM_WARN_ON_ONCE(nr_to_scan > MAX_LRU_BATCH);
> @@ -4937,17 +4937,19 @@ static int scan_folios(unsigned long nr_to_scan, =
struct lruvec *lruvec,
> =20
>  			scanned +=3D delta;
> =20
> -			if (sort_folio(lruvec, folio, sc, tier))
> +			if (sort_folio(lruvec, folio, sc, tier)) {
>  				sorted +=3D delta;
> -			else if (isolate_folio(lruvec, folio, sc)) {
> +				remaining -=3D delta;
> +			} else if (isolate_folio(lruvec, folio, sc)) {
>  				list_add(&folio->lru, list);
>  				isolated +=3D delta;
> +				remaining -=3D delta;
>  			} else {
>  				list_move(&folio->lru, &moved);
>  				skipped_zone +=3D delta;
>  			}
> =20
> -			if (!--remaining || max(isolated, skipped_zone) >=3D MIN_LRU_BATCH)
> +			if (remaining <=3D 0 || max(isolated, skipped_zone) >=3D MIN_LRU_BATC=
H)
>  				break;
>  		}
> =20
> @@ -4957,7 +4959,7 @@ static int scan_folios(unsigned long nr_to_scan, st=
ruct lruvec *lruvec,
>  			skipped +=3D skipped_zone;
>  		}
> =20
> -		if (!remaining || isolated >=3D MIN_LRU_BATCH)
> +		if (remaining <=3D 0 || isolated >=3D MIN_LRU_BATCH)
>  			break;
>  	}

[Severity: High]
Does subtracting delta from remaining in the sort_folio() branch
collapse large-folio batching on the reclaim path?

try_to_shrink_lruvec() caps nr_batch at MIN_LRU_BATCH (64 pages on
64-bit, 32 on 32-bit), so sorting a single promoted, protected, or
zone-ineligible large folio of 64 pages or more (such as a 2 MiB folio
with delta =3D 512) drives remaining <=3D 0 and breaks out of scan_folios()
with isolated =3D=3D 0.

Because isolate_folios() retries at most once, evict_folios() drops
lruvec->lru_lock with an empty list after sorting just 2 large folios
instead of up to 128 before this patch, amplifying lock and per-batch
overhead.  In try_to_shrink_lruvec(), subtracting the returned scanned
count from nr_to_scan can also exhaust a modest scan budget with zero
pages isolated, forcing premature priority escalation and aging walks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797230276.gi=
t.zhuhui@kylinos.cn?part=3D2

