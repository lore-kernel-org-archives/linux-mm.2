Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BDE57606A32D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 09:55:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=xksm7Fur;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=pIrVqr5D;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=xksm7Fur;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=pIrVqr5D
Received: by kanga.kvack.org (Postfix)
	id AFE786B00EF; Tue, 15 Dec 2026 04:55:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AB06D6B05B1; Tue, 15 Dec 2026 04:55:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 99EFF6B05B3; Tue, 15 Dec 2026 04:55:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 28B1D6B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 04:55:19 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id AFD778064A
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 09:55:18 +0000 (UTC)
X-FDA: 85545759516.27.15A5EE9
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	by imf29.hostedemail.com (Postfix) with ESMTP id A4EBB120013
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 09:55:16 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=xksm7Fur;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=pIrVqr5D;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=xksm7Fur;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=pIrVqr5D;
	dmarc=pass (policy=none) header.from=suse.de;
	spf=pass (imf29.hostedemail.com: domain of pfalcato@suse.de designates 195.135.223.131 as permitted sender) smtp.mailfrom=pfalcato@suse.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797328516;
	b=HtlmBmpgqgeXP0GukRL2iMzXtZXnxTGdxZZhUvhtL06YH4QfBOtptupOtwBRM9EBShfJ2Y
	i9PvWPhRGZaWSWR/CQBuzeEzpvYrxNgtVeJQHgE7N9qIy5Ca/p8enazChUVBNdP0xHKias
	2yqsqrGB9UmdHy70VcHDVL/n+HypdCM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797328516;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ALGHt4ITRXY/R8lIDMhOb2/2yI0RnWg+oJQ0oVs/0Wg=;
	b=jfm/SmqLKNDnXmbLIC8WrUYSWkhkesTwEWSLmMUQ8IwxB0iDVqNvT9jS5EI+hvPtOUCdtA
	s3sx4pE1owHsO6m5kmwvpJ/PZlEGPCTDAFUMtC0tJBhYyD/Ke8u2oQs1d4r6NZ7WaxDMzt
	W7j9p/hiiKQlMXF/KQQYSzeKoPIv2FQ=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=xksm7Fur;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=pIrVqr5D;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=xksm7Fur;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=pIrVqr5D;
	dmarc=pass (policy=none) header.from=suse.de;
	spf=pass (imf29.hostedemail.com: domain of pfalcato@suse.de designates 195.135.223.131 as permitted sender) smtp.mailfrom=pfalcato@suse.de
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 34E671F799;
	Tue, 15 Dec 2026 09:55:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797328515; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ALGHt4ITRXY/R8lIDMhOb2/2yI0RnWg+oJQ0oVs/0Wg=;
	b=xksm7FurW7NTJwUGBer9UzN62OGOjZFlNu58bNv8U3InrbYr2S+3w8A5uwMiPH5bVNfCms
	H0LGM42djMaFrtg/EKT7ZmYgwMybgHwEKD59+doXUWNbW4u49aluZPGJJFg4UPerB/M/zC
	94gry+Sv6S8w/IYHWRssR/31NkGmS2I=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797328515;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ALGHt4ITRXY/R8lIDMhOb2/2yI0RnWg+oJQ0oVs/0Wg=;
	b=pIrVqr5DjSt8EM8mJfh2tN2gftlW074J/xXIvmp97k2z+3TakfNZc/d2zeosgOy1QqqI6F
	T4+An4CQ1snp+YBQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797328515; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ALGHt4ITRXY/R8lIDMhOb2/2yI0RnWg+oJQ0oVs/0Wg=;
	b=xksm7FurW7NTJwUGBer9UzN62OGOjZFlNu58bNv8U3InrbYr2S+3w8A5uwMiPH5bVNfCms
	H0LGM42djMaFrtg/EKT7ZmYgwMybgHwEKD59+doXUWNbW4u49aluZPGJJFg4UPerB/M/zC
	94gry+Sv6S8w/IYHWRssR/31NkGmS2I=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797328515;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ALGHt4ITRXY/R8lIDMhOb2/2yI0RnWg+oJQ0oVs/0Wg=;
	b=pIrVqr5DjSt8EM8mJfh2tN2gftlW074J/xXIvmp97k2z+3TakfNZc/d2zeosgOy1QqqI6F
	T4+An4CQ1snp+YBQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 1B3F813408;
	Tue, 15 Dec 2026 09:55:13 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id OcEDAIEOIWsRQAAAD6G6ig
	(envelope-from <pfalcato@suse.de>); Tue, 15 Dec 2026 09:55:13 +0000
Date: Tue, 15 Dec 2026 09:55:11 +0000
From: Pedro Falcato <pfalcato@suse.de>
To: Kees Cook <kees@kernel.org>
Cc: Chris Mason <mason@kernel.org>, akpm@linux-foundation.org, 
	david@kernel.org, ljs@kernel.org, linux-mm@kvack.org, liam@infradead.org, 
	vbabka@kernel.org, rppt@kernel.org, surenb@google.com, mhocko@suse.com, 
	jannh@google.com, shakeel.butt@linux.dev, oleg@redhat.com, peterz@infradead.org, 
	mingo@redhat.com, juri.lelli@redhat.com, vincent.guittot@linaro.org, 
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, 
	vschneid@redhat.com, kprateek.nayak@amd.com, tglx@kernel.org, bp@alien8.de, 
	dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com, ning.sun@intel.com, 
	ardb@kernel.org, ilias.apalodimas@linaro.org, tboot-devel@lists.sourceforge.net, 
	linux-efi@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm: make mm_count an atomic_long_t
Message-ID: <ayEOMdGBVMyJO97P@pedro-suse.tail5790ac.ts.net>
References: <20261209214808.21440-1-mason@kernel.org>
 <202612142045.45B97A1B0@keescook>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <202612142045.45B97A1B0@keescook>
X-Rspamd-Action: no action
X-Spam-Level: 
X-Spam-Score: -13.51
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: A4EBB120013
X-Stat-Signature: k4k3yqc8551qq6efi7mfndb48bcmcgoc
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797328516-302053
X-HE-Meta: U2FsdGVkX1/Rqhkosvl+5bJAxRjxBHNZ0Sgd+4KCsULomxFVHWIhY+urx1LahHis5kIt00d6FbiHGR2G4Rwxf4TnJO05IsI2/WlgM8TvdpUp1r6Bl3pfqQao2pV9/+zdBr7Os5df43cOUrRWcseWlubPbFIr30Sqnpux2hxdGt+zsJ19N4ETMOlIpXprapzSjaok8oX7W+fAh3TDspLvcnq3XWRk9mZcHE1UPP1LUB1odFSQZCYNyo/JOqTGuNQOlIHgLaM78vYRpxwhXdFg9FCWlJDfjtVWpA7oBBLueZAHFqAVGGm9cJYANT1NeXvDgaJ9pPIOq+ctA37KliMtFIN7IuJkMhtespGHDV4VWlEkgP8wvhvFoZgAFZGG/PMhoJqhG6VEH/w6LwMcZaKtPZ8cJWEH5yKyJlJc9Sp6Jo3wBU7M2MeIvKMZBf2lwRqeuVMJdvEA+u9pF162Qg4U/r5QiVtduR76Vx6m797mtua7uCaLosGh0t4GQR3PMa02AeSnIV+y6u2gCbP1e74PeDx9V9Z/3r/kPHsdnsuODM1/s8va+W2HzIqxCuRfpmAyzGqzCz0WJINsT/ulqHsyloTyKEvLKkJwtHNoMKzYK/KCh1qVk7qyOlyjjuYhlTu7v71k5xMPk4BQ+T1fjFibXkt0Ao12ZEzt4ptqdlb7V8XkbtxkCbKg0qzWvkA3K5E95HdHeJPRVjJaoI1E0WoTf4nmnlsge1yL0yyaUT8TAjvhOW10J8LU1d1zEaO8aVNnTQMqHp8iLwTXEx+c5tO2hB41Jw/qQdPUkDIOZs7/4bjE6e5EGbZ9+I+24tQCvexWr6CtC8HH1A+fpPv3wGpJaFr/GqN2z+RSx41lYnME6Km399aKiTFCDG1K0ZpikL7VNuUr6voEiCpZhtmMWwefPovVBdx5M0SetFQgg5SxTYi+/Vqu8ncbNCCspR2CB8AgKtG8dceTh17MbXSUeAr
 eBSSv+YM
 0vUBKi6zf9PLWSBK0MxeXnbTLrsK5P7kyevNLVYwpv00sXVUnGOaOAE2zimSTEQSLNgpOKEZVqq4tGgDCMmKl5nz++l5MSpPh1oJVFNPZMWM1mktZfOAkfiCgcckJNPAUnod8HfTLvKZ0wX6es2LKE/qsQ7FEbcAe8YSoxgRHt1tQY/buoa7upQ5MCX46ZCpN4A5Ngj3VfBE809sY6/uB+kA83FAqsii0y96rrj4ZQ1xWtJbRmetGhiam/JtOPCm5mUjHf51RCzkeIE6/TuIC7530JoeLVGJ0LOQIDO4kH9R5Uq/Vc8NHTGTT0DloqS5YrproWK6qvD6IiVqAkxZgpmMh1l/uPpEV9PfdIHjkgYan+qfkbO3loCoDgtQxvQQbLYoPxa63rXFlEi1O67dVDWDfsKEweVbCnXkHGF/PYzdG2ivt9a+F7BMHQIJdXI1z4hJePDEENdOyIEFd9ntrLpWajg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 08:46:51PM -0800, Kees Cook wrote:
> On Wed, Dec 09, 2026 at 05:00:14PM -0500, Chris Mason wrote:
> > Once an mm_struct has more than 2^32 references, mmdrop() frees it
> > while it's still in use.
> > 
> > mm_count is a 32-bit atomic_t that mmgrab() doesn't check for overflow.
> > Files like /proc/<pid>/mem hold a reference to the mm while open:
> > 
> >     open 2^32 such files
> >       proc_mem_open()
> >         mmgrab()               /* mm_count wraps back to 1 */
> >     close one of them
> >       mem_release()
> >         mmdrop()               /* mm_count drops to 0 */
> >           __mmdrop()           /* frees the mm while it's in use */
> > 
> > The fix used here is to widen mm_count to 64 bits on 64-bit kernels.
> 
> If we gain another such 64-bit user, perhaps we need refcount_long_t?

At what point do we just saturate refcounts? refcount_t should already handle
this correctly, and take it from a UAF to just a simple DoS by memory
exhaustion (eventually).

-- 
Pedro

