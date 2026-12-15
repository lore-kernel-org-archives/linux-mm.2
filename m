Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 71187606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 08:56:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hm6I6bvY
Received: by kanga.kvack.org (Postfix)
	id 8CDE36B05B3; Tue, 15 Dec 2026 03:56:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8A5A86B05B5; Tue, 15 Dec 2026 03:56:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7BAD66B05B8; Tue, 15 Dec 2026 03:56:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 54AC26B05B3
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:56:28 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id C8564A0DF0
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:56:27 +0000 (UTC)
X-FDA: 85545611214.13.341A26E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id 2BCE2100016
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:56:26 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Hm6I6bvY;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797324986;
	b=hGRudIyEjKPgGPqWBtYPEwG+YO56SGuFwgwpEq9UWXGM3aEDrNtg/ANWXi5g83453sXiaC
	SgOndpTBcn6Kvr5/osCmFhc/7AGYq83Ro7kg3xm4+tmCe5f0rjzLNv4X6TJQmIipA0j9SN
	1eKk03bVoy6/duxxPlSUNzw/BFIT1n8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797324986;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4Tz/O7T+9v3/NH70nd7p5EpcdXx5U4zSXVdl2aisPQc=;
	b=RGN/s3tbE2NsWOgR3TY6NYGF64xwvxQdFRtrCQR9JJxxNa65MfXR0HYmlqzKOGQhpVmDSL
	GmEnhsjWeYXeldvQz6ltagpVU8t4RIUsS2PfFpx+I+Fn3V0KI94zO+qALplBnCrfGeRYoc
	H8MCpc8LjttxtQYn9hZPsAPVPwnVD7I=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Hm6I6bvY;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1E119434A4;
	Tue, 15 Dec 2026 08:56:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 823F01F01564;
	Tue, 15 Dec 2026 08:56:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797324985;
	bh=4Tz/O7T+9v3/NH70nd7p5EpcdXx5U4zSXVdl2aisPQc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Hm6I6bvYkADLpMeLOjcO+yeRnEmyQB3ujYN3QT9Ot5/c6Otob3PWVWSI82xszAScX
	 /w6JEXuKJbqgwlFboL/wZ+vHuzk2hhJrqrmGfSXHlxVZs+r+6cPXORHtcPofCZxsnx
	 vFabn66x4seqAZ6J8yRKpc3Ey2iPIuE0+LrOVeLvxftMKTDP+QSVLG6Lw69SOduLfG
	 WbmKB8YVe43cvVpxJm9wQFLwt2aNKV86svbHrHopCt7JlIF4QzOUJsxvsR8CoSwfdb
	 cuh8jCIrlA4YA2KKL3W095tW4Y/+3UQh1gZhfqZeX578uXLgJq1ce+zPlIC6oAU7pM
	 mutzwhJCl95jA==
Date: Tue, 15 Dec 2026 09:56:19 +0100
From: Christian Brauner <brauner@kernel.org>
To: Christoph Hellwig <hch@lst.de>
Cc: linux-fsdevel@vger.kernel.org, Jan Kara <jack@suse.cz>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Amir Goldstein <amir73il@gmail.com>, 
	Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>, linux-nfs@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-mm@kvack.org, 
	Linus Torvalds <torvalds@linux-foundation.org>
Subject: Re: [PATCH 6/6] mm: move FMODE_RANDOM and FMODE_NOREUSE into f_ra
Message-ID: <20261215-gebunden-exzentrik-obskur-496445775544@brauner>
References: <20261214-work-fmode-cleanups-v1-0-5ca8e0129dc6@kernel.org>
 <20261214-work-fmode-cleanups-v1-6-5ca8e0129dc6@kernel.org>
 <20261215081102.GD27604@lst.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261215081102.GD27604@lst.de>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: g4ysjed8xt81pym3azk7cenrpsaqugt5
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 2BCE2100016
X-HE-Tag: 1797324986-580425
X-HE-Meta: U2FsdGVkX19Iq6uUcBCyextKp9trwmXfDcxofdFHEOQa0XToVmjEeNzHYeEIdzRj+h4afbcX6SigMa2VXbz8B64rpnjKk+SYkRNp0yidWw/UiQN7lBty2X7RmwolUQwfAHAOL6TI3tl8CQqWfsCi/0VC96CmNc0Cc8ALM/XkZQYQHdnF1+Y7ryCrkhOukM+q4baV3oFBXABWC1/C21kDX+9rSe4hEdvEM7fc+iRSbOPDFpMfzPKzkZeN63Wk9Rlfn4TY9MjpQqvOe6qKYodF5XT6/7nkODpaLUjTgoWQJ5BCyCGOE0sRvaHFt5ROGJNkj+8oDJ9C/QNOr17QwwTMbpuEN6b9iUnpUsB7ILslGbFUDWpkMIeax7H9+KfyHZJdOBiyw9jNL70JSPmaZYLJmen74FREjzvydJQx61HqeCVlXI8LooeLOuoyqIiJ2FymHZlpvcCV9JQ9uupWqN7b2eIwbJlI6NlMjZdcF72QduFX7n804idPwbFKcW+6VJzmretJSeUkj1wYDR0IwI1j7rWvWVhvGfcqEOVWbMiwZV0zGZ1MzbpNwuQS8n5jy790MfmtbuAZqKAbLgCTl7+05m/mUBjXZCWDolohDz5aLDuqoFKsUTdndDafBzjIspu6l8ms7gHuvlvkbXm2Iv5jUXiPxm9+56aAvdAl5keHJWyw3TT9tbAouKIMTK0XEVq2Goww38OkU9aHhFwlqFVvUzz0WyctihQk9FYZbWGuM1QZVV40rIi13HPoXB8c5MNv6jojbcBUVEP16M+rzOma3tJBSK8iqDsdduaRayVIW3+aCdIi0DYrMPgzuFogK0yYMeQ9thj87HCksYZLg0pVQ9qfYClsV7DbUTGea3DdADz+wzK2jz/a2CiKzTJ+aQlCl/b6KOgU1p87rEalD5W1mRJpAJB+vLUcBcbTrYBc+8Pw9kcaX146BSNKX9yTfhw5ZVjuXPoCywW/twMVM4T
 tgkxIdQI
 UGeRcHiKd3RmlMN1ZYkPK+zdVBRquZWVEhb72scUDaPK0eyDVFcB5mtZM2z+HRqGVp/ZWFKLYKU1xe3UyokZ6TLPrOHcvMWLawzhKPeC4Fc14OiYYtTaTGx9rpnwNRy701mlpPP9JKqC+xV5mK3g3/Qzux+hGy/Leex14Eok+nZM4XDhyF5GFTS0b1IkDK7vYIAmKdgQoHCQ9uTY3JEowfrovVuBYu76NxQ61t+hdtrNFubEfsKQT6pZ7nxizrUlYmJsGPdLc9hFgV+QWCWdRV5oF6lvwmeB97ikz5zbiIQkDfPPi+VHQ0rSbci4FKCWFRpUZhBJYQ9DHbSjBCS9KtIeGY8EIxKZzCEVKAy1/S5K6WDmbGcknY2xrcAnw27D8wDN4Dr38IEkMZcOpTrMYYa7VdB0+G0AEWLu7i/jRPFOCyzOTfofSSydFUTXuayMl2IN7CdzD9q7Zyxg+PviBGZ0QCogIBJgE4i0kQDI3b3PnnRSvTrkqngluX7dHiqVBvHU6idPhBewCcYadlqcxBr0qe4NHHCB34p/jpqIb6H6sFVL+PGNh0ri48Rf90OqQn7eUeOPJDZHKwwA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 09:11:02AM +0100, Christoph Hellwig wrote:
> On Mon, Dec 14, 2026 at 11:56:10PM +0100, Christian Brauner wrote:
> > FMODE_RANDOM and FMODE_NOREUSE are raised by fadvise(), f2fs and ksmbd
> > and only readahead, ceph and vma_has_recency() look at them.
> 
> I can't follow the sentence structure here.  Is the above just supposed
> to be a list with a few too many ands?  Or is there supposed to be some
> sub-grouping?

It's supposed to say that the two bits are only raised by fadvise() and
then a list of consumers. I'll rephrase that.

