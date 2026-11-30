Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 29441606A327
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 14:20:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UvczYcgA
Received: by kanga.kvack.org (Postfix)
	id 407CC6B05B2; Mon, 30 Nov 2026 09:20:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3918F6B05B3; Mon, 30 Nov 2026 09:20:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2A71C6B05B5; Mon, 30 Nov 2026 09:20:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B7B5D6B05B2
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 09:20:37 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 34A7B40AA5
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 14:20:37 +0000 (UTC)
X-FDA: 85491996114.20.423A452
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id 7B4E220007
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 14:20:35 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UvczYcgA;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796048435;
	b=sxX6hlAWGOZUB/0CxcvJHnHOs9ijBPa5cZ4DCeeTPGnVPod3DPSyzgzkv207ziZP2Nqytx
	MQllKDjEKejvh4AdtHFKIazj9hV1frN1AyETHAKKxOB5juOroHaHoauhBV0oPjBnvZgDYC
	yq4POOzxBAGQwyc/sSR2Na83S1xlqY0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796048435;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9TarlZ99nQ5Hy5pYw8hwe/JGpK7QURPk7bm55qLC3eY=;
	b=Z4UIRZgHP57Mf2CLZgSqQOhWCiTsR6Ok7X8wWhDzdQ9vDdeM8X07asUmsc5DBY8aXh9uc7
	a1qbpcncdwr7jeaSa5Xj26Hz115zlAxjUuk4jU1YMuGTyFcni/cptjew4xYUyQsNjtKVTV
	w+R1Er/DnNQ6DKnLYbpQwY/QaZsq+Hc=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UvczYcgA;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F2D47620B0;
	Mon, 30 Nov 2026 14:20:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C88821F0092A;
	Mon, 30 Nov 2026 14:20:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796048434;
	bh=9TarlZ99nQ5Hy5pYw8hwe/JGpK7QURPk7bm55qLC3eY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UvczYcgAwuMhr2jCVfAUgdaXaeCl3I9QWl2ovKokNd4YWrsJO9HeXpeMPY+ZepJNm
	 zj8ZsdHQx2uZm8/KrqXAlgVPlNG+4oGhyWZ8Gz32Mv0CULnl9P/p3olh7AOChuNIyl
	 0Tr4Z2Glf3SGzysmT3GrN+K9AUSrUN8bvdOngkFxk5OvO7OeZ9fuYwN6xqy2OupkFE
	 fdVaA0nYzUztoxSkzqTZmWGJ5LigOrUYVyaVCElTf2HCW4sYzbTda1+C0P35fhdLau
	 8rjPyCB14f4l8fBM6p73aKGR8HzwzgaJ4+pRArRIfswenH5uKFuIhntnOjq4WJ1DMW
	 qTlUdnhds3APQ==
Date: Mon, 30 Nov 2026 14:20:23 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Jan Harkes <jaharkes@cs.cmu.edu>, coda@cs.cmu.edu, 
	David Rheinsberg <david@readahead.eu>, Hugh Dickins <hughd@google.com>, 
	Vlastimil Babka <vbabka@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	David Hildenbrand <david@kernel.org>, Jann Horn <jannh@google.com>, Alex Shi <alexs@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Pedro Falcato <pfalcato@suse.de>, 
	David Rientjes <rientjes@google.com>, Rik van Riel <riel@redhat.com>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	=?utf-8?B?TWljaGHFgiBNaXJvc8WCYXc=?= <mirq-linux@rere.qmqm.pl>, Arnd Bergmann <arnd@arndb.de>, 
	Stephen Rothwell <sfr@canb.auug.org.au>, Muhammad Usama Anjum <usama.anjum@arm.com>, 
	codalist@coda.cs.cmu.edu, linux-mm@kvack.org, Andrei Vagin <avagin@gmail.com>, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	Chris Mason <mason@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH 1/4] coda: never point a file's f_mapping at a
 container's mapping
Message-ID: <aw2EjGyP_g-VGVGf@gremlin>
References: <20261127-mlock-madvise-mprotect-ai-fixes-v1-0-e46b2b1eb435@kernel.org>
 <20261127-mlock-madvise-mprotect-ai-fixes-v1-1-e46b2b1eb435@kernel.org>
 <20261127124428.f1f66c6244d3e5c2811f56de@linux-foundation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127124428.f1f66c6244d3e5c2811f56de@linux-foundation.org>
X-Stat-Signature: r368gc4aenhesg8ipz3di3t4mghaderr
X-Rspamd-Queue-Id: 7B4E220007
X-Rspamd-Server: rspam06
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796048435-725286
X-HE-Meta: U2FsdGVkX1+f/gvkhlWrblBuMYvB8trltrRTwLBuLw4gYzBdPRN1UwuWRo4H8jvfYAIzb4B6ZSUmo75LdFMGt4kWSEIRzgEw8Tn9mFJFtZ/Qj6EgQFQ9Stv5roVGzvdfMyfjHBSwBngxe7GaewrHY1lJvmk/Co314koBGtt7vDEGcUrbyiKFE+VuKgdia5z1Yizi0cujRT1LNR5XHEmlGkerDnX6wYtlJz5aizXUTTLC9dSJVlu5mqtREhNXtZY8hz2a/mDRI54fnihKJTYG21fsN16n+Zt18i4sWFK6QKMV4piXN8+ILczCwPr45BG2L+QDu7FD8hTEZ2g3h9s3uyrUkaAerP62xESZfBCkdhTCs8C27iXqWneplD4d4jUlqJ/sjcKXQ9cUcEJmOyvvm7mIeYWxVwjPOx5oTHySXRSzcf+mwGLIfRk8iclZwjKRxeWobtbvnQiVNuAnyM6A9VoO4279dMKP25mw/20b5ZPoyorTQofPBK+p38FDQJpTXARiJGaggVO2ISqAJ/Ueypd967/mM5psPIv8leA4C9cLr3AZtGO3hfkVMOsAy58EeTuHRs5fPH62LZjqZ7z1I4jwnKKDxoFnaEOr1ML8O563yHmYBXZ/w8dfAv+ilqfe6BiPUb7UQvkf0J/+3VG8o1Xx+kTsBy2vJkqvAg460pBkIMBOSZXCcghg2m8cHWcxQRc25T74eGntnRvLVPhciwNEBMz+Fqh84RCx4lZoThm8r/zm9OIxcxEZ+nz6Zrs/RhlHuduSdOI34dkdfTcRMlyEa6mxrUI1owMlmEhbMpF7g9I7OjiuN2SI1uXQIqqMtUB2n5FX6i+b51Y/BWWVVqdxBuqpYS8u7eMeS9fNq3hOHrNTxdfJ85vPrRVA7ACzoON952m+WdNKpJ02+u7elI5uMXw68RXcY8dZgqiWL9g8DJFOM87qFIWyui9iWxDAX6cr9P9rXZEUANXeli1
 sWX5dD8i
 mO6JPz11AjiElLHBmMAwiKFJB+T69nch0Vkx5at2WRyEKT3AQcAQenqvyWhZrTQD2XEf6p1Vy1NwwTqqrJRl79obUPC8R/DXndpU4XO2AJsoDCF1/2aUVYGYHvBnJr/TgHd9hz9P3WMsx4V2wLF+G6zUE2/rPurpq9W10r+otQJu5iJ+6hqDVqU7QbAYqiMnOpFPxnvVs+SGrKKyXUHDMlJP2CM42ZVXz7SECRdvoY8mmc656BXsUzc1/xAJnhqu9AktM0xG2Rf/GHZ2BziXUjD6EwUA469i5z2im2G1BE2iSTeumpZsyoJIhOexQAaXkLVgYH+Bmh7mcLndE+ao/goRIxoimIqeimc+59IfIOWl11CbTMGjpENjEMu+XxHwxCdfdD1DDviYDXQf1uBWsdjOS8MzGeAjMpr3qci94HNkt/7YabX9kY/pm/VDn0pdVrmURFU+5kE3RhoYlkOeSU5QFd3hrDGAbEhz9PvZ5mHlJwn4dl2lcyRjgAcVnRMX/1eTsZpDidjzbzOrYsjr3fqR/zi+uqRPe0kZSagzi/aGf95BVUhoiD8tASa7gtbebXCPG30DVwClPk1aUXOG0JxbzlGwMM9qpljHsIE/2ZIj+YrU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 12:44:28PM -0800, Andrew Morton wrote:
> On Fri, 27 Nov 2026 19:45:40 +0000 "Lorenzo Stoakes (ARM)" <ljs@kernel.org> wrote:
>
> > Coda file systems stack differently from other stacked file systems.
> >
> > On mmap(), coda_file_mmap() switches both the Coda inode's i_mapping and
> > the Coda file's f_mapping for the mapping of the container file. This
> > causes two problems.
> >
> > Firstly, the container file may not remain pinned, at which point this may
> > result in a dangling reference in coda_file->f_mapping, and so a
> > use-after-free in mmap() or lseek().
> >
> > This can happen when you open the same inode across two files, mmap()'ing
> > in one, which assigns the i_mapping, and open()'ing another, which assigns
> > that i_mapping to the file's f_mapping, if the cache manager gave the two
> > files different containers. Each file pins only its own container.
>
> Yeah, I hit this while getting
> tools/testing/selftests/mm/memory-failure.c to work on all Linux
> filesystems.
>
> > --- a/fs/coda/file.c
> > +++ b/fs/coda/file.c
> > @@ -182,7 +182,6 @@ coda_file_mmap(struct file *coda_file, struct vm_area_struct *vma)
> >
> >  	cii = ITOC(coda_inode);
> >  	spin_lock(&cii->c_lock);
> > -	coda_file->f_mapping = host_file->f_mapping;
> >  	if (coda_inode->i_mapping == &coda_inode->i_data)
> >  		coda_inode->i_mapping = host_inode->i_mapping;
> >
>
> I had this change.
>
> > @@ -248,6 +247,19 @@ int coda_open(struct inode *coda_inode, struct file *coda_file)
> >
> >  	host_file->f_flags |= coda_file->f_flags & (O_APPEND | O_SYNC);
> >
> > +	/*
> > +	 * On mmap coda_inode->i_mapping is updated to point at the mapping of
> > +	 * the mmap()'d file's container, and do_dentry_open() propagates that
> > +	 * to coda_file->f_mapping.
> > +	 *
> > +	 * However coda_file's container may differ, in which case the lifetime
> > +	 * of that mapping may not match that of coda_file.
> > +	 *
> > +	 * To avoid a dangling pointer, reassign the mapping to the canonical
> > +	 * one.
> > +	 */
> > +	coda_file->f_mapping = &coda_inode->i_data;
> > +
> >  	cfi->cfi_magic = CODA_MAGIC;
> >  	cfi->cfi_mapcount = 0;
> >  	cfi->cfi_container = host_file;
>
> But not this one.
>
> Is it truly needed, or is it a future-safe defensive thing?

It's absolutely needed, yes. mmap does:

  	if (coda_inode->i_mapping == &coda_inode->i_data)
  		coda_inode->i_mapping = host_inode->i_mapping;

And do_dentry_open() does:

	f->f_mapping = inode->i_mapping;

So removing the coda_file->f_mapping assignment there doesn't save you. It only
addresses things at the point of mmap not open().

So you can still end up with a dangling pointer.

The fundamental issue here is that state with 1 lifetime (container
mapping) is being tied to an inode with a separate lifetime.

And there's nothing holding a reference or expressing the dependency, meaning
you get a dangling pointer if the container manager does something insane.

(BTW I actually merged 2 AI patches into one for this fix, the original
solutions were kinda horrible, this makes it into one cohesive change).

>
> If the latter, Tested-by-me:.  If the former, Mostly-tested-by:me.
> Either way, Acked-by:me.

Thanks!

To make David's life easier (I assume he's taking?):

Acked-by: Andrew Morton <akpm@linux-foundation.org>
Tested-by: Andrew Morton <akpm@linux-foundation.org>

>
>
> It's always seemed a big wart that file->f_mapping even exists.  We
> should get that via file->f_inode->i_mapping!  But you-know-what tells
> me that "/dev/mem sets the opened file's f_mapping to the shared
> I/O-memory mapping; /proc/bus/pci does the same.  Their f_inode still
> identifies the device or proc entry" so sigh.
>

Yeah anything that is changing state like that like this is very sketchy. And we
definitely shouldn't have allowed it.

Or an mmap hook with a pointer to key kernel state...

--
Cheers, Lorenzo

