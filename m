Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 26BBC606A334
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 08:51:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cW8/dsQ2
Received: by kanga.kvack.org (Postfix)
	id 428216B05B5; Tue, 22 Dec 2026 03:51:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3CC486B05B9; Tue, 22 Dec 2026 03:51:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 29FD96B05BA; Tue, 22 Dec 2026 03:51:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 08B9A6B05B9
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 03:51:22 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 7D3111A024C
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 08:51:21 +0000 (UTC)
X-FDA: 85570999962.13.3A5045D
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf15.hostedemail.com (Postfix) with ESMTP id CE68EA000B
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 08:51:18 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b="cW8/dsQ2";
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf15.hostedemail.com: domain of BATV+9288b905114dc1fd110f+8521+infradead.org+hch@bombadil.srs.infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=BATV+9288b905114dc1fd110f+8521+infradead.org+hch@bombadil.srs.infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797929479;
	b=wpVeJ+VNCPKnjwSBuCOsL9m2NZkBNJELRz4UYFR6+W40N3hYWwfOdOjI61ccJIlJGN5q1j
	aN9laUd8z/fvf80JAGkjyExfPiitNr+kOORAtk+t4P6okII/hrt8WVQqGBaP7uNkLeQbRv
	Xy/2/px0f3SDrqkPdt1O660VQtNIcVY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797929479;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AKXgM/g/eTwlQWQRKZ8FQ/Vz+cQjHkBr3Fik3UdxVEA=;
	b=BMpP0KJnmsfaUFHIhmDoIkDCrZSrxwgJfWUBioRmzN8LjuzR+9/j9lt3COKyymPNZ2xfa4
	nCN6pjnRWAXBEbSKZjcODJYH+crOgxqI5hMs78qHFLxFferkeqfD1bEtg7AKLXGyDYjXla
	7LGSmKJzvOZ143i7n1NfTK3lddU89FU=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b="cW8/dsQ2";
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=pass (imf15.hostedemail.com: domain of BATV+9288b905114dc1fd110f+8521+infradead.org+hch@bombadil.srs.infradead.org designates 198.137.202.133 as permitted sender) smtp.mailfrom=BATV+9288b905114dc1fd110f+8521+infradead.org+hch@bombadil.srs.infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=AKXgM/g/eTwlQWQRKZ8FQ/Vz+cQjHkBr3Fik3UdxVEA=; b=cW8/dsQ2WKqOz7h38SvWZ0GUq6
	G5DWu75P30R2o6HIRuD8b6Xf4Ney1OVRpkdF9gF4Rpl88VfvEtnEPsiT1RVskBTKay7ksXD5P7+1T
	6sPBKq54+XkHtK4hn2O1ziSJmyeAUYjv1wWAVsjYnZVkDsqYWnkI2hjQpZ8OeqV+NuicYDbnySHAa
	/RxUcEfp8i6EeOvk6ZBTyMO/5zNtPaR+QAlplld5SbM2blCM2vwE6i788qEZPkXncmg4tXWk3y0p/
	hBlwbaL42rUF6/F6bnuSBRxaLHsonQhR41PFbJnNw373Poa6r0MKABxi4YLSWc8iwEjTNkqcvXbRm
	jIYcVYDA==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvaT-0000000A9Jv-3P2G;
	Tue, 22 Dec 2026 08:51:13 +0000
Date: Tue, 22 Dec 2026 00:51:13 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org,
	Linus Torvalds <torvalds@linux-foundation.org>,
	Jeff Layton <jlayton@kernel.org>, Chris Mason <mason@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	David Hildenbrand <david@kernel.org>, linux-rdma@vger.kernel.org,
	linux-s390@vger.kernel.org, netdev@vger.kernel.org,
	Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>,
	fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
	virtualization@lists.linux.dev, linux-unionfs@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	bpf@vger.kernel.org, linux-mm@kvack.org,
	Jens Axboe <axboe@kernel.dk>, stable@vger.kernel.org,
	syzbot+1f49e6ed8370198296d4@syzkaller.appspotmail.com,
	Ahelenia =?utf-8?Q?Ziemia=C5=84ska?= <nabijaczleweli@nabijaczleweli.xyz>,
	Kir Kolyshkin <kolyshkin@gmail.com>,
	syzbot+002fb7b2d0bc53bf7e75@syzkaller.appspotmail.com,
	Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>
Subject: Re: [PATCH RFC 00/83] pipe: don't sleep with the pipe locked
Message-ID: <ayo6Ae6-AHGdb2pY@infradead.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html
X-Stat-Signature: 9dc14ch4swb3n5kq5moof783i113zxeh
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: CE68EA000B
X-HE-Tag: 1797929478-355928
X-HE-Meta: U2FsdGVkX1+7lD2Bc06NvJD8CLoPF12WaGoZ4YrZzfN2LbA423rBLPkb3vMckcjX7PXWQtxO0ilxRiJdwADH0n9vOwlknyQWzwftyDRCvGZMPoWQcsndjM1V3dnHuLh4ydtAUEdh4JNp55gLIsxFoNwXLOXUps95sf/0WowHhtGFdnOT3TSN/F5nLCiHUheHMpEL6h40GEjU/jhrUS5RNkCEqVOPO7Fhv/BB/cFqRgl+OMWLJPhL2iNeDSjXyx3SGy+BTfM6/XjNC24SwuGMgsUTv2aDwlkvPlgjiHELptDntGSUJtF5zageIICw0PYUVpHmt0OGUyjVi5EitCVZzcr+FGx0VrM64RlnbgkFXoN4z2O/qma2daUPBJgQa1OjT+8hK7J7sko4A1t8XrqqjGqVChyVwHseynhwvWtBdDstpBr9xHR3jN4nFRR1CQsg7cDRw8eNxwFwkwRBq8f/GogG7V52uaEUfhed5shE2XDYJgneAyGdqc1cSSoefvYcesXgbdvnKkBBul32jb2+M6bWWlXwY7O2qHosLvfZS+7lUAQg7W6646UYv2EHdJO7YOu/HnGVd4RPXEYmzz6Q86bpWyWTGKv+FM8RW0A7cPsvf3sU4RNbMsWAbuKm7EJYPO7tIiAez7Kkh+D3TGVhdeKJzZEltSb/6triNS25SYiC2EvqaIHyXk/go+7hyvDWI6A43PWyZhFVf0L2NsJV5gY6AX1dLGQuVwb3OOCHHfqCf8hOUDyEH6a9TwxcBPLZNJMXjvOLwYT6iMGqMImPZhUIOYYzVar667SfFpLKqThEJUdNRCshkFDmgD+Zl6GSMiBErVNvJdYZ7yhRjX/5nwVo+2FNhpfMKOojl6j5KFmHm2wcELQHUwSNH8zmoxJp6oX3NBq/BLriRnN9aQCCDxzZRqVkB3R5Fg3eUWf0OR70AkRA41wDdmZCwedEUkE3CeE62q+hwo0W/nyWBig
 wNKVG1q7
 tVeAt5+1yhej0PtO4HtsarIvhDmlRgWIPJYOdk1bKqdtrBWT0TuWZdOKs93vS2iPBxCCaT0HpRzteX8OaRApbzTTld0aEk3a6su2u28S9fuQXAr4UbDUC8TOzWv50LZLKcqFOW/xbH1TTksl/S/K4jiF4X92h/UxteZ9IJp3Pav8nM+2I+dCySiLlgenrmGB7Q7DBQJN2Qe+AKjkCWbAWyBE0+TyvvvlypOoVD8HPl7bplT+48eHRC9wAYxXDD9lIhgt5bCBMYCkP4N+DFK6T+bXLDA3pFe7AkG6iEpJ6xxqz4MKtO5w2Ziqww6fkITr5eZWyEu2XyVk4lSe6w7SWgUCDX8r79OCgYlhPKeBwiZ9+ua+ywckbV+IV3KBWKKwYmklyf0qq5npRzPQM5T8WyI9ERVRu68tRcJCEW/a1twu8k5jmLkKF5MGcy/uvOEm8K4iQG1nhQm/iewuwcWWq4aS6ibzJmCNrBznRDlzpaYIZieQjHqP3md9WUsTsi9EN8FlYRSA9Ra0GLwXQYMj6Z301mwOayLz4U04cuLVErZ/9z1I25z2r1qu4Oe8P0FPKBq6G/oe1FoshthqYU83ISc04JYumlDW3FiwJE3r0drTMyX63UXl4xJ3OmF135kXR752U+6DEty7vUA5dtO5AL75WuXYRg7zTBReLHbrLshvRyI2jE1wxCU+XKmx5bkjJlA4Q71Vun58ta949skrquOYsI1lK7WRazG62Wed30xgjT0x5WnUTwNDZqQ5D5ofjIUubtbvuKWb86hiRqZ2DDIqsxiOjzwBhD9id45mflZVmKnSWc22iBsagLuUdMshuPnOja3Bt0MaYnefMwWVJvtw0s90CKUGoaWlniFzMnWm8NfgSeyacPG1IfMnzX+1oduJY2pc5qW1Ss8HvuEDPYjjyg0mmHR7zrxwSSUAyn1ko0cWCeMDLw93w9Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

My brain is not capable of reviewing 80-something series, but I took
a quick look at the rationale and the end result.

One thing that springs to mind is that the historic reason we require
a ->splice_write because the pipe_lock contraints were considered a
blocker due to lock ordering issues with file systems locks, and this
series fortunately removes this.

Based on that I did a quick review of non-iter_file_splice_write
->splice_write instances:

nullfs_file_splice_writend
splice_write_null (including the confusing splice_write_zero alias):

 - these are actually the same, and the only users of splice_from_pipe.
   They exist as a performance optimization to do slightly less work.
   Not sure if anyone actually cares about this work-avoidance, but
   if so the two implementations should probably be merged into
   splice_from_pipe and the result renamed to null_splice_write

port_fops_splice_write:

 - AFAICS this stopped being useful when page stealing went away.
   Just implementing ->write_iter for virtio_console would make a lot
   more sense

ntfs_file_splice_write (ntfs3):

 - this looks like it has always been bogus

gfs2_file_splice_write:

 - sets a write hint, and wants to implement ->splice_write for that,
   but no correctness issue

fuse_splice_write,
ovl_splice_write:

 - I think those were the locking order problems, and maybe not be
   required anymore

fuse_dev_splice_write:

 - no idea, but doesn't look like correctness

So with this it might be a good time to finally make
iter_file_splice_write the default fallback and drop all the
boilerplate.


