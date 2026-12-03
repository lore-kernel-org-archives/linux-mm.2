Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4059D606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 15:09:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=vlgJub6H;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=cXZx3BEa;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=vlgJub6H;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=cXZx3BEa
Received: by kanga.kvack.org (Postfix)
	id C12F26B05C5; Thu,  3 Dec 2026 10:08:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BC2D36B05C6; Thu,  3 Dec 2026 10:08:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A8B2F6B05C7; Thu,  3 Dec 2026 10:08:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 71ED56B05C5
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:08:40 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 55C84C0769
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:08:39 +0000 (UTC)
X-FDA: 85503003558.09.8841AE7
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	by imf16.hostedemail.com (Postfix) with ESMTP id 2F56118001E
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:08:37 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=vlgJub6H;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=cXZx3BEa;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=vlgJub6H;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=cXZx3BEa;
	dmarc=pass (policy=none) header.from=suse.de;
	spf=pass (imf16.hostedemail.com: domain of pfalcato@suse.de designates 195.135.223.130 as permitted sender) smtp.mailfrom=pfalcato@suse.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796310517;
	b=Uy8ZdREX98Y8fTFHlpheHaA+NZX05F/Is3/4BJhda3fW9TrlSKNisO5DldcfphnbqNLY2G
	SRjqOAkCf3LiwdKxFpGiXrtc7QdaSAtgMheHtLAD51HeBcBY0wZJRRTbezvtLMlLeI5Wbb
	DwRh7GDtpVfJjwJKJL3/tOgDGKAtjRs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796310517;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=c411fGO0Ar+1iUHdmvJj45UtVqxAm5CG0ln+rVn3gzM=;
	b=Aj2c584I2OXVuizVToVvmnnU1Fy4lTEPbA/T0cc55mljHpGn7VWl9XEXcKazMnqDkn3pgR
	MD1maP0/59us5M9cE0A7nuXBaB7fvG0zrixoYOC50YxfM5xFQTIlRKhqYlQkyAPKO01zEK
	PWrFuz+/t2ySJbSwqX3/3J7dSn09gA4=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=vlgJub6H;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=cXZx3BEa;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=vlgJub6H;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=cXZx3BEa;
	dmarc=pass (policy=none) header.from=suse.de;
	spf=pass (imf16.hostedemail.com: domain of pfalcato@suse.de designates 195.135.223.130 as permitted sender) smtp.mailfrom=pfalcato@suse.de
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 9675C371AE;
	Thu,  3 Dec 2026 15:08:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796310515; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=c411fGO0Ar+1iUHdmvJj45UtVqxAm5CG0ln+rVn3gzM=;
	b=vlgJub6H7LB9F/HtzXdc+9Vuu6Z0oBWVHVqaic3UJMXCdkItzDODChdp83m13QFIptXbPK
	YdYL3WVZkGV5nEk6ZdR0GhNxELJi9hS65v1YU7nhMfcYbu6cO2PXHQO4t4AHlP3MS6lSmy
	L0sU8udEj7Vw4y9uRxR3mpOeu6Km0Rk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796310515;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=c411fGO0Ar+1iUHdmvJj45UtVqxAm5CG0ln+rVn3gzM=;
	b=cXZx3BEag3cPoxV3nnltuyLKvaNNQsG0NsH8zGPLA07ftQHY9oBe+pCGWdMeABOREvTls1
	Wf9HWo1J96KZBVDw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796310515; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=c411fGO0Ar+1iUHdmvJj45UtVqxAm5CG0ln+rVn3gzM=;
	b=vlgJub6H7LB9F/HtzXdc+9Vuu6Z0oBWVHVqaic3UJMXCdkItzDODChdp83m13QFIptXbPK
	YdYL3WVZkGV5nEk6ZdR0GhNxELJi9hS65v1YU7nhMfcYbu6cO2PXHQO4t4AHlP3MS6lSmy
	L0sU8udEj7Vw4y9uRxR3mpOeu6Km0Rk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796310515;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=c411fGO0Ar+1iUHdmvJj45UtVqxAm5CG0ln+rVn3gzM=;
	b=cXZx3BEag3cPoxV3nnltuyLKvaNNQsG0NsH8zGPLA07ftQHY9oBe+pCGWdMeABOREvTls1
	Wf9HWo1J96KZBVDw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 12C3B134F6;
	Thu,  3 Dec 2026 15:08:34 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id OMq7M/GFEWsRRwAAD6G6ig
	(envelope-from <pfalcato@suse.de>); Thu, 03 Dec 2026 15:08:34 +0000
Date: Thu, 3 Dec 2026 15:08:32 +0000
From: Pedro Falcato <pfalcato@suse.de>
To: Alexandre Ghiti <alexghiti@meta.com>
Cc: Shakeel Butt <shakeel.butt@linux.dev>, Alexandre Ghiti <alex@ghiti.fr>, 
	Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Lorenzo Stoakes <ljs@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Jann Horn <jannh@google.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH] mm: madvise: don't split a PMD on partial THP
 MADV_DONTNEED
Message-ID: <axGEZylbb6Xx2sbT@pedro-suse.tail5790ac.ts.net>
References: <20261202102818.1317130-1-alex@ghiti.fr>
 <axBclzdTGie9Szz2@linux.dev>
 <CAEmasaW1OYAiUaeDHXzK+sxsD_bPFD1wo-+dPLJ4BzNffABkmA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAEmasaW1OYAiUaeDHXzK+sxsD_bPFD1wo-+dPLJ4BzNffABkmA@mail.gmail.com>
X-Spam-Score: -13.30
X-Spam-Level: 
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 2F56118001E
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: r533xt9qbj98wibwqzbsfi4exyqutiuc
X-Rspam-User:
X-HE-Tag: 1796310517-50255
X-HE-Meta: U2FsdGVkX1+tIcVl0vZEP1LAHazJ7+n9cZ+HuZpJmuLpzHj+Zt29SOrUUgeZTlkVrpRkT1kHSJA4PJqpKCMC5e62tebS7NrEv1OL0TN2kcMeY4V/V30V7js72PqGbqa5CnotoNYNn1HqtQc97oWHveGXS/MtQUqp+IMaPF6mmmhl0ai18MhMwusl1z4EOJCIezh9DdoFPRj1SHA9f7h6mUOytXovGRl/k4WG7/s9b3loNo6a1gJTEu1V+Kzf4IQGwlw0ujgcSZ40OJ18eNuAGP9ei1YGbrOOZtuJ7oR3zC+m/mQX4ZYdV+5CyKiSW+ie+6FYQvRhyDF9CgSJpENNLVfpxjOlVV4ZQoQgpyAusxrXZVp3YR7zSQDT3A2d6zT/siZV12n/JHYWLD37dpjlT38hQujJ4mA/4Vwz4tQHVmJFAx0ladwgmfy+5GJgcN7dzHB2b0YgaGknqqfccExH+t81Xs9Ftfaq4kSMpAeZuGLAHNT8xY07hplj/t7SzNNtrKpW8QArtDIM8XWGX5BU+3kFbwkRuX9jP2bdStEbaug6A8EuAp0cIE7dczyG4gnbgua32xUIrzTPTd97N7RGJiDE/hTpwlisESYQYU3Zi6FV0irXHORTY8uROiDA0RoP9ncGNyYKKXAhpwdJ1WpnohQFytbmxNNF5f9NojGBs4KLnfk/LbXRH5JmW0MgiJiZlxccAM/OxyQVmmvZbohKI5hA3xxLxdPce7VQjKFQJ2yXW1/c+g6A+r2aCoiX4MdKQRlP2ryjgxzREKQRgppLfP30ek5ql55XiPLmZujxd3IgM7vtd4rSZYFf3yqG/iELlEykaFXtkH5RR/9ZTvUx4pHVVSUCHpFv2/kYTIhOGpiz26wTyi9WhhxnJHQab2EZPKRv4hmuszr/ICAChvu6Iyicfoy/0jQxQXHN4NUz3J5ZwY2N1197ZtlF2iIqpKj6+QLJWNFY5Ulqd0rWWbZ
 6uqv/6I9
 aPR5u0pOqauaOth0xObkfaAZiU3f5matIqpAlmoCWZ1I9EG4sIy9MHVDVejoatNdnJwvIZm/ITB9TeTpP9t3yUl8hDOkNjmCSWglTU6BHQPWQcMwNxlXi09s6x1q1vQ1wGI85P55RBFd1WNek6TmnVFKM5qq40bV3PrBmspFD27pChoKgyKfvWbWMfR1zSv0FMEFAVcQRbER73B9SxxQB20PjKU62bv0y0OhMMgyuvMM6NqDP4+3vr2ogzX+nLhRNWUVgIqZA76ljDx6ZsN35xsO2lC+CpUl+Dn3qRTJYxNvck0v52OATRh9v2lAy3xuDU0ZA4f/x0iKrTcJSblCEZHGA/kaoKxxsxE7U4HnPq7wF7WWBFUOvQ8jGrt/UW9Zr2HdLD1peZpiZ3i6r3Zpq06Cik7FnecdHuXetj3dAM7mA0JcnJe0oqA9wxgC1f3RsTMOtc9mqZIq9gaOFRKc/VzapvQWeug/soW3+I9rhCM3Ogd71Klxuujlz1Sd2ERhpzQTn0OvRWscXqlw49q6G5QwW618yqwa2JT/psrTG85oEIjkipVwsKYTdsrfVCJOjlZ11bt7K8roJSZbUvt985kuW5SmIJ717SmLdKfvzCGsWrJQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 03:53:08PM +0100, Alexandre Ghiti wrote:
> Hi Shakeel,
> 
> On Wed, Dec 2, 2026 at 7:04 PM Shakeel Butt <shakeel.butt@linux.dev> wrote:
> >
> > >
> > On Wed, Dec 02, 2026 at 11:28:10AM +0100, Alexandre Ghiti wrote:
> > > MADV_DONTNEED on a range that covers only part of a PMD-mapped THP splits
> > > the PMD and zaps the PTEs of the range. The THP itself is not freed: it
> > > stays allocated and charged as a whole, now partially mapped, until the
> > > deferred split shrinker splits it under memory pressure. Until then the
> > > process has lost the PMD mapping, and the TLB reach that comes with it, for
> > > no memory benefit.
> >
> > Isn't the actual problem higher and unexpected memory usage? Application or the
> > malloc implementations do madvise(MADV_DONTNEED) to release memory and expect at
> > least decrease in RSS. Why not fix the cgroup memory usage as well by
> > synchronously break the THP as well. See
> > https://lore.kernel.org/all/20211120201230.920082-1-shakeelb@google.com/
> >
> >
> 
> The memcg charge is not the problem I'm facing (though it exists!). My
> issue is that the allocator leaves many partially mapped THPs, even
> when that memory may be reused soon after (which userspace can't
> easily know), and the TLB benefit  goes away.

I would say doing a madvise() *at all* is silly; at least every time a range
is free.

> 
> If the allocator stops purging hugepages that are only partly free,
> the THPs stay intact (along with the TLB benefit) but RSS grows
> noticeably, which is also unacceptable.
> 
> So what I'm looking for is a way for userspace to tell the kernel
> which parts of a THP are free, so that the kernel can reclaim that
> internal fragmentation when the memory is actually needed.
> 
> But since David says MADV_DONTNEED means zap, I'll try something else.

MADV_NOHUGEPAGE? But that requires a VMA split, which sucks. I had the
idea (from Kiryl IIRC) on my post-LPC list that splitting off these
hints onto a separate tree (freeing us from VMA splitting) could be a
good idea.

Either way, you still pay the system call, which still sucks.

*Something something *transparent* huge pages*
(I didn't have time lately to work on this :/)


-- 
Pedro

