Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 497BD606A339
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 15:59:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n2/h1rNV
Received: by kanga.kvack.org (Postfix)
	id 5940E6B00EF; Tue,  8 Dec 2026 10:59:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 544D76B05B0; Tue,  8 Dec 2026 10:59:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 40CE86B05B1; Tue,  8 Dec 2026 10:59:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 0DC486B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:59:47 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 3AA251C0220
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:59:45 +0000 (UTC)
X-FDA: 85521276330.15.004D736
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id 7ECCFC0007
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:59:43 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="n2/h1rNV";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of jlayton@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jlayton@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796745583;
	b=OIufdxxAxGdn391Bc5GjoN0Tr28uf1OuxtLztQVSIqDpg28j3XgEM6NA5tHec5oDB6n3UW
	YhZQPGLVu4YKmziTpCzo7CgDG+EHAwfIhW9zeMygZn+NDf+nHJx24vrOOkpWOohvHG6xjQ
	jmTmKaNmJtvkhqAmlMbOPrS5mw/kCOE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796745583;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=e3l9nKdBxqf7ONEP7Yk/9WA/MJnr1KvFV7vm7+Wfjjk=;
	b=sv8CBccjCquwFRKqqOpg6d7Nr5iaffMtu9gJlaxH3nZeL/Tzg2I0+GrQyj6NQVDhFN8YfF
	+8U+wrxE+sXtVebpCLs9u6HzE62uyR+2TB5V8y1Ogd/Tca/F0QBExqy/MwT/tsEg1/9Lpc
	Rwy3pqezIWtMcrhGl88DEaqTWE3qcNo=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="n2/h1rNV";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of jlayton@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jlayton@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AEAA240810;
	Tue,  8 Dec 2026 15:59:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D29B21F0092B;
	Tue,  8 Dec 2026 15:59:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796745582;
	bh=e3l9nKdBxqf7ONEP7Yk/9WA/MJnr1KvFV7vm7+Wfjjk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=n2/h1rNVrHeuD0Cn9MaMELBqP2sPMVpvuTiQhhQp6DgINUljZJt8xGp+glt0dTnWL
	 B0Ec0dbM4YZNP2/EI7Y6510qQrCbQx7/2WWABwXLJhHjs+JX1OOvLnJqPdNLX8sZD1
	 Jmvmxd6P8wOgFIB9LdTuwJnfwIJMpMBUXhBlEIB0le1C5Y0DBSNWx3n4omwnoPLJQ/
	 H5wBXSIhKdXBScq8rNQRV77oKB1ydobX3GLjqAAkLT/lqadPUUY9Q66+hjcVomhK+u
	 yTb4w0jAFnp+NsMrUDKKZstYIWgmR+1KZWzIeBoWBjt4aCWn1l8u3h6tYG9xElpaUS
	 lWtVS8USdKJUA==
Message-ID: <5641a979693372eec34a0c810fb6997812143ec0.camel@kernel.org>
Subject: Re: [PATCH 5/5] NFSD: do not kick DONTCACHE writeback for a WRITE
 that NFSD syncs
From: Jeff Layton <jlayton@kernel.org>
To: Chuck Lever <cel@kernel.org>, Mike Snitzer <snitzer@kernel.org>
Cc: Matthew Wilcox <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
	linux-mm@kvack.org, Christian Brauner <brauner@kernel.org>, 
	linux-fsdevel@vger.kernel.org, Christoph Hellwig <hch@lst.de>, 
	linux-nfs@vger.kernel.org
Date: Tue, 08 Dec 2026 10:59:40 -0500
In-Reply-To: <4fb19a99-fd82-498b-adf1-233bf4c6462d@slotpi15m67>
References: <20261208040551.94273-1-snitzer@kernel.org>
	 <20261208040551.94273-6-snitzer@kernel.org>
	 <4fb19a99-fd82-498b-adf1-233bf4c6462d@slotpi15m67>
Autocrypt: addr=jlayton@kernel.org; prefer-encrypt=mutual;
 keydata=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
 QZIQXVeAA+smfTT0tDrisj1U5x6ZB9b3nBg65kc=
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspamd-Queue-Id: 7ECCFC0007
X-Stat-Signature: wkxburtizdccfkpwec6xdktksqhgp18b
X-Rspam-User:
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796745583-22591
X-HE-Meta: U2FsdGVkX1+raaC2jpZaK8yQIloRFjBVFQvOw0QD/j+Y1R4XohW/374F5MDFpAPrFvOJttPayVzK+GP2NnNDQm6D0mMdrfAECg+um/c8lB1qJDoA/RV3It9bSYBrglNlUe2o0WQHfxISGGf6Nl0qreYdkcw7gvhHGHTMzznIdSb2+ujXRtguFYVk9TC+dgDTkQMADCx6oG46BfXc+MBOvt5jlG7ek/Y7AlY//NNFqctcePElDoZeiX5VP9ucl9W50xSLqolbo5T5/+aYP5uN0siGLB4YyB9/U3YlUhEOQGtie/rmac0jWTLL+6sZJ522UcpEIWglWGeSpneSpe5em6bofLGza1FLPXUbDPwYPyjoZt4V35y0JAm35gOO6BLHd1rG1+B1zJegfZ5AFn6YUn/52InbhwG6G7VIwKT1mjCIgrZFnvGouxjqUU4DhnHLvdCBMlmfvI3uVEaxbcynKMRC2MVaH5Afp/JnFVfLCZTzs4YpBe3Hq6i08Ev9308oJEETC7W+ixEhndXVsmN6kT1x6hlPSUwswd98y13Jb8nx1DRAGxve+KJHO96nr8m2hP0U/oUbgToSGa6dgJB9q6GezGmyTK09lxBhICRnu35lX5QDSVirlehWNNfdPLqSMF9xExvzT5tqfAMkazVchiRLVEuu5MgUvVdegCEuMXE1qPWbB5JmTO0e3RqhyijomApngRXjXlC3nVtfzZkVkoK8ZBJPZ1XDD2p/U0ZFUwRzgcP4ssSMl6fYniX+vev0Ibp7XjSIT5EATCWUcOblZ2HoRBMSaPiYBvSz65mUMgw/TNmc4/jLqwDNo3pBW3PSFG/BsIxsPVQ4LfFh5eVFA53TroS8R9eirnIErLGQvN8WPWSpBPuqnndOe9LTNl0xUkWoMVb44BwzVg696LfYbeQBQUMI5OI/cibxWrRUNHEpz0uPPP1PjhCwtSNruohVpIWxmqIs7+EawFdNaTt
 H7Ij65ZX
 SAOwY32+wrEL5LE15AsX3nnaXsPxoTkfe3DpZ5ge+3C6y/6yAeX+X5oal3N4qBE5M4LD8ZLCO5E0woW6PVWbWUdk6ZI+Le4D5UPTXcC4kZtMff72gMTV6aBcbSoygeH1IEngresIc5pEWoC2qhKAxJBXVv+cGiU5T8KW8pCY6grSTwikgqKmdHOb70vj4n3UGPFfm21fG6FwLNWBEtQNWB1/dkmoGQePoaldLp52j6ptOHyKqASg8AjlBx9oz46JuQ9o6a910sDhq7EJA++1AKhWTkOEKkFv7gqqzCM90VYjj7G3RM364fA+hDqyon7d6FcPRDeZ39ND2P/zP3No/dv0kKd/5anQcl1XL/chjj08a8qx0QWlt7zjmnBAY2wEPrcLs5ZIx5PuSSWuusc+qDljDfuRjjuBoeBndAfs6sECtauleZPovMyEag0VZuBsWy9WIGnSf1f1/zO9+ccInciNTJ1M4WMK8XW3b6DZdxVRzKZiFWBng1EXC4Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 2026-12-08 at 10:39 -0500, Chuck Lever wrote:
> Mike Snitzer wrote:
> > @@ -1565,6 +1566,8 @@ nfsd_direct_write(struct svc_rqst *rqstp, struct =
svc_fh *fhp,
> >  	*cnt =3D 0;
> >  	for (i =3D 0; i < nsegs; i++) {
> >  		kiocb->ki_flags =3D segments[i].flags & ~sync_flags;
> > +		if (sync_flags && (kiocb->ki_flags & IOCB_DONTCACHE))
> > +			kiocb->ki_flags |=3D IOCB_DONTCACHE_NOKICK;
>=20
> NOKICK depends on the vfs_fsync_range() after the loop, but an error
> from a later segment returns before that sync runs:
>=20
> 		host_err =3D vfs_iocb_iter_write(file, kiocb, &segments[i].iter);
> 		if (host_err < 0)
> 			return host_err;
>=20
> Suppose a FILE_SYNC WRITE splits into a buffered prefix, a direct
> middle, and a buffered suffix. The prefix completes with NOKICK set,
> then the direct middle fails with -EIO or -ENOSPC. The prefix folios
> stay dirty and counted in WB_DONTCACHE_DIRTY, and nothing schedules
> their writeback until periodic background writeback finds them.
> Before this patch, generic_write_sync() kicked writeback for that
> prefix.
>=20
> The client sees the error either way, so data integrity is not at
> stake. But those DONTCACHE folios linger in the page cache. Should
> we care?
>=20

I wouldn't worry too much. They shouldn't linger long, and they'll
still get dropped once writeback does occur.

IMO, the immediate flush of an IOCB_DONTCACHE write is a best-effort
optimization. If writeback doesn't get immediately scheduled for some
reason, it's unfortunate, but I don't think that breaks any sort of
contract.
--=20
Jeff Layton <jlayton@kernel.org>

