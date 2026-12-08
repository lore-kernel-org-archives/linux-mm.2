Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A1FA2606A330
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 19:44:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QUBARQZz
Received: by kanga.kvack.org (Postfix)
	id 968EC6B00EF; Tue,  8 Dec 2026 14:44:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9193E6B05B0; Tue,  8 Dec 2026 14:44:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 82F046B05B1; Tue,  8 Dec 2026 14:44:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 558B36B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:44:09 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id CF58B8017A
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 19:44:08 +0000 (UTC)
X-FDA: 85521841776.03.9F62A1A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id 0A59980011
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 19:44:06 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QUBARQZz;
	spf=pass (imf30.hostedemail.com: domain of snitzer@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=snitzer@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796759047;
	b=wlYXplPapHe6s4A8dtn/pt41CfkC1SPgigMNK0wZBGibU/DBssYbPD+qKVlsJ9DKvrut5J
	M60eno+yhtEBc6h0f2qWyQFrRpKflVgVJzgiqVm5zMUqjq4B03pVP6KztMlszxfSN8HwyQ
	zD5XzP2a97X0A/Y2gzIy4nw++3+yEtQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796759047;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/RgxEWTz6bZ8YKKlVWkTfom39FRLLeZZUTUMIyhk2Jc=;
	b=Ayray567qnNnQOfzsjPgmYT94n5IXuVr/p7+d0XOxP1/GSEvPL2Lz2lOo8BYC6lnLcNmBJ
	d7/kXdiFbqbH07SV/4oAump2i0HBTuY4PgRX/tATpIPTd9psj0RyJ9D4z/wFsGmOznRukZ
	i7UcDWdJTsiyvwbQkV2w6oRfEkwZABE=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QUBARQZz;
	spf=pass (imf30.hostedemail.com: domain of snitzer@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=snitzer@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 35A0D611D9;
	Tue,  8 Dec 2026 19:44:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B02391F0092B;
	Tue,  8 Dec 2026 19:44:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796759045;
	bh=/RgxEWTz6bZ8YKKlVWkTfom39FRLLeZZUTUMIyhk2Jc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QUBARQZzm6nLkf6vXAy+TRt7Ow45tB3HtQL7qWJbPOf5nqEAp+KqqlBNdMbgg0ppC
	 G2+74UphAuCIqco31NJaj/LskRsF9Ox6Yt5O0Fced/1nN7hhsyxHUpXfeCJU3o6Het
	 YCU350iEZmCPWBbNQg6snj08903YteWafkQYvKUQ8gtqHTfRKzCyTFRGMaQlgStML8
	 qUvWSC1bTWZTPphDRE3qwcJ9Q6NAkhq7dFEFtZ7oUQoGKE4fofDi5HIm8T7ux/4768
	 uiOkKXFxbaw6RY/uQQoOJsqz8oCXu5y2v9O6U69l7y8Ju5t/FYLPvJMkuMGysDuVlB
	 yv6j4PG6g89NA==
Date: Tue, 8 Dec 2026 14:44:04 -0500
From: Mike Snitzer <snitzer@kernel.org>
To: Jeff Layton <jlayton@kernel.org>
Cc: Chuck Lever <cel@kernel.org>, Matthew Wilcox <willy@infradead.org>,
	Jan Kara <jack@suse.cz>, linux-mm@kvack.org,
	Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org, Christoph Hellwig <hch@lst.de>,
	linux-nfs@vger.kernel.org
Subject: Re: [PATCH 5/5] NFSD: do not kick DONTCACHE writeback for a WRITE
 that NFSD syncs
Message-ID: <axheBE9C0ICYtK8S@kernel.org>
References: <20261208040551.94273-1-snitzer@kernel.org>
 <20261208040551.94273-6-snitzer@kernel.org>
 <4fb19a99-fd82-498b-adf1-233bf4c6462d@slotpi15m67>
 <5641a979693372eec34a0c810fb6997812143ec0.camel@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5641a979693372eec34a0c810fb6997812143ec0.camel@kernel.org>
X-Rspam-User:
X-Rspamd-Queue-Id: 0A59980011
X-Rspamd-Server: rspam03
X-Stat-Signature: gmjnt3eheasaf79m9dz6wgokxfdaua59
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796759046-721847
X-HE-Meta: U2FsdGVkX19Y4LB0UQZ1boh5ZDUtTn8NMRwNQYYcYeSc7oF1U+cTB5ieV/+DO6NpXOSnfzNwNUzILTpk102iZvXUBhjm2QBWqHboEpX7CicGRECwP8IW3YnBFa9v8Yqw47mKda8eoecUxZULv+GpgVjjQILbKBjMimmIsqwCPn8sVc6I/nJy9psbyMnDYxC+PnP5MeBq69Q4J2GoeAEg4PDoYDUx93AayASgqf/eoexRe3UjGw7lG2Ub0EWkkjOiji58/0b9DGCCVPOM3v50PxjyAIWYXnr+QM4na1+Hw5UdM0AQUcKqokL//vhBQF9FHpfQf7oN+xENvyux0O/tRUkOPW/uGLtzOruPRFJfKOI4lygsMAG8NEcGTtP/pWhcxAlUMrnncml2i6SefYu8WMhVrJh6v9Nkky0hDJk6QrmXcgBOlfzdXXpgnxgTl8DofcW0ryzgOWPyUmLD1oBJLV6R3ZDbHTV5CH7dafrcoGoWL/npLVjoB0/tfVoZ9ofBAD3eUprP5LsmWo+sF6ip8OOf8vvBLLgF4a756/Hsj5ndgEISHLR7biGnN4VINV1KaAH+ck/nA8hwfCssuKXd+rMfsZHhUjPQ9w8W7ycCo8hKE4Ir7wudYoYiRGFdLF4xTLUCE9gL3lB3oH+tfLtXKgZfBNZz57STjsTYKsjQlV9cBY+HSpgJNG2VmOE0hcBUBU1TLd6B/N1et+1Tsv9pTnSzzkznJydvp5qoi+w0+S7cq28eCKmyGg1DtkTnkPpYzD53oXjdGoj89DHMynw7GG0YOSey/e9FzqDCapz8ehcN+B4b/cP3jhvpzwdWN5vehddXcmxzQCJDDyhQM2k8lXjQL+slAA7MpvgJSKt6Z6E2XRk8TqAPpNZoGtTnbCQpQ1Q6Tk57nDo+KZMBnstSBaWnkuJwc/mZGiUWs4Y60wi0aMIKL49wyQbnobJpSuXgQL0QH3ykAkOyAFgd0b5
 NQw1NTxB
 uCFkueQvCDj9Wwrtc1vwZec3ULMCVtyhGJAqBKGmBAyZARaHXVm62XEBaKOwJ0kwAw75RLTWmRytPAgwyd4AGib7Hl9QX6HAso2Znyyb28ueIkcTezmETEE1LayKwbBtOnwpLnqKyz9A3jTqv00ait+9m7l/M/cnn0nxdWs8xx42Yov4UJ1Ycl1XNjft5CBuAVj6tss4jZ6D7npwb1rlcOwRPZ2Xf5DN/wKgZbi+495QltkIv4KN8wOsh/Gnk3VaR9xuxZZq/GtmlW21jtafLGSkHe30NaorPODkxX8ZjQxCd3jojNKsZ1vV9yWaZkA4AWlvbHRteq8mUXlsl1pjB71d+ZoMeCiIIL4kbruFiyJuZULZQvuM+ZnlqvP3Mdsg/Y+vfKBgTdsrBM3OMF05OVjr7XglV/gxvFAryIsk5DrHMlcoXQ1VM9cGWyn/6Y0XcaQoMDzMwPIVxiWqt4rvVfpqGt5uJjKOgkpsAZiM8qMY9PWSxzazD0KdAnKJJF8kk3p/K
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 10:59:40AM -0500, Jeff Layton wrote:
> On Tue, 2026-12-08 at 10:39 -0500, Chuck Lever wrote:
> > Mike Snitzer wrote:
> > > @@ -1565,6 +1566,8 @@ nfsd_direct_write(struct svc_rqst *rqstp, struct svc_fh *fhp,
> > >  	*cnt = 0;
> > >  	for (i = 0; i < nsegs; i++) {
> > >  		kiocb->ki_flags = segments[i].flags & ~sync_flags;
> > > +		if (sync_flags && (kiocb->ki_flags & IOCB_DONTCACHE))
> > > +			kiocb->ki_flags |= IOCB_DONTCACHE_NOKICK;
> > 
> > NOKICK depends on the vfs_fsync_range() after the loop, but an error
> > from a later segment returns before that sync runs:
> > 
> > 		host_err = vfs_iocb_iter_write(file, kiocb, &segments[i].iter);
> > 		if (host_err < 0)
> > 			return host_err;
> > 
> > Suppose a FILE_SYNC WRITE splits into a buffered prefix, a direct
> > middle, and a buffered suffix. The prefix completes with NOKICK set,
> > then the direct middle fails with -EIO or -ENOSPC. The prefix folios
> > stay dirty and counted in WB_DONTCACHE_DIRTY, and nothing schedules
> > their writeback until periodic background writeback finds them.
> > Before this patch, generic_write_sync() kicked writeback for that
> > prefix.
> > 
> > The client sees the error either way, so data integrity is not at
> > stake. But those DONTCACHE folios linger in the page cache. Should
> > we care?
> > 
> 
> I wouldn't worry too much. They shouldn't linger long, and they'll
> still get dropped once writeback does occur.
> 
> IMO, the immediate flush of an IOCB_DONTCACHE write is a best-effort
> optimization. If writeback doesn't get immediately scheduled for some
> reason, it's unfortunate, but I don't think that breaks any sort of
> contract.

I agree.  Next periodic writeback's DONTCACHE kick will occur quick
enough (I'm seeing within 5s, but I suppose others could configure it to
be longer).

And unless I'm missing something, if the SYNC IO (which NFSD may have
split) ended with an error then associated DONTCACHE kick is not so
critical anyway.

Mike

