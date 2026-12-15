Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D1DB8606A321
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 08:57:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EZREFz0e
Received: by kanga.kvack.org (Postfix)
	id 9E1176B05B8; Tue, 15 Dec 2026 03:57:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9B8686B05BB; Tue, 15 Dec 2026 03:57:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8CEDE6B05BE; Tue, 15 Dec 2026 03:57:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 698DE6B05B8
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:57:03 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id C17D24095A
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:57:02 +0000 (UTC)
X-FDA: 85545612684.04.FF70A95
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id 35069100004
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:57:01 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EZREFz0e;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797325021;
	b=gC4bevLwkQ41h3Pn/KrmdDR9sT33ue6r4ZDHoODMWf943k3xyeOQkRLzYpKynWPbnqtd/O
	XJctIWk/2/iyO+vxH97DVGaoYYg2VzBPrFWxZoZmU5Ry8sa4qeit6+I1CyGrxV9mOx1E9t
	mDHClDSUVQ6Q6XYILVIeyrpxGRAhNBA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797325021;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kgdKGAJFTKC5TwXdYORwhITR2zHQuxo/FdjON+6xYFI=;
	b=x2R1Ymcmuf6fCEi2RgqzpDbQItyMJN4yddLoqC5FElYAoaOWC7WpUJl5+dV3c8d1bYj3Sf
	3u9vxcmYvJPyC9cwrgPsNu68t+AgnkXflOecoPr+fbuR/TEIo6SsHo8MEOBm9FAV1XnD44
	/WYShgBaoZm/z1Q5e+7v4n5K2M0+Dq8=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EZREFz0e;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 50C6E4022E;
	Tue, 15 Dec 2026 08:57:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BAF751F00936;
	Tue, 15 Dec 2026 08:56:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797325020;
	bh=kgdKGAJFTKC5TwXdYORwhITR2zHQuxo/FdjON+6xYFI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EZREFz0e7yk8RmqHcwWG6vyflbhJzL+IfPN8xQwJfF97qXVe/WmSqwhiZ/WfOk10q
	 z40k0+1oyahBdD3Tu4V8CACrlQceLe8J70/Hr+mE52vQlwwYGB25vVu4U9R8qSr+/i
	 1dO5Vd1LCNiIvIZ5B5RRM8aWsosvZyZauJtoNqvVNIK9gnytrmORmpLJYlGI428yMc
	 vJBNBpS7h1BczrWl28XsYLVtXbZGnqJkttQWLb75ihwPH9wANzGiLVvxhAvpZI1wg5
	 nyCUriwEX3GidQLY/w8SX9NkVPQBkzf7asQdzIe5XxCF3kkm3872iRvp8qBpKBGKrQ
	 5rHgevJuzS7Bw==
Date: Tue, 15 Dec 2026 09:56:55 +0100
From: Christian Brauner <brauner@kernel.org>
To: Christoph Hellwig <hch@lst.de>
Cc: linux-fsdevel@vger.kernel.org, Jan Kara <jack@suse.cz>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Amir Goldstein <amir73il@gmail.com>, 
	Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>, linux-nfs@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-mm@kvack.org, 
	Linus Torvalds <torvalds@linux-foundation.org>
Subject: Re: [PATCH 1/6] fs: update outdated struct file comments
Message-ID: <20261215-holzplatten-garage-aufruf-c3e3ada95bfc@brauner>
References: <20261214-work-fmode-cleanups-v1-0-5ca8e0129dc6@kernel.org>
 <20261214-work-fmode-cleanups-v1-1-5ca8e0129dc6@kernel.org>
 <20261215080842.GB27604@lst.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261215080842.GB27604@lst.de>
X-Rspamd-Queue-Id: 35069100004
X-Stat-Signature: m1c13cbbu98za9b1e6fgn4m4rpg6fw5h
X-Rspam-User:
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797325021-870995
X-HE-Meta: U2FsdGVkX1+JK+2z/MFAakMfmi1paugaysjpeBWTm8gVpru5KC2jHpgt4/svBrWH5sOcg1wSxOhC0Qep2tSWYhm/b8E6AKhg81bfRXOpSgfVaAIDSINQd87X6b8CfpG4DLyxdh+X4olVe58OdxwTAucBN27vg/ccKzvyV+jMqLPZPcfKYG3auTfFkIzmNZVnd9cfag7nr4vZVNnFonM7KSJrxxXAO+VcvjrrQ+sqMqZQAuLD2UUPyaFsfy8rDZ0cRD9tAaBQXI5LFGR7oCmjzOlW3ux+Frkf7tSoFVH07ftG9rcbTSFIIkehxCT/lygtLwY6C8teItD3Dr1TdGnkoQBJ3qC64ToIvPJt+4mj7k6Ru9ZytKil++avovlZLzVDSzBKqvbx6hcDVRUJfRKeQW676Cv6x/BnhZAsa090/RpV0yiQZk7k+4LCVPFmPhqFfmV+faMVxtlL7KNs9fDsOlGGwATeWhWMAl5Jlqrt/869DEzOj12WsAHfnEkR33MFCehKeIllWJl+/MRXkzcUiV0st0shiogm/sQigLTam2TkO1FyTl4nCjOAUTkQf4ouNYbYwNDzbDM7ZTEp8B49gc1DzDreE4uDJh0VYS5zwxTtZ6T2NZPfdwZD5RIahhmXv76x4/ctVLT3v85ykYuZ4fZeOxyob5ZQ7ofYyRol1cf27uUGko1RFAah85YR7D7l8LepPLoZXu2Wxf+YRwfFqxElAgFGl1hmVz9DhO3EAMwcTtdy0UZ5CIJ9E2CkByhvxmVGrcZ/VhiTatrbL9iJNJelJyOfr7cq6FdSXGgGg+NNUO/kGVWd4GEXZON4iPmM5CS+up06fqyS43GY6qctE+V15tQxkAiE7PYPEZXtZha8iiiXV55BG9lKugCQ+KpuJGuaVSWI8BwOsFegjHX4Ysx4cVFjNm+xHgyxtST74YVkxuHP5nBAH9peBdY+SEk9iA5xfSgJEGOlpC5ws20
 6E6weD0m
 tugyq4CZB6kUvg5VoVrIyXxMlYsf33P1aN4s6jbrmKMNaWSfvnOA1ZZXhau5d5/h856itABEipBMCep5/ZADMuvLVEqOKpc6Wx0+dpWwh498xXCuxmOYZUBxfXoc++49mZCmr682ocY+HDwwuZQ12NjIxY1M04v525eOW3VDRzmDExLDm/tIasMVhKNLnewRNlM4WflWWZLqPhI5lyW9QJ8V5OootUD5kZ641T9IvAP0NyGbrdMJgadm9C+hEhHmSiNWBz7Q+GUxZmuqvBv9g3uH/LEPLFfFbEAxGLxf1uXJrfFI/wjFuTcs9IDSijgbBGDRc2panj5gHOHDtssLzx+p5Cw01ByXs1zCwftvnWsmw2grPwTLA3F6EP3+AHPeUTxiB1OBxNBoITz+12Z5hMWNZxbvlx9DXIojzVoncV6khOblM4/eMEmogNijQYoGgV8aZ1FCB1oke3mK2w5Kbus56BY/6JDhJgMrBjbkp3N+CKRJCWZvp3Wz4ZIICKjG672gEVr7D6sa+O0eEeIpk0YWdXw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 09:08:42AM +0100, Christoph Hellwig wrote:
> On Mon, Dec 14, 2026 at 11:56:05PM +0100, Christian Brauner wrote:
> >  #ifdef CONFIG_SECURITY
> >  	void				*f_security;
> >  #endif
> > -	/* --- cacheline 2 boundary (128 bytes) --- */
> >  	errseq_t			f_wb_err;
> >  	errseq_t			f_sb_err;
> > +	/* --- cacheline 2 boundary (128 bytes) --- */
> >  #ifdef CONFIG_EPOLL
> >  	struct hlist_head		*f_ep;
> >  #endif
> > @@ -1296,7 +1298,7 @@ struct file {
> >  		freeptr_t		f_freeptr;
> >  	};
> >  	file_ref_t			f_ref;
> > -	/* --- cacheline 3 boundary (192 bytes) --- */
> > +	/* --- 176 bytes, 16 bytes left before cacheline 3 (192 bytes) --- */
> 
> I don't think these comments are useful at all.  The layout highly
> depends on the kernel config.

It is but it has served as a useful deterrent to willy-nilly shove
things into struct file by making it obvious the layout is very very
intentional.

