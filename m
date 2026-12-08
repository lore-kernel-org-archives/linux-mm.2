Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 12E67606A32F
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 12:17:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=koQgwJ5l
Received: by kanga.kvack.org (Postfix)
	id 9BC916B05BB; Tue,  8 Dec 2026 07:17:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9944D6B05BC; Tue,  8 Dec 2026 07:17:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8AA4E6B05BD; Tue,  8 Dec 2026 07:17:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2540E6B05BB
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 07:17:28 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id AAD57140B0A
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:17:27 +0000 (UTC)
X-FDA: 85520716134.25.0A4CFAF
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id E389A12000E
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:17:25 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=koQgwJ5l;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of jlayton@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jlayton@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796732246;
	b=vBs5ZZHF0KflFyU+06Pcx7dqZr3gwEaDEl6+EiN/P0iZ4Nvh/jgFYcqtiSFSGwSj8IACOI
	nCxLT38tIuou7ASWEw7J+WEc39uqWszFNlT4WQNjgugEqq4NRKMagt/CxNz1NNPmHTZua/
	Ut0qVWhEfjYiFglS9tFMIyMRv/FGQ8Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796732246;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KBPFgreXvndidE/WK4t+ZIe6l7lYxK0hw0AtaB+PCYQ=;
	b=b3Da8FSTVHOrcXe0BY0llc80i1AQTRLfYTWKyxYcV9quGuYPiCQvwfBeTwUOM6ie4WWMgT
	DaRjx2yzYbTRV1SNBn/0wiKWDZX6LnYTy1mReUi4YvVhUcDiYt/A4Qoq+gTU+oaCrxe25t
	WRT1raUW0Lv3MRJFAeeiJ3vOWy20BuM=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=koQgwJ5l;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of jlayton@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jlayton@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 29E12405DD;
	Tue,  8 Dec 2026 12:17:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C0F91F00936;
	Tue,  8 Dec 2026 12:17:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796732245;
	bh=KBPFgreXvndidE/WK4t+ZIe6l7lYxK0hw0AtaB+PCYQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=koQgwJ5lr4yOiPOpbZP2g350bDOwjmzhQ3j2wd5OYUTmtkIzkiwvW7SVLv3oHgTuE
	 8XFLzrzVeGm6R6ShAbG3oYQpeHEE6bEM4Enhr/AydPAEszKtQPDkpb9rpsEOy6FYp1
	 a7Kk0AchSiDf4G/aKj/9LQK0eWD0jCtVl3vjYQtTZvntvp+esfCjvpxaAl8YoZTpl3
	 1m3rO1+8sPbwR76qqcNsq++1jtaEG11zbDZtETCiKt9v8gP+5F6HYjGeSn2WQERmEB
	 YX/WCGNfKDO54bL6W4ch0J8CcOzS/NCUv3RpJpUtVbZ4I67fG5ZlRr0ugX46JDpKyq
	 e23QVn9B0Ilvw==
Message-ID: <fc618e4d054a8c9ccdccc966ab58d42662eff870.camel@kernel.org>
Subject: Re: [PATCH 5/5] NFSD: do not kick DONTCACHE writeback for a WRITE
 that NFSD syncs
From: Jeff Layton <jlayton@kernel.org>
To: Mike Snitzer <snitzer@kernel.org>, Matthew Wilcox <willy@infradead.org>,
  Jan Kara <jack@suse.cz>, linux-mm@kvack.org, Christian Brauner
 <brauner@kernel.org>, 	linux-fsdevel@vger.kernel.org
Cc: Chuck Lever <cel@kernel.org>, Christoph Hellwig <hch@lst.de>, 
	linux-nfs@vger.kernel.org
Date: Tue, 08 Dec 2026 07:17:22 -0500
In-Reply-To: <20261208040551.94273-6-snitzer@kernel.org>
References: <20261208040551.94273-1-snitzer@kernel.org>
	 <20261208040551.94273-6-snitzer@kernel.org>
Autocrypt: addr=jlayton@kernel.org; prefer-encrypt=mutual;
 keydata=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
 QZIQXVeAA+smfTT0tDrisj1U5x6ZB9b3nBg65kc=
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Stat-Signature: qowjkrogqqesr357pjhu5o44ga1g75yc
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: E389A12000E
X-Rspamd-Server: rspam07
X-HE-Tag: 1796732245-256498
X-HE-Meta: U2FsdGVkX198pq4zggaARDPN0BbY/3Fb/wyWDaapd2FEEK6wXYvWP1RbAty8blIC8PVvRvYS0sJ1ONClqviwa7t/TLK5UlQYFm9vGZ+SCSgK8+3TvN9O9Jc9V09NuiyKA2oCsjKNGjQDGVvNsceSXCj3v4m7vmJHGMcoBVaWTKavKN83Hymp5xZWwVVtlbqG25cSMaVCafE4xC9FEOflNrp6f55Tf5JYLIE11Je1fXIRA4PhFJpaYM7YECzM6GzL9wiqz3hS835AVvuZjOoGZ+XLDx/6onGxc4EBRDtZP/k/cvmyhNB7jxGepuoaWpwcc/5Ms80hZju0CmfBvrdZHjrWfxgz+MJRpU2MiZAfw+8nHm2BY09RD9/07DQjF+MBId9+QiVm9R34bL6dbQzUvjAlP2ezra10qeKthFYjL9GL3KYyNC7SQFwwgI2SwlO2Ddms57YS2rVySgqyc1QrLcPUEKmn6YzZ/DsNanJhvX7VbbYNH0Fsqgp5hCKC1VRKSB+f6a++hLjcxkUlp/AAmZHQVggAGusw9kyySCtWHzXo0M7GI5E54rCiG7sBDs16h2glpIhvxE2jG804hKSUyJM7CHr/7VPoLx1VdO+BY8KzX8Tl2JsR4e6zExX4Wsndfq2sIRiK9Lzh55k6wc5g5yi2t84L7GTkVEagjH2p7CpBfUxzWK6xwrOwUOdiTsgmp03rtyIzFD58sHicv1dE0ot1K69QU/hCHy26yFjVZTxFj/geGJz5fDpALcxR/88y0wMZBP386ycIHb9AySXhXuX6JI3x/XcYLR1nKo+45Fsak/R9Eifwto+b9o1650KqD8V17vNeUIjplZR4/oz+t/XBpWYXN6XplSyr0/14OOMU1qp6+TvDW7yZQklwqeK+t/WBNPCobfbayckNFgmKvdsBNUPKT1niM7awD2P/I7+d+7y1STQmzSj8u+oMDWRiwso1gYmyrZgv0lYeULs
 ugbsBfHb
 jjpMaHxLGQgRpLSv2Uka9dQZJFZkrjjl3eZCoCizjYlmfNUECBWezAWfOUCTnmiORwRt5i9BMTGJAJKWdMWmY2q5DRPFVAC+EkfIpG7/iTSI6pEADUMMT8KgXa2v0ILa9tkckiJMF1kRZ/JjAmcVJGjc26V3yb5y6cJ1Gq72lXO9qkxSaZjxeNFcT7hGG52mJ5kNTT/UjbS0t7QXivujTt0zVH4l5SsFQnOAq3K0GVGebMEM8VqmH12feoiqL1Sx23D2jjmCsVmHqft46178owW37r/AZC1iw6aAkin7BPc8DPkdlhGTq4ZYpXuQ9nWKXYQE2WC3R0QTeo02q91CYrmu2WTpB3L8Jgh4milFTm0dfpxUV0oGn9BUwpLFOfL4NN9n9nyHg/Y8yxzpAmfEi9ueP0b8h5TgrGISKOuMhD51IsDro7pZycAv18gpr0/fF3/eKIDr/fA1C5Gno9wybpHb8CE3vpJftbf3h5cNpPfpAdtJFX4wWCjBWiA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 2026-12-07 at 23:05 -0500, Mike Snitzer wrote:
> NFSD splits a misaligned direct-mode WRITE into a direct middle and
> buffered DONTCACHE start and end segments.  For a split WRITE that the
> client sends as FILE_SYNC or DATA_SYNC, NFSD takes IOCB_DSYNC off each
> segment.  It runs one vfs_fsync_range() over the whole WRITE.  Without
> IOCB_DSYNC, each buffered segment kicks DONTCACHE writeback, for folios
> that NFSD's own sync is about to write.  Set IOCB_DONTCACHE_NOKICK on
> the DONTCACHE segments of such a WRITE.
>=20
> Signed-off-by: Mike Snitzer <snitzer@kernel.org>
> ---
>  Documentation/filesystems/nfs/nfsd-io-modes.rst | 3 +++
>  fs/nfsd/vfs.c                                   | 5 ++++-
>  2 files changed, 7 insertions(+), 1 deletion(-)
>=20
> diff --git a/Documentation/filesystems/nfs/nfsd-io-modes.rst b/Documentat=
ion/filesystems/nfs/nfsd-io-modes.rst
> index 28235eceb0c7d..3f96524c686a0 100644
> --- a/Documentation/filesystems/nfs/nfsd-io-modes.rst
> +++ b/Documentation/filesystems/nfs/nfsd-io-modes.rst
> @@ -197,6 +197,9 @@ Misaligned WRITE:
>      above. Set it to N for a workload that reads back or rewrites what
>      it just wrote.
> =20
> +    A split FILE_SYNC or DATA_SYNC WRITE does not kick DONTCACHE
> +    writeback: its own sync writes the segments back.
> +
>  Tracing:
>      The nfsd_read_direct trace event marks a READ that NFSD issues as
>      O_DIRECT. It records the offset and length the client requested.
> diff --git a/fs/nfsd/vfs.c b/fs/nfsd/vfs.c
> index a990c76dce0fc..fb1e83ec4cdfd 100644
> --- a/fs/nfsd/vfs.c
> +++ b/fs/nfsd/vfs.c
> @@ -1556,7 +1556,8 @@ nfsd_direct_write(struct svc_rqst *rqstp, struct sv=
c_fh *fhp,
>  	 * Sync a split WRITE once, after its last segment, instead of after
>  	 * each segment that carries IOCB_DSYNC. A single segment keeps the
>  	 * flag so a direct overwrite can complete with FUA instead of a cache
> -	 * flush.
> +	 * flush. The sync writes back the buffered DONTCACHE segments, so
> +	 * they do not kick DONTCACHE writeback.
>  	 */
>  	sync_flags =3D kiocb->ki_flags & (IOCB_DSYNC | IOCB_SYNC);
>  	if (nsegs =3D=3D 1)
> @@ -1565,6 +1566,8 @@ nfsd_direct_write(struct svc_rqst *rqstp, struct sv=
c_fh *fhp,
>  	*cnt =3D 0;
>  	for (i =3D 0; i < nsegs; i++) {
>  		kiocb->ki_flags =3D segments[i].flags & ~sync_flags;
> +		if (sync_flags && (kiocb->ki_flags & IOCB_DONTCACHE))
> +			kiocb->ki_flags |=3D IOCB_DONTCACHE_NOKICK;
>  		trace_nfsd_write_direct(rqstp, fhp, kiocb->ki_pos,
>  					segments[i].iter.count,
>  					kiocb->ki_flags);

Reviewed-by: Jeff Layton <jlayton@kernel.org>

