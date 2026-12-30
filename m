Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B8356606A68E
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 08:33:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=fj8YRkHx
Received: by kanga.kvack.org (Postfix)
	id BA3FD6B05B2; Wed, 30 Dec 2026 03:33:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B64136B05B3; Wed, 30 Dec 2026 03:33:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A79D16B05B4; Wed, 30 Dec 2026 03:33:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 7E71D6B05B2
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 03:33:38 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id D675F120B4C
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 08:33:37 +0000 (UTC)
X-FDA: 85599985674.21.DDFCA7E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf14.hostedemail.com (Postfix) with ESMTP id 0E5F410000D
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 08:33:35 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=fj8YRkHx;
	dmarc=none;
	spf=pass (imf14.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798619616;
	b=UCGAT86SYQe/GFmdpIf3r4QTCUPCeY/QiYxeQrojy1WCHgAOVTPRCsXSCeNVbnTeCLo/EW
	jK/vkkGFFxJrybjCNp/13fBwPj1QI3XTMj6ewWJYLjcqVlDiWvQuWEoty0AIHMaNxoUJlN
	z8H0XcEhiCIp4F5+6crdjD/Nul98yZs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798619616;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UaFAymmJajZdajPWrbtmDvqeG5mS1x6XJtbl1dGDfGU=;
	b=X5sCbUkdfG2g5fyerkWdJzmBg7ixwjugz635RZylmgWicLBknGM/QdTShb/aY9dIKRO/oA
	ePtoZyT4HgbFYMNLUOh498m60cVeGpvszzaglZ8YAsmaauePZ0DFD15cmR4G0nP/IwUZEn
	tVbzVYh05xtVoLL5jZbMrbfXf4iuLcU=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=fj8YRkHx;
	dmarc=none;
	spf=pass (imf14.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5D5C3618BC;
	Wed, 30 Dec 2026 08:33:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD6B31F000DA;
	Wed, 30 Dec 2026 08:33:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798619615;
	bh=UaFAymmJajZdajPWrbtmDvqeG5mS1x6XJtbl1dGDfGU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=fj8YRkHx5bpl8sKl6O+0YVAkiE2I3I2gUP9d6a5GGBZV1a7ShekW7Yy9w+1EFXMiK
	 xdfyPQCBtRtiA0aHqh9QbY7Au6Og2JnSpRRcuWmOrL6dBznpU4BEtTzTjqNf7wMM10
	 PSmo6uVnuHDORH3vhSsq8e17xycqHrBaZ5il7jTI=
Date: Wed, 30 Dec 2026 00:33:34 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara
 <jack@suse.cz>, Vishal Moola <vishal.moola@gmail.com>, fujunjie
 <fujunjie1@qq.com>, Roman Gushchin <roman.gushchin@linux.dev>, Usama Arif
 <usama.arif@linux.dev>, linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 0/2] mm/filemap: read ahead for mmap readers that
 move backwards
Message-Id: <20261230003334.4d30b870379931145e9e3b7c@linux-foundation.org>
In-Reply-To: <20261022-bug-mm-mmap-readahead-descending-v3-0-30401a597474@linux.dev>
References: <20261022-bug-mm-mmap-readahead-descending-v3-0-30401a597474@linux.dev>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 0E5F410000D
X-Stat-Signature: ertogrnf5oxojqy1i1exu3d5rxwzgib4
X-Spam-Status: No, score=-6.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798619615-311063
X-HE-Meta: U2FsdGVkX1+Wlfc1AvxG83yLGAXVi8XZ8cX5QX6cL1RzGZrDQFVWXwB2NH9UWptyErt/fHoBpBEjkn35H9u2eWyjfHoOuILnJr0qeII85ncvdOxZV4nKN88TpzjJsqj408jd2yUDmI/PhUAbDwpsLPRJhfSEpJ5c/49ncJeB3Ar1bPGCg/YXXBFQvfVN6F9xyofidA0CTcRut8lVcKRbqHANOGmDJAI2tyxRu89sTtgdPvuC4MtpiRSV481VABlM5bNL2ZTUVdtD+8v8xcJX/JIhU+6bLmlYnFN2xLdMl6Cx+uIlfN2cxdOPW9/A9d/rbMrjmAZ/GAIa/yUIqeRpVLtIkAbv1hISrb1ErVvtRGoksG57zsyPS5Cw4SCBh2OTXhb2Vt2atKNRoNJ7tE0eL9bfyu21zNwiKOmIg8OR/l+h8IEMLSRQoVmpZx7pPRbqZv7HLCpFyl4jkOpGatRn5axG1dS+MCQmvAZkF3dtsUjN/V91XreymLwxLhHSDudICauoKZaiy32R/PTQmKCFdEUwVzBwZq1PPEXCPCNE75zDaCFgUc4U36k5SyzjY3euV6zz+kI9nJRvVIitj0AVnATD0Bm1zMkYnNzbNgrCNWfZsZTfSLObJoJ0aPvZYurdE9Jqv3UlfSIaPrGabSoTj5JpZvECrYj5waOVZrlL03KoQUX+JW8qfDvMv/CuO1oKCdPAfj5wYOsoETjq5Nu++QeeKeQAEQtChfk7eevwaWbo4rwBTSgk2kR4cAUNt/wWRV7ViSi1/fIxtStA3OxYY2ef4Km1af6fdKNcd+zpYnOVzbUY8Q4FrZq+Wo6H/IqbNw0DqWuppRfLnjnKi3XJPJgizw08+BKBwzXZhjuf2sPhLGP2FwSc12LvTqnV3AdGwGmZTjFMsQU4yVq6NMZX7EiSZILX+OdsVZFuxHh4NvRJffz5QwDo5BiGtnLkfOPYpysLChkcaiD6BMij1Ly
 EzSV7Jbi
 isM+MqSAYLdRo8ZjKpSHSPg5cMujaMNNWs96Chj6C2zSEBxHg4cLTdtgzaZd4YR2J2438n/xFyLG4J3R55NYRGtWlSwfbbORE2Le4wLJUamlsJ5L1NPgpGDSey2lqHvUgXpJB3bE6I6xGtqn/mL76L0SEguQuNN7c8bJoMfEXmUZ6ysc/lKOpLk8axSxZe035ombib5YTKfOSmY8zTun7X9TwAb9/z+3CWG1mdSU/r266l/w9L4i7qX+Dv+b6nvTHxz7UCRyHmr0DhIQKoD44r/Y2bSyO2bOsCr7Ao8OeG5vKCyOOJA8CGHxlqk/sO688u+fIS2xHzUqGuXL7Kvnmx9NHQVtlO9BTLr1HiR69ipW3ilXB/ih/LJE5jpKeaQxviEztbEM2HgCjfmisdY6MW+ZsIQ0isI6MkVuVzVKETmRRbqO1nojrQNGT6c1Sd3J335+mWWRcSE405+CdhLN3DBowLFEkxNDH138L4e7pFXZWgwNmg6w6YpEL7qQEl03mVZQd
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

This tests well.  A few very contrived access patterns worked poorly. 
I mainly probed for regressions for the more expected access patterns
and all looked good,

: I tested the v3 series as A (unpatched), B (HUGEPAGE change), and C
: (both patches), with fresh ext4 and XFS runs.
: 
: Dense backwards walks improve sharply.  I found no repeatable extra
: disk reads in the forward, unhinted mmap, MADV_RANDOM, buffered read(),
: or mixed mmap/read() controls tested.
: 
: There is a reproducible exception.  On a constructed direction change,
: B reads an unused extra 2 MiB with MADV_HUGEPAGE.  C reads an extra 124
: KiB at 128 KiB readahead, or almost 8 MiB at 8 MiB readahead, with
: MADV_SEQUENTIAL.  The latter also takes longer.  No data errors,
: oopses, or filesystem errors were found.  The tests do not tell us how
: often real programs change direction this way.

But sorry, I don't think we should do this.  It's a corner-case and all
these changes will harm core readahead's readability,
understandability, maintainability and testability.

How about we tell people "if you're going to do that then use
MADV_REVERSE/POSIX_FADV_REVERSE"?  That way we should be able to have a
clean separation between the current readahead and the new readreverse.

Or we just do nothing and tell people "go read the
pthread_create&POSIX_FADV_WILLNEED manpages".  Because a lot of
readahead's functionality can be implemented in userspace and it
could/should be done better there - userspace should know its own
future access patterns while the kernel can only try to infer it from
prior access patterns and a handful of crude hints.




LLM blahblah:

: A was unpatched, B had the HUGEPAGE patch, and C had both.
: Both patches applied without fuzz or offsets. The three kernels
: had identical effective configurations.
: 
: The main regression comparison used a 256 MiB file on fresh ext4
: and XFS mounts, private disks with cache=none, cold page-cache
: runs, and read_ahead_kb of 128 or 8192. The comparable cold tests
: ran three times per kernel and filesystem. I measured block reads
: from /sys/block/vda/stat, major faults, elapsed time, and which
: pages remained cached. For the I/O comparisons below I read the
: block counters 200 ms after the access, since sampling immediately
: after a fault can miss asynchronous reads. The figures are medians.
: 
: Dense backwards walks
: ---------------------
: 
: For a cold 256 MiB backwards walk at 128 KiB readahead:
: 
:                          A          B          C
:   HUGEPAGE, ext4:
:     major faults       14,436          2          2
:     elapsed ms          1,064         41         42
:   HUGEPAGE, XFS:
:     major faults       14,436          2          2
:     elapsed ms          1,128         40         40
:   SEQUENTIAL, ext4:
:     major faults       65,536     65,536      2,079
:     elapsed ms          4,234      4,310        333
:   SEQUENTIAL, XFS:
:     major faults       65,536     65,536      2,079
:     elapsed ms          4,446      4,580        290
: 
: All four complete walks read 256 MiB on all three kernels, so the
: prefetched bytes were used. At 8192 KiB readahead, C's SEQUENTIAL
: walk had 64 major faults and took 58 ms on ext4, 57 ms on XFS.
: Filtered probes confirmed the descending path: on XFS, C had
: 2,048 descending returns during the SEQUENTIAL backwards walk;
: the synchronous readahead calls fell from about 65,546 to 34.
: 
: Direction changes and sparse touches
: ------------------------------------
: 
: These are disk-read MiB for short, cold accesses. Each cell is the
: median of three runs; each difference repeated on both filesystems.
: 
:   Advice/pattern       RA KiB       A        B        C
:   HUGEPAGE, turn          128    6.000    8.000    8.000
:   HUGEPAGE, turn         8192    6.000    8.000    8.000
:   SEQUENTIAL, turn        128    0.129    0.129    0.250
:   SEQUENTIAL, turn       8192    8.004    8.004   16.000
: 
: Each turn had two major faults on all three kernels. For the
: SEQUENTIAL turn at 8192 KiB, median access time rose from 2.58
: to 4.90 ms on ext4 and from 2.85 to 5.18 ms on XFS (B to C).
: The extra lower window was not accessed in this two-touch test.
: 
: At 128 KiB, another HUGEPAGE alternating pattern read 12 MiB
: on A and 14 MiB on B/C. A reversal read 64 versus 66 MiB,
: while major faults fell from 24 to 9. Those extra 2 MiB were
: repeatable on ext4 and XFS. SEQUENTIAL alternation instead read
: 8.125 MiB on B and 8.000 MiB on C, with major faults falling from
: 1,025 to 93. A SEQUENTIAL reversal read 64 MiB on both, with
: major faults falling from 8,448 to 512.
: 
: With 64 isolated SEQUENTIAL touches spaced 4 MiB apart and an
: upper neighbor already cached, at 128 KiB readahead B read
: 7.879 MiB and C read 8.125 MiB: 0.246 MiB extra in all, or
: about 4 KiB per touch. Both had 64 major faults. Median elapsed
: time rose from 15.05 to 22.21 ms on ext4 and from 14.74 to
: 22.30 ms on XFS. At 8192 KiB, both read about 252 MiB, and C
: reduced major faults from 64 to 33; this nearly fills the file
: and cannot reveal much additional speculative I/O.
: 
: For one isolated touch in the later test, after allowing I/O to
: finish, HUGEPAGE read 4.000 MiB on A and 4.004 MiB on B/C.
: SEQUENTIAL read 0.125 MiB on B and 0.129 MiB on C at 128 KiB;
: at 8192 KiB the figures were 8.000 and 8.004 MiB. The earlier
: one-touch measurements sampled counters while I/O could still be
: in flight. I would not use their larger differences as final disk
: read totals. The direction-change differences above remained
: after the later counter sample.
: 
: Other access patterns
: ---------------------
: 
: Forward dense HUGEPAGE and SEQUENTIAL walks read 256 MiB and
: took one major fault on A, B, and C at both readahead settings.
: At 128 KiB, unhinted forward sparse access read 21.98 MiB
: with 4,095 major faults on all three kernels. Explicit
: MADV_RANDOM forward and backwards sparse access read 16 MiB
: with 4,096 major faults on all three. The MADV_RANDOM test
: registered no descending-branch hits.
: 
: At 128 KiB, ordinary random mmap access without advice read
: 15.89 MiB with 965 major faults on each kernel. Random
: MADV_SEQUENTIAL read 91.426 MiB with 815 major faults on ext4,
: unchanged A/B/C; XFS C read 92.414 MiB versus 91.426 MiB on
: B and had 810 rather than 815 faults. This approximately 1 MiB
: XFS-only difference deserves recording; it did not recur on
: ext4 as a general random-access effect.
: 
: Buffered read() alone, including POSIX_FADV_NORMAL, RANDOM,
: and SEQUENTIAL, read the same file bytes on A/B/C. Alternating
: mmap and read() through one open file also read the same bytes
: and returned the same data; filtered B/C probes saw no
: descending-branch hits there. Unaligned strides and the tested
: shared-reader cases showed no repeatable cross-filesystem extra
: disk reads. Selected warm-cache runs read no disk blocks.
: 
: The first matrix had some ext4-only elapsed-time increases for C
: in controls whose disk-read totals and major faults did not
: change. They did not recur as a consistent ext4/XFS effect in
: the later controls, so I cannot attribute them to either patch.
: With a 192 MiB memory-cgroup limit, random SEQUENTIAL runs at
: 8192 KiB varied with eviction and filesystem order: C read
: about 79 MiB less than B on ext4, but about 74 MiB more on XFS.
: I cannot call that a consistent improvement or regression.
: 
: VMA and file boundaries
: -----------------------
: 
: I also faulted within a 2 MiB mapping of a larger file, near
: the beginning and end of the file, and with unaligned VMAs.
: There were no bad bytes or reads past EOF. For an interior
: SEQUENTIAL touch at 8192 KiB, B read 8.000 MiB and C 8.004 MiB.
: C cached about 6 MiB outside the VMA versus about 8 MiB on B,
: moving more of the read into the mapping. That single fault
: took about 2.3-2.4 ms on C versus 0.8-0.9 ms on B on both
: filesystems, with one major fault in either case. Near the
: beginning of the file, C read 2.004 MiB versus 8.000 MiB on B.
: HUGEPAGE interior and unaligned touches added 4 KiB on B/C,
: while a touch at the file tail did not add bytes.
: 
: Correctness and limits
: ----------------------
: 
: All final guest workloads completed. There were 12 successful
: ext4 and 15 successful XFS mount/test phases, no final mount
: failures or skips, and no BUG, WARNING, oops, panic, checksum
: error, or filesystem inconsistency in the retained results.
: 
: A separate fresh run of the same patch bytes also exercised
: simultaneous faults by eight workers over 400 PMD blocks.
: Every patched worker mapped all 819,200 KiB with correct bytes.
: Filtered probes saw filemap_add_folio() return -EEXIST on the
: contended insertion path, and the readers recovered. One-shot
: order-9 allocation failures at the faulting folio and at the
: lower speculative folio left the requested data readable; a
: lower-folio failure did not lose the faulting PMD. Congested
: cgroup runs reached the actual fallback branches, and file/VMA
: boundary checks found no byte mismatches. Its 512 MiB cold
: backwards walks and forward controls agreed with the smaller
: run's direction of change.
: 
: These tests cover ext4 and XFS in an x86-64 guest, not every
: filesystem, architecture, mapping type, or application. A
: 200 ms wait after access is a useful check on the block counts,
: not a guarantee that every background read has finished.
: A full-file cold walk also cannot expose extra reads beyond
: the file without eviction. We did not measure how frequently
: real workloads make the direction changes used here or the
: longer-term cache cost of those extra reads.
: 
: My assessment is that the ordinary patterns tested are
: reassuring, but the direction-change I/O is a real regression
: in those patterns, especially with large readahead. Can the
: backwards window avoid firing on the first apparent turn
: without losing the dense backwards benefit?

