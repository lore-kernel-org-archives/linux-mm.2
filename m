Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D60BA606A329
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 21:05:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Ej1Hjdkx
Received: by kanga.kvack.org (Postfix)
	id A31C46B0659; Thu, 17 Dec 2026 16:05:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9BB2E6B065A; Thu, 17 Dec 2026 16:05:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8F7D86B065B; Thu, 17 Dec 2026 16:05:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 5E8EE6B0659
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:05:11 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 855871C3C4F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:05:10 +0000 (UTC)
X-FDA: 85554705180.12.908B1CF
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf01.hostedemail.com (Postfix) with ESMTP id 7D28D40012
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:05:08 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=Ej1Hjdkx;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf01.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797541508;
	b=ct/6559ta3J7lu3Kf7GhTlvnVjAHxfCoybnc0cuYvr7DSMzCqB8y5Sbyp+gVO4gglKRuwV
	kKklgjL8T1N6F4kPOWVBpupbjs+6pk6Zqsrwe/+e+eOSpnbmzEvl4j5Fw/PKxKwW1N1yc1
	nO+ceWlqXZqMOZZaqF7Qq9WczgVd45M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797541508;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Xn8W8G3DBwXP1XDSu7fFI2DhwtCaOUdBebiWP8avOdM=;
	b=uZ6q3BJeo7P+q98GapfYLmzdsDo4wNb4uspHuWXKis57pS25xP5LdrVbGpw5nkpq56FjiH
	X6DduvadME1MHUwoXkJNyjtuE48srE+4g8Wdl71bX/gXGONAckuNhGlPszXXSIgH3ZA/95
	1vkkQ3YWOatFSeNfbqoxdBOJXYyzT+U=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=Ej1Hjdkx;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf01.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D6B68143D;
	Thu, 17 Dec 2026 13:05:04 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 08A2D3F632;
	Thu, 17 Dec 2026 13:05:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797541507; bh=CcdC2bXAYxn9rCPy0dQSmERY+DlCqlkxhB8QKyAbY4U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Ej1Hjdkx6vhWS5DB+0tgREixkohdkcQ5JIWEUDg1WU6Q5F8IMUHJcMbmB986gO6bS
	 KueKxOGXXkaJnvvfe93VY4h0Qiy775WznO3h+Oq2x4fsEAlAnuWHmp/05FgIunlQWh
	 vZVAILyYCTbynGhckpUGevzMy7zNTbHEUFQ/owO4=
Date: Thu, 17 Dec 2026 21:05:02 +0000
From: Yeoreum Yun <yeoreum.yun@arm.com>
To: John Hubbard <jhubbard@nvidia.com>
Cc: Yeoreum Yun <yeoreum.yun@arm.com>, Jason Gunthorpe <jgg@ziepe.ca>,
	Peter Xu <peterx@redhat.com>, linux-mm@kvack.org,
	Jan Kara <jack@suse.cz>, Josef Bacik <josef@toxicpanda.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Harrison Crosse <harrison@crosse.dev>,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Subject: Re: [PATCH v3 3/5] mm: gup: make mmap_lock acquisition in
 __mm_populate() killable
Message-ID: <ayROfrE0uAdSbhLO@e129823.arm.com>
References: <20261217-infinite_mm_populate-v3-0-240e400d76e4@arm.com>
 <20261217-infinite_mm_populate-v3-3-240e400d76e4@arm.com>
 <02854069-e927-4bdd-a379-488657530d43@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <02854069-e927-4bdd-a379-488657530d43@nvidia.com>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: kermwb7wxqxaobo4jkgab8rgw8mdgg8j
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 7D28D40012
X-HE-Tag: 1797541508-360727
X-HE-Meta: U2FsdGVkX19BpX7BzQo1CnTveQxk5/qqjpfrelHFw36U43jR/+82FHhFmxGQzO4We1/oH/Gi+Fj9yQokUtiKjGRjgRAFLsj6JbxhODFBGM6QaNkG3tJK88EPZHbvcN5a5AF8Y+mV5kMy8jT/UTkZowG1H83JXZv/b5Q6NjrbO8rrkzm/ve+KOhfhnJWbJgHDEeyYflq8qYhinIJJg1dY+XbEgHJjXvnIkeGzsdiIbRPZhq/My4IxQsvCrbOf7tIk3ikrF0PcixO3Su6TY2UQv0Xi/39yALtwqOSwNmwKw3r3p89iz1aZBmfyjBK4sv9Q3t22yF53w9zMHUcxR84krG2z7UaFnzPbOqnIrr3fx4QBGQ/VJ1i/Ciy+i0QMiF77QmgHhkVS9VJ8moo2U/cRZE5NYnIA6fAi7YDH0I/at55BQ00eAciWcX5CqfItldC4MEICA0ONXpEBNFs23majYTjHrihSDLE2eUK+lSq4pA02V8fNuXxSgsmMF2663T6noWa4ZGy7ZVlTLg2tNXzOT8S9WLuv7QzZ4Q5+WM9wPqYfmyNlK6uzkY+xg/zYG46x4+MBYo35glXXTrO3MW4HoxgKvxxJ3WaxB/7yWtALne0KjphJ9vw47vy5NOWAjx9gx9Lw066ffhtyg0WMfVtDiFKzz6J5aKYR6dovZ7GPqU7QHlA4v9TjfMPiAuafs55S+pnc4yAgVKPWW9KvKnm1o8At5ciZLWo3VRE5rEbOSfDSqIgaNQehjLFZerJu0C+uzoQ/zKRlru4MpWfb5YucRvM7NpvDp8+P6x75sW9GZW6MFTvthASP9yY5j/bGvLKaWfQdRCHek+4OUZZs50eiBfuzw3fBz6V0s+WaQtWpMnbnbMbZhTEjLqXAMaHquk/n+4N6vxYZrr7bw/NMVkpohi0Vnda8nMUS79vdb2xvbYh0NHdy4yiC1e1p9mktHu3HfBAljKUbQ/8aGeLqNHN
 2xdcSUm5
 UUKcPnLoQvlIKiwHnkLOAptMj8ts/8IPw3jMbvd9BsBw31aAikb0XzeMLTabe+jzRb31VFdE75zOx2tnidVAICaKmaYP6M9ydS70SVUzdRPdlZqwiuWcFnRiC/QoHfdiATYP70qz3qgamOUNUpbMUXee2ys6MukF8X0XmDdOJkUtFy9bLrzt9jwcF6qcuNq53Cm5WoWK8B8h+5iAIr6ZUSOoa6KlQzYxpZ79Et3x6CtCHdRlCTVZxRzUNERBaTcCC8kd2gvlpclvtDz8rHb8PFu78YiUuqo9hZfbbpMP8XezsDQq3obWEdBRKBnkZks/pFj8s20Ug+tA90o73sU6KC4XjA4XEB64wYnLpgFkjcyzSXANBXVKaVvfe/qwstuCfgcaOoCmnrbACZ3jNFOhyn7vdzVd24hHpQoSEhcIQuMFZXMKJJuVFfCQpNOt9yMSWUSmmxMUpM5YK6m+P3FcrlWh9NA+r6M69tceRnGLg4RPDxFsJb79ealpLKJmLfoEOs0gucmyLoG63M9ji3DPi4DKir0KAw5J7VO3Xw7ZWh3Rb8hgAkElUBiD6sGCGLh6b3NPKT0LrV1rSpzgpGOlZPms9kA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> On 12/17/26 5:56 AM, Yeoreum Yun wrote:
> > __mm_populate() acquires mmap_lock with an uninterruptible wait.
> > Under contention, this can delay task termination even when a fatal
> > signal is pending.
> > 
> > Make the lock acquisition killable so that a pending fatal signal
> > can abort the wait and make the locking behavior consistent with the
> > retry path.
> > 
> > Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
> > Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
> > ---
> >  mm/gup.c | 3 ++-
> >  1 file changed, 2 insertions(+), 1 deletion(-)
> > 
> > diff --git a/mm/gup.c b/mm/gup.c
> > index 2e564167c72d9..331c0ece3a6c8 100644
> > --- a/mm/gup.c
> > +++ b/mm/gup.c
> > @@ -2051,8 +2051,9 @@ int __mm_populate(unsigned long start, unsigned long len, int ignore_errors)
> >  		 * Find first corresponding VMA.
> >  		 */
> >  		if (!locked) {
> > +			if (mmap_read_lock_killable(mm))
> > +				return -EINTR;
> 
> It's a fine point, but I think it's better to return what
> mmap_read_lock_killable() has returned, rather than hard-coding
> what we think it probably returned.

I think it is better to keep this as-is, since
mmap_read_lock_killable() returns -EINTR on failure. This is also
consistent with __get_user_pages(), which returns -EINTR when it
aborts due to a fatal pending signal.

On a related note, continuing __mm_populate() after
__populate_vma_page_range() returns -EINTR seems unnecessary for
the same reason. We should stop on -EINTR even when ignore_errors
is set and I'll apply this in the next-spin.

Thanks!

[...]

-- 
Sincerely,
Yeoreum Yun

