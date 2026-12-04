Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 73689606A693
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 10:05:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=TjIWbyAm;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Vo8iHm8j;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=TjIWbyAm;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Vo8iHm8j
Received: by kanga.kvack.org (Postfix)
	id 6585E6B00EF; Fri,  4 Dec 2026 05:05:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5E3166B05B1; Fri,  4 Dec 2026 05:05:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 483516B05B2; Fri,  4 Dec 2026 05:05:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 1729F6B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 05:05:57 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 98DF01602E6
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:05:56 +0000 (UTC)
X-FDA: 85505869512.01.7DFB832
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	by imf31.hostedemail.com (Postfix) with ESMTP id 1419920008
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:05:53 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=TjIWbyAm;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=Vo8iHm8j;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=TjIWbyAm;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=Vo8iHm8j;
	dmarc=pass (policy=none) header.from=suse.de;
	spf=pass (imf31.hostedemail.com: domain of pfalcato@suse.de designates 195.135.223.131 as permitted sender) smtp.mailfrom=pfalcato@suse.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796378754;
	b=dcFc8+19qtLijoJL5O6gU2M3e/iXMjR/AmBNX8stzcEAcczqBb629th9hiMZTjl+fWered
	08WXnR0BaJ592W1NZyDH5zoeFyPFjPIQ/+86+VMk3xI4VWvWS29KQIj2HEweSBunKYGKvR
	Gt7Tbs8h4I55a9OhBFHEO9Pk88iMOrc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796378754;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ypv4b3VUG1AJ5rg5zldwgiYw2SOaMYSEDb5CzwAJ+rw=;
	b=2vS2MF/pvrpiJ7od8Y5q0sl00CosBY64IcL94y1y6Nqq3Ml8ro9k5SOoIhcXONIHkwTK4z
	SBlSJSmSIJbgG30ekS9R8QFhOchzM+Z+VmmOjhpCk9Q/ib4xfKJd1l9Ilqbx4xP7V5byNj
	YoMuvLEca+ttScXw5tPA1zwT2mMlA9s=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=TjIWbyAm;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=Vo8iHm8j;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=TjIWbyAm;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=Vo8iHm8j;
	dmarc=pass (policy=none) header.from=suse.de;
	spf=pass (imf31.hostedemail.com: domain of pfalcato@suse.de designates 195.135.223.131 as permitted sender) smtp.mailfrom=pfalcato@suse.de
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 6FBE05D2E9;
	Fri,  4 Dec 2026 10:05:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796378752; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ypv4b3VUG1AJ5rg5zldwgiYw2SOaMYSEDb5CzwAJ+rw=;
	b=TjIWbyAmibe+kytT8g0jp7dssaCGt8UlwqnthcGy+nHtHaqMYLKBix/7MZD0J9EukLSwep
	COQ35RTdEwh80CBKyzLFK26xmQbYyuKfeDJFdB4qZUtxbNnwvE7ohlQN03kX2iglw9jDkN
	ivSpLMJHxWcJ903fWYRvlvXFyiNEgnQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796378752;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ypv4b3VUG1AJ5rg5zldwgiYw2SOaMYSEDb5CzwAJ+rw=;
	b=Vo8iHm8jXDxFTI36jI8gPkJu7mdOwvfbEfmWaHhgXQti1LlJmG69XWP1pNWDXrTqEbwpZQ
	ie/KwiOUH335uzCg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796378752; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ypv4b3VUG1AJ5rg5zldwgiYw2SOaMYSEDb5CzwAJ+rw=;
	b=TjIWbyAmibe+kytT8g0jp7dssaCGt8UlwqnthcGy+nHtHaqMYLKBix/7MZD0J9EukLSwep
	COQ35RTdEwh80CBKyzLFK26xmQbYyuKfeDJFdB4qZUtxbNnwvE7ohlQN03kX2iglw9jDkN
	ivSpLMJHxWcJ903fWYRvlvXFyiNEgnQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796378752;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ypv4b3VUG1AJ5rg5zldwgiYw2SOaMYSEDb5CzwAJ+rw=;
	b=Vo8iHm8jXDxFTI36jI8gPkJu7mdOwvfbEfmWaHhgXQti1LlJmG69XWP1pNWDXrTqEbwpZQ
	ie/KwiOUH335uzCg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id DAB741352B;
	Fri,  4 Dec 2026 10:05:50 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id rO2DKH6QEmsZOwAAD6G6ig
	(envelope-from <pfalcato@suse.de>); Fri, 04 Dec 2026 10:05:50 +0000
Date: Fri, 4 Dec 2026 10:05:49 +0000
From: Pedro Falcato <pfalcato@suse.de>
To: Qu Wenruo <wqu@suse.com>
Cc: Brahmajit Das <listout@listout.xyz>, dsterba@suse.com, 
	linux-btrfs@vger.kernel.org, clm@fb.com, mason@kernel.org, david@kernel.org, jgg@ziepe.ca, 
	jhubbard@nvidia.com, peterx@redhat.com, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, syzkaller-bugs@googlegroups.com, Brahmajit Das <bdas@suse.de>, 
	syzbot+d6f123d4060990f0f3ff@syzkaller.appspotmail.com, willy@infradead.org, jack@suse.cz, hch@lst.de
Subject: Re: [PATCH v2] btrfs: re-attach folio private when a released folio
 gets dirtied
Message-ID: <axKGJtCg4ZrHlqqA@pedro-suse.tail5790ac.ts.net>
References: <20261202041853.4184717-1-listout@listout.xyz>
 <axFtfUuAluTAYLb_@pedro-suse.tail5790ac.ts.net>
 <aadde5b8-a825-4046-99fc-985bb1d76511@suse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <aadde5b8-a825-4046-99fc-985bb1d76511@suse.com>
X-Spam-Level: 
X-Rspamd-Action: no action
X-Spam-Score: -12.01
X-Stat-Signature: nanpocg6edw3r9dgz13x3s4hbw59a1sy
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 1419920008
X-Rspamd-Server: rspam07
X-HE-Tag: 1796378753-196051
X-HE-Meta: U2FsdGVkX1+HXSnwfnfPYmJpQm8q0PnVdubHzuTuvxfga9q1N0HWC6rheT7XT7UmHrT9MxTVsIeQyIjhzXYk9B+vc6uqil0EUw7ObrPfyV/L79GWYWJhUg0QaGMrJPlZvCiHwzU3L51FSopoEHnXh/WaIIunq2JQYHkchsyhP+vPdvmgN8v3WD+EOEKntjG3+w0/LQeCyQqsnQKm/EG85cCmbO646ASislfIfuXeMDlSRE1P0PiiW39D4RqoNgH+E/atxPE/EpzM2nPShQJoD6wAWTYfKtvsSBfgnhIrxvvMlr6ANExqZ5V2vsVWLoxAq7TcXWMSfnCi5ad+rcWPTCWH4tKiVWN+TiAdlKoQQKhEcs90zm/g5nFxMvfoA0EG/S4OXy01UMyUyusl4L/+r2g7sBTQUkDFo784w7i27qtHz8X1da6C4QiYxtbpMDXOYjQEjVbG2oTXJQZl7MH5PPJGEXBDKQixRRy0LVp0LGWJxu2DFSYEEMTdBfaLurTWgmjcUsqs0uGeo5SmbwLRh7zkabb0eXD/dsLt1ygjy2S3gAKMvxuEPJ1DfIM6ndNYxP7qgJdu6qycBbycVpFVAn8Af7SyTD52Zj3fWbt7qdM7XEhZrJmFf2E0HDDzfew92C0U4U7r8Fzv8Ek2WypTUgiHhfJ74Z8y9vqmsQu3GPUHoFsHonr/KaJtb0j+QaevL5M+4x54tYBJmqi6eQEmQDGfuS4rtzPpvA1CMvjjUsmIGpKOLtW11N2avkzF9ubZdpm1rFdgImc++grpPxuQiTGE+NsjWgYQhrEehA/GKYEuL+vhPtghKo8AV8UJV0uJbmP/SUGgpt15W/SjC4F2EA7XiE+2BvFqOCcQTXebqUsP4WTZQz/CUKRjaR7h0EZjfUeAEYCrPJr8ndGEHJF6hXonz/L5py466SmW63IJAfvgf8kyU5dAZEyPDIyBjYc91j9NXFQqrF1FPkT0kSU
 Lhj5t7Z+
 M93KiOGTy3hhuhAw/Rl4IukAj9a+h3nP+jsHekBJKCRQnR9RdxvUavGxq2MlncP4BIk1GfIvKgGc65bdeEoycIyraXsIn9WNdJ1fKvaqm7Mz0G3ptFLoV2atRQw10QMsod4anhzVkeC1+GlK93TFddfQladBKidH8Ar09oYcQ+KjV4NlflwUDuAkkeNIrT94XFsi5RLKaEBB0trBMHbtmh6wp7iTG0qlG1MTBtp4p9gLszquipYBgwXXl6Z3pOLH0DEocceuAYcEmtQyhB+J7cqV4AZsGSV0TFKWXQSnrCe4/70/82rDUyv3khLZv4O5ctHlWTFbgniivGU/Dysbp92Nvx/0SA3VHEo/ANxqnAZQnkY/gPOktq41B+Zj/R2Hzx0270BYO+lHiZE+O96UxNRGOP2d6UeKekfDJWRzpbhUZIbijlf/k6VSI8wR1Uyy6GEFpAxK0dkXjuHK7JGxugOg3PD9mmRsxi4yt32+TH35GgCzuhC5QJBXtnqP4JF5HxDRhPuRLQA+KnqGetmLdbRCD8+P+x9/levIDengsnK65iTJEKpE6YdMaeB9XpNTneldhtNtYFM5julNnLwsDY8xpm/wCKLIIqFvXDFRXxM8RX/tVqIrS8nXYHean8bny0t8i/nDBr0BGK5wNtekI7nnhVjwpWrCzjdEtWCKDTG99XvQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

+CC willy, jack, hch

On Fri, Dec 04, 2026 at 07:13:08AM +1030, Qu Wenruo wrote:
> 
> 
> 在 2026/12/3 23:58, Pedro Falcato 写道:
> [...]
> > > When the read completes, the folio is re-dirtied without notifying the
> > > fs:
> > > 
> > >    bio_release_pages()
> > >      folio_mark_dirty()
> > >        btrfs_data_dirty_folio()
> > >          filemap_dirty_folio()
> > 
> > FWIW, this sounds like a variant of
> > https://lore.kernel.org/linux-mm/20261119-gup-dirty-what-v1-0-236d69f25c24@suse.de/.
> > (which I will respin soon)
> 
> One assumption doesn't meet the current code.
> 
> >  - ->dirty_folio() relies on buffers/IFS/etc being attached to the
> >   folios. It _cannot_ attach them itself, as dirty_folio() cannot
> >   block.
> 
> Iomap is already attaching it:
> 
> iomap_dirty_folio()
>   ifs_alloc(inode, folio, 0);
>     gfp = GFP_NOFS | __GFP_NOFAIL;
>     ifs = kzalloc_flex(..., gfp);
> 
> Either it's already a bug, or we won't hit such folio without private for
> the non-sleeping routes.

This is, strictly speaking, a bug. Per Documentation/filesystems/locking.rst:

locking rules:
	All except dirty_folio and free_folio may block

I think currently, de facto, it's not very likely to be hit[1]. Mostly because,
for writenotify filesystems/VMAs, you'll always trip over ->page_mkwrite()
(marking the folio dirty), and cleaning will always write-protect it before
clearing the dirty flag off the folio.

[1] I _think_ there are ways to hit it, if you go down funky folio_cancel_dirty()
paths.

> 
> > 
> > > 
> > > If the folio is beyond EOF by then, btrfs_data_dirty_folio() does not
> > > touch any btrfs state, and the next writeback calls folio_invalidate()
> > > on a folio without private, triggering the above ASSERT() in the
> > 
> > ? why is writeback calling folio_invalidate()?
> 
> If a folio is beyond EOF, we have no need to write it, thus can go
> invalidating it directly.

Why would you not rely on truncation itself to invalidate it?

> 
> Or is there any better solution from the perspective of MM?

My understanding is that the truncation logic should correctly handle
the semantics you want. 

As for the GUP problem, yes, this is yet another issue. It is known.
->dirty_folio() implementations cannot assume the memory allocation will
succeed. And there's no possible fallback to "failure to dirty a folio".

The real solution (in my series) is to simply not discard this at-will.
invalidate_folio() seems to be yet another variant of this issue.

For what it's worth, I observed a similar issue in mm/truncate code. I don't
know what the correct approach would be. Keep the private around for GUP pins?
Reject the truncate altogether?

(I don't think it's possible to do this last option; keeping the private is
also weird, and I don't see how you can possibly ditch it after the folio is
orphaned)

-- 
Pedro

