Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 490C1606A337
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 11:22:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OUxRK00D
Received: by kanga.kvack.org (Postfix)
	id 2EBF96B05B6; Wed, 16 Dec 2026 06:22:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 29BDC6B05B7; Wed, 16 Dec 2026 06:22:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 18C6B6B05B8; Wed, 16 Dec 2026 06:22:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id EC6E16B05B6
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 06:22:48 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 8FA66140993
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 11:22:48 +0000 (UTC)
X-FDA: 85549608816.19.0FDB4E9
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id E157F140010
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 11:22:46 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OUxRK00D;
	spf=pass (imf09.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797420167;
	b=132gkMDtFkRNzP3Yhgr49ulc47tlznw5F2Avu9FUucUtueLuOb4761YPN5Wze/V8MZmTzo
	z5sGRZANLcnCn7ox7nxsRSDl8xVRO5uOiGO63D+8OlKOvgZOUaENJPI1h2j8kDvdeIOuGs
	EvOsSWQatQcusRJwy5+czZwWvaSflwY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797420167;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZTO+bn/CeFl9j1ZjzZ5N+ieWKSOqbHDGZXXxwtUOQHQ=;
	b=XIuh6GvhLpq1xg8kCbmD1zztOLWZ2w+MYMkfNKf0smovysmScnNu1qDiNXH6xrm4IRWSLI
	o3Ea4Er0jnZE/hY005ePK/fDJcjG125gUxEJMz3V0FmSZuMFUyd6xLaD3/pOmksxkg0j7g
	G8A9OwJus5NdLmv0kV7mChwhlRtagRg=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OUxRK00D;
	spf=pass (imf09.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6AEF062154;
	Wed, 16 Dec 2026 11:22:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21A3E1F00936;
	Wed, 16 Dec 2026 11:22:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797420166;
	bh=ZTO+bn/CeFl9j1ZjzZ5N+ieWKSOqbHDGZXXxwtUOQHQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OUxRK00DaZiVsIroJFAkY0lZMOMX4ngv38kbm9rEMyX2zVBJ/TQ0WFJG7HLr3kRoK
	 RC59NsW4fyaFYTvbJpHFZHqfpKC2aThXHZFm+D2IWdGV6xeHAvUbPD8irl9FbJftWu
	 87rT8WKI2bUDoKLuM9NFcpAxseMdBr+bLZ4FhxjG6HN/+2W6ysF7Ns9JzYE1JSx5KF
	 oljBgTfc4+Eo0+4nYHwKBjkpgcPYtOtS3F+o17CDFC5nTQ+vwJVWvFkjVLREIgJdkt
	 Apfuciq2Q1Ya1yT+VNS6PNZFqJ9VMcYkC0Ww+jlKrpFa3jLwRHlZi4hpufB5xomH40
	 t3ptChWlCabPg==
Date: Wed, 16 Dec 2026 11:22:35 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Suren Baghdasaryan <surenb@google.com>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, Hugh Dickins <hughd@google.com>, 
	=?utf-8?B?SsOpcsO0bWU=?= Glisse <jglisse@redhat.com>, Felix Kuehling <Felix.Kuehling@amd.com>, 
	Alex Sierra <alex.sierra@amd.com>, Alistair Popple <apopple@nvidia.com>, SJ Park <sj@kernel.org>, 
	Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, linux-mm@kvack.org, 
	linux-doc@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 0/4] mm: yet further AI fixes
Message-ID: <ayJwZ_lXFziZ-a6L@gremlin>
References: <20261215-some-more-ai-fixes-v1-0-e6449ef993cc@kernel.org>
 <20261215114020.d1859b9c19f54898e40f0e14@linux-foundation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215114020.d1859b9c19f54898e40f0e14@linux-foundation.org>
X-Stat-Signature: 3xpmkyh4up4xu636f6p65j41uzitsowr
X-Rspam-User:
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: E157F140010
X-Rspamd-Server: rspam01
X-HE-Tag: 1797420166-758058
X-HE-Meta: U2FsdGVkX19XpwopXWG4begHexQNNYTZRpaQp1HSDp+YNhgq7hJ/MzA0Wl24z4IRsFZTfAqqVs/Oqdn1eHfZpIr0hhkydevXbuCDgBPc8D6X6y8yqNit+HCXBhZoDVFgJpabmr3FkKhV5GQB9xx57DDbGj1VTm5WVkBTZ0SwKtNFzmhiRCW3PoOz5zWEPArfo5vK3v1ea1cZ8K63GTtOJtVcZRIg6mJwC2FExbPcUuBkJ5cUuoMfXySEiA7i89DayX8DHNaQ4iLs1MUzy86NJpL99hBj8+UPqtGH13kw5d/3fFwJya4miCP7ZKMiOIVHm86UGREhmjUQskPGLQ3gYnrv/pqDfH9Hbr5SyF7zhtYAW8PesKKRiCV/H5Lq3kdnmUNNihmdKozcovq2g3b6aPh8a7qCcMNKKYfTa2pQ0wsCP/IalYBNmJzIrKOPJKVT2Qv8NDuatlOalwtpgV3Rr8Z+e0EXKileD17AjsObiDpGtQtcstIdAlxRYaWjqn2XPDdn1KqSnSUPHomIYT7+H7U8mN4O0Vu7O1wd/w6kjP0Sn0nN6hNmOsc2jGpZYYri21CevN3KWnZDi2O4ANeWG9zLVcBV42NfN4SG+l01YTO870wHzcPi8caCpOk0knYdBjMhYL3j6VSgBtVFYeUrwkjAXR6h2DwFJgLlnEUoPLYX5Si5ld9c9NKN8AVJo/tTyZ4/vz/4TONUy7G5MSu2+3t8HjrUpzW9PYnt27+xck6YZqkyQs6TQ9jwGNs5GDhxHanXy00Oyqzql41+QjPqEkKrcDhTHLWy5sWV+1mu2gAQOgD09pZ4zJYM7NPPLEXf988gm2C+Jg5Ztd3ZmCRDTNLjCLdYIFOp6iS1wR2gQ6GlcL58FSpI8WnmAH2HOq3pjWKYqSeoVi4ctDRejIpE311yeHEGAEq4/vEw7BbxtzFcMVuI+PR0kCw/HvamhXJdcDThPVtHyVg0vgzmM54
 cZVBkX92
 EH4QQVW5qTSiR48pPPs/FwqoEYY7tdLqf8JBZ4JqsSkUmECi4hyOLbGMGL1/Djud1K7D8ZsQwN0ST8NcOqAL1oMTBkdN3W3QEfXIgBXNw8Shb+OdOIjFrn/dwSfYHr+oEcgWQ0A0PRQ9pKcqJKm9rITgZhqemv2llbaoawasZt30cV+W6yWY8Cbr/BwP8R9d/qkxZY/b2vhFcoMDx03Pe4rGyUii186gxhMK7l2kmiA5AH6YVg81c8CRZjcWEQVeCqywnGxwD6xiV79h87I9eEldYticafdinsoJocabUJeReTlpuqeu0euiHD4GW6kbxbdSqgW83JrJMfsUyl7m9+qfq/5ijaCyQ+coFEO0n+6hqYg2iTP7EonpJ0tG5sJL8ltQMUFG1FwI+ANE12h4EGs7kfJ2RCAUsI3oGjePMpDsK08kXp+g7eOhL5JjPZ+ZfPSjeMk+QSffdN3XWXsS/QYH0IPXCQJ3UCjJNaBTuUG78/awj4VfFzh6Zmw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 11:40:20AM -0800, Andrew Morton wrote:
> On Tue, 15 Dec 2026 15:47:34 +0000 "Lorenzo Stoakes (ARM)" <ljs@kernel.org> wrote:
>
> > The usual deal - some more fixes found by our algorithmic overlords,
> > filtered and beat into shape for your viewing pleasure.
> >
> > I filtered 11 patches down to 4 (!), and we're left with:
> >
> > * mlock (~medium priority) - per-CPU mlock batching could race in such
> >   a way that folios are left mlock()'d even after being munlock()'d.
> >
> > * mlock (low priority) - don't mlock ZONE_DEVICE folios, which nothing
> >   ever munlocks, leaving the Mlocked count too high.
> >
> > * madvise (low priority) - don't hold zapped pages while waiting for
> >   uffd.
> >
> > * madvise (low priority) - stop MADV_GUARD_INSTALL on a fatal signal.
> >
> > None really need to be prioritised for 7.4, can send all for the 7.5 merge
> > window.
>
> Sure.  I'll scoop these into mm-new - I'm accumulating a little pile in
> there for the next cycle.  I expect I'll be retransmitting many of
> these to others once various trees are set up, we'll see.

Ack, though fixes sent this week would ideally go in the PR for 7.5, OTOH if we
want some more time in -next, can send as hotfixes in 7.5-rc1!

>
> This makes things (much) more convenient for me and for others when
> preparing new material, poking at things, testing, trying fixups, etc.

Ack yeah, we will need to figure out what tree means what at some point
though. I guess 'rough cut of everything' is still useful in general.

>
>
>
> Claude isn't very happy with [1/4], so I did a quick runtime test:
>
> : 1) The direct path takes the lruvec lock once per folio where the batch
> : took it once per 31 folios, and that hurts when several processes mlock
> : the same file.
> :
> : Test: a 64 CPU KVM guest with one NUMA node.  One process keeps a 64MB
> : memfd mlocked.  N more processes map the same memfd and loop, either
> : mlock() + munlock() of pages which are already mapped, or mmap() +
> : mlock() + munmap() so that mlock() faults the pages in.  Millions of
> : pages mlocked per second, median of three 10 second runs:
> :
> :                              before    after
> :     mapped,    1 process      11.56    10.85     94%
> :     mapped,   16 processes    25.53     5.68     22%
> :     mapped,   64 processes    22.48     3.32     15%
> :     faulting,  1 process       7.07     7.04    100%
> :     faulting, 64 processes    15.15     2.67     18%
> :
> : With 64 processes the time spent in mlock() goes from 1.5us to 18.6us
> : per page.  I don't have a profile, but the lruvec lock is the obvious
> : suspect.
>
> A 6x slowdown is a lot.  Many processes mlocking the same file is the
> case which Hugh's mlock rework was written for (ebcbc6ea7d8a
> "mm/munlock: delete page_mlock() and all its works").  He said "We have
> recommended some applications to mlock their userspace" so presumably
> real-world workloads care about this.

Ack I'll take a look at it.

>
> : 2) A batched mlock cannot tell "my munlock has already run" from "this
> : is a second mapping".  If two mlocks of one small folio are both queued
> : before either batch is drained, mlock_count now ends up as 1.  That
> : needs no race and no second CPU:
> :
> : - map 8 pages of a memfd twice, mlock2(MLOCK_ONFAULT) both mappings
> : - touch the pages through the first mapping, then through the second
> : - munmap() the first mapping
> :
> : nr_mlock then drops by 8 pages although the second mapping is still
> : VM_LOCKED.  Without the patch it stays where it was.  Reclaim will mlock
> : the folios again when it finds them, and mm/mlock.c already allows
> : mlock_count to undercount, but until now that needed the folio to be off
> : the LRU at the wrong moment.
>
> I haven't got my head around this at all yet, but it seems minor.
> Shall poke at it between eggnogs.

OK let me investigate, wonder if it's similar to what Gregory mentioned?

--
Cheers, Lorenzo

