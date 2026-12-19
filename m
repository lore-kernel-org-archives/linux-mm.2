Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 37C0E606A32F
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 19:07:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WK+XOWu3
Received: by kanga.kvack.org (Postfix)
	id 131366B05C6; Sat, 19 Dec 2026 14:07:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0E1586B05C7; Sat, 19 Dec 2026 14:07:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EEB006B05C8; Sat, 19 Dec 2026 14:07:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id BC0F26B05C6
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 14:07:42 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 0D3E81C4963
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 19:07:42 +0000 (UTC)
X-FDA: 85561666764.11.2250064
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id 6E70814000F
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 19:07:40 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WK+XOWu3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of snitzer@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=snitzer@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797707260;
	b=h7q1okTykMYg7t59aXTG4T0uqVDoR40vNTqIMR5QMych5ec4/US8L+uSkW9vchlw5h4xfy
	2qgBj02LoUcS+sD32o0yDRgnhQSc2m6dDxvSEAH/9mpWNkvMAui91vVS+RaTCXyrgwneQ7
	ww10XJnT5NqpSbpM/bwsVHQjUxuQ58c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797707260;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ou+l687lIYgE0s6BJpWIO3HMZCbcbmeujMYdSJ5UwI4=;
	b=xXE8WZUlkDlsC9pHJ8jsMp9yD4I6aGgiUCMR+cDcnueNQptZdmXzn8iCl4C1EHafHeNzb0
	PBPNlUzJ3TFVzKOayYdxZfLE6FhXxCweB1rfrPdfmMDWytkhwh0rjYBDEX3o//luzC2gHC
	oFhQRAswel8eWkvtcB/qBdeKN/hHYl0=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WK+XOWu3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of snitzer@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=snitzer@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E55AD60051;
	Sat, 19 Dec 2026 19:07:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2696D1F000D9;
	Sat, 19 Dec 2026 19:07:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797707259;
	bh=Ou+l687lIYgE0s6BJpWIO3HMZCbcbmeujMYdSJ5UwI4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WK+XOWu3FU/N7dV+57AlJSBlh2bY9NtvMR4s8MXoKvXN72364PFiJR5RHhYg2RR99
	 OzTiRHioKsz+OTrWrqEeUPGFVyA4JKs6wQTZ88qUhO/iZdrUn7XzqRsLY2o3Y73LiX
	 Gol2zucDrkvSvOC7EgA5mRMWE/AZo9LB1pJ57tbefTt+F8iU+UxYov58UFik5l2/yf
	 /SWkLxIgFqzO9CnAYATRZz00EziBoxg5vzE8YWWldHi1U/ZXIjDKYWfCwlZJ88vl47
	 Bgz+W5JqwUSjocLOnGK3Qqe8Jwk81zdP77E25XymltRuJjA9a4yZ6Kb3U7+gqijWHN
	 hnJd4mSkrGdRQ==
Date: Sat, 19 Dec 2026 14:07:37 -0500
From: Mike Snitzer <snitzer@kernel.org>
To: Matthew Wilcox <willy@infradead.org>, Jan Kara <jack@suse.cz>,
	linux-mm@kvack.org, Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org
Cc: Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>,
	Christoph Hellwig <hch@lst.de>, linux-nfs@vger.kernel.org
Subject: Re: [PATCH 0/5] mm, NFSD: fix WB_DONTCACHE_DIRTY drift, skip
 redundant DONTCACHE kicks
Message-ID: <aybV-VcjXdxKfNNf@kernel.org>
References: <20261208040551.94273-1-snitzer@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208040551.94273-1-snitzer@kernel.org>
X-Stat-Signature: cag894dmaeiubxyepke91xfrsdq8b6j3
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 6E70814000F
X-HE-Tag: 1797707260-208367
X-HE-Meta: U2FsdGVkX1/2CvGmaogQLPjnGyeJJt+ALPa3kCd7wOPHkXMtyTdqzfn6YiIZMLCBvjlLHeYjLFQs0Fo8Na5CQjq2qoLxAg3AgyLtSfYEscnHl6k7hem1JLsf3GsTDHn6+ScZ7U9Lb9kQsyE0X5XZspqSeeKO6Xyb+bh2+ClNzTRTAIn6hhOfaFxYZUt24j6pTT1aYm23Vua1jGGSVDctaPq0S0W0962lMvic3DiI5GSZFLL9YtyiLIIAZPPVvJnQ/aHRlMTlosQHkGhWyYw4p90WIsCoLDMMiQjcrVR0dDSAd9mSv4tugS3vnDFD5P4q5P3a1YB3o8haQ7TdvB1QDR21iY1pVjvsk77JFTrodc5bcAuyrpGOyJI/Qx4ebFVfnxmDp2Ll8N9HZvnsgMcBotixw/mCP36xJfHiqZotWVdZsDRvkoAewpn02kJMEUnXYwxrqPDGwMfZceg70pMhiRTSk3Xx/Sb0pea14YwMJHIURiMfll+eaeIuaJW2K7XIg54/xO8QpEMXPmR9R9eAvQlWb+R3uSew2i4ceaEwDWZLTz+60c4sSxyq30MfERJC+u9BmLF+tzH6UmfAt0jOY9tm7aMaF02bXGIBpotLiFi968xP2QDyJU4Vk37pTzeJ+2bvkVILOC1JBpy8Se8g+t40ElJ8AIw7dsJ6Ow5S3YjFkNSR9iU4W5rUjBe2t4QBwLhbp8wyP5OZRZMe2QpmHBzYWGXsmZfxh/rAWwRcylpixVt+iqYrBQZovHWNw9xis0uDYlAKFtafTCMAApSsybKSRF76K1gLhFLlYXOmEBLx2FPmCc0xFx+DvDyijEEgu3RDsHgBKi49bXpHrxQhHNn3EV9h9zoHTzL7FKfWXjcsqihqOgipTP9l25cGu4t19tO3llWlCd1IGY1ACRPUKtEQSMo8kEHWq3chk4Y8Ys6lehFHn3xr7rgFZjphJey0PYtMUecw8kgMFDS9AoI
 V8iUU3Fj
 ntBXYUZqWwWv9HSeI5cBXooeANma5hYCwuDPmEMb2ZPz13BdMYWPRvzv1iU6wn7k3iMDkk/Ow0m+hpfX40MxCaen3bmMc8eiz6OgpZZgRJ7auKEuxQ2nKjtwNGP/7hTK9BYrYoDeJ5svebdVm+PXi/1+WKqIbjEJv+VCmudNf42wA68AIngEEFZyzF5s0/N3tQ1VwG+/5o/PCUwE69lgzMgEbBuxAg6mhG8/RkpF1WjF8+s8G8h4PAQZYs+O0zpH+EV1v2w3f4ZxNGTpVD6GRfvQr/zBSBe7WCOI+XdwuAye/UlArrx2igunnqhQ7HhQ4abCFADm344exP9+VwIrlo0qZK0s4HfX/O0oOuBJxQ31ggiHuz8eG/NyIZ4+icsVzJustDP/Zy/2iWsdaM+w7JNgtuxgSbXW7+2s4O/wNy/WMtUQyRclM01H1mqJvvIogh4glazF7P97ZF6DAKiJgQQxlrfjeiz2eh9fyOKRdEbcH33HaA3JuWGBAa7QwohbeftR/17SaIcUdzw7+VDpOr3gTYUbhysnSmdnCIbjkVjVT7vw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Can a maintainer please pick these fixes up for the 7.5 merge?

Thanks,
Mike

On Mon, Dec 07, 2026 at 11:05:41PM -0500, Mike Snitzer wrote:
> Hi,
> 
> These five patches are the fixes from the DONTCACHE series: v13 1/7,
> 2/7, 3/7, 6/7 and 7/7.  They stand alone.  The rest of the series, which
> keeps partially written folios for subsequent writes, is held back for
> more work.
> 
> - 1/5 moves code into a helper, with no functional change.
> - 2/5 fixes 88d6f128d06d ("mm: track DONTCACHE dirty pages per
>   bdi_writeback"), in v7.3.  A cached lookup could subtract a folio
>   that WB_DONTCACHE_DIRTY never counted, or subtract it twice.  Once
>   the counter is negative, the DONTCACHE writeback kick writes nothing.
> - 3/5 reports WB_DONTCACHE_DIRTY in the bdi debugfs stats.
> - 4/5 adds IOCB_DONTCACHE_NOKICK: a writer that syncs the range itself
>   does not kick DONTCACHE writeback.
> - 5/5 makes NFSD set it for a split FILE_SYNC or DATA_SYNC WRITE.  NFSD
>   takes IOCB_DSYNC off each segment and syncs the whole WRITE once.  So
>   each buffered segment kicked writeback for folios that NFSD's own sync
>   was about to write.
> 
> Merging: 1/5 to 4/5 apply cleanly to each of these mm branches:
> 
>   mm-unstable  22fab53b81ff ("percpu: skip sidelined slot in pcpu_balance_populated()")
>   mm-new       6855c02e7d65 ("mm/memory-failure: don't leave a filtered HugeTLB page poisoned")
>   mm-stable    6cce17ffe54a ("Merge tag 'staging-7.4-rc5' of git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/staging")
> 
> 5/5 needs the NFSD direct-mode changes that are in cel/nfsd-testing.
> The five patches apply to cel/nfsd-testing at 02b8b9287718 ("NFSD:
> Raise the DRC's maximum cached reply size to 512 bytes").  Each patch
> builds there with W=1 with no warnings.
> 
> Changes since v13:
> - Only the fixes; v13 4/7 and 5/7 are held back.
> - The NOKICK pair, v13 6/7 and 7/7, is now 4/5 and 5/5.
> - 3/5 drops its Fixes: tag: it adds observability, it fixes nothing
>   (sashiko, https://lore.kernel.org/r/sashiko-outbox-251237@kernel.org).
> - 5/5 sets IOCB_DONTCACHE_NOKICK only with IOCB_DONTCACHE (sashiko,
>   https://lore.kernel.org/r/sashiko-outbox-251241@kernel.org).
> - The messages of 4/5 and 5/5 are shorter.
> 
> A narrow window remains in 2/5 (sashiko,
> https://lore.kernel.org/r/sashiko-outbox-251236@kernel.org).  Some
> dirtiers do not take the folio lock: mark_buffer_dirty(), or the zap of
> a page table entry.  Such a dirtier sets PG_dirty before it counts the
> folio.  If writeback cleans the folio in that window, it keeps the dirty
> tag.  A cached lookup then finds PG_dirty and the tag, and subtracts a
> folio that is not counted.  v7.3 subtracts on PG_dirty alone, without
> the folio lock, so 2/5 still removes most of the drift.  Closing the
> window needs a different rule, such as clearing dropbehind only on a
> clean folio.  That changes what a cached lookup does to a dirty
> DONTCACHE folio, so it can follow separately.
> 
> v13: https://lore.kernel.org/linux-nfs/cover.1796367526.git.snitzer@kernel.org/
> 
> Thanks,
> Mike
> 
> Mike Snitzer (5):
>   mm: move clearing the dropbehind flag of a found folio into a helper
>   mm: take a folio off WB_DONTCACHE_DIRTY only if it was counted there
>   mm: expose WB_DONTCACHE_DIRTY in bdi debugfs stats
>   fs: let a DONTCACHE writer that syncs the range itself skip the kick
>   NFSD: do not kick DONTCACHE writeback for a WRITE that NFSD syncs
> 
>  .../filesystems/nfs/nfsd-io-modes.rst         |  3 ++
>  fs/nfsd/vfs.c                                 |  5 +-
>  include/linux/fs.h                            |  8 +++-
>  mm/backing-dev.c                              |  6 +++
>  mm/filemap.c                                  | 47 ++++++++++++++-----
>  5 files changed, 53 insertions(+), 16 deletions(-)
> 
> 
> base-commit: 02b8b9287718caa4586b0919d8b95ad86e17fb21
> -- 
> 2.52.0
> 
> 

