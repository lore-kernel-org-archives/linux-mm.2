Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3EAE3606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 04:30:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=iU1yK8Fm
Received: by kanga.kvack.org (Postfix)
	id 489EC6B05B2; Tue, 29 Dec 2026 23:30:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 43A036B05B3; Tue, 29 Dec 2026 23:30:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 34F0D6B05B4; Tue, 29 Dec 2026 23:30:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 0C3D56B05B2
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 23:30:38 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 7BEDDC0B43
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 04:30:37 +0000 (UTC)
X-FDA: 85599373314.05.88BE673
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id B676B40006
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 04:30:35 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=iU1yK8Fm;
	spf=pass (imf12.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798605035;
	b=YxNNDi/jDgX53V2Du2E6yyOpbAUXoCR1KctCCSj8gN+qw829ZmJVJnbAS7RuqfEoGhfIX7
	QVcwwGEJuGrJZjlbJXWsbjPeJcNW3okpW92dxx2iFCLZELG4ffMq0V7Gm2lHi43+mxvnb+
	/xK/3Y5YgXzWmc9OgSAD1R9OYf34Lm0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798605035;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OwvsAnX7C2UvmLMGnjs5F2ev7ETLcwY1iYggJ1DguzM=;
	b=gvC0r7AjErDo4buCPwwu5Jz8orsbgQ59ltRIbWfCdMHpMgZ0u/X5N2nRCebD3BxWv+QdmK
	PELqp8NamXHm7RkMFPBb7kKmLfLdVuKD3yvHVDKOxPjj9EjUK8ggxXWu2DoJFHF6zcb9dt
	Jn8fepualFZ1G6jtbZLAK9p1obwLfB4=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=iU1yK8Fm;
	spf=pass (imf12.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 17C4960E6E;
	Wed, 30 Dec 2026 04:30:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 746581F000D9;
	Wed, 30 Dec 2026 04:30:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798605034;
	bh=OwvsAnX7C2UvmLMGnjs5F2ev7ETLcwY1iYggJ1DguzM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=iU1yK8Fmt0EvH5XnyePuLw4n9gW00QukfJGYgrEhuD4rgKh3GuJjJV8K0pf7w3swg
	 Vmzu9+2IitlLavf6631wwCq5IohLeSSf/OOyVgk6QydPO2gWLWnIb2DlS8cgAwH0c6
	 Ob+MNu9Wbdme/cLicU3CxKjtv+XhDX8i11dUK4QU=
Date: Tue, 29 Dec 2026 20:30:33 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara
 <jack@suse.cz>, Vishal Moola <vishal.moola@gmail.com>, fujunjie
 <fujunjie1@qq.com>, Roman Gushchin <roman.gushchin@linux.dev>, Usama Arif
 <usama.arif@linux.dev>, linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 0/2] mm/filemap: read ahead for mmap readers that
 move backwards
Message-Id: <20261229203033.4d4cfd810bffaa77d05ee4ee@linux-foundation.org>
In-Reply-To: <20261022-bug-mm-mmap-readahead-descending-v3-0-30401a597474@linux.dev>
References: <20261022-bug-mm-mmap-readahead-descending-v3-0-30401a597474@linux.dev>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: B676B40006
X-Stat-Signature: r1f7ttgtimr9br54nz6mdrohyumubeih
X-Spam-Status: No, score=-6.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798605035-690382
X-HE-Meta: U2FsdGVkX180dNV5f5C5WV6qRi9UAXbvhdKfU4IWq/v6aB3jJSVpyJ23RRch+aLyw7XVdz3CubWmiIf0HVa2FHqqCgLB1vZCbjcPAbv10SxjpMkToT/mTt48rhOxuLyAPVry2IAINhZAGH+jnOonfIdg2VcpbiObiqNa1ftGkyPD2twDg+U15AKKt0e6V+SKZCE4dnyPXt72pV5Iu8vzrGAOBy7ZHOSzTynJyc17IzBwrZp4md/tQAxzRMfQTycMRsypPubmyqy4jnG8WfCyRIS78YS9+ajSKA+5gHQ9NjzN0GvOOdI6GL10WyG3X8zud0WJcD1I3dIFaewoU9UE4aRGhUdLcprZv4sBui0ZvfcVyEa6FoDTCP4ZDc+Zc1VJ1D5P3Z+XRE1+gVqeY2zuBUu+WFOPg3TEjGwXrMj0d0lV2W2P29AiEP/ChjKKs2clYn/74oah2TP9Ez9nP3Cd5sRvMcNlpWLiHgUbJQf6oxnM52Av8d0pCCnKEZuXU+kyQeCbsnszBv1v796OwNTMzhM9O4iEBF0leEoKeB/FSWIruMUrxylpDTaie5QZWKYH5hoI2PU8Msflrc9E+wH1URQVYDa7fkakVjnniSBV6ynNUPBAOsmxPoZpcnNE1spGRHKGnepveiaMOVRYCA4UP4Whx7wheJrSe5j8tdaG3L2wse//ai+LxE+ZIVsKRyu0PSLuiws4Ll7G1Xyv4YgkeRqfDn3DuMmrEfxRCih7Vo/vvxtqNLqIweQwyAlqa6jyC6hhmGoo2Yu4k1+cTFzusFiJfPllIAdFzCD0506C1PqP/0SQ/RjWZIKyHyiJFujtzZCWfSb0nOT2Bk08qpqZ8jZCkVpnlGRG3kNptZO736hS4a7xo7e/csWz38r6LnUxQMg38z+A9x/dHc6BOUcTCiOdfHHw5C5cuQh2vUK+2GHGu5vIsqIiUh7XbVEcn8nRLMBsomMxGAkM701E8Jm
 QgWAUHfo
 SA3r3PQpKOJKEo98e5W66QRK6x7TYzck9pbOwrOfjvFzsJZmn0nUdh2ithw1YqgHrXJ+iSlzCmi/CnHIO20KeGK+ipPSvq59A8Eo7Ob3k8ZikPGT0JOs/mbgF/MsELn7DliqzyS64/asJl/9f4BWa2VdMPAjl6BFURRffYh5SfJ4j6usRbQUkPlLY0kiCQctoqGgij3oXyR710s7X7LDEVqvAa1ANRRIegY4NUUP8hMfctaonmTxJqFyl4bL2bwqVOQRqELYwzsfQn3lwysq2znmZChogWCpLDssEhljHlH1sIqRWevYb8aSjVNkNKQ6W4IAIi3dg0jBGpjvqOGU/D0S6WjGGP5QMOzwFA+Khj/bNG07MyhfItQS5Bd1nNJVAMXo6eZ1vymR0sjkswT5vG+IoQvPHiUpYNus1ISRjDmLWD/8umd6JScRMU399+GuK3HRRJTcDAzKTyD39Q9aKJwKNNEn8C1RyoUjPVeP+AmxYAelwoZyfd9iblk/NsEu3ti7u
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 30 Dec 2026 10:53:08 +0800 Qiliang Yuan <qiliang.yuan@linux.dev> wrote:

> A reader that walks a file mapping towards lower offsets gets almost no
> readahead from mmap faults when the mapping asks for it. Both
> MADV_HUGEPAGE and MADV_SEQUENTIAL read ahead only towards higher offsets,
> so each fault of such a reader reads just the part it is missing.
> 
> MADV_SEQUENTIAL was slow for this before 7.2 as well. MADV_HUGEPAGE
> became much slower in 7.2: since commit 0b9c0aeba938 ("mm/filemap:
> count only the faulting address as a mmap hit"), the PTEs mapped around
> a fault no longer count as hits and PMD mappings never did, so a
> backward reader's mmap_miss passes MMAP_LOTSAMISS after about a hundred
> folios and readahead stops. Each page after that is read on its own.
> 
> Patch 1 fixes the regression: a descending VM_HUGEPAGE fault also reads
> the folio below and marks it, so that reaching it reads the next one.
> Patch 2 reads the window that ends at the fault on a descending
> VM_SEQ_READ fault. Both take a fault as descending only when it hits the
> last page of an aligned block, with the page cache filled above and empty
> below. A backward walk enters each block there, random reads seldom do.
> This needs no new field and does not look at the page tables.

Great, thanks, let me throw this into the testing grinder.

Thoughts:

- isn't MADV_SEQUENTIAL a bit of a footgun for this workload?  We
  don't say as much but it's assumed that this means "ascending offset
  ordering" and that's what the code does.  It's proving so tricky that
  I'd entertain a new MADV_REVERSE for this?

- read()/pread() exist!  I'm not sure what a read-in-reverse pread()
  access pattern actually looks like but are we even testing for that? 
  If a new MADV_REVERSE seem viable then perhaps a new
  POSIX_FADV_REVERSE is indicated...


