Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A7313606A331
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 08:41:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4VUuQYNP
Received: by kanga.kvack.org (Postfix)
	id 7E2D16B05C0; Tue,  1 Dec 2026 03:41:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7BB3A6B05C1; Tue,  1 Dec 2026 03:41:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6F7136B05C2; Tue,  1 Dec 2026 03:41:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 070826B05C0
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:41:02 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 96A4F80D8D
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 08:41:01 +0000 (UTC)
X-FDA: 85494769122.23.643022D
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf23.hostedemail.com (Postfix) with ESMTP id 5BF19140009
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 08:40:59 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=4VUuQYNP;
	spf=none (imf23.hostedemail.com: domain of BATV+07b12ff5ef82a4587720+8500+infradead.org+hch@bombadil.srs.infradead.org has no SPF policy when checking 198.137.202.133) smtp.mailfrom=BATV+07b12ff5ef82a4587720+8500+infradead.org+hch@bombadil.srs.infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796114460;
	b=p8lQhOm/wI0+TaBWfVBrKPp4fhTpE+wHN2jN9Rn3eGvfQA3q4L3VGTzi9vmn/kOkE2cvy7
	HBkyQ9/BHf0PzTmph7DOky++ei0xk/TCsznXx8Tw7wRbcCN2/6azbLR6ZuLgBoHxK1nKDK
	OhdSbP/Yn+CDNWFUR0DFLjDzIN5EQ6w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796114460;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mMzN6eXDV7RTu7eDG31o8yebrDIOB2NeFYKq8d4s10c=;
	b=LF/mkYifIADQMmjQ7vzyiPSiihfHPbErw24G8aI96CMYxxHhRsXis9A2qTW9DcapxRbNKJ
	lIFzXkUb4t4tscXPrHVHtM8YFQOU0IeaAYaR/hhDAwZ76qwRIU910P6tVldwZDsIAVd07g
	fCRCTJZUK5xoiRO95OwCZOY0APCPoKg=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=4VUuQYNP;
	spf=none (imf23.hostedemail.com: domain of BATV+07b12ff5ef82a4587720+8500+infradead.org+hch@bombadil.srs.infradead.org has no SPF policy when checking 198.137.202.133) smtp.mailfrom=BATV+07b12ff5ef82a4587720+8500+infradead.org+hch@bombadil.srs.infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=mMzN6eXDV7RTu7eDG31o8yebrDIOB2NeFYKq8d4s10c=; b=4VUuQYNPD+stR3xZ2AJjyTpZri
	+HvwcoHSzqdCUjJUM5r/rtip75Ja6LsZ+boaoG7vmI9Pt39OFJoVz1BoeXSQMbfabuieEgk1dmND0
	S/ZrXf6pzVYb0JIgOF/K7IjfAvR3R3mSvXTHrpdB0n+HhMSzrehqFNKz2JvWreqHB9z+tB2Til44L
	qKB9GaeCPkWYPLmGax7QP2ZTu5Y3e9+zFMdJLdCj5s7Bisf0hYRxg3s4MLIqj8z6Acu6c8FnAHzC6
	NwwslVv3PgLPjSfJ7SSXZ/8ogufz+38gvyRJHuPBk/Z8f+aJ7+skYM14oJiwHF+DXVqjOrSUQIKMc
	/HQ86RFg==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJPv-0000000743l-19WN;
	Tue, 01 Dec 2026 08:40:51 +0000
Date: Tue, 1 Dec 2026 00:40:51 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Peng Huang <penghuang@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
	Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>,
	Juri Lelli <juri.lelli@redhat.com>,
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
Message-ID: <aw6IE7NugiMw2-ws@infradead.org>
References: <20261201062738.1047159-1-penghuang@google.com>
 <20261201062738.1047159-3-penghuang@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201062738.1047159-3-penghuang@google.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 5BF19140009
X-Stat-Signature: ufbramwz4j8d9t788wo5wwpx4kmjdrox
X-Rspam-User:
X-Spam-Status: No, score=-8.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796114459-621608
X-HE-Meta: U2FsdGVkX1/9SqBuog4JxZahm8thFoiV0GsFyzKUTPM62XzUbEA+Im/vRU9GFOzsNMEvvi80GlxJUimOOfd1bmohUti3fEZrEPsaDK+e3YHmi+dkWpG0q6KEt2d+5JRK/gabUzKN91JnsLeZqNAn8yTyophWhhPFD/LBYOkAKR5I2gRj4nF8wT+X7DQLoW7Jf2aaUq5msBCYFGLMfR504NERUnzP2kw6mYTYduw0JFgF02kKMhtxC5F14vXEfFqNvLT0KwcHfCqvTZsF/drchk9z8nycW5JhqCVr1Eig5OLRCLLudVsNPNABPX6hFn9IlwBffxIUaumP0RCMpwjZgJz7fCdpC1iw5lYjlfOjrlWppjBWzMI4tFy4VVmHWkEgJvrywnmXJlKEMq6VrolDyszZxtTP3TVfZQZ2BcHGZIr/5ruRnXzgcu6N56BuG1uguG0sw1LZKNxwd/gkOc8xkdGXpkxHiV+NF4lQfXV+AivslsIzlKoFFiZxLfaN/UHDMYodxECivmHgwmrukXeGa4h50KC6I0NVTgqDUKtnVJTZH+mCOelS2ah2XuRX16TN8d2MNXKblUUGfog4fIKA7V6cTHEQKFNUQ5ZPMBkVCZklFzHEUccd0wTXDk3sISY1ddh046JGvv5BktiMp0Tu9CZMPoEN4o2rVTG0gzgqrEmdoIYy7kQG3cAry4GN7AgO5KFBwLozvElpHjz510EjsO2rYx4cQztvuiFfef6gc3TrWQo3UYk+FYaMd4diotWO4KMC17sqVjdpStgRxMznxJ/wAeHcN8+Kat2cfvfvM/0c6vKB1NryI9DP6SzPCYEIZs4H5RbOUpRQOhb1A12WCoVbTBSsG1YpbDcn87YZ9pxXqqwCd4673fa2vgN6KtpA4Ct8du1yUpEyG4FlI/gTjxYGzyfWE6H+gb6DhxD9kTuHMrAK8ennHAKx3sfGXq8tDE5tzcywNcv/NeUgT9p
 j6rwhvMe
 arMUIFfQbLhgWUF8xOmMoV5fNWyZRcEk1dz7P4zLPhbfTqbVKnaM5DmcaBzv9b06aoDvhbHIZn+RH5vOp/bABuC2Lt0+y8xOs3h44K4wMBhHjJnpqUy3HCaFI2IApWk5zj8NA4FffOQfBWT831veXJd/kMDMXnJ87y58X9d/3lO55xyryO1ksL1/64jeXmPF43qwIryxcXWDXl5GvgLHOlySuSA9qFfkD1y6gzryuQ9Cc3Roej0a4esdQ6+e42H94zmziHghbh7/SaLMSAhAWEwHfyOi9lBUq+aqchnU4pkM/GRXn0ox6NU/11UBrzTXqbKaayLqUiujY2MQD+B/+9lF46lRQSbJNukXBdwVVFkfKHi9Ui0VC5Vl1HEuhOAyrsQtTgGL4Nn5cIjudIe+3lpSGnRRFIG2kW9Mw4lcXfg6wrNnc1+GHoCvrXFTaN0m//ilXNGBydCp/pR9JC/sy762jhFpEOEDoK7zW8B+qgEg57d1iPaGHSpfwTERI8DS63VM3bkq+H9WTUrzQrW5u1UR4yiVEKJ3RqC1WJnoY64KOjtj6n49XXXPCvcRwpnPaujpgFfysiSRR3NoDnLx+z7AU2yd79Qob9fDVPLmZkaLJvLDZiQ+49Uz6CJgDlhH8b1GoFTwo1OBLDU/lsIHe53gjx8unFT7zOpmBwk4lT/c9G8IPUNDStc2QGxp8er/lqpsoHugS/FfSUT/2ee96/cSAS6tqMmuHDvPyMhkLWDe0Z6PZZGZOz7+UL59lCG69on+t
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I only see patch 2 on the btrfs list, so something got really messed up
in your patch sending.

On Mon, Nov 30, 2026 at 10:27:29PM -0800, Peng Huang wrote:
> diff --git a/fs/btrfs/ioctl.c b/fs/btrfs/ioctl.c
> index 6ba883db107b..073450a6df95 100644
> --- a/fs/btrfs/ioctl.c
> +++ b/fs/btrfs/ioctl.c
> @@ -4725,6 +4725,13 @@ static int btrfs_uring_read_extent(struct kiocb *iocb, struct iov_iter *iter,
>  	priv->lockend = lockend;
>  	priv->err = 0;
>  
> +	/*
> +	 * Once the reads are queued, btrfs_uring_read_finished() may
> +	 * unlock i_rwsem from another task, so stop tracking it as held
> +	 * by this one.  On error the caller's unlock finds no record.
> +	 */
> +	rwsem_boost_untrack(&inode->vfs_inode.i_rwsem);

I don't think this is a good interface (and it looks like you're adding
it given no existing in-tree matches).

Currently there's a gazillion different things that need to be done
for handing off locks and releasing them in other threads including
lockdep fake release/acquire annotations, hacks to make it shut off when
returning to userspace, etc.  Which is sad, as in I/O and file system
land the idea of taking a lock and handing it to a different completion
path makes perfect sense.

But we need a better interface for that, something like a disown just
before returning to userspace or the caller, and a "take ownership"
called as early as possible from the completion callback.  Let's build
such a proper highlevel interface and make it all the right things
instead of encoding implementation details all over the tree.


