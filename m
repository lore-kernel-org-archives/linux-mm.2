Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 189AE606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 26 Dec 2026 21:26:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=atomlin.com header.i=@atomlin.com header.a=rsa-sha256 header.s=purelymail1 header.b=gSq+f3vq;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=VV4tALfr
Received: by kanga.kvack.org (Postfix)
	id 78D486B00EF; Sat, 26 Dec 2026 16:26:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 73E646B05B0; Sat, 26 Dec 2026 16:26:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 653BA6B05B2; Sat, 26 Dec 2026 16:26:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 2CD386B00EF
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 16:26:17 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 9751A16037F
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 21:26:11 +0000 (UTC)
X-FDA: 85587417342.06.0ED0B3C
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	by imf22.hostedemail.com (Postfix) with ESMTP id B8E1FC0004
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 21:26:09 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=atomlin.com header.s=purelymail1 header.b=gSq+f3vq;
	dkim=pass header.d=purelymail.com header.s=purelymail1 header.b=VV4tALfr;
	spf=pass (imf22.hostedemail.com: domain of atomlin@atomlin.com designates 34.202.193.197 as permitted sender) smtp.mailfrom=atomlin@atomlin.com;
	dmarc=pass (policy=none) header.from=atomlin.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798320370;
	b=QSJ+1J9kYa5izJZaq1MCCTdKyOUUdfUoMmLd82oDzPB0LhgdWTdOei+3q75Ujkzn0nvG+A
	92hgr3Nwtm0GV9qraYGPGFbHFgWhi59g6JlJ0JGFt5tH10UcMMzbwgSadH1qkmsi+V+AeK
	kqKsEQYz8LIRK5cnh5uxAIkoUvUpzWA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798320370;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1WlKufrmiZoQRqGbcbkkBL0Cc4YPr2kRmAmerFnk1jI=;
	b=J80yLzoiaEwe39YnaRLmu0qCJ3QAlOola02y3f9ELQgYg0k91t/39Ur8VMlNi+9ecBfb6A
	IZmMPZhDqbj0WTdU0W1MkkxDplXXbcOISF6qQvDEQXzN0kaL8WpcHzENKdiXrjZvanqaV2
	KTkMzHO46hxDxKGOY5xusKD+zZVFcgw=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=atomlin.com header.s=purelymail1 header.b=gSq+f3vq;
	dkim=pass header.d=purelymail.com header.s=purelymail1 header.b=VV4tALfr;
	spf=pass (imf22.hostedemail.com: domain of atomlin@atomlin.com designates 34.202.193.197 as permitted sender) smtp.mailfrom=atomlin@atomlin.com;
	dmarc=pass (policy=none) header.from=atomlin.com
DKIM-Signature: a=rsa-sha256; b=gSq+f3vqZdg8OiTd8U0M2DkFDdylZqM5CONCZ7hfLzdJXfSNBhOqLNmwNijPJ3j0Rnd8MW0ne+YVuqcQBoH94/zbYc4OSfyI+nQGphOY2AUZAmRvRE7ES+p37OR1diNKnnQV5SVqzs5S6GV3ozU/J9KjoDxZh34R8sLSsM33XCSoFlFYDeadzM+zA6ucDJo47fBH0kbtRxkSIMoPtuA1B+Txh/q6kR0aMIsx7fNNCPeOLSsXPAaJfQDNnLvmHJMT+1JbBusU7odSzmiMA9laF6UsnNDdoMcMywnuWEJ+b0d7ERVHYkoZEghwHMVEh30q274Kq1qktOTGdN2DAWnEWw==; s=purelymail1; d=atomlin.com; v=1; bh=KLne1+cq7ddI+PKYVethQrRJE9HLhFXjc+uSt20YyVw=; h=Received:Date:From:To:Subject:Message-ID;
DKIM-Signature: a=rsa-sha256; b=VV4tALfrX3LARRYkKybjYjlgNirgEq2OnQfiwVy5FtQxr4j53Ru7V4CIR3D3XuC1xR3ch5LV2WNOyI7mAREqla5s30AkoNGJeAJUxgdg1IRyO03/pPTZ5xlRJQpOUJ+YfTCmJhDUfVfrgdKbMH2s8lMGn9uYKZpanB0gxRg9L6h/EiZHsGeZdC71KhTCZuCH7u8llujg+U8bO8T3pacED8o4LAjECuxkAJxi6mEwX2EEUsSz3lSzyAuvazcqEVEpIwpIRrKrudgwiG9RQVEWDbH8Hj3+TQdXphC9Q/VCGpI6YkZB2yFzeHJ3OnCt8JH2ztYsFcm0mF2dSC+9KOhWoQ==; s=purelymail1; d=purelymail.com; v=1; bh=KLne1+cq7ddI+PKYVethQrRJE9HLhFXjc+uSt20YyVw=; h=Feedback-ID:Received:Date:From:To:Subject:Message-ID;
Feedback-ID: 1802931:67223:null:purelymail
X-Pm-Original-To: linux-mm@kvack.org
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -1536336880;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Sat, 26 Dec 2026 21:24:56 +0000 (UTC)
Date: Sat, 26 Dec 2026 16:24:55 -0500
From: Aaron Tomlin <atomlin@atomlin.com>
To: Petr Mladek <pmladek@suse.com>
Cc: john.ogness@linutronix.de, rostedt@goodmis.org, 
	senozhatsky@chromium.org, mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, 
	vincent.guittot@linaro.org, dietmar.eggemann@arm.com, bsegall@google.com, mgorman@suse.de, 
	vschneid@redhat.com, kprateek.nayak@amd.com, akpm@linux-foundation.org, 
	baoquan.he@linux.dev, rppt@kernel.org, pasha.tatashin@soleen.com, pratyush@kernel.org, 
	ruirui.yang@linux.dev, david@kernel.org, ljs@kernel.org, liam@infradead.org, 
	vbabka@kernel.org, surenb@google.com, mhocko@suse.com, kees@kernel.org, 
	anna-maria@linutronix.de, frederic@kernel.org, tglx@kernel.org, mhiramat@kernel.org, 
	mathieu.desnoyers@efficios.com, brendan.jackman@linux.dev, hannes@cmpxchg.org, ziy@nvidia.com, 
	bigeasy@linutronix.de, clrkwllms@kernel.org, linux-kernel@vger.kernel.org, 
	kexec@lists.infradead.org, linux-mm@kvack.org, linux-trace-kernel@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev
Subject: Re: [RFC PATCH v2 4/5] printk, tracing: Support console flush
 suppression and tail pinning
Message-ID: <svarx5jwxnca52sekdv3ostsocdavilamj24frhpjsgwuije7y@gcavjc6bt6nl>
References: <20261103024453.922373-1-atomlin@atomlin.com>
 <20261103024453.922373-5-atomlin@atomlin.com>
 <avs4igB_mEc9U-Yw@pathway.suse.cz>
 <avtgx3WkeDvn7zoK@pathway.suse.cz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <avtgx3WkeDvn7zoK@pathway.suse.cz>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: B8E1FC0004
X-Rspam-User:
X-Stat-Signature: dsqnzx3mdymmugjn1b1cykmimhh45p9p
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798320369-290271
X-HE-Meta: U2FsdGVkX1+qweZXqg+iFp+3fAcm8nx9tLbc2+eLjlm1knhvXhiNHYvcp4lNy2DNY9i8JookMoSDdnPNYAmgZIA8LGAkq+8iMvjsBQw9RhyDE062hUL8lPLFPpRefkRmAb/bFtwHkywmwGT7UIV3gJryJ4fK2+ts3bfpe5kvfOczLrgcnKcn3paSMprlJlLU/etsyUkj4+Bq8u9y4JoBg2/mn/svIkpKiwXOwjuvSc9/sJzGtGNMAcQLHorDNcxD8t3ifFBEJRoKuoYXotYC9a4VcjYNC0HMTRXwT6QVTFTjS32BTXsFRyifQ3ODofRhe5PHISqdQmkBsgkv1tVxIO4ocspLND+0W9O2XdOF8POKhhWC/ZByFI4uKbUZv9XJHzWfXOacMv/fwHsanfxd3gc3AIjw8dlvI9Cf+5t99Croa+rmR74SMT6J0G8WO6NOUau6shybS+D0D2ksW+EekRMIYsDiujR/u7ytYnZqVQGYNB4+jU/ZyGdrlUs0HyZ5N/JZUA3V2te2BH1O6HyPdKRKz5mMz/vYW3LZ0SJpC3JHLqD1GWiBzIUSbRg8l5LVet2HA/uQ1seHeH82/tXU45BM3hAzV9pUUNMFGpoLbJDo0QFLQTuKNaETJZVcCmg+elTTFR0/6+8/YC/UbbcYWXU9qIIRCQqYV2rr4WxX9udz+1ZH/cOOu1sDlUbnq+hfh17/I8BE6enE5kiz7OTx4B1nIzifwU+UDCnnJV+kBVdPSEL8kBJ9MBY76bxvDXfvIRNajWMR82E6A5h7btikhzNFpPoY7fOcPyar1dbiDWSwJIy5HKTly56V/hJYw1WgJZwSYpltC6gTQXAqfsNpkkxWHkrI9QIKkPHKUYOtRg/xiXC4DIaHKQgenvHyHSAmEqqZ8Hdh8hwqdjGdGnac/u3UilyXPxAIvPjyOcNZUs4XUR0JY31ocCUAKD5lzdLFW8KVe79JZIBQUjYOQmc
 bbfdompe
 4JOdfHSQ3kujCgKBy850h8DdfazYkJ/DxoMLzayxs8vIsAtBcCzQsdcpGwAV6LlojzZxcMJmjHO0ChAk4LqI+Z7ac+csYFFc3TGvxVsdCUgSr364wOS57ISIMth7fMBaJgQaDm3mwOWm/2J4JI+bbu8DZeqzdHOJI13ZBOLMWsXQY/WqxCYSzClQxdQ/mvaeSG0fmJh1mCH+MJgffDqlXWocvgJ/0PAnxOvjdX8mlbdnrBcZW4DLajjZMFRcgCgkbpmtnO2VLw+vgu3jsDDl/IDA8JgkaYgHKXKOaEh93FRCNzfoqaCVA2LEIlqmj+PjnGIW6tclpYv2FvEGcHfVwvmlxIyPlamXBoSykNv4qMpcXUwlnf70wmkqyhTbUGBz3btatWiQpv8URQdg17+KdQrO6QlUP6OqjReyIU4KmXjbuch7rBJDx9loZHU4CqNHYodE+zDlq/5GHOi7TLP62/unu472aMkZFUJnYcc9r4lXTR5QYq5/ZalEx8DsygGkqygPMbV2vyti4tBsqDX9KMT+9A9FO+2UVLiBPnpAyiQdwJUoOvBfQet9Vp8ODtZ4XPr9VYftKqrnLn0Whp9K8TCmoyBV3HlSoN96r+DyqzC3IolCGN1hS70o95K69kbUESRPW5s0ySffICHFB9L5nbPfWxpgru5qa3UXqd4H69sd4XVE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 16, 2026 at 09:00:07PM +0100, Petr Mladek wrote:
> On Mon 2026-11-16 18:08:31, Petr Mladek wrote:
> > On Mon 2026-11-02 21:44:52, Aaron Tomlin wrote:
> > >     2.  Ring buffer tail pinning
> > > 
> > >         Provide printk_mark_panic_start(), printk_clear_panic_start(),
> > >         printk_freeze_tail(bool), and printk_is_tail_full(). Recording
> > >         the next reserved sequence number at the start of a crash (or
> > >         clamping to prb_first_valid_seq(prb) if the crash output itself
> > >         already wrapped the buffer) allows data_make_reusable() and
> > >         desc_push_tail() to continue recycling older pre-crash records
> > >         while refusing to advance the tail past the pinned crash
> > >         sequence number. Once the watermark is reached, prb_reserve(),
> > >         prb_reserve_in_last(), and ftrace_dump_one() finalize the last
> > >         record and stop reserving descriptors or consuming trace entries
> > >         so the primary crash context and remaining trace buffer remain
> > >         intact.
> > > 
> > > --- a/kernel/printk/printk_ringbuffer.c
> > > +++ b/kernel/printk/printk_ringbuffer.c
> > > @@ -377,6 +377,90 @@ static struct prb_data_block *to_block(struct prb_data_ring *data_ring,
> > >  	return (void *)&data_ring->data[DATA_INDEX(data_ring, begin_lpos)];
> > >  }
> > >  
> > > +static atomic64_t printk_panic_seq = ATOMIC64_INIT(U64_MAX);
> > > +static bool printk_tail_frozen;
> > > +static bool printk_tail_full;
> > > +
> > > +/**
> > > + * printk_mark_panic_start - record the ring buffer sequence at crash start
> > > + *
> > > + * Pin the next reserved sequence number at the beginning of a top-level Oops,
> > > + * fatal warning, or panic so subsequent tail freezing can recycle older
> > > + * pre-crash records without overwriting the primary crash output.
> > >
> > > + * Context: Any context.
> > > + * Return: true if this call newly pinned the crash start sequence from
> > > + *         U64_MAX, false if a crash start sequence was already active.
> > > + */
> > > +bool printk_mark_panic_start(void)
> > > +{
> > > +	s64 panic_seq = atomic64_read(&printk_panic_seq);
> > > +	u64 first_seq, next_seq;
> > > +	bool pinned;
> > > +
> > > +	do {
> > > +		first_seq = prb_first_valid_seq(prb);
> > > +		if ((u64)panic_seq == U64_MAX) {
> > > +			next_seq = prb_next_reserve_seq(prb);
> > > +			pinned = true;
> > > +		} else if ((u64)panic_seq < first_seq) {
> > > +			next_seq = first_seq;
> > > +			pinned = false;
> > 
> > What scenario does this handle, please?
> > Why do we need to move the "pin" when there are concurrent callers?
> > What happens when the original caller clears the pin and
> > the other racy caller continues with panic()?
> > 
> > > +		} else {
> > > +			return false;
> > > +		}
> > 
> > 
> > 
> > 
> > > +	} while (!atomic64_try_cmpxchg(&printk_panic_seq, &panic_seq, next_seq));
> > 
> > Are the atomic64 operations safe in NMI? I would expect that they use
> > some locking.
> 
> To make it clear. I think that it is not safe on 32-bit system.
> This is why we used 32-bit lpos values internally in the ring buffer.
> Also we use struct latched_seq for "clear_seq" in the printk code.
> 
> > I am afraid that we might need another approach.
> > 
> > IMHO, it would be much easier when the caller knows whether it will
> > panic() or not. And the panicing caller would just freeze buffer so
> > that the next_seq will always stay there.
> 
> I know that your proposed design make the new API easier for use.
> You just remember next_seq at the beginning of a potential panic()
> message. And you freeze the buffer when you realized that it really
> ended in panic(), ...
> 
> But the proposed changes in the printk_ringbuffer code look complicated.
> They are not easy to review, definitely.
> 
> I feel that there must be an easier solution. For example,
> desc_push_tail() reads the state of the tail_id descriptor
> including the @seq number. It should be enough to compare it
> with the pinned sequence number and return failure when
> it is greater or equal.
> 
> One more variable might be set when the pinned sequence is reached.
> And prb_reserve() might then always fail at the very beginning
> when we could not make any more space reusable.
> 
> I am not sure why you touched so many other locations. I guess that
> you wanted to allow saving short strings when they would fit
> into the remaining free space. But I think that it is not worth
> the complexity. This feature should be used with a big log buffer
> so using few more bytes is negligible. And it might even be misleading
> when we store some random short string later.

Hi Petr,

Apologies for the late response.

Yes, I agree. This approach is racy, and the ring buffer changes are more
complex than needed.

To simplify both sides:

    - Drop printk_mark_panic_start(), printk_clear_panic_start(), and all
      per-task Oops/WARN tracking. Instead, have printk_freeze_tail(true)
      walk back from head_id to pin a trailing window of the existing ring
      buffer (e.g. up to 1/4 of DATA_SIZE and DESCS_COUNT). Because this
      only runs once on the panicking CPU, there are no concurrent writers,
      and storing the pinned sequence in an atomic_long_t via
      __u64seq_to_ulseq() keeps it NMI-safe on 32-bit. Freezing at next_seq
      would still let sys_info() overwrite an Oops or watchdog report
      printed just before panic/crash_kexec, whereas a trailing window
      preserves both the primary crash context and recent pre-crash logs
      while leaving 3/4 of the buffer for sys_info()

    - Drop the partial tail_lpos advance in data_push_tail() and the
      pre-check in prb_reserve(), and fail fast at the top of prb_reserve()
      and prb_reserve_in_last() once the full flag is set. One detail:
      because text_data_ring usually wraps before desc_ring (whenever
      average messages exceed 32 bytes), we still need the same seq >=
      pinned_seq check in both desc_push_tail() and data_make_reusable()

Does the above seem reasonable?

Kind regards,
-- 
Aaron Tomlin

