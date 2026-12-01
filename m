Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0BDDC606A683
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 11:13:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ebiLYnOc
Received: by kanga.kvack.org (Postfix)
	id CE94D6B05B5; Tue,  1 Dec 2026 06:13:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CC0FF6B05B6; Tue,  1 Dec 2026 06:13:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BD6826B05B7; Tue,  1 Dec 2026 06:13:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 972326B05B5
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 06:13:43 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id AA12580DF6
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:13:41 +0000 (UTC)
X-FDA: 85495153842.24.D31A5CB
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by imf15.hostedemail.com (Postfix) with ESMTP id 5A684A000C
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:13:39 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=ebiLYnOc;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf15.hostedemail.com: domain of vschneid@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=vschneid@redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796123619;
	b=jnfpmyx/QjsGzV1efI34kiY34y1aamY1YrUzvo0d7HGqr7Wyla1yli8FottG2k1i9MuAYp
	KnO+wAeqqlqrxTPGczy+hDYisxL0rg5+R+YoFbG0zfXsF1U+26VZG4KLRqBg0aYvzHOIJT
	PoEnKGTLeGp6o01ZVxZLbt3pxTI+g3w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796123619;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=C9G9aMXW2QM9xpgXd8/2zuaBbhj0vSaOx0kPJUeFmUY=;
	b=pqEKvu+8Pte4ahbf6S07JjHPuVycAgYqkDEyFTaYl49u8NO8j1CuO6NNw4hVF60eo3PHO/
	5JnBkY7nIj8jzFLPlYw/EZCEAY2msjWY1/cjd9NvJDitheNldLYjI52saECjxYCqD6AuiE
	yFHTxvinh21uwiw7HocbcH5NhLMy+Is=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=ebiLYnOc;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf15.hostedemail.com: domain of vschneid@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=vschneid@redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796123618;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=C9G9aMXW2QM9xpgXd8/2zuaBbhj0vSaOx0kPJUeFmUY=;
	b=ebiLYnOcb1a1e4HYszbog1NcVDSq9aUgnDcwVqbeBMA9JmDKep/NG5lL5BB4SsettMHnYT
	uWGz/1xDWbTICE4U6ExWQj0x468by5msXNJIFlpjZUu7quVsV3PfcIR/dgYErmhHb8kmFM
	e7n5piG1T4HxyT4wsjJ3wqEln0yGpLc=
X-MC-Rep: binary re single
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-161-VHb9pzT8NOaTyXQRMz21TQ-1; Tue, 1 Dec 2026 11:13:37 +0000
X-MC-Unique: VHb9pzT8NOaTyXQRMz21TQ-1
X-Mimecast-MFC-AGG-ID: VHb9pzT8NOaTyXQRMz21TQ_1796123616
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4a370217dcfso10767248f8f.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 03:13:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796123616; x=1796728416;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C9G9aMXW2QM9xpgXd8/2zuaBbhj0vSaOx0kPJUeFmUY=;
        b=PcXR3PkEuhTrTWW8b6UMfaCTtLqMNoOXFRW2gOjk2vBRXVEga2v1TyCaK0Ft8laJGb
         LS1lxwJIVlNzhJQWWy16/qWTg/roIYf4fqX5yx4XkrMAVv0RS5XeHs10wug1zHzl6DkS
         ed4nW/O0FwDUXGeCu2AtfMezRDesHmVSxeeHenKZFyI5QK734/yBCApI+9uy637DCXUX
         hjgCOsO2rf/Egn86WwS9L9220XUrXAQh8Hn2+5hsKFZ30YhHlLbCpuOe+LDjFNOVMxbz
         7d0C+CAK5DhSoCZhsYJMAZ0PIjX5JRl4FDjbnbpGbD2KnEa06KzH8K7K0NMmYZKpPQXs
         FHsw==
X-Forwarded-Encrypted: i=1; AL+hErEIAGqoai845+I38b+ifKkZoIAl+/yxp4gJeHIpM1RxOR+SWdzQuzIgi41rp5v4kxXLuHzCiCCqRg==@kvack.org
X-Gm-Message-State: APuU4Z9UaZzO+ndqi+LydSJ5+YeSqiwCLBKqfBAhRN7OgKISCmRV51Po
	JfdgJihHP/YFSO9UVgNu0T7tsi+emyzOd+aY3AyohOJr9iA+BJ7d6KE1/Hd4pGPPPKySu/jxvIF
	+kxtqXEgruzF3cm1jRuWrFytogJAUdZXHQ0WA4NewK4USczi8ugbH
X-Gm-Gg: AZFdTZfxH3VOXLOlkDMviEhMDTDvOWIbKQ9Rsvw8mwCt09yWSaalWgsuP1/2FaI/stP
	utVNqMMmh+tO4tTVoVPivq1oNrX9/DaYal3ir3ycqfd4bNFacyUtWxsIjrHtdn7VJlJftN9eLbR
	7VGCk8DK5velgU0VdedbgVb/S6jLu8YIAOr0dBz0qJ6Dp2OcxMAwDbErWogifMJSFqBjCv8U/LV
	p20Ba9q18u1fPkYkztj4TcySkvqTqnD2z3P25qVmhFTjP8z4KIzS3frBt/gngn3V3bEd79X+y8k
	OzyziWRK2TsSjqCZcUAqb3A3AqYgZmMe0Ue6UbyBnAzu3lbz+kmI2Y+0+IPo6c7n/cOp6K//J/Q
	QsYtmP7/833SF/bAf0eUUIztz0O73cJrce6+DXm5OavHB5Fw/PIyOlA6KGUf2xbmYdijaOLWRKq
	U9IfAKFowHnAeLXhLQoH5pAljy8/Hjrq0dqg==
X-Received: by 2002:a05:600c:a4b:b0:4a1:dade:f049 with SMTP id 5b1f17b1804b1-4bb88806292mr759903965e9.15.1796123615809;
        Tue, 01 Dec 2026 03:13:35 -0800 (PST)
X-Received: by 2002:a05:600c:a4b:b0:4a1:dade:f049 with SMTP id 5b1f17b1804b1-4bb88806292mr759903145e9.15.1796123615260;
        Tue, 01 Dec 2026 03:13:35 -0800 (PST)
Received: from vschneid-thinkpadt14sgen2i.remote.csb (213-44-135-146.abo.bbox.fr. [213.44.135.146])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a3a3dsm998922445e9.10.2026.12.01.03.13.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:13:34 -0800 (PST)
From: Valentin Schneider <vschneid@redhat.com>
To: Andy Lutomirski <luto@kernel.org>, Linux Kernel Mailing List
 <linux-kernel@vger.kernel.org>, linux-mm@kvack.org, the arch/x86
 maintainers <x86@kernel.org>
Cc: Thomas Gleixner <tglx@linutronix.de>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 "H. Peter Anvin" <hpa@zytor.com>, "Peter Zijlstra (Intel)"
 <peterz@infradead.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, Josh
 Poimboeuf <jpoimboe@kernel.org>, Paolo Bonzini <pbonzini@redhat.com>, Arnd
 Bergmann <arnd@arndb.de>, Frederic Weisbecker <frederic@kernel.org>, "Paul
 E. McKenney" <paulmck@kernel.org>, Jason Baron <jbaron@akamai.com>, Steven
 Rostedt <rostedt@goodmis.org>, Ard Biesheuvel <ardb@kernel.org>, Sami
 Tolvanen <samitolvanen@google.com>, "David S. Miller"
 <davem@davemloft.net>, Neeraj Upadhyay <neeraj.upadhyay@kernel.org>, Joel
 Fernandes <joelagnelf@nvidia.com>, Josh Triplett <josh@joshtriplett.org>,
 Boqun Feng <boqun.feng@gmail.com>, Uladzislau Rezki <urezki@gmail.com>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Mel Gorman
 <mgorman@suse.de>, Andrew Morton <akpm@linux-foundation.org>, Masahiro
 Yamada <masahiroy@kernel.org>, Han Shen <shenhan@google.com>, Rik van Riel
 <riel@surriel.com>, Jann Horn <jannh@google.com>, Dan Carpenter
 <dan.carpenter@linaro.org>, Oleg Nesterov <oleg@redhat.com>, Juri Lelli
 <juri.lelli@redhat.com>, Clark Williams <williams@redhat.com>, Tomas
 Glozar <tglozar@redhat.com>, Yair Podemsky <ypodemsk@redhat.com>, Marcelo
 Tosatti <mtosatti@redhat.com>, Daniel Wagner <dwagner@suse.de>, Petr
 Tesarik <ptesarik@suse.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, Dan
 Beimborn <Dan.Beimborn@qube-rt.com>, Pak Hung Vincent Chiu
 <pak-hung.chiu@qube-rt.com>
Subject: Re: [PATCH v10 00/10] x86: Quiesce text_poke() IPIs
In-Reply-To: <0ec10a62-c496-431c-a6e4-158b2c9a9a6b@app.fastmail.com>
References: <20261127201221.434876-1-vschneid@redhat.com>
 <0ec10a62-c496-431c-a6e4-158b2c9a9a6b@app.fastmail.com>
Date: Tue, 01 Dec 2026 12:13:32 +0100
Message-ID: <xhsmhecc1ntib.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: D3aEGNpB59mrkgRaFgddJqkK9MwQINsdU2hKb5fYP64_1796123616
X-Mimecast-Originator: redhat.com
Content-Type: text/plain
X-Rspam-User:
X-Rspamd-Queue-Id: 5A684A000C
X-Stat-Signature: sd8x59oq4t85zcw9fkhz73x4uhyt88kb
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796123619-590167
X-HE-Meta: U2FsdGVkX1+9EvYh3EoYOInKOhknOGc9BkJJWS6g2Imx0jDfNSNDh5+AVImNsO30LNSF385ugloe8BFMgl1qsy35DU+FNIctP7QbBzPs39D2J0ZY6mw2oCVc9Q3cwJ7+2XC62GkLLNvB80XIh8yL4iYIfEZIQp+NTAY06WtyW5geAe1JXd6TVhEB2/UX9I7VcB+DPzZsZPJ30eZNP+6DilnmGUZx0i47Y5Pdf7WfnOleQjGAleKCH98PzmK+XU8vXCBSdKkFFx1zKMZ17srJ5S4Y84ngy0x5xQtm6ftiWCtRe210NJIebqBEGPhx+Ms/D4PH4CN5xWtb4waUOJpaoiMjhGt/8JlfkKVrX+E8DM3hUqP9+VQ6dfOirP26JCJAeXWVUTrCsmbKJp/h5EwADeX0YGMzv0dnhnsSL5/Mwo+dePhnxrxPR7IpNUf//Ahld12vLbshBBe8J/PLzlgmN1yAPflS3ddXOV0D4QtdL7iD5O8Mj770n/KkJxkFxCwZwY04BhWUyAw8WA0hyo0e+URfoh8bve1Bq6saI0fVsI8I3MTbt2Vqv408S3yYchjK55c2vkXXcNVTw9g06eVfn57LP+LZutBmlsJ/fTY0LvMH3hJKe1x74zVm+5u5iuParsCzJodyoC6Vk2huJ47kM6KoyT+4YkiwieKT9xCtwg1gEQcrAH3YxEnxVaiJhe93qqhp12zbA5K8kbr10/qHY/29zdQqcQvYxxzgr7Y2Uno1UsufnyCxu6+i8mETBZbCgjN0pRf47LJKTXqOYH24mHG33HHQrOBYadLJGzX39vUG+o9eUKwQex8e5PRmRJliNe/xJ18IPTDNsmaeDQ1qkL5ubjsa3xEWpMZrxSWtqiWVjeo3TUajjnjWDlXZEcmBbwzZP93XwRZBVK23CyDIVdGGxx8JGJMcuZyl10hJC8E83Y7FKrMB8yDCBpR/FzTDIg32YHzsK70ruAoOrU/
 NFtktECK
 Xjm/NpyMMNEIlTdumZUlkbwRnILbPvvCERpxZTDYkklsVwsqtuZQktF232D+uX8tjEFpQaj/ovuihQRjEFLOLubfKidHhRXUwUtUb/kbI1ggwJODD7C15nXPYBhnRq4nOZuhwmPQZzNm4NXRe4BCKMgtVKxvQyMuyCAvA7Fahk5A1dY519x5iDHAVR7mEQQNb5YcjSDAEi5Ny1wwEBCcJiMWOk+OyU4ZWrJY3fcB4obcqdI0UIGm4mPWC2E7Y7wj+59d4l1cJLAli+dTYsMUAfY2tVlPARmbvs/ZxklEgSn35kuF0ARuj5SJXkFJFnUDT7bQKWJENOsBSIQrPGq/wsYG9IpPNWs4a1QiMjG/Oqmx73mK4no5P3fKw5ar+dC+4Y2tVdIyFkKU/cL7g54QyZTYcFXj20RGBEF6ACcPES7PxTB+JTxN6Q6Po1o1Q919qX3VgBipotyIyxGpQbx5XAlcJG9P71Ft0asyLagHwS4nl1oklzR/vqlIStHNz1NA+hK3aPTAZC4NvckGrJ2viUObNW+bCbSycb0K4xVIjDPLrvQs67xB9iXdwYf+0LQRHgMWJyjz5rf+3ZXgA6rTjew4HSop0ib0yKYaupERJ/sXigdbTnQ/FPFuJZQb+1IMFvzI9pKJ01MfZzDnqHYeyWztncFzjywDgpGR0JmuaW8ioWOuYZqaLrA3DCMp/ZLroBYilmiHncJXNzhk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 30/11/26 11:55, Andy Lutomirski wrote:
> On Fri, Nov 27, 2026, at 12:12 PM, Valentin Schneider wrote:
>> Christmas comes early this year, here's v10!
>>
>
>> Approach
>> ========
>>
>> The heart of this series is the thought that while we cannot remove NOHZ_FULL
>> CPUs from the list of CPUs targeted by these IPIs, they may not have to execute
>> the callbacks immediately. Anything that only affects kernelspace can wait
>> until the next user->kernel transition, providing it can be executed "early
>> enough" in the entry code as a postponed operation.
>
> So I had a thought a while ago that I called "exact CT" (exact connection tracing).  Basically the idea was to promote CT from a sort-of-specialized realtime/nohz feature to a core part of the entry and exit path.  I probably sent some emails about it.  The complexity (aside from rearranging a bunch of code) sort of boils down to needing a kind of unfortunate full barrier, and it goes like this:
>
> transition to user mode / quiescent:
>
> we set a percpu [0] quiescent flag saying "I promise that I'm on my way to userspace [1], and I will not access problematic mappings or rely on RCU (or, with your idea) run deferred-pokable code until I transition back".  We need accesses that logically predate this to be logically synchronized with anything remote that reads this flag, so we make it a release.  No big deal, I think.
>
> transition back from user mode / quiescent:
>
> This one is far trickier.  We're going to clear the flag.  But a remote CPU needs to be able to observe that the flag is clear and therefore not IPI us, which (on every architecture I'm familiar) requires smp_mb() or the equivalent.
>
> So I think we clear the quiescent flag and then read the "did anything happen that we need to handle bit".  This could literally be a write, smp_mb(), read, or it could be a CAS (and I haven't really contemplated whether it needs to be a sequentially consistent CAS on architectures (not x86) where this is a real distinction).
>
> And here's why I'm bringing this up.  The unquiesce sequence is kind of expensive (tens of cycles! we used to care about this on syscall return!), but maybe it solves your problem too.  After all, a deferred TLB flush looks a lot like a deferred serializing operation, and those two look at least a little bit like a remote CPU relying on us being RCU-quiescent. (Okay, RCU really is different, since we probably want to increment a *count* of quiescence too, but I think this can be made to fit in.)
>
> And one thing I hate about the current context tracking is that it's sort of glued on and RCU-specific instead of being a real part of the entry/exit sequence.  But maybe it's actually time to change this.
>
> I call my idea "exact" context tracking specifically because I think this stuff should change:
>
> void noinstr __ct_user_enter(enum ctx_state state)
> {
>         struct context_tracking *ct = this_cpu_ptr(&context_tracking);
>         lockdep_assert_irqs_disabled();
>
>         /* Kernel threads aren't supposed to go to userspace */
>         WARN_ON_ONCE(!current->mm);
>
>         ^^^^^ excuse me, what is this doing here?
>
>         if (!context_tracking_recursion_enter())
>                 return;
>
>        ^^^^^^ the x86 and generic code do not have recursion confusion any more
>
>         if (__ct_state() != state) {
>
>
>        ^^^^^ the state transition really should be a foregone conclusion
>
>                 if (ct->active) {
>
> In the bad old days of the entry/exit code, we had lots of code paths that didn't really know the state that they were transitioning *from*.  These days we keep extremely careful track of exactly what's going on, but CT never got updated.
>
>
> I would be absolutely delighted to help review this if you write it :)
>

At a high level that sort of sounds like what Frederic had suggested and I
had implemented here:

  https://lore.kernel.org/lkml/20251114151428.1064524-4-vschneid@redhat.com/

Although now I would just not store anything and have a single,
always-run-at-entry catchup sequence (like the CR3 RMW).

