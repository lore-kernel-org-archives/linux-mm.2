Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ECA37606A32E
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 16:51:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JKmEd7uT
Received: by kanga.kvack.org (Postfix)
	id 0EA246B05B6; Fri, 18 Dec 2026 11:51:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 09A366B05B7; Fri, 18 Dec 2026 11:51:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EF43A6B05BA; Fri, 18 Dec 2026 11:51:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 833FF6B05B6
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 11:51:32 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id F3BE78089C
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 16:51:31 +0000 (UTC)
X-FDA: 85557694782.20.90D1C7B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id 4A53520015
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 16:51:30 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JKmEd7uT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797612690;
	b=s2xpshHaehxnDBkYgoSfZ1taln0+GF3ItKl1qf6tFM5fgvp9LpX2b/DasTx4WDQh1yPOV7
	i8jDQuNIxRwtqy0SEu/gkJtwTuwmJ9Z5hkZIm5wXEVX0DOSrwVBz7Eh74HwVrBf0IIWvMe
	9uTWSBLKDQODsLC2rN1gUARcjMFMMDU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797612690;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ROkQVsWNCJDigAScBXB71t/McNOA82GRR5JnLySxWZQ=;
	b=3USB+fA9rUThfmuEBOZDRaUAkSEe+DJs6UCghDLLEbpo89tg3HOy8ERHMv413m90PuecEm
	BxAq1eVd/l0SYF4sl25h2pJlQk8YhI2qFkHhahMWWeNoA+TUvlL51nGg8m5NmX9sxN2InH
	2H5+/HYSCo3678eR1DvzzlgsddzBvyo=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JKmEd7uT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7500F44163;
	Fri, 18 Dec 2026 16:51:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB20E1F000DB;
	Fri, 18 Dec 2026 16:51:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612689;
	bh=ROkQVsWNCJDigAScBXB71t/McNOA82GRR5JnLySxWZQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JKmEd7uTNi5/C53pC8purKoZQ+lOsKXpAl7/ohb0YIR1EvGypJqPBrroH7S3xkSj4
	 jNuBNjcsS5UjbAoYbLgm452T8uwTpeb0mPBwsWfuBuLTD86RgvJifrR7S7q4uMs8ZZ
	 57tRgqiKeYTn9Lh7Gj6XC4z3ecOeBhIRK3P24SfolvG30thGLo+IW63TqqAhGzRBr9
	 mgN52FPtAnH0PjxjGAFk3NdckBtuYCKEv3QpE1PwBXd51/Nk981C1z/xGvCwdB55Xo
	 P3dQClHBmT8R9KSwyZfwR3BTMJR1t7Uw8LVJxi9xf8RSabFMCkPzMBkrnLqvhje/M+
	 4cLpFEgFE/ntQ==
Date: Fri, 18 Dec 2026 17:51:18 +0100
From: Christian Brauner <brauner@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Chris Mason <mason@kernel.org>, ljs@kernel.org, linux-mm@kvack.org, liam@infradead.org, 
	vbabka@kernel.org, rppt@kernel.org, surenb@google.com, mhocko@suse.com, 
	jannh@google.com, pfalcato@suse.de, shakeel.butt@linux.dev, oleg@redhat.com, 
	kees@kernel.org, peterz@infradead.org, mingo@redhat.com, juri.lelli@redhat.com, 
	vincent.guittot@linaro.org, dietmar.eggemann@arm.com, rostedt@goodmis.org, 
	bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, 
	tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, 
	hpa@zytor.com, ning.sun@intel.com, ardb@kernel.org, ilias.apalodimas@linaro.org, 
	tboot-devel@lists.sourceforge.net, linux-efi@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm: make mm_count an atomic_long_t
Message-ID: <20261218-advent-sondieren-pastinaken-c924c296d8e3@brauner>
References: <20261209214808.21440-1-mason@kernel.org>
 <5a40575a-3340-4daf-a711-f702f6e5f8bc@kernel.org>
 <20261210104516.95c9db0b756099b8c0d9dc6a@linux-foundation.org>
 <7b2c23cb-12d3-45ee-8235-81bde37dcdbf@kernel.org>
 <20261217-tannenwald-medium-elegant-b8894a080777@brauner>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261217-tannenwald-medium-elegant-b8894a080777@brauner>
X-Stat-Signature: n9ez1e835ejs7xxbq3pn5wt4c84irgjr
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 4A53520015
X-HE-Tag: 1797612690-376575
X-HE-Meta: U2FsdGVkX1+G9dQBWRl59c7VaFHKyTuhgM6SrwC7XopoAVQQ3rx1S7o1X/PKIrUkOCtfOHeSuT6GKMgXFYgGGZQHLQQqlPRnGWOIjF2GD2yLu3UyknzEFIXxuquqfifP04gYIpAWrmIdIzVVEU2ezagjntenF/lnv0v9cjheaSLQo3sF1tPB78iU2uSu7TcMAtqzrQSG5d6hI97HEmDjj1ehScbgLnnOz++VCbHc883ajL1WWQirBmqVo0TBqRGS3C+9tBgGSaI9HLud2SYtwBKrGh4Z7ePZ2LRlo35Vnd4bZ2oYB1hidiecsX+a9qO2TDPDWt7zUG8hTV3mw/m1QLKQbUjVuBArbBTF1w6iHXQMcuubmeoae3gd/8FrWY+uvQ5z3O9bMRY9SYam1EZpmMj1iCEwmceDZsoe9ga2KMcO500e61BojIzc2ZmLFsv18uqVa8qkn64fj/9TliNc/oxHyUi34/OD4d4xrrD3WImYOXmE8II4rmRIaTvD6f9F6mBqPiZ4ZEpr/XrVsRSHIGhWdPuh5O7Fxg4Y8LYb1ehW9FNjDO939rmgjvD8fl/WlZs/KfxmWe94b3HvwnGzmBkfsVy1Twh04LU3Q2zEOrRTXoZWQHdKQugf6ikSaTTusgfdHtpHjmQahj3O3Bxn71mpWxc4i9ZqPvskLtvaTPkm83Y++kpOnmMWbnds+bZzZsLzbaO22EH0loF7eDqxJyGXRmuTV6alDlkQiWmLn1YBiIzLblog67KbnNowlwzp2p8HR0pCXOgcK5UV9Q4wIYdpCL9Z0SqRYrMRZaFFy3KaSJvllFXIwguO3Vw3mJX9j0TkubZMOHC/Fi5bjPgP3sJWK897qMq3bWPAD6XaAXMfNZb1QWS+DEmPf7NM2a1XEkIPeQPGOoawmossmm3HVsRYnW9uEA/xUTk8XFk90FrDbjAlzJIaIiN4i34NRsIMqQVljP0/MEnEXfIsEfn
 WSkS3SuJ
 BgIpUGIE2Z7xG2LNtBbHsl3amncJ29QIUZBpi/IGNK2KRhGT6zZ3ZgXlnQmqG3khjKip9/NLtUCqlZ73Ga6PPOu1M/Q2YXHuv1VdEWZpGO2fXIMB+lb6i1yUhqrHJfZAWPzCv3puxryZ5SuJi3Qy/9gsN16oKLs/6+MLt6Rn7K6mGkTSNxH/sKHUyFoOenAaYa3Pw0Qw3nYol9apYPwLXDF0ByvQWyYgE6WcRx+mlWJM2nhR55ffT7sBh6PZscTfjVpDzEjWaHL7SlxgZcKjE8e7fQwYMaLWLjqLI2n6AVpBkiubNiP83ScLEJZK7yr+rUh0KVSMFQZ9QSqkAmoIA4zppoAOlcnWJJqlnmXjm7UIikzZFdaACR3nj02o5L23EiR1tAw8yAR+tjh3QfAII6s9LFyCiRYHbnggP5JnMjNrOCJN2s9bBhcfHkY3SQlkU7zAOICqg+fnEOm3U5TiOVR1JycGS0Z6kFmPvL+XNtSOyZ5AZibx378GPPF+rS7DKkjpJexAsuZKQJsvXB+1TMyAhpNA29GvZWbySWdR1kPetON1Nt75OfihLIp1S5AG2UQTqn2f8Rt3HtSVtYrrQF82msAak6kld9xsL
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 07:08:53PM +0100, Christian Brauner wrote:
> > > and if someone is permitted to open that
> > > many files then they can blow up 32-bit counters in vfs (dget(),
> > > mnt_get()).
> > 
> > The dentry's are per file and multiple ones can target the same MM. But yeah,
> > maybe they need similar care? @Christian?
> 
> For dentries we have know about this for a very long time and it was
> never as straightforward as just widening the count because the spinlock
> and the int share one cmpxchg'd u64 and struct dentry is exactly 192 B.
> 
> And you will all notice very very quickly if we just widen that. The
> problem is that our unbounded source used to be trivial due to negative
> dentries. I have patches from Neil in vfs-7.5.lookup which changes the
> rules so the number of children no longer touches the parent's count at
> all - something we've done for mounts years ago.
> 
> Other sources are references per struct file and references due to mount
> copies. Mount copies cost twice as struct file in terms of memory.
> Practically it's limited by RLIMIT_NOFILE, file-max, and nr-open. Even
> with that completely lifted you'd be looking at 1 TB of files to wrap
> it twice that for mounts. So I'm assuming worst case: every unprivileged
> user has no limits whatsoever.
> 
> TL;DR for dentries it's not a convenient "just widen" it but the problem
> is a little less pronounced and we're fixing the one direct source.
> 
> Then:
> 
> (1) mnt->mnt_count (per-cpu, 32-bit sum)
>    Cheapest unprivileged avenue: files open on a mount you own in a
>    userns ~1 TiB and only if all limits are completely lifted
> 
> (2) pipe->files (unsigned int)
>     Cheapest unprivileged way, cost: FIFO opens ~1 TiB and only if all
>     limits are completely lifted 
> 
> (3) inode->i_count (atomic_t)
>     Cheapest unprivileged way, cost: tmpfs hard links in a userns tmpfs
>     ~1 TiB the shared anon inode ~2 TiB
> 
> (4) sb->s_active
>     Cheapest unprivileged way cost: 2–15 TiB
> 
> (5) inode->i_readcount
>     Cheapest unprivileged way, cost: 2^31+1 read-only opens with similar
>     costs as above.
> 
> (6) struct file, cred, pid, namespaces, ucounts, fs_struct, files_struct
>     unaffected
> 
> Easy fixes - even though it's unlikely to be a problem - for the
> non-dentry case: s_active, i_count, pipe->files and the mount counts can
> just widen without incurring cost (at least on 64-bit).
> 
> Now please all go away for Christmas Holidays and leave the LLM
> spectacle alone for a couple of weeks.

I have two different ways of redoing the dentry count that I'm
performance testing. Thanks for the nerd snipe, @David. :P

