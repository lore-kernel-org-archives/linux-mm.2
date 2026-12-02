Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4C6F1606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 06:20:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oUNH6APE
Received: by kanga.kvack.org (Postfix)
	id 4CE736B05EE; Wed,  2 Dec 2026 01:20:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 47F2E6B061F; Wed,  2 Dec 2026 01:20:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 36F7D6B0623; Wed,  2 Dec 2026 01:20:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id C5D586B05EE
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 01:20:40 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 41E881201E1
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 06:20:40 +0000 (UTC)
X-FDA: 85498044240.26.F6B1724
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf05.hostedemail.com (Postfix) with ESMTP id 0BABB100006
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 06:20:37 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=oUNH6APE;
	spf=none (imf05.hostedemail.com: domain of BATV+b417d6af75d176bc00c3+8501+infradead.org+hch@bombadil.srs.infradead.org has no SPF policy when checking 198.137.202.133) smtp.mailfrom=BATV+b417d6af75d176bc00c3+8501+infradead.org+hch@bombadil.srs.infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796192438;
	b=B4axmevDWVb4YAetXsPyDSvn1537kYsZcODBAGF4b/6CrDzs9Hnr+9kW6mYAxCYYu6n20l
	6vveZUsp4tU5cGRR4/u6bC+VWfopQhBMxrf9CV2f27IVjkqdDO6kVC+E3HqOExyCD78M6v
	fop/ID79/2Sx3aEFGsd7RJhYkbN4u9s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796192438;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=a8khpzKZO0QlxVt07svxPv9Ie5DsEUFFxvhoGPEtuWU=;
	b=jWcrQt9aXnXcDqWAYiQMkhzZ0GIrItJ2u3QHmW1Eria8a744M/k3/qGA7FGALPrZFeYCKE
	//BCMXkWTF6eapASWFb2AN+5x3G67iBlkB/R9owjHTD2lzFy/oZEXKy8UEk+zdXMymLPwa
	55dQZ00edcDktECHo7BhtZiLoSg2U/s=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=oUNH6APE;
	spf=none (imf05.hostedemail.com: domain of BATV+b417d6af75d176bc00c3+8501+infradead.org+hch@bombadil.srs.infradead.org has no SPF policy when checking 198.137.202.133) smtp.mailfrom=BATV+b417d6af75d176bc00c3+8501+infradead.org+hch@bombadil.srs.infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=a8khpzKZO0QlxVt07svxPv9Ie5DsEUFFxvhoGPEtuWU=; b=oUNH6APE/+z3nPJ1HcFpfFPmhU
	Dc6WxUKpdHY5cb59Rs/Ln6NOfvsrb5kxxPf6gENT+8qeDbrwbgtoQPD8QUfDsK+bDleqpjTHR15qK
	wPfLvot4lxQFs7yLs7YpsTs0SPOHDWnX2AXrn5VicVn1rSpjii+qjfLOk2DdkBaGUkS2tgG3dHEOv
	ep/W0MwLOs2kTm2uvLs9CHLH+A8nT9D6GGo8MRQLpECfDzMcqpEfYifGOZwTrDy7IxOw/+FqKWkim
	+0asUEms6Nsha0kP0RPyFGAVSOI/2nNdZZZWKTr8cg2Htu7RT/z98uCW9y/pOFZVkCwyJpPqmkV/u
	XgDY41+Q==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYdhd-0000000ANZz-3Fy3;
	Wed, 02 Dec 2026 06:20:30 +0000
Date: Tue, 1 Dec 2026 22:20:29 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Peng Huang <penghuang@google.com>
Cc: Christoph Hellwig <hch@infradead.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>, Will Deacon <will@kernel.org>,
	Boqun Feng <boqun@kernel.org>, Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Waiman Long <longman@redhat.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	John Stultz <jstultz@google.com>,
	Suren Baghdasaryan <surenb@google.com>,
	linux-kernel@vger.kernel.org, linux-mm@kvack.org,
	David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>,
	linux-btrfs@vger.kernel.org
Subject: Re: [RFC PATCH v2 2/6] btrfs: untrack i_rwsem before io_uring
 encoded read completion
Message-ID: <aw-4reI2xkbqsV1x@infradead.org>
References: <20261201062738.1047159-1-penghuang@google.com>
 <20261201062738.1047159-3-penghuang@google.com>
 <aw6IE7NugiMw2-ws@infradead.org>
 <20261201174124.3578350-1-penghuang@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201174124.3578350-1-penghuang@google.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 0BABB100006
X-Spam-Status: No, score=-3.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: wwyqfthtndkgpzqonziyog6ktfcyc1x9
X-HE-Tag: 1796192437-882357
X-HE-Meta: U2FsdGVkX1+7oSqMAWj2zzOwLKkCMwcaq+otnPhb2wslWyJihzvywU+OvfXcI8pFasziRFKFxjKuOamCP2qlN7ldw6k0sU6ot0BJE/nxO/bHL4vq38xWsTReT8SjFoSCwHt9egxczF4iiK42pDFLR3FqrcZtnL31cyORzXfFSMrMh4cum07BxZw6f0Af4oWxM1jgVgL4u3OWhJTi1Ks5uP136jjRdkcYGU4Na7ydsolYkMQgbiHvhvW+oIgtX3NLp+cIlfiMqccg0bfAuzigKqVc4eiaBKDMKyAAAbYQugULcBF0zkSgSsJ4deyxBizSML/xfLDarR4/bRnTgEBFldfhUemisv6K6P3wkJCyKnS+DYgemBWd5BdiA6QaPcYwLW0D/fTwwssS84Pku9+iFhge6654N1PVrTsckDFDsQCK39W1ip8x93VsvLthE4zU7GGyS+t0V0vB2iis22ZzvgUTaJYiVrnOdsJNNDH4RO7TTBUYWHsFBTH5z6cPUe9M8E3GCevQzKaxzP58KtSkqjUVJyAHHSSv2OtbEwNG8m2ynrYI7WOvEgX28Des4Nz3SH1k3BU4KrsatW4r0ME4fZVM91lgGruNFlrjJGFtMxP46xDXTSPDi3Ukd0nh4XwH4dJrtArVbaA3FtyxFLRnO4PhB/VcN6kXhxK5Cpy85W0m3eHcrLo7zfJgUAoFePrgvRUwGsGFpz0vexzNxD9RRGET5cT2bK1P7jy+glyQYgz/xoa/tRd7XRJFzBILgO9MR2K5Cz4Kq6g/9zE7qRsHrH/wNbXvE/BjKhR49CSaYhu3KFfHaPzohEvIQKn6GCen6tkuurA4NXNDDrYN4lTotBFcvdaM+sSwTbgvPq2txDIzFu4BFPhRkAi+RY/FfWH4uZZmwX/8+Wb743wDUSwzAQ4L/YQRqYXLt3uY649Ex8Shrf/+6+NgQmaXzwE4Ffa7ZDFmZkUUc8Uc3A+TZ4B
 0laiC2Yy
 NOgAIy2Kg75VbA0+9DWnB8/MDAt/Z1CdBcVY/tcYYcZzlsysT2soNPGl+80w9JIYLCp/2U6idhY4Zt7hYaQLM+cEmLjX5YArAwBMjTMbEaOUHNUukuehav0hWVHE4fsTxOHF9QQVl9baJC6d+hQCuQwsmRHPExwzucOWYiIIC9yGPiIYWLWgtHiQ1huOry6FkASiT9afdBVZX+Z8/JGM2a205mDF/7tyylfb5jb+91LjVswEv4n90sZ5N2r7N4qubN88WmsRT/6Ti1zeQKEuUldvKLoVKfvsOBKhoZ3xJqqze1pVg1yD+14DqBcCdZvlT6I4WLEPBCZLXZW76TUw/5qf4cXP49sat7wA7bc+wMmf4I9RhJy5Bq/EiaBmSeEtxc9NupJaaaa1ECGpwuks30SqSP/FDvgWJdWJINUMf3eCy2LN7+JNd5q1S9Qey6y+Y0C7fzSfWZqCNEYYKaFJ40AzPGdU1P4abtBhZfqsBsKiUI7AD5p44ct7pgTSl5DCpqqLWUgFUO4CjmJpvJ5/73adVDtmRYXkCEHHV1UoCISLj5dvRoPhp4ME2SwuXZzHs5vynKLFZv1bYdvkUTRNVWPd+AXhrO9nWbz7gLWHt/T+io4jY46S4ESMerwHXGWfERHabmUEsA0is5a6adTa+s671jdWO8psZbXPKnWlrM3c3enVhg99YVQQ3ac1luKEh22KS6QMb0/TuKrVH1+e83n8u6gl5O67zfKD8+AClJU5oPFQJb0yst8fDZLVgAU06T9UYyCCzTZffDeMZqQRh0vnTV2kinMsRgt5a7JTGvoxPzoRxteG0AnQFlk7C6WWVPwFIdyfOXg51phk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 09:41:24AM -0800, Peng Huang wrote:
> Good point.  btrfs_uring_read_extent() and btrfs_uring_read_finished()
> already call btrfs_lockdep_inode_release() / acquire() for this handoff,
> so replacing both that and rwsem_boost_untrack() with a proper pair on
> rw_semaphore makes much more sense.
> 
> One small thing: we'd want to disown before submitting the async read
> (and re-own on error) since completion can unlock i_rwsem right away.

Yes.

> Do you or the locking folks have a preferred name, like
> rwsem_disown_read() / rwsem_own_read()?

I can live with the above.


