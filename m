Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 04364606A32D
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 13:38:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=YVmGBu5g;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=I36dtSUB;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=MmNRva28;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=MbgcbPwa
Received: by kanga.kvack.org (Postfix)
	id 26EEA6B05B4; Mon, 30 Nov 2026 08:38:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 21F9D6B05B5; Mon, 30 Nov 2026 08:38:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 10F6C6B05B6; Mon, 30 Nov 2026 08:38:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id DDF316B05B4
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 08:38:14 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 7EBCC1A09AD
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:38:14 +0000 (UTC)
X-FDA: 85491889308.02.B248F10
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	by imf30.hostedemail.com (Postfix) with ESMTP id 65C7780012
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:38:12 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=YVmGBu5g;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=I36dtSUB;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=MmNRva28;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=MbgcbPwa;
	dmarc=pass (policy=none) header.from=suse.de;
	spf=pass (imf30.hostedemail.com: domain of pfalcato@suse.de designates 195.135.223.131 as permitted sender) smtp.mailfrom=pfalcato@suse.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796045892;
	b=PtfNiluWi1Z4vofvrXpx7YAqeatUO+RR98bNxYlJtPxjw1xwioGbbuzRmDg7L+yJJr+5ik
	mCAxgdRHOL0hN+YvO+JccNksCWlrIkNvhFJcN2GR6ctL0Ygbe0MqloAsn3KL8odJRX2CV2
	rsSysB1nnretzV9e+dmZXCxg/lPZit4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796045892;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0ZInLICfR01KIowH/jhQw6NSiXszZWEAbBfzwcgdFHU=;
	b=3ZbQ0lyHDy0S3OtNc0v3bCidq4JEmI0agLENJCuBH7DAdsHHU4MxlVN/Nh1mqLziv/aLqc
	6+S1Wc0HFxODVnfnO/xqNC6a0Rg9lxndM3qKHqsjxElO196BOUa4geS2j8SFWWwiD6IJ+M
	RnHPHsyZbBQKhzsQ8RBromgYU6y8C+w=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=YVmGBu5g;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=I36dtSUB;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=MmNRva28;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=MbgcbPwa;
	dmarc=pass (policy=none) header.from=suse.de;
	spf=pass (imf30.hostedemail.com: domain of pfalcato@suse.de designates 195.135.223.131 as permitted sender) smtp.mailfrom=pfalcato@suse.de
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id D67121F458;
	Mon, 30 Nov 2026 13:38:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796045891; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=0ZInLICfR01KIowH/jhQw6NSiXszZWEAbBfzwcgdFHU=;
	b=YVmGBu5g0apXe942sWHtRhQfOf0T4F6Zp4bVfJARP3vrTcUfo8CIeNLnTc0du/3mkMp9JF
	uZ64O5xtQoayTajCWM+njNWswAjLt2vqxOs6e19zWmBtCiTaJcvb7fwDkJerCZ8p+aBWnu
	B+6b14nLhCOaMXmHyoqZpp+L9JDRYM4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796045891;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=0ZInLICfR01KIowH/jhQw6NSiXszZWEAbBfzwcgdFHU=;
	b=I36dtSUBVm3eV0WmQj0mDhlFUbc8Rr0bmgqoL6R74KovAXISfxdsKq+yLuiyC6+eT/J3k5
	VSJkpqDM8nK9IBCQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796045889; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=0ZInLICfR01KIowH/jhQw6NSiXszZWEAbBfzwcgdFHU=;
	b=MmNRva28Ndcr6lv1QV5w6ZYGeW0CaF2D+01dAJe9R0VIFPoKNfoKSsxE6NBdTu8HQTcuSB
	T1vAux+cC2gOwRALcP1xBJZZTgne/yy0BoozAQtZI0bvCPuKgk0ntY7W9bNlPHh2XTTIU6
	xYcfEnR7/FgGu6u58CHmkV7nfm0fy/I=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796045889;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=0ZInLICfR01KIowH/jhQw6NSiXszZWEAbBfzwcgdFHU=;
	b=MbgcbPwafvX7vKKKSL1zvXHLAYGBKuEooQIf+lpHhsAjN4Bt+uJGepNYmN/zz33ldMtT8O
	KachHxy0AeFWK6Dw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 6FAB813408;
	Mon, 30 Nov 2026 13:38:09 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id +p2RD0F8DWtmXAAAD6G6ig
	(envelope-from <pfalcato@suse.de>); Mon, 30 Nov 2026 13:38:09 +0000
Date: Mon, 30 Nov 2026 13:38:07 +0000
From: Pedro Falcato <pfalcato@suse.de>
To: stable@vger.kernel.org
Cc: david@kernel.org, linux-mm@kvack.org
Subject: Re: [PATCH 6.12.y 0/6] Backport of "mm: limit pagecache folio
 refcount"
Message-ID: <aw170CVKtyqrh2Rz@pedro-suse.tail5790ac.ts.net>
References: <20261130132456.391567-1-pfalcato@suse.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130132456.391567-1-pfalcato@suse.de>
X-Rspamd-Action: no action
X-Spam-Score: -13.51
X-Spam-Level: 
X-Rspamd-Queue-Id: 65C7780012
X-Stat-Signature: n7igmexr8g57a1y4a9uxgoumo5ykti3b
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam07
X-HE-Tag: 1796045892-81790
X-HE-Meta: U2FsdGVkX1+hSrF6fmZ59WX/rSkHtRfOS63aay0tyBBsudlJo4E2wFO9YYfXHRV5my3zsgJsvM1I1wvANeNryp3B96IokXmpOhyQFQ0RctJ1PpLWy/aTREGRvgA5B/zvHc8IozkmMo+TF8VvC7Nyv/vJllwvnlwMw1gc1GksGTfDrZ1CGOiVAdDIwRMPkVHMJLwX3S2bJwIgTFtPF9TYYmmRKYLXLN64RK3cQo0Lnp4En8dXQYPVw/p0x06FCyLVwfNEyPruHQNXs8Z+hsfzgC3foac/IbhDfjzxRPa3D/09nilnlaIvpUO+TGy8CHNVvt4mL7Xe3QJW1/lGKIVN9lbrEvWyolFX3/tEYRf8bl0oxNLfsaj/LQZCj8axCnWjCpf7kp8wIADXqobvHGt6EzbsNqNSHIIvwkfxIzvDBMEqyLZ7CiOoozNOT9WbEVMLwHt+iX2TaS67bxYx95jR/zpJlUguGlVbKS3lqyjlN8Dl9WQI1lJ8leTqFVDg2+EcIUrLmFJ1YZKMi8exrdlmNhV6orlib0HlZrvPVqosqgqgljzTz9Xuevvefm6jllO9zVOBC/t1SqY+CMZyvs9t657EL1tIDBoHvW1N0q+tBFmeuXxl3qn5cPBvhkrQQ1bsBntCIRPrYZnud+PWS5PE3PinSf0YTuBAftbKbtvW7D2ldlXxOuR7HW7lKzZGe5Nj8EP4z15D/6XfCfMo1P11lIPuO9oNKdt6YYgWU/v8txkXIWiuGU/uz1MLVV67LLl08BTPJBiEgD1ObkWujWXXXf8IQ1hghbiPj6W3OP3h6MKWrX6764R+nF8YOehW38S3TYhiU33v8pAT8BJndOGdH4DxBL5X5CTS4KH0IMPt4UVnTEPNuzNNf2B4TLfNYWcNJWXRDAHrdyawRmLqwXXp/X7o+h8OognAdPeX6033w4ZMpu4N799QJ+bifbYoRVRi4vzElDP/t0Bay2pnw+s
 COOS3aB4
 fxlEmRRtV0xFS+t7+mynL3Bl50Fg3MoYaDowJ5C9cqFGBS2AbeEXR7m0HnCUjprz5VqLhSu/OWk0GevQzz6wQnDXwJD/ZDIT+RO+x8aydm1PSXNzQw3+jtYMkHMp62+LhBHTOHWdEEaLLuaKsUlyZm/65GudwsiGsrfWAA3Lu0MfPS+2lLy/jVpwAXG9qwq7x2BEfMLXksl+iG54hfF+LDq0Pg6bTw+jObM/9MHfzOIRCdBfB/ERhVccmVT9mOOEnpcd35ztu6559UtMqojit46iwnUXMo8eJ6YWNG5yOJTJ6HZzt8oXmdInJMLVhExhFJH9dmxh8q8DRliXAhz6yEMsEp2/GpN1doLxQnQ/3znDtV6c2tOZLzmq6Wn17VGWO+ElAhxwE4E4NpprAv3/cwULztWdpaLJ5EJ4q9dOZzhK1pJMNi/TUW5uTBrPBC2zA4cMWKeaBL06M8abtOy3RMtYTifojLlJPRB7opoFKZA/HS2ySLZHlQrE+5g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

+CC linux-mm

Of course I had to mess up when playing with send-email CC supression :)
Please see https://lore.kernel.org/stable/20261130132456.391567-1-pfalcato@suse.de/
for the full backports.

On Mon, Nov 30, 2026 at 01:24:50PM +0000, Pedro Falcato wrote:
> Hi,
> 
> here's the backport of the "mm: limit pagecache folio refcount" (or part of
> it) to v6.18. This wasn't particularly trivial, all patches Kind Of Apply,
> except where they don't.
> 
> This includes two patches which are dependencies (not present in the v6.18
> series).
> 
> Also note that this doesn't include the iommufd patch, as it blamed commit
> was only introduced in 6.13.
> 
> These backports do not include the net fixes, which haven't hit
> mainline yet.
> 
> I'm probably stopping here. I tried on our (downstream) 6.4 kernel and
> nothing applies. I fully expect it to not apply on 6.6 LTS, and other
> vintage kernels.
> 
> Anyway, please consider for stable.
> 
> To: stable@vger.kernel.org
> Cc: linux-mm@kvack.org
> Cc: "David Hildenbrand (Arm)" <david@kernel.org>
> 
> David Hildenbrand (Arm) (4):
>   mm: limit pagecache folio refcount when mapping pages
>   mm: limit pagecache folio refcount when splicing into pipes
>   mm/mmu_gather: flush pending references early before the folio limit
>   mm/gup: limit pagecache folio refcount when grabbing references
> 
> Matthew Wilcox (Oracle) (1):
>   filemap: Add folio_next_pos()
> 
> Max Kellermann (1):
>   mm: constify pagemap related test/getter functions
> 
>  fs/fuse/dev.c             |  5 ++-
>  fs/ocfs2/alloc.c          |  2 +-
>  include/asm-generic/tlb.h |  6 +--
>  include/linux/mm.h        | 89 +++++++++++++++++++++++++++++++++------
>  include/linux/pagemap.h   | 66 +++++++++++++++++------------
>  mm/filemap.c              | 29 ++++++++-----
>  mm/gup.c                  | 32 +++++++++-----
>  mm/huge_memory.c          | 10 +++++
>  mm/internal.h             |  4 +-
>  mm/memory.c               | 39 ++++++++++++++---
>  mm/migrate.c              | 11 +++++
>  mm/mmu_gather.c           | 10 +++--
>  mm/shmem.c                |  7 ++-
>  mm/userfaultfd.c          |  4 ++
>  mm/util.c                 | 26 ++++++++++++
>  15 files changed, 259 insertions(+), 81 deletions(-)
> 
> -- 
> 2.56.0
> 

-- 
Pedro

