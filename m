Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 92E31606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 11:10:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=T4ygAd9r
Received: by kanga.kvack.org (Postfix)
	id 0110C6B05B4; Tue,  1 Dec 2026 06:10:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F04566B05B5; Tue,  1 Dec 2026 06:10:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DCB896B05B6; Tue,  1 Dec 2026 06:10:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 78A376B05B4
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 06:10:36 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 13FAD40E34
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:10:36 +0000 (UTC)
X-FDA: 85495146072.13.D3A3F5C
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	by imf08.hostedemail.com (Postfix) with ESMTP id AED3216000E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:10:33 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=T4ygAd9r;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf08.hostedemail.com: domain of vschneid@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=vschneid@redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796123434;
	b=D7qWSqa3g8/PM/xRNuOvNEMSA6g3HCkWc49HvQR/UnhTv0+BmEr4Dai7H8ds1Kze99UKkm
	c9JTXQzu6Ngmyvw7jcTc9YwVehZKc9MSn+JXyYuotNag0y9cJ7xJQ2eYVqIxvahB2gKDaK
	ao/B9aSmXF7wFve2X9D+d7UPf6eVfwQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796123434;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ntnCXg44XuMkxdJtffOasrgebVQ4oROCGE7gCRIcoB8=;
	b=sEykhaqb+ftWrotoQpcHM5n3KlFdxwxNhM+1Qj7CpiNzvyx69eMsS9UkZDPrwD+1XWlgN/
	ekvxuYwNf44UWjQ7bzPSxpxbsZwYg1OQ7PHbXhRpTRNBwma4KJoYRSeMirQ/i31sGYbk/K
	CU/8203m3oq1W6HDAsd9qqybOUtSnVU=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=T4ygAd9r;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf08.hostedemail.com: domain of vschneid@redhat.com designates 170.10.133.124 as permitted sender) smtp.mailfrom=vschneid@redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796123433;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ntnCXg44XuMkxdJtffOasrgebVQ4oROCGE7gCRIcoB8=;
	b=T4ygAd9rISbzzud2LPvPyLpp/87H2GGpZ4++TfqdFn4ecMZdKmbie5m7lOhrshCM7M5ooc
	UXlJjFBHQTu5TxttlT4ecRJAfWON/2eXdoiM3IHKP4FXQuoiwh1/Tcn81JHkOz//tobFyP
	l5oskP8T70q6cxvotrcbCAZ4K9F8SlM=
X-MC-Rep: binary re single
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-674-H7nEKI1xPqunB5VteCoMag-1; Tue, 1 Dec 2026 11:10:32 +0000
X-MC-Unique: H7nEKI1xPqunB5VteCoMag-1
X-Mimecast-MFC-AGG-ID: H7nEKI1xPqunB5VteCoMag_1796123431
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4a589b28bddso2789708f8f.0
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 03:10:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796123431; x=1796728231;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ntnCXg44XuMkxdJtffOasrgebVQ4oROCGE7gCRIcoB8=;
        b=ALFQtwqQvfLgLfl/z3rYP6Ybz1RCSZrfu5zGvKfcRXJVTDTOm4Xv9T04+EdoqmLq9J
         j8rtL1D24JXOiGOmA81YPr80vIWyA1pn9yhOdMe7Nkmb1ATsyAX5JVLM4ugPRLnlOUMA
         nW/epfq6kbdE/u9qegdoJ4J2NSUAu4ffcBE98+4lk6wBewqYl0B0q3DbVBh2iOzuRTCF
         Z9nvqD3cqcGJAldPDYZx4ZSpuEv5JW+67V3eOt1SgLoK6SrSeFe9MTHvaAi8YHSbB3MT
         Sahr6Q9TVYsYbx+IQERY0wc1GQxGKf4yiOKJt5M6xGBil92wdBHij8QH+ux8XT/laKXJ
         utQg==
X-Forwarded-Encrypted: i=1; AL+hErGSNJ3q7XR4wuwVegnQ6SNve11XYswJ1SFD9NMg/1iQX7RFGwP872Q+ic/T85gvWSMZFUL7+Jul0A==@kvack.org
X-Gm-Message-State: APuU4Z+Rf2xmw6vc4dImXgdvMTekgZS7rubTLpOoBowk4EFsGKkphgMz
	vTXYsosU3ml8etqWdYuDaKirAOGIG9c+XEmVeYeWLBDCUZnhIH4bNcx3qmO47lyWKYm+IjIamXL
	xuVm/AcghrsR0O6gEz/PcTiIc2ODP8N8z0VhJMxiGttC1/6URm8ai
X-Gm-Gg: AZFdTZeM4FuuQKWi3Ic7xPjtTMya9w7AH4wKdKo6GBhgm4mqQv+eIOXU7vCcDS4mxZ/
	EYpJ2DqOnnZDAKc1EEoEgg1PDkyV/tUC2YcsBWIuCycMf7Rjh6afdzwF5ZEg47hEhKMhPYevjJc
	WJ2Yk0AT7S+ybMXAcMtWycr2X8cOiTlVuky6jcZUkxHppi2dnaSypTozVvciFWKlqEWTg8RNCix
	t9zvUG2trFMxOD5QXQEldZ7U9jBJAN58Im7dHxDe7KHqwgJjAVHR3qlvajwzgqlAEFoIv5++TRk
	KQpgYS99D44B67JNbraErT0Sr9nB+QKRRPwqIWpzokJOhwKeRaEvkgK3dtGPfmeNAMMu/j6kxx1
	hmQSdXLO/4d4OF2OzFxKivieZpclkxX+JjMugmR7r1ZO1fdi1h1Z0e9iOWu7Kqt2FJLMUT50B3P
	SaAjYq8FpE28gZgd/0oG50JwsYbvq/ryx9LA==
X-Received: by 2002:a05:6000:2903:b0:4b7:70aa:4553 with SMTP id ffacd0b85a97d-4b770aa4574mr50019570f8f.38.1796123430486;
        Tue, 01 Dec 2026 03:10:30 -0800 (PST)
X-Received: by 2002:a05:6000:2903:b0:4b7:70aa:4553 with SMTP id ffacd0b85a97d-4b770aa4574mr50019443f8f.38.1796123429931;
        Tue, 01 Dec 2026 03:10:29 -0800 (PST)
Received: from vschneid-thinkpadt14sgen2i.remote.csb (213-44-135-146.abo.bbox.fr. [213.44.135.146])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b10b2c9sm72665670f8f.31.2026.12.01.03.10.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:10:29 -0800 (PST)
From: Valentin Schneider <vschneid@redhat.com>
To: Steven Rostedt <rostedt@goodmis.org>, Dave Hansen <dave.hansen@intel.com>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, x86@kernel.org, Thomas
 Gleixner <tglx@linutronix.de>, Ingo Molnar <mingo@redhat.com>, Borislav
 Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, "H.
 Peter Anvin" <hpa@zytor.com>, Andy
 Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Arnaldo Carvalho de Melo <acme@kernel.org>, Josh Poimboeuf
 <jpoimboe@kernel.org>, Paolo Bonzini <pbonzini@redhat.com>, Arnd Bergmann
 <arnd@arndb.de>, Frederic Weisbecker <frederic@kernel.org>, "Paul E.
 McKenney" <paulmck@kernel.org>, Jason Baron <jbaron@akamai.com>, Ard
 Biesheuvel <ardb@kernel.org>, Sami Tolvanen <samitolvanen@google.com>,
 "David S. Miller" <davem@davemloft.net>, Neeraj Upadhyay
 <neeraj.upadhyay@kernel.org>, Joel Fernandes <joelagnelf@nvidia.com>, Josh
 Triplett <josh@joshtriplett.org>, Boqun Feng <boqun.feng@gmail.com>,
 Uladzislau Rezki <urezki@gmail.com>, Mel Gorman <mgorman@suse.de>, Andrew
 Morton <akpm@linux-foundation.org>, Masahiro Yamada <masahiroy@kernel.org>,
 Han Shen <shenhan@google.com>, Rik van Riel <riel@surriel.com>, Jann Horn
 <jannh@google.com>, Dan Carpenter <dan.carpenter@linaro.org>, Oleg
 Nesterov <oleg@redhat.com>, Juri Lelli <juri.lelli@redhat.com>, Clark
 Williams <williams@redhat.com>, Tomas Glozar <tglozar@redhat.com>, Yair
 Podemsky <ypodemsk@redhat.com>, Marcelo Tosatti <mtosatti@redhat.com>,
 Daniel Wagner <dwagner@suse.de>, Petr Tesarik <ptesarik@suse.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>, Dan Beimborn
 <Dan.Beimborn@qube-rt.com>, Pak Hung
 Vincent Chiu <pak-hung.chiu@qube-rt.com>
Subject: Re: [PATCH v10 00/10] x86: Quiesce text_poke() IPIs
In-Reply-To: <20261130152239.154d8f0f@gandalf.local.home>
References: <20261127201221.434876-1-vschneid@redhat.com>
 <bd44c11f-6f2f-4b72-ad3f-a8a9af23c4c2@intel.com>
 <20261130124446.72136a89@gandalf.local.home>
 <75c1f916-5696-4ac2-8c47-5d44fa567e98@intel.com>
 <20261130135027.364e6272@gandalf.local.home>
 <85c2ea19-a274-4a64-b8bb-b30ba3b7ef55@intel.com>
 <20261130141551.48e2a4a2@gandalf.local.home>
 <cb598f55-5140-4ebc-a14c-aedb5a808b15@efficios.com>
 <08791bec-73d8-497b-8bd9-4787d5325421@intel.com>
 <20261130152239.154d8f0f@gandalf.local.home>
Date: Tue, 01 Dec 2026 12:10:26 +0100
Message-ID: <xhsmhh5gxntnh.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 8oPWY-3M-703iQwoHrQ2sLd0SdhT_mjJII5_uaASV5E_1796123431
X-Mimecast-Originator: redhat.com
Content-Type: text/plain
X-Rspam-User:
X-Rspamd-Queue-Id: AED3216000E
X-Stat-Signature: y4pjdf3878u6w4ojgcko3eer7r1ygwjm
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796123433-580737
X-HE-Meta: U2FsdGVkX180jW8ZxYeK1evYnuJVaorWVBbilv/quzUqj/s5/t0sOQ2g9S8Rv4IRcoBk4eQLAOu8tF8BUi93SUIc5nawi1gKhayBiaqG3g22BorZGljj7Oc2FerlvpniHWLrBK98+BIe2or/33CHuGvRCsB+wWxGrjaJ4JFMDk2BSxBzhdnKCq63mBPNTX2ZpQmOAhYTisoxWmqZNS/TAjmJPuTwD49Z4OROFFnBPAXQ9tzbojDf6ARK0/sj5MgMhIqvArb9h3A7dQ5wqiX8+p8IGSrfp3Wvb6tcoTlg53+DR79tlbP0eSnT98J/E+iPxwdDm98ceu0eOrt05UrOBp09eMvJM7qOy5oIhwbtOZqiCIOwrsQGkP+Q/Zj+0++Tv4zDFvzCTvfbW7mcpT9GJoFcyJgTnq3jKgtYtmLLRa9DSOS+sDrvLrg/CyeAlWCjPjGsudUMOl63QmEehQh6jSV8ixDPAPMQ6NCA2gfUehR0JO7gzNv/gCup7r8bc3VQYPpLuIropJZr+KDWh5LmsNfpm38m/WSA0rRN5cRmLT4fFfPKp+JwrFqO9jsZivl75f473oxZ5OFeLfsUUtHfM2WGuQwpO4tJFnOBd7tTTkO4rzXxxOGPSVv8nezzbtItLZPtAOwqh9VBhULZcE0rz51NQKSj82AR25dn5akfBqQ4pxPgiLZgouenlBRl9XWe3b4MtGumZsNTFYMvWuvDB7AwJQM/4V4T/rOQpq8sv+VkfY6BjCWN0gm6zSQRvQlzeKLfdWBrO+R07F/GrnkjA++G36JKJ9D9SULqZaB+U1TopOQmTpGMR0SOU35GtMFsbDhjEtFTI4kHkjGN8wMtn7I3SIn8MPIHj3OeNTiFQjK1dWDAZFjohn4hTQ4+8EXoXpo/RntL1vsoPTbbB9vlcCSq2XorqeaqXp+DpN2VEGzKYsNSSpeuL8euswNtcPWeP1JQ3b7n6H0WJEOpWg1
 zHC31mLa
 oN1809oouFHkrcM9aEnCeabzow3jGPLiPgrp8FQvL/8thsWKiE7AC3nsTUoKC6TDNLFCp3y38TQAUiIg718ubFnG2sHlOxmrTTuougZJaX9o4RqBIbRd1fNXBev//cTBMJQohxNRZpeteK+VKcWkitEFrFo3w+ijrltNinRo4TkKLhiUchugy6MtsubXwKc+6sSKrot3sXO+ge92F+cZog8UYomsg5omV5UC6l//gaS+aktQLFIP8cYJil1mr6Cwa4oxwQ1XYcfVLojcBNH7npUjhD4RMaX1vLpnEvNVE1dt9ibUzi5d1hh0EfUemZCFkzazERKUftW1q2lXl6ouaBWFJvkrdBjwh2QSkzABsXtDjIygDSZORrbJUCcBQY+LQKz+fEk0Dc5LpEUKQNg9A079Y01oURU3yrib5/PWYhloSmoqkGEVd6QTlM0hV7Cp6Uc8p0VXdEsKQvme9U+fWcT5w7w10PEbieVQVtzm129UtdFK/cKZSPAvjRh+v/13Yj+UQfDwwhQ1xcLE2byBX4ESZ/3+B84AfzWx7Y1HdeJH6lpJm5xekBTKbL/8iyYnMJW0ENU32Jl1W+hCZEUd7sH2Nf7TnTkcVkWULYBwtNZjETGU23boFk2s9Z+e0hsNjY2veo0nU8fd6imNwKrdACzSSkAXF7lbfd6CiWkQZsiiD3d5zdLM/bztSHBQbUFn3iwQlpIjrUSvKZK9WE7jSj8Z6Chi6rBka4xrK
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 30/11/26 15:22, Steven Rostedt wrote:
> On Mon, 30 Nov 2026 11:40:40 -0800
> Dave Hansen <dave.hansen@intel.com> wrote:
>
>> On 11/30/26 11:31, Mathieu Desnoyers wrote:
>> > 1- the kernel needs to learn about quiescence of all CPUs (e.g. context
>> >    synchronizing instructions) when it does code patching.  
>> 
>> There was also an attempt to "quiesce" the TLB invalidation IPIs. That
>> one means that the TLB needs to be flushed on the way back in to the
>> kernel as well.
>> 
>> There are a whole lot of moving parts on this one. :)
>
> Yes, and we have an awful hack to get around that one. As vkfree will
> eventually trigger a TLB for all the virtual addresses it needs to clean
> up, and reading the proc file system causes a lot of vmalloc and vkfree's
> to be called, monitoring the proc file system from the house keeping CPUs
> will eventually trigger a TLB shootdown on all CPUS! The nasty hack is to
> delay that until *after* trading hours have finished! :-p
>
> Yes, we really rather have what Valentin is proposing!
>

I'm replying to the tail end of that thread to clear things up somewhat;

The whole x86-specific grubby kernel entry tracking is *not* required for
text_poke() IPI quiescing. Thanks to Josh's objtool patches we can actually
validate which keys get used where, and that means we can shove the
catch-up sequence (serialize()) in C code. For reference this is what I had
for v7, leveraging context_tracking:

  https://lore.kernel.org/lkml/20251114151428.1064524-4-vschneid@redhat.com/

And on the plus side this mostly architecture-agnostic; AFAICT arm64 would
need that too as of at least:

  cfb00a357864 ("arm64: jump_label: Ensure patched jump_labels are visible to all CPUs")


The real problem is those (kernel) TLB flushes. I found no way to
check/validate when/where exactly vmalloc accesses can happen in the kernel
entry, so the only sane approach was to have the catch-up sequence (TLB
flush) happen exactly when any vmalloc becomes possible: at the kPTI CR3
switch.

All of that ugly ASM code is to pretty much reproduce context_tracking but
at CR3-switch level. If we can somehow validate/confirm that we can live
with stale vmalloc entries down to where ct_kernel_enter_state() happens,
then I could have this all be tied back to context_tracking() which was so
much cleaner. Unfortunately from what I understood from Dave regarding what
the CPU is allowed to cache behind our backs, it's really not that
straightforward, nor maybe even possible.


