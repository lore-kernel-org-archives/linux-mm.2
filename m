Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 84B15606A686
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 02:53:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kuacNLUA
Received: by kanga.kvack.org (Postfix)
	id 735266B05B3; Wed, 30 Dec 2026 21:53:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 712D16B05B4; Wed, 30 Dec 2026 21:53:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 622566B05B5; Wed, 30 Dec 2026 21:53:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 2930D6B05B3
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 21:53:48 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 8A4F41601F9
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 02:53:47 +0000 (UTC)
X-FDA: 85602758094.10.D471FD5
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id D448320006
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 02:53:44 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kuacNLUA;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798685625;
	b=3WFJwqIbFrXiMKl4iG/oBm/pp5MvDv/fEh73WLQSne/C3l9cpcce2DEyaZf4dplCPzvmAH
	0sEB+f7+X5wPf9jnv7pDlzgyw01pWeV5pqdYIVqMXl4Fj7NEcwmCsoXv7j+uhzoIBR01RW
	oeyz1zPnSu4CixPMoYZWaaEENNtwNQk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798685625;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LSELe560PIG7MM9l9vXQLFmUKIJ1ZRu9sCe03iQHiHQ=;
	b=zU9oHV78g7v5JG4+6t9fDorUDmuInLpCa9HRC0mP17zjn0ZxsXhk9NY5SvvnpDgk+om+5x
	13aK3axuJRy+Oy4EeAVlZ5UI4/kh0cOuarQv4EJ4uzNXJdjUiQwb6/LbRrveCcL5SSQFFj
	jsfZNaTJJoqIfGJKU4tOAkrboprkP9s=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kuacNLUA;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5AF26600DC;
	Thu, 31 Dec 2026 02:53:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B09BD1F000DA;
	Thu, 31 Dec 2026 02:53:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798685624;
	bh=LSELe560PIG7MM9l9vXQLFmUKIJ1ZRu9sCe03iQHiHQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kuacNLUAnSfXpBw/aODA84/cYcEKUkZIbexwL/rYay16UZNy0yqpt2CsFBL8mg8M0
	 nHGU9/8Gem30P4GW3thPhUgU+9r3DzFjsNuDC7992qfKPgBSspJdQRth5LXVYw2V4u
	 Gfsp2EtwajW82EnovZLqi6paMQfD7VnqpurBslNyXqoPWIdKaQSEmkKBjTP9tI/+6s
	 LbHJL23fWJvTAbE+SGB+MLCUyb1GNnWyt7ZRLHeaF+rDE1doc7TRvx+Ex0t3B4Y/fw
	 feisQYiL3rNNZygoPZbKiAEnnMsJ6QG5X1LeKqG+NENc3SM0BrRwwXf3O280A2CVdD
	 5yGehubb2cSdQ==
Message-ID: <sashiko-outbox-293509@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] mm/filemap: read ahead downwards on descending
 VM_HUGEPAGE faults
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qiliang Yuan" <qiliang.yuan@linux.dev>, =?utf-8?b?TWF0dGhldyBXaWxj?=
 =?utf-8?b?b3ggKE9yYWNsZSk=?= <willy@infradead.org>, "Jan Kara" <jack@suse.cz>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Vishal Moola" <vishal.moola@gmail.com>, fujunjie <fujunjie1@qq.com>
Cc: "Roman Gushchin" <roman.gushchin@linux.dev>, "Usama Arif" <usama.arif@linux.dev>, linux-mm@kvack.org
In-Reply-To: <20261022-bug-mm-mmap-readahead-descending-v3-1-30401a597474@linux.dev>
References: <20261022-bug-mm-mmap-readahead-descending-v3-0-30401a597474@linux.dev>
 <20261022-bug-mm-mmap-readahead-descending-v3-1-30401a597474@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 02:53:41 +0000
X-Stat-Signature: 1oiy6iygtt64rui7kxsf5xpyupridjqq
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: D448320006
X-HE-Tag: 1798685624-840532
X-HE-Meta: U2FsdGVkX1+/KcPpyGZ6xvDxcVY19ffiNdwIixaVvExf6YufvcJbFmRfu7UcBV7rHkV6z+ybEHas7/mI+Ne/+diSu0yEl12oPB/6ThhRW/KxLv2OXtrsNtG1zvaaIc8fw56F7aolIJ7HVZ3RTrp5XpthIWBZXcUruzUDVFN1OGHgANLb1xW4L0SdmXewGB1mCt2kBWMWIS7NwT29pkMRM9Al50A1Z5rOeq+PdzZlleO8zfnX3lr4jfTYqGeNI2kBGfimCyP2ew1tP2kZHIgVS3XDdhwj68TK0p28me2uIaZ6kHTFpzRhgirb5XdjV+wIsZrVSB1XwkWN6IkaKwJLnC9YXoatNtoTY8lRRkAloWVmmjKVtMc/kl16CZJFKo3ZfMZnfnQpMgp1CV+KU0KRdnD2jgJLUJQIUJ309B+WPyMxkvXQOdK1i/HXHnnmSmb7XTKQsjUxMXd2z7Bjn4exbMa7u3wKAyMHPlwbl728wgSFQual63fZXGG13RfLzNEsGFV9GCco794ZBf/zoepjxsQ2VaNKubM5F0qIuGT+15lQK4JJYYOZoVlvMDaSCvOh78+etw7j29Ch1lxB7XHwIBTL2/w1DMn8Rb+gu1bSmsbLG5eSQS4eU6yuhP8CYjd0Pk6o1Cd7q0PKBVxcHcesf0/FzFa3IWJezfVPThdXVI7NndzANki/t++3pRMijLF2+sGlrqc+XTUiMF848+JrylSibgk8v3FdYSwlKEHA6/AbWQXcqO97cnJrpTw8CV5wjeC5yNRDxyGrEFg3r1Kq2Zgb4jYFTN/Mmi0fwYmLWvaBGEx6saTVPugl9EhXbZo8LrgM2L4/+3mn52nzqFmVAuR/KjDYd7YatKKv3CJ8LJb4QYL67zxdV2CKS8g7/3pGLDxRfm+sIhs31xhC09JhS8VY5aw2z8H13VX5YXX9n3A0BHMaOkW2Fq+zyEAFhO3TNfGk9oxSDHlIQaCAeo6
 W5OalwFu
 VG+FbnMURqryVb0qdwvppQojQCVmsGmAsSzYvVZ70iD8vUPmK+6wjhM9mHMPCTALxFxv9VbtcepVQLa15Yfu7Rw2ihXSSg3jCg69W7WOZwQopooGV9dOZgfEgZtaNeLFFeMAkSq490dqpstSrjpct5qgK2dXadzILOl8KSLWHxj6l//zlpS1YpbG2caMMuoYVzqDt9Kug7iFawP28UlwCew1eR1NE9R1hGnPHss7FTKLJXGrhdMkA5fVW2UiUqISll9uXKwFw1NE/3blEN2oWCi1Ks0G0yjtyddehsJrPe9U35ZLeZxcldLpDHM2fGxs6Nut+ESgwx7kz8J9XPAN2KxoWh83eNXMfaKlGK5wJO4l1/NnyOPdn8ZUoNCCbH5JZKYrAfOJL+HiOL1XNoTbIyfwvzeN8AiWEPLY45wG5O0ZZdY0d1QnZ8yBET9K16Fw8SqdaYdaA+DYWB46Opg5PTh5WF/Il8GlIuAHqcr33jAmksmOJ7fiyKc8bKsboxFL3m6R+rPMZtcd7m7NoltGzr4foYA8QqAJUN0q8zZbJjAIpBA0PcR8srV2GbEl19c2i+TB20JzgktY93dEFU4mWNNOKbTuQsAr/NiRYDI0DqoYC/qRwp9Wk/ngvo6Z3TdjusYo3HuK3toE1JXOrabBOtfZBaBPpgRqvwI5wpHSLcFOTwSceXU+JN8H8FzhwZkEGzNRTmiIb7+kE6zBaeoO5UJLWhpgkVvxR/YoyXWWpeo+JqPBkyJo1MxnbfX4qF9qPKfXrri7PbBWvg9jWcreLecMxEzmqgdB/fHgsc1Rs5sy10rA0zePZDNhBlAYPNipKHMs7qC6eYVtr0ow2fQwRD1+QxMydtPLB1GjnZG7wGyC+srcA0938Q3j76azcZ3oBWnCrjTs/22MERQot4QeRtiqEow==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] mm: filemap_ra_below() marks folio 0 PG_readahead with stale
  ra->start
- [Medium] mm: do_async_mmap_readahead() falls back to forward RA on
  descending miss
- [Medium] mm: filemap_ra_below() re-reads unlocked file->f_ra.size
  risking underflow
- [Low] mm: TOCTOU race clearing PG_readahead in
  do_async_mmap_readahead()
--

commit 97284bb4686ff7182d381334072febe62dc435a6
Author: Qiliang Yuan <qiliang.yuan@linux.dev>

mm/filemap: read ahead downwards on descending VM_HUGEPAGE faults

This commit detects descending access patterns on VM_HUGEPAGE file
mappings during synchronous and asynchronous mmap readahead and
prefetches the next lower THP-sized folio instead of reading ahead
upwards.

> diff --git a/mm/filemap.c b/mm/filemap.c
> index e23d36b6145ba..39f993845b7e7 100644
> --- a/mm/filemap.c
> +++ b/mm/filemap.c

[ ... ]

> @@ -3364,6 +3365,73 @@ static int lock_folio_maybe_drop_mmap(struct vm_fa=
ult *vmf, struct folio *folio,

[ ... ]

> +static void filemap_ra_below(struct readahead_control *ractl, pgoff_t in=
dex,
> +			     unsigned int order)
> +{
> +	struct file_ra_state *ra =3D ractl->ra;
> +
> +	ra->size =3D 1UL << order;
> +	ra->async_size =3D ra->size;

[Severity: Medium]
Does setting ra->async_size unconditionally here mark folio 0 with
PG_readahead even though no folio exists below it?

When a descending scan reaches folio 1 (index =3D=3D nr), filemap_ra_below()
reads folio 0 with ra->size =3D=3D ra->async_size =3D=3D nr.  In
page_cache_ra_order(), limit > nr - 1 holds on any multi-folio file, so
mark evaluates to 0 and PG_readahead is set on folio 0.

When the scan later faults on folio 0, filemap_map_pages() skips it due
to PG_readahead, missing the PMD fast path.  do_async_mmap_readahead()
then fails filemap_descending() (0 < nr), drops the lock for
VM_FAULT_RETRY, and runs forward page_cache_async_ra() with stale
ra->start.

Setting ra->async_size to 0 when index =3D=3D ra->size would avoid marking
folio 0.

> +	ra->order =3D order;
> +	ractl->_index =3D index - ra->size;
> +	page_cache_ra_order(ractl, ra);
> +}

[Severity: Medium]
Can re-reading ra->size from the unlocked file->f_ra underflow
ractl->_index when another thread faults on the same struct file?

Both callers invoke filemap_ra_below() after maybe_unlock_mmap_for_io()
with no lock serializing file->f_ra:

CPU0 (descending fault, folio 1)   CPU1 (ascending THP fault)
filemap_ra_below()
  ra->size =3D 1UL << order;
                                   do_sync_mmap_readahead()
                                     ra->size =3D folio_nr_pages;
                                     ra->size *=3D 2;
  ractl->_index =3D index - ra->size;  <-- reloads ra->size, underflows
  page_cache_ra_order(ractl, ra)

If a concurrent ftruncate(fd, 0) also runs, page_cache_ra_order() computes
limit as (0 - 1) >> PAGE_SHIFT (ULONG_MAX), allowing ra_alloc_folio() to
insert folios at a negative loff_t passed to a_ops->readahead() (such as
iomap_readahead()) and wrap index to 0 in an allocation loop.

Even without a reload at index - ra->size, page_cache_ra_order() reloads
ra->size, ra->async_size, and ra->order from the shared file->f_ra.
Computing size locally and passing a local struct file_ra_state to
page_cache_ra_order() would avoid both the underflow and concurrent
file->f_ra clobbering.

[ ... ]

> @@ -3527,8 +3602,16 @@ static struct file *do_async_mmap_readahead(struct=
 vm_fault *vmf,
>  	}
> =20
>  	if (folio_test_readahead(folio)) {
> +		bool descending =3D filemap_ra_marker_descending(vmf, folio);
> +
>  		fpin =3D maybe_unlock_mmap_for_io(vmf, fpin);
> -		page_cache_async_ra(&ractl, folio, ra->ra_pages);
> +		if (descending) {
> +			folio_clear_readahead(folio);
> +			filemap_ra_below(&ractl, folio->index,
> +					 folio_order(folio));

[Severity: Low]
Can clearing PG_readahead here clobber PG_reclaim after
maybe_unlock_mmap_for_io()?

PG_readahead shares the same bit as PG_reclaim, and folio is unlocked
here.  filemap_ra_marker_descending() checks !folio_test_writeback(folio)
before filemap_descending() and maybe_unlock_mmap_for_io(), so writeback
and reclaim can race before folio_clear_readahead() runs:

CPU0                               CPU1 (writeback / reclaim)
filemap_ra_marker_descending()
  !folio_test_writeback(folio)
maybe_unlock_mmap_for_io()
                                   folio_start_writeback(folio)
                                   folio_set_reclaim(folio)
folio_clear_readahead(folio)       <-- clears PG_reclaim

Clearing PG_reclaim skips immediate inactive-LRU tail rotation on
writeback completion.  Separately, without atomic
folio_test_clear_readahead() after rechecking !folio_test_writeback(),
two concurrent faults on the same folio can both call filemap_ra_below().

> +		} else {
> +			page_cache_async_ra(&ractl, folio, ra->ra_pages);
> +		}
>  	}

[Severity: Medium]
Should a descending-marked folio fall back to forward
page_cache_async_ra() when filemap_ra_marker_descending() returns false?

On a larger-than-RAM descending scan, reclaim evicts the just-consumed
upper folio at folio->index + nr (leaving NULL or a shadow entry), so
filemap_descending() returns false and do_async_mmap_readahead() calls
page_cache_async_ra() with ractl._index at folio_next_index(folio) - 1.

In page_cache_async_ra(), index =3D=3D expected is false, so it calls
page_cache_next_miss(mapping, index + 1, max_pages).  Since index + 1
hits the evicted upper folio (shadow entries count as misses), it reads
up to read_ahead_kb of already-consumed pages upwards instead of stopping.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261022-bug-mm-mma=
p-readahead-descending-v3-0-30401a597474@linux.dev?part=3D1

