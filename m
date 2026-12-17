Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7F6C6606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 07:29:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=xX3ZavOR;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Xr2KXnAS;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=xX3ZavOR;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Xr2KXnAS
Received: by kanga.kvack.org (Postfix)
	id 949A26B05B6; Thu, 17 Dec 2026 02:29:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 920FA6B05B9; Thu, 17 Dec 2026 02:29:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 80F236B05BA; Thu, 17 Dec 2026 02:29:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5AC7F6B05B6
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 02:29:30 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id EEBF580220
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:29:29 +0000 (UTC)
X-FDA: 85552649658.04.D3989D3
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	by imf01.hostedemail.com (Postfix) with ESMTP id E15424000B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:29:27 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=xX3ZavOR;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=Xr2KXnAS;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=xX3ZavOR;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=Xr2KXnAS;
	dmarc=pass (policy=none) header.from=suse.de;
	spf=pass (imf01.hostedemail.com: domain of bdas@suse.de designates 195.135.223.131 as permitted sender) smtp.mailfrom=bdas@suse.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797492568;
	b=1bn4eua0m01LwtHDHyyLiX3zJoMOy6pEYdrB76cjQSFEs2kjVB/lMAviHu350FBdoUgns7
	v/6PanQW01c4GKeWEuehxyjrNJtW3+oGkZ6wS7KY5ogDtPgZJU7KtKrQLvYiZzebIqA4uR
	eBXYWITk/21F5hxeUVOX/TZsySiyhuc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797492568;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=flLTG0LzUnJxhDmzw51VI4VSmI2Urn5sS5GEOeGwv1g=;
	b=nkh7wL3JrWUcTNq4vM8HDzknB50spXzWWN7c9up47ufxpvm24OyP9jrjYAThLk+o3Zb9Xn
	ueSpToHsmriWwY3hQaZu89GWhm5u6+WoQp3iYezr3yAWyA+7LA/IQXWBQgmxeUNCb5T8BR
	oT3sWj8SxHAu1l0VIP9VLSCkwyt2Erk=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=xX3ZavOR;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=Xr2KXnAS;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=xX3ZavOR;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=Xr2KXnAS;
	dmarc=pass (policy=none) header.from=suse.de;
	spf=pass (imf01.hostedemail.com: domain of bdas@suse.de designates 195.135.223.131 as permitted sender) smtp.mailfrom=bdas@suse.de
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 63A4B1F44F;
	Thu, 17 Dec 2026 07:29:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797492566; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=flLTG0LzUnJxhDmzw51VI4VSmI2Urn5sS5GEOeGwv1g=;
	b=xX3ZavOR73br7tLgtEDw70xuLVn+/vfqE28PktEOUCzxpLoUHi/wGx4B9e3sOkY4GLIFWr
	TQSV6jrlQftc144B33foecOJk5ewYvTnGA+eSPGKQHPqwqW/R7IT6htE7ml8wot+0biK/R
	cmwfH2yGdJLuNELfZ3cfQ3JFLTOEobk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797492566;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=flLTG0LzUnJxhDmzw51VI4VSmI2Urn5sS5GEOeGwv1g=;
	b=Xr2KXnASJHtGDsmZgbtldv8u9hgAIzJpJPh/q2KizmsIuDGPLsS00NC+9a2cIQckuSEIce
	5B7lJXOnCz6ewvAw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797492566; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=flLTG0LzUnJxhDmzw51VI4VSmI2Urn5sS5GEOeGwv1g=;
	b=xX3ZavOR73br7tLgtEDw70xuLVn+/vfqE28PktEOUCzxpLoUHi/wGx4B9e3sOkY4GLIFWr
	TQSV6jrlQftc144B33foecOJk5ewYvTnGA+eSPGKQHPqwqW/R7IT6htE7ml8wot+0biK/R
	cmwfH2yGdJLuNELfZ3cfQ3JFLTOEobk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797492566;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=flLTG0LzUnJxhDmzw51VI4VSmI2Urn5sS5GEOeGwv1g=;
	b=Xr2KXnASJHtGDsmZgbtldv8u9hgAIzJpJPh/q2KizmsIuDGPLsS00NC+9a2cIQckuSEIce
	5B7lJXOnCz6ewvAw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id EA0A41348F;
	Thu, 17 Dec 2026 07:29:25 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id R/KfIVWPI2v0XgAAD6G6ig
	(envelope-from <bdas@suse.de>); Thu, 17 Dec 2026 07:29:25 +0000
Date: Thu, 17 Dec 2026 12:59:19 +0530
From: Brahmajit Das <bdas@suse.de>
To: Josef Bacik <josef@bacik.io>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
	syzbot+31ecad7f62245b251cc1@syzkaller.appspotmail.com, Jens Axboe <axboe@kernel.dk>, akpm@linux-foundation.org, 
	david@kernel.org, edumazet@google.com, jannh@google.com, kartikey406@gmail.com, 
	liam@infradead.org, pfalcato@suse.de, shakeel.butt@linux.dev, surenb@google.com, 
	vbabka@kernel.org, linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, nbd@other.debian.org, syzkaller-bugs@googlegroups.com
Subject: Re: [syzbot] [nbd?] possible deadlock in hugetlb_vma_lock_read (3)
Message-ID: <ayOPAJ39rhKzLKoj@suse.de>
References: <6b2160e3.7c4039fe.7e963.0177.GAE@google.com>
 <ayFielH3MWeSmOK1@gremlin>
 <1797350932.b611530326074063@bacik.io>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1797350932.b611530326074063@bacik.io>
X-Spam-Score: -11.80
X-Spam-Level: 
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: wk3y71zfb3h86z36smc6su16ujfzh6cp
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: E15424000B
X-HE-Tag: 1797492567-816575
X-HE-Meta: U2FsdGVkX1/Y0ITFCeifK+HuE/ntFei+1lAVE/hQAeHXSE+1+hstHX1RWfqnPhqbuufJXzFQz/tbxRPlR3lbHf+IEIGPagzXsVqWkYQp2yo3WE34/gKctqsylVyrcN8T0aA269gVaw/2S0Jctfd2uCN9ZqkWqcZ4ABcuSlMWfdhtdcMKiM0P/ljbh655W9N/5hL4uHVytiYXtnGkM6rrC2grD0Oz3tzatR8G8awHUKZTFNZWxhbwwq5yRWPhGzJfl2L2kusE2syTH/6mi4l06d2N/al8YJVWvFMUdOW3QSS8PakYb648QINepI2PPFBITFhcTMVKBvwtleV+2zFtUJlPvsB9YVFLZoXaQpNmJWVSjGnTea9TqKbe9lJcrnSFpM4klZVUf1dyIjH1KuGK2ExkQMFMYXGzmxaCfiXvJHJQSXdhWxcDyfb8MqesZ/GU++pgtgcTyqg5zS2QL6E/EzQRVSlvRgUkjAu8PpONgMDAT8fKCPlrrFQeev8A6xGYl0d9+mYJaHZSB2VXGJS1wKTYwvf/sjj59O0H+lHdxYXGAqmDkx6ugonXUOhLM/Yqj4IY1xlN6OkJfXsvLsRuY1USHctlqPMMCqJcmyz4EidRn2UukeQl/igf17S+yCjFoDYGwvcLidXQd4fF5wTvplIS+sdCWWpkY9aky/1yBaJhruEerryxsE/61hhFFZuM7gSiXwxhWw/MakCMQH6L3yWV9WQaAeD1efXIRReo5F42RWgaX1XTrvnmf8ijo9FV5ti0YubmgiqLXNlCqagWVohojWLNDUFxVn0lhOiP3PT+r/hDnA2G/hmMFUoSYhh5DE1FthoO8RPWFLtxTeFJVIbpKNdEb+Qd7mcXuzweVgZ7vBeUXxVx8k273AsKsri73pAuIfgonf9l2yQwaV+po+CaRmKe/f1/07THjlb9l3mq3y0Fkp/GU3X8+dOr6rery1vnaAiN9QlRadRXF6U
 FRA52+O5
 Ckipc5WMC0xoX8foQb9GqySy2Eu7qWvnnUWrlh3TUZSCZgNzPq9U96d/S+zBsSeIX7oKQ/pZ5s2l4hL9ErQ1SRQYoD1Fnh8uDvQ7vqj6OCEuDLDDg5wNkm2eLOQKOgWNqGhjWuVPkCtqRgSjeDkoxi2+NJw6OuS8fk2RJfViwARyYXYo7Nq10Jt+AhLdPRhBAv31UzdaKiqnc7OTZvOTQeTh3qKO5HiZAYzs8nkTFBu/sdnsILxHh7o+3qIHNysW86YwYfFH6Aa6xShUPkRWXU/H83ya6vGhSHv0+1/5tgo57JLpFb2kkQgw0sC1zJKWErsYvy8Y8+ZjyDzpWi2FAtOUX5WKgMihuEZSeu+XDojOElPQ7iAEapwSjHcL0fK2zCVowk92vDgNQtwOovT7auFumutmjHjoI5KlaSdsBRvaFIsgscInj/m4xVBTQNUwk5OmHeTwW7Qie5w096peDSegVTP0OfXRCRYdSjQ0iZpOl5QVRLcqQesRl3lZjGFYXbA5kim9K1//v9PpXk50RXlt0oD/eMAR+gApVc+LxWBkO0LkFH0V4BbPU3nfoOlWt2/O/Ig7IdabW9pDVj2s9D+AzHh8XM9Lm3Ur3C5Ggfx+/dLjAep7d1bUsA6qgwJnbgkRhEEhtSfWu599buHYHSwjt83S373PFJRIFODSwgCTogJKrYLIxlYZ4XKgZZWO9tWS4RijWMLv6R7TtneEj63vcBQArA+N+trItXwP3E/Ss/qtWJ2GFEpt8TemPNXzlPRxNqeOGssrE5jKPiBG7lJvbBlJCqVlBOMy7
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 15:17:24 -0500, Josef Bacik wrote:
> On Tue, Dec 15, 2026 at 03:55:30PM +0000, Lorenzo Stoakes (ARM) wrote:
> > But it says spurious - 'they share a class because reclassification was
> > skipped. The class name has no -NBD suffix, so nbd_reclassify_socket() bailed
> > out on !sock_allow_reclassification(), i.e. the user-supplied fd was busy at
> > that instant.'
> 
> Yup, that's NBD, sorry about that.  It's the same thing as syzbot's other
> report, and Brahmajit is already fixing it
> 
> https://lore.kernel.org/all/20261214084930.204893-1-listout@listout.xyz/
> 
> #syz dup: possible deadlock in btrfs_search_slot (4)
> 
> Thanks,
> 
> Josef

Hi all, if anyone want to take over please feel free to. I'm clearly not
experienced enough to fix it properly and taking AI is taking far too
long and at the moment generating wrong results.

-- 
Brahmajit Das
SUSE L3

