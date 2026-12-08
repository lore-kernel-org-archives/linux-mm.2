Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 85358606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 12:16:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hU6CwtR8
Received: by kanga.kvack.org (Postfix)
	id A309A6B05B9; Tue,  8 Dec 2026 07:16:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A074A6B05BA; Tue,  8 Dec 2026 07:16:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8F6C06B05BB; Tue,  8 Dec 2026 07:16:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 71B276B05B9
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 07:16:30 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id EF4FD160BCD
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:16:29 +0000 (UTC)
X-FDA: 85520713698.26.033E2DB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id 380F414000F
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:16:28 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hU6CwtR8;
	spf=pass (imf26.hostedemail.com: domain of jlayton@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jlayton@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796732188;
	b=m4p4KUa/Dl5mzeX6+lcQLwMGd8J1cIlV7En0dl1XH/jX6d3Badkbp0aI8binSk+cy5iJG2
	amJ2pHSLfUBYx9bXPap6sm9o/tO6GQUOXrWRL041sMqp9PBW48qdnjPoObSOmMwzWPSxIQ
	KYVoWujSQHD6G6n9jfZc7xYdzMuMCb8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796732188;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RF+5eQVs+3O6VM38P6Ug1no5t1aFjSz7TYlw4S/maBg=;
	b=jwHK4hVZYLSCqi/kRSpcOsJc3DFkwxAhrQdMse2Bvp6r8s/Eb4PXasG4hJ2v8XQvbsuhZw
	yU9K2M+5gbdZtOIgPwySuzJNf4NibkRDzfmY5FXpoCGsGxHdgyNZLzgO8kmuJ6LYZR8nsX
	P6wc3h+hgocGi1w8ifwFgUGurnXXYak=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hU6CwtR8;
	spf=pass (imf26.hostedemail.com: domain of jlayton@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jlayton@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5FDC343D73;
	Tue,  8 Dec 2026 12:16:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8386B1F00A04;
	Tue,  8 Dec 2026 12:16:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796732187;
	bh=RF+5eQVs+3O6VM38P6Ug1no5t1aFjSz7TYlw4S/maBg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=hU6CwtR8YyaxI+3eH6jxTYKBf3rAotuJPDpG74cAmCzDZYnRpR9M81I7cb8XhToV2
	 fQ+rJxowwNoU4S1a1nv2GCQAeHa/C5G20v/PS2IpRDYJWg4HjdQAcauzCl3i4TT4ES
	 NAEZZ0GUC9j+Jro2kRj4jl0R5WstlPbv7w4FjdI6CpBkr1Aov3C0qrzadZtTgldTQY
	 VxSDpx84ofBSAvTdSypZGrj/EiALmg3QtXmNM2urRsCfISlY9J2LrVsbJX0McKBhEd
	 tFYhvqs1vlQLsGNZzDJqaw3LJ2pntabaHrJtp5ETQOgeStFqQ5Hps/KQ64Uqvb+Nke
	 186SCk5Cbj2PQ==
Message-ID: <cbfe901f98e03e6d9168926afdc159a0242e5cde.camel@kernel.org>
Subject: Re: [PATCH 4/5] fs: let a DONTCACHE writer that syncs the range
 itself skip the kick
From: Jeff Layton <jlayton@kernel.org>
To: Mike Snitzer <snitzer@kernel.org>, Matthew Wilcox <willy@infradead.org>,
  Jan Kara <jack@suse.cz>, linux-mm@kvack.org, Christian Brauner
 <brauner@kernel.org>, 	linux-fsdevel@vger.kernel.org
Cc: Chuck Lever <cel@kernel.org>, Christoph Hellwig <hch@lst.de>, 
	linux-nfs@vger.kernel.org
Date: Tue, 08 Dec 2026 07:16:20 -0500
In-Reply-To: <20261208040551.94273-5-snitzer@kernel.org>
References: <20261208040551.94273-1-snitzer@kernel.org>
	 <20261208040551.94273-5-snitzer@kernel.org>
Autocrypt: addr=jlayton@kernel.org; prefer-encrypt=mutual;
 keydata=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
 QZIQXVeAA+smfTT0tDrisj1U5x6ZB9b3nBg65kc=
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspam-User:
X-Rspamd-Queue-Id: 380F414000F
X-Rspamd-Server: rspam03
X-Stat-Signature: pst1spdu6qgxapjhed3r6xsgwfesmh3q
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796732188-217263
X-HE-Meta: U2FsdGVkX19MMNwGLIZ/KXR/fT/HXWZoPszLR5MHbR8DViUr00yzbmq3Vy5HO9mu+Ozzx2HeAtFdhARPI45tMFV3eU8GI6Ncx7euOrgWpDrR6l/35ifSSxiv8TBL0Ull2V378giml93wqsss0l1LGpBc53XMQagDFyAaXc5dDorGrCTN6+KW6oPHmC4gK2ZYsNMI7Kow2UMH5EUi23+rtdGamAAOszlHQk1E3DkYOCrPGWvz9ZcZGLyAoC69qOJgF3LE60m9fjBztRmFX/4zFvp11TJn0g1ov31yQXFfH/kI1FNGGIKKUxSM7IY5tMNsTZUjF2dwwb4/z5Hw/JbGk5A4vFs9DfGrEwDaJhktjzgl720G8LhLLZuUHJSQEUsGnKxvoPVXrRrr+eFATgNpFlDmURPdnQQ0PVavglP5t3FIQLsOmwGYBWA3HDhVPQRnMYUPk87iQmDtDS4NOITsy/YJNqT4Pni7cR39qVlrG6jNZHtRp3sBveTFzs3OGIinvgBthmhZOCdIrtfRRx4EPL2aAWhTWwNA1G4KPkU8hpk9dNE9XABd3OXNCo3IsmRdWwD3snDA0IOuPLnAULlJPXlIkAgXxXb7XHB8wQd1fGCoUoEmhgApiMyRhmYpGg9cQ5Vz6GwydaJdeIJKBaBS6WpYsGX52dHD+jsh59cKndMXAvd72dxWj18OBCU29efxa79nkHK+YR1KDCeDE4BEA4CiNeC2oJb9QrR8WZwRIGecbIp8QhxM1iooBBG0ElNilV24lhaUr5/beKcUfpKujGZRGJZWDuaBJmAMtU3m43bEcLQMy7bC1KsCFVdAQziKW/3ZSpG6C8ZLZQzVg25TcV0sIN3O4/xZmWoHb8kVzKNlfA0J6BUZuu0lyXm0QCdxSTZY+sm8B401oOxoUaM6sf3MJnFQJVpQaJEOSyMIf0lDfPE2lExA2gr5X++xhcgav9EO3WGLZ5EW0YNwtcW
 EJfS/S1f
 W12VpWB560tkvG/err59UUk5lF7DQAen09Gy0KVQnoXuC63GUm/oXlao+bKHibVW1e5YRvyW+de9mkDem6MqmdzT61SoZbZFzv+M5+Cx1O0FOJzDRXG/mvEXiyV4JBIFP9KUMURYT6Y72VJ4YyJRtZ9pc/jcvHxk1TjWu26vPrqF4Pa4MEAARGLUt6qbbJ2v1N9kBL4uEv30VtzlYfXf5hZ+STJx9Mj1WAzprx9FDliahtKG58b5LzWrylZi0FzCGimHvWhEbjKRJq+FtjtqQmyGttqsbZLA/tETB9rARqhbcbxy1okdDKO/+9TufXonBKWLj20Q5Bj4IQC1kstwBYQzmRPWX7tzgeKr48W3HFbQSljEnNJldLqydDbu+LediFK75m1Kg5Cb5LUrx95dhUeWcSgVe/7nJV6X7DjcjJ+QNbtca/rfHjE76L1hpzdQZ/wG7p5pJj1e5m/tEPSSke19IYTI8TY/VQFqY0MNZFPvrdclEoEKIEP5pGQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 2026-12-07 at 23:05 -0500, Mike Snitzer wrote:
> generic_write_sync() kicks DONTCACHE writeback after every
> IOCB_DONTCACHE write that is not IOCB_DSYNC.  Some callers sync once,
> after writing several segments.  NFSD does this for a WRITE that the
> client sends as FILE_SYNC or DATA_SYNC.  NFSD splits such a WRITE into a
> direct middle and buffered DONTCACHE start and end segments.  It takes
> IOCB_DSYNC off each segment and runs one vfs_fsync_range() over the
> whole WRITE.  Each buffered segment then kicks writeback for folios that
> the caller's own sync is about to write.
>=20
> Add IOCB_DONTCACHE_NOKICK.  The caller sets it with IOCB_DONTCACHE when
> it writes the range back itself.  generic_write_sync() then does not
> kick DONTCACHE writeback for that write.  Nothing else changes: the
> folios are marked as before, and the caller's sync drops them.  NFSD
> sets it in a later commit.
>=20
> Signed-off-by: Mike Snitzer <snitzer@kernel.org>
> ---
>  include/linux/fs.h | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
>=20
> diff --git a/include/linux/fs.h b/include/linux/fs.h
> index 016eeea5da5bf..62a1a9859c2a1 100644
> --- a/include/linux/fs.h
> +++ b/include/linux/fs.h
> @@ -358,6 +358,8 @@ struct readahead_control;
>  /* kiocb is a read or write operation submitted by fs/aio.c. */
>  #define IOCB_AIO_RW		(1 << 22)
>  #define IOCB_HAS_METADATA	(1 << 23)
> +/* With IOCB_DONTCACHE: the caller writes the range back itself, no kick=
 */
> +#define IOCB_DONTCACHE_NOKICK	(1 << 24)
> =20
>  /* for use in trace events */
>  #define TRACE_IOCB_STRINGS \
> @@ -375,7 +377,8 @@ struct readahead_control;
>  	{ IOCB_NOIO,		"NOIO" }, \
>  	{ IOCB_ALLOC_CACHE,	"ALLOC_CACHE" }, \
>  	{ IOCB_AIO_RW,		"AIO_RW" }, \
> -	{ IOCB_HAS_METADATA,	"AIO_HAS_METADATA" }
> +	{ IOCB_HAS_METADATA,	"AIO_HAS_METADATA" }, \
> +	{ IOCB_DONTCACHE_NOKICK, "DONTCACHE_NOKICK" }
> =20
>  struct kiocb {
>  	struct file		*ki_filp;
> @@ -2702,7 +2705,8 @@ static inline ssize_t generic_write_sync(struct kio=
cb *iocb, ssize_t count)
>  				(iocb->ki_flags & IOCB_SYNC) ? 0 : 1);
>  		if (ret)
>  			return ret;
> -	} else if (iocb->ki_flags & IOCB_DONTCACHE) {
> +	} else if ((iocb->ki_flags & (IOCB_DONTCACHE | IOCB_DONTCACHE_NOKICK)) =
=3D=3D
> +		   IOCB_DONTCACHE) {
>  		filemap_dontcache_kick_writeback(iocb->ki_filp->f_mapping);
>  	}
> =20


In hindsight, I really wish we had split the DONTCACHE flag into two: a
DROPBEHIND flag and a KICK_ME flag. They're really separate things and
it'd be nice to be able to specify them separately. Oh well.

Reviewed-by: Jeff Layton <jlayton@kernel.org>

