Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 71D6A606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 15:48:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ww9Fdca1
Received: by kanga.kvack.org (Postfix)
	id 1E5B36B05B9; Wed, 16 Dec 2026 10:48:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 195A06B05BB; Wed, 16 Dec 2026 10:48:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 05CE26B05BA; Wed, 16 Dec 2026 10:48:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D246C6B05B8
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:48:42 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 61CAB1C1DC0
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:48:42 +0000 (UTC)
X-FDA: 85550278884.01.9EB0ECC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id A412BC000E
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 15:48:40 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ww9Fdca1;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797436120;
	b=htzqIDSQOCnanm3BdiZHZipBtt8c/uLMZzju9wlR1vnqpHobq6Eo1ObnGTkfY7PUzoZ1BP
	Sne/j377AJvA8Mf5PVeLPM78oL+M8gR998+tTrNlbSBqkFIXGLQ60E0CSg22LJl0e9LRT6
	ER1QJkGrSFWDNrsxPozhHk/Q9GIbd+Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797436120;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vaNJlpAqniKKrKMk59GV/dWh+MHxNW4mV7obCLx+vf4=;
	b=Ycfsl0mszpn8u1f1Ef9Loy21VDYGdgr2Jt9J6eZ6FUirkCZdf5EtRuqwZaPGeQFapEi1nj
	XYyPivjkbtKDVV8G3g+WD9Q14JUfbuM3uSevymwpcfRnPUoNbTe1idbztsx/cTO4pdER1X
	o/9TO81ksn73zYBfchN83OlkzA2Hhls=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ww9Fdca1;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F2E6140BC2;
	Wed, 16 Dec 2026 15:48:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAA2B1F00936;
	Wed, 16 Dec 2026 15:48:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436119;
	bh=vaNJlpAqniKKrKMk59GV/dWh+MHxNW4mV7obCLx+vf4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ww9Fdca19N04x3s0/rWk1Tylb4pyPSyShzwyIbJgbqYxErQEou9aiY9wLc91XaFt0
	 Y9HOeogvoz5+QbvfR0o8iud0pyDkv2ISfYAgPsi9U4H+TNNBmrtKfDdOWavgg5SLsr
	 mIFiGJFUfGDtIEDuJywkXcnmU++WJ4ZX9OyoboGIwABdEUR2htvcDkfK67qapCzwN1
	 ZtHoA6zvEUSoyBjabEQsDOMb53aqPRbihfdadAJYrkFdiX+YYdc3QLTb/MRrej7IdH
	 RKtRN8WBbfMGvvluWE1w28Bb8BS1jbQUDrhMZMmcPiK4/Rmd8Ta0UjNpUJ+r6gPCvq
	 ruvTBVI/9JkcA==
Message-ID: <sashiko-outbox-273360@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] mm/madvise: don't hold zapped pages over a uffd
 wait
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TG9yZW56byBTdG9ha2VzIChBUk0p?= <ljs@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "David Hildenbrand" <david@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Michal Hocko" <mhocko@suse.com>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Suren Baghdasaryan" <surenb@google.com>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Pedro Falcato" <pfalcato@suse.de>, "Jann
 Horn" <jannh@google.com>, =?utf-8?b?TWF0dGhldyBXaWxjb3ggKE9yYWNsZSk=?= <willy@infradead.org>, "Hugh
 Dickins" <hughd@google.com>, =?utf-8?b?SsOpcsO0bWUgR2xpc3Nl?= <jglisse@redhat.com>, "Felix
 Kuehling" <Felix.Kuehling@amd.com>, "Alex Sierra" <alex.sierra@amd.com>, "Alistair
 Popple" <apopple@nvidia.com>, "SJ Park" <sj@kernel.org>, "Chris Mason" <mason@kernel.org>, "Josef
 Bacik" <josef@toxicpanda.com>
Cc: linux-mm@kvack.org
In-Reply-To: <20261215-some-more-ai-fixes-v1-3-e6449ef993cc@kernel.org>
References: <20261215-some-more-ai-fixes-v1-0-e6449ef993cc@kernel.org>
 <20261215-some-more-ai-fixes-v1-3-e6449ef993cc@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 15:48:38 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: A412BC000E
X-Stat-Signature: j7e3ttqeryrz9dhnwc4unzpc6cbouhyp
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797436120-991611
X-HE-Meta: U2FsdGVkX1+t0krYj7yA0MD4fl5CcUpBFMuMbS0GiND9I/iQE5Qq6ccRruq1U6srGjbAYECme13v7A7VBS1cwfUOw5JbEwOUHzdA8EqscwJaaoFx/t2tyky4MdPtz7V4X6OknnlZik9nADb0s1sLM2SW1Y1ZK0Fe0eIXi4sd8Q/V7HHN6gR2dZWAflfTolpdWM6NortcUluxdgAHV3HzKb15y5l6BmqzgKGdY3uxP+x8tqdal23w4SVB0RYnXVLU7gGajZAiirQ8r0d1aBJyr9ozWV7kSj0Oop+VCaM37+PsuuZjKCs4++JQ6M+F+KkLlEADUS7QHuIbedfF8a03BNkZxWe903kThlzGroopoCV2e04Pl6GHkoRkEiWsG3vaMxpn/0gFZDnrMPJGXiN2nVAX9Sfq7IrEDiWrbhvCoTcRY7aaHzE67YCjvkVGSe16Fvl1jWrCq6qd+Ppsl36W++kcKgBiYu/hoEE9w0fGqDonUc/2NVcGL1TkzgpYIwqa7l/dSBROfot/sG9OkJxDNgxvKe05/9sp74UZ0J4aqmVkqWolXIqIYMMEoigTveRZqvTpEVoiFAneACOz/0U6lYQawkn2YJpCT3m3OsWMKdry6MfjGcjWc5TswO36XlViNbmmTdrZf28P5I9MGYOFRIep6t7LNY7cBO6IFktzmzzP0GyTWWxnDi8nN2qMDvjO2vESw+c6khJylKaZWIbq+SxCYOb4EpwhfFscDScWp3LvxP+iqfbC+C+OMsMgvHf90UZdCGBJ7vm/swK5qelm8Qtl/n6jBMCdNTxqNZ15ciJftiKSLYJ/3A/b8BpDh35yGujbIuoBFem0m27Y57Bx5KuLQMTSI92cQyAS19TisInLNWy2PIYNXAkjZLdBjux3yl2GuE74B1d2+Fe2NnG5f3N++nPrWfO5VtD6ACEOPkEOde8gwH1VnwRKCS3Q0tB57lPrPvfCh+NNQVPzBPv
 N0Msy1ze
 5jGHLIoCNWqM5uDY3ND0QZ7XlrgYiU+5FX+x2YVKgnVLxVh+Xd1AQTzCjjFcLhO3nBmk/lv+4EV2DUDxWKYwy6lf099U7ag5tLhlCtWaQtYMI6FtxR8t+eJkBMT87P+YnWMWcqMD2KaOGeNq8jef//AX5VH7IhOPx0OXO/5CgQMPGWkZjv2fJrCTmtdcZqZH8tYrX76QnPj9r7PmBgI4ACbQg1sqaQRV383ukODmJhFM+UA0vS7Em+3lJkhvJeCuSZnu53rEnxqKviZEIL1/7HNZ/ET/218eRf/NPpcJwpeZCy+Ut/rCIV1+c30tchY9EHzBTJOvffcOFVnjSS/RY2iz18kc25rae4Gb/X0PZ3FuKm9BuODCfu9e3FprTAvNzcIP+O+jIBuu8m1Lkiv32n9WPH0HCBbhYgDeTC6jBadIDCoudZFlfcs97WVblS4f0P+aKco87moTMB3VF+6QH+tMHArPHo4rn/KOJ4++SGAN696u83qt6I/iGY72IJFn2ezAiGCKPxNavmdcflRS97jP5EE1g0tXKjjeB6i+oSfFf0SpJVxmgS4Zu2CUn57/bF72in8Njz9fb+L0QjDALkDZoxENvuip/LdKYxIjfb2qMgy2CGzuloZ/FxnlQT9VwdaMbt/A1Q4qVM2K1qlNNAhAM/FEd9W2JxwNzsKpNqoBb2CnbEWprjFNTJ+M7evqtwbqGWXM7I2OpNM/uwgWkFo9We7EF2u7wqgsy+djJfvBzRo6uVlDUPFC+3m5K0a646qtvY06ikYnjN5xYvf4p8gvwjA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/madvise: userfaultfd_armed() flush defeats mmu_gather
  batching
--

commit e5563fd8a84a505700d2971394b66c8b8efc5666
Author: Lorenzo Stoakes (ARM) <ljs@kernel.org>

mm/madvise: don't hold zapped pages over a uffd wait

This commit flushes the batched mmu_gather in madvise_dontneed_free()
before calling userfaultfd_remove() when the VMA is armed with
userfaultfd.

> diff --git a/mm/madvise.c b/mm/madvise.c
> index ebb4ce7daf6cb..d59d1ef7581c4 100644
> --- a/mm/madvise.c
> +++ b/mm/madvise.c
> @@ -929,6 +929,10 @@ static long madvise_dontneed_free(struct madvise_beh=
avior *madv_behavior)
>  	if (range->start =3D=3D range->end)
>  		return 0;
> =20
> +	/* Don't hold on to zapped pages while waiting on the uffd monitor. */
> +	if (userfaultfd_armed(madv_behavior->vma))
> +		tlb_flush_mmu(madv_behavior->tlb);
> +
>  	if (!userfaultfd_remove(madv_behavior->vma, range->start, range->end)) {

[Severity: Medium]
Can this flush on userfaultfd_armed() defeat mmu_gather batching when
UFFD_FEATURE_EVENT_REMOVE is not enabled?

userfaultfd_armed() returns true for any userfaultfd mode, whereas
userfaultfd_remove() only drops mmap_lock and waits when
vma->vm_userfaultfd_ctx.ctx has UFFD_FEATURE_EVENT_REMOVE set.

In vector_madvise(), a multi-iovec process_madvise() on such a VMA shares
one mmu_gather across all iovecs.  This forces a full tlb_flush_mmu() per
iovec instead of one batched TLB shootdown and page free, regressing
43c4cfde7e37 ("mm/madvise: batch tlb flushes for MADV_DONTNEED[_LOCKED]").

Should this flush be gated on UFFD_FEATURE_EVENT_REMOVE being set on
vma->vm_userfaultfd_ctx.ctx instead?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-some-more-=
ai-fixes-v1-0-e6449ef993cc@kernel.org?part=3D3

