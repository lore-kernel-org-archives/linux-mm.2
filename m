Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 27BDF606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 19:40:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=mMG900eV
Received: by kanga.kvack.org (Postfix)
	id 3EFD76B05B2; Tue, 15 Dec 2026 14:40:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3B7766B05B8; Tue, 15 Dec 2026 14:40:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2DE1E6B05B9; Tue, 15 Dec 2026 14:40:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 068686B05B2
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:40:24 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 7C83116079A
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 19:40:24 +0000 (UTC)
X-FDA: 85547233968.14.22A6C19
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id 9928840006
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 19:40:22 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=mMG900eV;
	dmarc=none;
	spf=pass (imf27.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797363622;
	b=tKvSP1vjHP5DNyXFbEu0RvqLUpRb8o8qmBakMDbXKVaUvMuZFdKdghFlVhmSGkxqTTwClw
	VFxOYDx7c0h2yptrUygYk+zzg+mSQD0PXQpEqUeREdrdWSw7ivNSqva9mFEZUU/A+xqJ/u
	vPL5+BJxtesj6ra/zwFVmHBewCVb21g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797363622;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5xtT7Ig3rqjZslep53/DEvT32A25ShgVH6H5AZbV/dE=;
	b=k83jt9cYGeCRTDqPei2ulRVVAVnxrxKcvKKqJMsec364JcOkFBEfa6GLhTgYqeIsfQEq3A
	6NrWjIl3MIKDVZJnfvC0NP68iJ+W427y1wQDA9lnhupaJYVDRoyO0Ok67jRbxGMUeEMAIY
	yvvhnprmCJ4IEWH3agOI1XFRkW4Ypu0=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=mMG900eV;
	dmarc=none;
	spf=pass (imf27.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B719E449DA;
	Tue, 15 Dec 2026 19:40:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAC331F00936;
	Tue, 15 Dec 2026 19:40:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797363621;
	bh=5xtT7Ig3rqjZslep53/DEvT32A25ShgVH6H5AZbV/dE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=mMG900eVn6qW+NLh0KdKJFeKYz2+rJ9KhA1r7SlLkp3U2UHUAwIl5dwCSWia/WMCa
	 RUBKiJYx5YVpobMncj9FHuWqya7s0Jv/ArqW/0CYZ140p/orC3qrfJoVJk4EErLcSA
	 N5dAwsW6ZUpkBzGNbhlCf0bUMNUWYwEEiXx0Wsws=
Date: Tue, 15 Dec 2026 11:40:20 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, "Liam R. Howlett"
 <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport
 <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, Jonathan Corbet
 <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Suren Baghdasaryan <surenb@google.com>, Shakeel
 Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, Jann Horn
 <jannh@google.com>, "Matthew Wilcox (Oracle)" <willy@infradead.org>, Hugh
 Dickins <hughd@google.com>, =?ISO-8859-1?Q?J=E9r=F4me?= Glisse
 <jglisse@redhat.com>, Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra
 <alex.sierra@amd.com>, Alistair Popple <apopple@nvidia.com>, SJ Park
 <sj@kernel.org>, Chris Mason <mason@kernel.org>, Josef Bacik
 <josef@toxicpanda.com>, linux-mm@kvack.org, linux-doc@vger.kernel.org,
 stable@vger.kernel.org, Hugh Dickins <hughd@google.com>
Subject: Re: [PATCH 0/4] mm: yet further AI fixes
Message-Id: <20261215114020.d1859b9c19f54898e40f0e14@linux-foundation.org>
In-Reply-To: <20261215-some-more-ai-fixes-v1-0-e6449ef993cc@kernel.org>
References: <20261215-some-more-ai-fixes-v1-0-e6449ef993cc@kernel.org>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: knhoc3fktnfn8zoc9b36cx1ie439s54m
X-Rspamd-Queue-Id: 9928840006
X-HE-Tag: 1797363622-713009
X-HE-Meta: U2FsdGVkX1+14fmbjmNAkpi9yM3QK2ygQU/DGd1XYcK6LALC5NyeMh6Y3APx/91bCHt1T9mhvzOh3iJcO60xdYx5yOr3nkJShUS/KD/pdSNUtJk+kHsVAM5UAOcATIAh0Mu2THIy+HAShpWggo41I4xqAMLN8Guf8/V7ypi+P0KQ1gx1bg9uem7PrMzJAACT1vqHrzFLJj71iqD2/85RnRiSsECRJE8mGXRqXBhzQiZCl/RJxtO2bazsj8UMiOMaz/WxzbYl7dYvx5DHwgAGCJ0BkY8RpqxCXk92+EKCXZ7CqP4GLiBgasKNJsNN9/l27OeN/H4Yc/pXIofm72yrVGyZbhdjgScIN/UUwNBGYOlg2sTEUs7gtiXtkf77V9MegzTaHRE/l/GxBcGntN97e+fgt6/lntskPS9ThiQ5UfLjFwdB88m53657zgwkm3/LlT4ST293iDJnbilWZ2cgltsPtKizBVvtCVJDVBUiuh73DPZhSH90UTsCPKi8dRrcfu3wJxdUJk92leGrl+ywveA6aLkAb5YVGbJwUIsYzY1YYvyQ85an/YWxZPbwpyMmIFKSs7EqJqG3WX68fuUpLXhAP4h7lGAAxuxYCh1MVQVGqNrjnPSJQNNzv/0kElFzG033J1/XaJk9UKcFC/5H5b8E2y8Kz8LapT67GzBJkR2g+M3u/e4s6ZPmJ0yH9TSVE1nzqB6dM+1dHQuy6omjYoPpMGJ5NosxapbiQGuxYBvd4bcI5z86dAV3uyF7KZfmTOpQDuodJX2TPJ15RsRMldoxeoMsL4DY5WdA8Nxf7/qp/S95XnGpv44CECez705NHLDRFUwnXkkpRSD5suxiT3TxjFuJNnf3fTQA3VihX8Q4WFv/09eXdMGTNIPCObq9WxBPfJKs6VjrLSRBF+vV8zSsMo+XVzTT3f478Nrt5Pttnxpe2R3YLY4r8ht3+HpH8/uEgwETEkQK9UgSSNn
 pHzKUabU
 ivswwuwyVWs0/hSMLtFUBdgd4v4Ta1Ab0jVRuCjdepd0b5MGo8V7ZpNlzuMVA8dlDF5k9Fx+vz7td2r32uGz+BqzFB9O706ecf9meGpO8q2rZtWqIR9WlBDssnHa6fccNZCfVD4zs7ADj5tyjK/QYQNOlNX/IimsX5kUvlsrkKySuKzwd2Ib1zq2U/kmbB8qSgA8pfJtr82MIyujyDiJGrRykhkVzCNFVdqrf8YsoPnfqZ0lQV5ei6mk8fziqijMmBwZwgNc1kwz9n43M6Uw84BX0ujDoc2vTxY6gxup2cFyKBhynFtM2j6PgXCAtVN1iIFISTz1LaOj4U+tjEPuLLkp9cxMeghqj+LXfn6gaA6WxQpdDoeAaRGHccKI6S08lLDq6FiD4+4zYIh9MSWkcWrovq+Y5oLLvTyDV1y2GTUr/VRTa1FvadOg8qo5ApWI58C8eV3KcXBZaw0Y=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 15:47:34 +0000 "Lorenzo Stoakes (ARM)" <ljs@kernel.org> wrote:

> The usual deal - some more fixes found by our algorithmic overlords,
> filtered and beat into shape for your viewing pleasure.
> 
> I filtered 11 patches down to 4 (!), and we're left with:
> 
> * mlock (~medium priority) - per-CPU mlock batching could race in such
>   a way that folios are left mlock()'d even after being munlock()'d.
> 
> * mlock (low priority) - don't mlock ZONE_DEVICE folios, which nothing
>   ever munlocks, leaving the Mlocked count too high.
> 
> * madvise (low priority) - don't hold zapped pages while waiting for
>   uffd.
> 
> * madvise (low priority) - stop MADV_GUARD_INSTALL on a fatal signal.
> 
> None really need to be prioritised for 7.4, can send all for the 7.5 merge
> window.

Sure.  I'll scoop these into mm-new - I'm accumulating a little pile in
there for the next cycle.  I expect I'll be retransmitting many of
these to others once various trees are set up, we'll see.

This makes things (much) more convenient for me and for others when
preparing new material, poking at things, testing, trying fixups, etc.



Claude isn't very happy with [1/4], so I did a quick runtime test:

: 1) The direct path takes the lruvec lock once per folio where the batch
: took it once per 31 folios, and that hurts when several processes mlock
: the same file.
: 
: Test: a 64 CPU KVM guest with one NUMA node.  One process keeps a 64MB
: memfd mlocked.  N more processes map the same memfd and loop, either
: mlock() + munlock() of pages which are already mapped, or mmap() +
: mlock() + munmap() so that mlock() faults the pages in.  Millions of
: pages mlocked per second, median of three 10 second runs:
: 
:                              before    after
:     mapped,    1 process      11.56    10.85     94%
:     mapped,   16 processes    25.53     5.68     22%
:     mapped,   64 processes    22.48     3.32     15%
:     faulting,  1 process       7.07     7.04    100%
:     faulting, 64 processes    15.15     2.67     18%
: 
: With 64 processes the time spent in mlock() goes from 1.5us to 18.6us
: per page.  I don't have a profile, but the lruvec lock is the obvious
: suspect.

A 6x slowdown is a lot.  Many processes mlocking the same file is the
case which Hugh's mlock rework was written for (ebcbc6ea7d8a
"mm/munlock: delete page_mlock() and all its works").  He said "We have
recommended some applications to mlock their userspace" so presumably
real-world workloads care about this.

: 2) A batched mlock cannot tell "my munlock has already run" from "this
: is a second mapping".  If two mlocks of one small folio are both queued
: before either batch is drained, mlock_count now ends up as 1.  That
: needs no race and no second CPU:
: 
: - map 8 pages of a memfd twice, mlock2(MLOCK_ONFAULT) both mappings
: - touch the pages through the first mapping, then through the second
: - munmap() the first mapping
: 
: nr_mlock then drops by 8 pages although the second mapping is still
: VM_LOCKED.  Without the patch it stays where it was.  Reclaim will mlock
: the folios again when it finds them, and mm/mlock.c already allows
: mlock_count to undercount, but until now that needed the folio to be off
: the LRU at the wrong moment.

I haven't got my head around this at all yet, but it seems minor. 
Shall poke at it between eggnogs.

