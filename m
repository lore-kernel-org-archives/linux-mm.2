Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 418EC606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 06:17:09 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 4A4B76B05B1; Wed, 16 Dec 2026 01:17:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 455666B05B6; Wed, 16 Dec 2026 01:17:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 36AFF6B05BA; Wed, 16 Dec 2026 01:17:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 11E9E6B05B1
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 01:17:08 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 853C080932
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 06:17:07 +0000 (UTC)
X-FDA: 85548838494.23.3B7DDD9
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	by imf27.hostedemail.com (Postfix) with ESMTP id 909FA40005
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 06:17:05 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=none;
	spf=pass (imf27.hostedemail.com: domain of hch@lst.de designates 213.95.11.211 as permitted sender) smtp.mailfrom=hch@lst.de;
	dmarc=pass (policy=none) header.from=lst.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797401826;
	b=wgCFdbeykWYsn7mewCk3vnHgEOhBS98YX8Bmr6pTrJIEofB6BuS2UueIJKHGx3fXYbBhfo
	CgYuljjSWxugbuyW+O5xH1QPhDvrzfSzBzMywTyF+CwmAxqyVx3AwR+u3088/JSIbjehja
	pppUxG3eZLC0ZVso/syMfa84FPfKv9s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797401826;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=JSXZ4YgndEdFXkqMh5k1+IpGB38qfu6p7QSDNcddsow=;
	b=wQH3WOOhDJdZvfakdH4K/AfSJgfzD4SrfrTzFnfrlLTYFlxIAMF9KRb8aWWDgIB2nGskhp
	rc8whyvkMxYgqbQfOygBNpM45D0vDKF02HB/8NQ0W53sU97gRe59HcwJpr8yVvU1MEsga7
	UfaGgs/2g2yMrVqK4aYKmUk1Lmi8bPM=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=none;
	spf=pass (imf27.hostedemail.com: domain of hch@lst.de designates 213.95.11.211 as permitted sender) smtp.mailfrom=hch@lst.de;
	dmarc=pass (policy=none) header.from=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 05F3568D1C; Wed, 16 Dec 2026 07:16:59 +0100 (CET)
Date: Wed, 16 Dec 2026 07:16:58 +0100
From: Christoph Hellwig <hch@lst.de>
To: Christian Brauner <brauner@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>, linux-fsdevel@vger.kernel.org,
	Jan Kara <jack@suse.cz>, Alexander Viro <viro@zeniv.linux.org.uk>,
	Amir Goldstein <amir73il@gmail.com>,
	Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>,
	linux-nfs@vger.kernel.org, linux-block@vger.kernel.org,
	linux-mm@kvack.org, Linus Torvalds <torvalds@linux-foundation.org>
Subject: Re: [PATCH 0/6] fs: free up FMODE_* bits
Message-ID: <20261216061657.GD19999@lst.de>
References: <20261214-work-fmode-cleanups-v1-0-5ca8e0129dc6@kernel.org> <20261215080803.GA27604@lst.de> <20261215-unqualifiziert-willen-aufprallen-73eabe8318d4@brauner>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215-unqualifiziert-willen-aufprallen-73eabe8318d4@brauner>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-Rspamd-Queue-Id: 909FA40005
X-Stat-Signature: fkb9h7fqq7pn1szsj87pjkm8pr31zdm7
X-Rspam-User:
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797401825-401010
X-HE-Meta: U2FsdGVkX1/h0ujaepYLr3utHa+UF6DgfgNk+Blxp18i1z3tfgdYj+sfZarp8fDPJRKOaz9rLraXjxdZ8XStPKnTA/gwOlWEIx21d6HtRcJLt2hFg9/N2Y49Q3065jfSxc4C2yxUKtaInBogA6xdDUxj2cx9COgAO0k+DP/a3YHSS0jtQVepJU0f3QdfFxoVNi6RE7T9NZvSSy0LJiWKipM9PYjm1hdZzD051iz3Aadgo8QzBQdtTrWDiqdEiJPYlNmA5zGkBsu01Uw8Wu9KMfaNGsbWqQUwXZAXIPdL+56k8ztKTdkwM4LwXAxX6nR/QeAm07b3lHNDN42MwK5V4AKLHG2nP9msStNQDPxYae1R8JUloB2e3V/dKB8DCzOyuXOUBtnO+mlWKMJQAML0TqUoAWfsheWD7PrvRHVrQXlPVxtTzv/1MW20yNrN1LoZAEm1fOhrMdrkynaLtf6H8G0mPTcE0SqVYwOCE5BbDH1fUCBj5MG7SHPdtCLv/2rKqHa/Nts/wb7KQa9PVNjF1+zfgBKe9icDWz+7CaIpCY8ShqhUF4/BlS6nXbiHWj1aqmTSwD3RKj/mdgD1sTwUZrM33ZKIkTthUtR+7cu6fqiaXx3Wl4t78gAerpEmdT39IObMCNr4IW6HOwLtd7CMP4roM4EYKGL1dCsZqyE7sOdfUn+kWjoDWcKPxXSQgL6jhPqi1ufphNQeJPLiijuUNJDD95VBScMZ/pTEKSLgmQABshMJ2nbwfZ6gNgYg4HVzg51eOf5cA2aKXEOBsaaV/Xc234rTMHby2iqFPiTQ1C8zQN18f6uC19FHQk8rMkIRgkTyzLlrsZU/Mkyi/1H7VnDiouK+sCWur5qHl2XObsNieUpuYj6KuRAyCAiLdt/gyNbFNUmJp5OcjCav/Us7ATZ1InZk7Zn0cN8g46LeslkcZ/uV+IQJloqv61UqrZt5qOdbS8FVu48o7OSN853
 zO1D9dEM
 qk1IGF93EGRMgTRFURaD4G0ZHOJfVckwJ/zQGWUDsitFHlEj1EkQ16xT4Ti7K1VH+CKzZKkla9b9pQ5r0TNb70w8LiCDKFxS8CQakFeaMtBVh1+aRXUFtplkBCIAHCj6REwE+uFKXWUKIKkHOgLhp/O5dWCCqgP8LSCaKb4y+o0EwyZk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 11:45:08AM +0100, Christian Brauner wrote:
> On Tue, Dec 15, 2026 at 09:08:03AM +0100, Christoph Hellwig wrote:
> > Theres some other relatively low hanging fruit.
> >
> >  - FMODE_LSEEK should be able to go away now that the no_llseek
> >    madness is gone
> 
> You suggested that already in 2022 and we pointed out in [1] that ->open() can
> clear FMODE_LSEEK even though ->llseek is set. That hasn't changed:
> 
> * nonseekable_open() and stream_open() users that still have ->llseek:
>   - 19 file_operations, mostly noop_llseek or generic_file_llseek
>   - DEFINE_SIMPLE_ATTRIBUTE() with 72 users and the spufs variant
> * fuse and xillybus call nonseekable_open() only for some opens
> * proc_reg_open() clears FMODE_LSEEK for entries without ->proc_lseek
>   and proc_reg_llseek() relies on that

Ah, right we haven't kill noop_llseek yet, I grepped for no_lseek,
which wen't away.

> >  - FMODE_32BITHASH / FMODE_64BITHASH are a weird side-band to
> >    pretend nfsd is a compat process for ext4 and now the nfs
> >    client.  If nfs is switched to only look at them in readdir
> >    and store the plain offset in seek only like ext4 it could
> >    simply be passed in the readdir context.  If not we could
> >    either shoehorn this into task_struct similar to the actual
> >    compat tasks, or look into also passing flags into lseek,
> >    which would be a bit ugly.
> 
> ext4 doesn't just store the offset in ->llseek() though.
> ext4_dir_llseek() validates the offset against the width and nfsd
> seeks before it calls iterate_dir().
> 
> So for the readdir context to work ext4_dir_llseek() would have to
> accept offsets up to the 64 bit EOF unconditionally and
> nfs_llseek_dir() would have to leave the cookie vs index decision to
> nfs_readdir().
> 
> IOW, not cheap wins.

The slightly more ugly suggestion about to just use the task_struct
would still be pretty easy and fit how this is done for the compat
ABIs.

