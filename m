Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 33BC7606A333
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 20:22:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4Vlk9NTA
Received: by kanga.kvack.org (Postfix)
	id E5CCC6B00EF; Wed, 23 Dec 2026 15:22:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E0F506B05B0; Wed, 23 Dec 2026 15:22:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CFDD36B05B2; Wed, 23 Dec 2026 15:22:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 94C226B00EF
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 15:22:23 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id E6D4BC090D
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 20:22:22 +0000 (UTC)
X-FDA: 85576370124.27.9DB6242
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf04.hostedemail.com (Postfix) with ESMTP id AE9344000F
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 20:22:19 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=4Vlk9NTA;
	spf=pass (imf04.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798057341;
	b=wOOLMwvhbwGOWVh+lM8dqRl8AnPGugYCHHtZAISbGQkhLhlJ8iBlbGyYMc2vQpEoibsqno
	xCHo90CCj9CbVWsVMwP+UoT9id/ULgi5blm7QI42T1vCI1TUCqUgEutl79mpMN4XRXZFnX
	C79BxX751R3brp3V51YiYNaXCg98hiI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798057341;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MQT13PYK/5agxigvLaBqfyHEK7Y+m18HX7xoLukOCLc=;
	b=x+//5o+vPfBGjBCOSwm+OSAlxvhUty8UDqUniezt4VFpxBFa5xfJMOxdTjQ8DXHKli3XyU
	oa1yprKxJg95cqk1ii2b134rgLoIwFQl26AK4/uFmBr2KUZ4OhXWpgQMiERRPap4jTeQMe
	57Jo1csKDYNmen0xAO506OD1HNhsyos=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=4Vlk9NTA;
	spf=pass (imf04.hostedemail.com: domain of liam@infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=liam@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=MQT13PYK/5agxigvLaBqfyHEK7Y+m18HX7xoLukOCLc=; b=4Vlk9NTAoc7+WSLgTKZB30WnqQ
	kA70XgjSvH8g3AyPjjaSadikAXFIIWWojDj0Z6BH2mbyVZoW2zh03aG6bhRbl+Vi/zaj+zQF9CT4l
	B01TyBZ8k+4Pg0Cp/rsDaFV8k2sxnC4gdczncO5pm0WKzMERJQ7r82TP+Wkhfe2OXTyJ14aCva666
	8SzuVQyXyOQPmEOIt9ylUiAEKkzF+mycb4opkjTfZ9OLfxsYOTYJz+EXMf1VxgVqEVIfZKV5KaOxs
	LIgRG4JEjCOc28VpfBtaWYB6bB9ZSOU27OlH0Hp8zbOZISUtA6U2Gp0yX4jB6bqDK8rWWV2u8fGn9
	Jz9d+6vA==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgSql-0000000E4s6-1bNX;
	Wed, 23 Dec 2026 20:22:15 +0000
Date: Wed, 23 Dec 2026 15:22:07 -0500
From: "Liam R. Howlett" <liam@infradead.org>
To: Francesco Francesco <francesco149@gmail.com>
Cc: Lorenzo Stoakes <ljs@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, David Hildenbrand <david@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Pedro Falcato <pfalcato@suse.de>, Tal Zussman <tz2294@columbia.edu>, 
	Paul Gofman <pgofman@codeweavers.com>, Muhammad Usama Anjum <usama.anjum@arm.com>, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [BUG] fs/proc/task_mmu: clear_refs loses soft-dirty tracking of
 a page under migration Attachments: clear_refs_migrate.c, fix.diff
Message-ID: <75jst44qcdxjwmb7j33v4lo4p4sqexsqat6kjzvtrqarm2pkfb@kfatstdrlp4b>
References: <CAKUCg-YXscUjKwuYsn53ue4ZYEvWAaS5yhDYdu5NUOp0NGLZYw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAKUCg-YXscUjKwuYsn53ue4ZYEvWAaS5yhDYdu5NUOp0NGLZYw@mail.gmail.com>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: AE9344000F
X-Rspam-User:
X-Stat-Signature: o53fdd183a53yhfo7txowi7wn4nwoxma
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1798057339-84374
X-HE-Meta: U2FsdGVkX18Ed5ADfnyTsLTW6U7XMRKYh1YqdwkeM/SQzST1sUT26R5QjpJ9FLj8GWgjK3QcbzL+5kAbHBuMXbVxWfRvOvhDimQYZSyojQHZfeK8dh/bS+wfXQFyEiv5xPJvu9dv/lUkwbxjsUIq78N6CLbLlV8mWdcqvHS4s0SISVgsrlpd2S/JMRgku7jmtheLwc8u5a0XgdxIqU4u6P1k65Tw5SVEYGOUI5SIEKjiwJak/11mlclsjlPdhVxbtLQgYhLlbIZiELk+NPuc31edobO/G9lpGIq7zO74RFV89lDufOxTcRFe14gD9RgLXlH9r7t//+Odruaf9/l2Mr7KocgLR9mqh0FBkbhSlMzcugkdsTnxeP1VSY7vFZUpByfPbZy4+XbYXldPSYo4bB38jrDBT1xZy0GxNgbT7RfFxmE2Toz1wr15G+oEgcZrJfBCci7PQmbdve8ddGYVv7Ln16TjghgQymcoOuPs7jxDq0QipXr/GqnGWGIOFJr+LXCml/iPJOXAd7S9CImkv2xAWm/YqdDJx2dUF/1XPwldl0YTPyjrL/G52/BoSX32pTxM12qkSE41lLbFqs43NEARJRfM3gVMU/qx6KQy9zt0UjXwjzYHRSVSCKWoUT8YXecxH7EvbmzH+a7hgEtF+ReeqSpGOsv5/WZNhekaGiaHEds49qFLTxwCEvO88uCGEMjqSwUDMAsLOvPdjdAK7rcA6y9ZBOQECCvjHslIyOiLgT1wr4P7l/fxCeVghegMWwVgn29NTp/SfQQfve+hiALBDw0Os80bYrlS0hUM2tkjw/JF7Ibph8M/g7uf1HUNSjmbfclueNSPUqKOR1/SlalraaZVaaO9m6tapfY5GMm2+vA4hTk+uVqnieZwr0G2N7F55sibKAx1mUl4vFlY0TLxhK3v75P+hENmB1l1hKnCiVP9N6mf+dsJFXvYdGyPq9tCjYZ0iQNWkbH6DvP
 LFwX19ZU
 /J+6hW1DEiCTFCdUn9MBlNmn8Fc68Cunh6qiXenkV70KhSeTJ7v1qkCAvSsgGFeT4zGfOrdmNKunG+ntTbWnloadEUlZIXccLKUdxr6KeO2W2eTCdTjUggryh5WfP3mGI1RGjF6H626SEYjQwu5ImCbmGkfniDx6HqLNtLq/buHydyWAE0FwgY+JXJByd/a+bGZRgf8S1DFLrBIprIzmPT1UdJM5NkAX7BZWJ5Al4Kk951VDRKDsA7ZWI3yUwwXI/VQP0exzg1Uvt/3qb1GHQmbHMXvvgHRVPqdeyb7OThFqM5YT6SFL0BrrAgcj/XzK5KKi4K13BcP5IiMSmn1UQVk+uIo/kE6vOKy4uj0YgQTBWtUjYOjzwt4LyChpH0QWbEUBaNtpXs6+boTm0S058rli5CUoBbWfGZ0tE6FQZkNFm8TwGnwSzyjjlYuVYWn9BhFSCwq9r1M+kVw+mPajkiPrN0VPKYg4cTkDyNYGzTdnAejxST6Vo6JS70p9NE9rEsajLgy+X6ohfJFAUebNXYhQTCoN0n1L51HNHPTRLP/RdqiaYsfyZqUBctQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26/12/23 04:48PM, Francesco Francesco wrote:
> Hi,
> 
> writing 4 to /proc/PID/clear_refs while a page is under migration can
> lose all later writes to that page: the soft-dirty bit stays clear,
> until the next clear_refs. A user of soft-dirty then misses changed
> memory without any sign of it.

Thank you for your email.  This looks to be very much a real issue.

You have not signed off the code you sent in the fix.patch and did not
send it as a [PATCH] following the normal procedure, which makes it
difficult to accept your patch as-is.

This is broken in huge_memory.c as well, but your testcase doesn't catch
it on amd64 because:

/* NOTE: this may contain setting soft-dirty on some archs */
        if (folio_test_dirty(folio) && softleaf_is_migration_dirty(entry))
                pmde = pmd_mkdirty(pmde);

So we need to fix this on the thp side as well.

> 
> Cause, as far as I can tell: clear_soft_dirty() write-protects a present
> PTE, but for a migration entry it only clears the soft-dirty bit. The
> entry stays a writable one, so remove_migration_pte() installs a PTE
> that is writable and not soft-dirty. The next write does not fault, and
> nothing sets the bit.
> 
> It is the same problem that 0bd74db2c585 ("fs/proc/task_mmu: downgrade
> writable migration entries in PAGEMAP_SCAN write-protect") fixed for
> PAGEMAP_SCAN. The clear_refs path still has it in mainline.
> 
> From reading the code, it became visible with 055267feaecc ("mm/migrate:
> preserve exact soft-dirty state", v6.9). Before that, pte_mkdirty() in
> remove_migration_pte() set the bit again on x86. I have not tested older
> kernels.

That's where the fixes line should come from.


> 
> Reproducer attached: one thread moves a buffer between two NUMA nodes
> with move_pages(), another repeats clear_refs, write to every page, read
> pagemap. In a two-node QEMU VM, x86-64, 20 seconds each:
> 
>   7.3.6 (Arch)                  684709 of 20193280 writes not marked
>   mainline 204d9a62039b        1038076 of 23494656 writes not marked
>   mainline + attached fix.diff       0 of  7909376 writes not marked
>   any of them, no page moves         0
> 
> I first met it on a normal desktop, single node, while the kernel was
> compacting memory: about one lost page in 4 million writes.
> 
> The attached diff makes the entry readable, as change_softleaf_pte()
> does. It was tested only with this reproducer, with CONFIG_DEBUG_VM and
> CONFIG_PAGE_TABLE_CHECK on and no warnings. clear_soft_dirty_pmd() has
> the same pattern, but I could not make it lose a write on x86:
> pmd_mkdirty() in remove_migration_pmd() sets the bit again. The diff
> leaves it alone. Feel free to use the diff in any way, or to fix it
> differently.
> 
> Disclosure: an AI assistant (Claude Opus 5.6) found the cause and wrote
> the reproducer, the diff and most of this mail. It was hunting a random
> failure in a test tool of mine that uses soft-dirty.

If you respin this, please send it in the correct [PATCH] with a git
commit message, and fix teh thp side.  Also, the comment from claude is
way too verbose.  Have a look at the rules about sending patches against
the kernel.

If you'd rather someone else fix it and get a Reported-by: tag, then
say that as well.

If you don't answer then we'll be forced to go the Reported-by route due
to the lack of singed-off-by tag.

Thanks,
Liam


