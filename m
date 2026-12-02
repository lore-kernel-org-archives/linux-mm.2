Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EB446606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 17:01:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h9iqG3/q
Received: by kanga.kvack.org (Postfix)
	id E677A6B0655; Wed,  2 Dec 2026 12:01:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E3F576B0658; Wed,  2 Dec 2026 12:01:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D55566B0659; Wed,  2 Dec 2026 12:01:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A3EC06B0655
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 12:01:51 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 0DF5AA7D82
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:01:51 +0000 (UTC)
X-FDA: 85499660022.01.0EFCF09
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id DEA0C180014
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:01:48 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="h9iqG3/q";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of luto@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=luto@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796230909;
	b=JQ+OC9y8fj/UiPv18iIkjjzfQxBjZ/ZodUsiw4iJ+ib2MD7ofdBbdoXZGxIuZcsMFTjH2t
	TVaf2Ic30FnGMxrGYsXqn8APMM4VdMUzzyLahb3elscxr8Xtwr5dZXiYuQRj8TXgQv9Kfb
	ye74YzoVfybZpVhflJ8jvbL00jc/3r8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796230909;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2VJKmYQXu553SEKX5pYZkoWXATkkkDq6Q08Eni9RutI=;
	b=v56sIsXZ3+fBEwkTT5BL6aOMDI+7ajBKN0STMZtd6NzpveAsQNpvJvoZM6Qc6w091vibVC
	032ntYfFueMXTRlsjXbk+FQnn0h+kbCwT7gO5ajpok0y4KXLQn+mjp1xvlsaPueRZ/gsGV
	xjTs6y2nkEn3ClmTlVbPHC0YivJg7Is=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="h9iqG3/q";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of luto@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=luto@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0D36143D6D;
	Wed,  2 Dec 2026 17:01:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6D781F00897;
	Wed,  2 Dec 2026 17:01:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796230907;
	bh=2VJKmYQXu553SEKX5pYZkoWXATkkkDq6Q08Eni9RutI=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=h9iqG3/qBBNXhStfJ8+fNrPqMzVp74UTrEWOPhRt0MBxvvb0KvP3XSb6OYoudWuoa
	 usJ2HsX4qyyTQXywhP9NZgqM/YcyrP+qnUaG09+uvCzhr5PzlBf9uAH5ROGJMRps57
	 2/eP5O2f4VPbIkxgzuzf89ZdiTSrw8T4nC46qFqC56J7Ih6pC6+mKO4r16Fh3hxDvV
	 ZbM5aDC5kajld7tK17lOJXIdetRaydzAV9wX2K1sIZimRvYCUs4pLMBagM7ciVO5i3
	 0FygOGVDOeckCw2COkLvWZiO3LaDMUCcfEG+0jf1LRRbatrSo/vyzOw39Nfp5IKmxX
	 1Sg0+HjQsryGw==
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfauth.phl.internal (Postfix) with ESMTP id B8202F40068;
	Wed,  2 Dec 2026 12:01:45 -0500 (EST)
Received: from phl-imap-02 ([10.202.2.81])
  by phl-compute-01.internal (MEProxy); Wed, 02 Dec 2026 12:01:45 -0500
X-ME-Sender: <xms:-U4Qa2sjWRxtHYmVQ_M_GkHp8L051vJMGykAOX43UADskio5Jwv7vw>
    <xme:-U4Qa2QK-XNFTKJ840lDZxtmqEh-PKluF8Nm0n6lRz4XCbmIKK8vhq7aEmcY21sBV
    xEuFRoaAB7VFEhR_-GXYFIJ2OMQ_w9-o6sY19aTaphsqdZJu5SKtR0Z>
X-ME-Proxy-Cause: dmFkZTE3Fee1XZbnCspAw3c58+gI/UhAW8avUa1aHM8YIRfpIcC2om0ZxR9r3MHoV8iuyI
    MXcSyycRF4uOzGNcfGgGIf0N2+rLrh5h6vSanpPF4cLvIWl9brmkMe4z2gR8LuZSm5HKBm
    63Q0o2kjXK+1KKTdPMZ+1poWLGs1wQ3p8R/AooHBDYHzDh7dPNTN3/M47KyYrWCXMNdwbm
    AR285zQYdVYOGPesyF0FqyThBKVuUbImGf8qhtYuA+uvlwRRD/PlyIknvCw/heKyBMdFkc
    4wkK3pjNNJDmBevSj5zoikY06SUqPSptxERXPf2yHb0cUYuut4g98zvKi2T5MEsbi6EATo
    8g0S6tytspjSOmauJFPn7xXZ6LoRCKwztrSh1KEmWxeq84D1vlhmICZ8HjZAoykgi9CW0m
    rQfvFVHFP6LVYJQbUr4NvdQugNx63/WhoTWJZnrbQe1XoOLfl51AFwCjw2CrZ/VvbVRoJw
    2z5+rb5ODDIoa5QH08ABWKI6+W41JD64TAhujho6wcAvm99cFM08jnp/sX+as16x0zItl8
    ieNUPt4AQkoAKXUtbcRdF/Xnylf/j9BZP8k3F/uy6hjV+8MzFUyeGq3k7mkp3esvYtOzyS
    Nspd/03sQ9On8Cz/NYdNtQKVPW8IXXj+ZWMVOkyB7kKi0uB+fELRasSVBIAQ
X-ME-Proxy: <xmx:-U4QawpFxxoeJFJnjLiHDk3hK0cFsgvUHHFn2uMe3ZyjCUjKduk-TQ>
    <xmx:-U4Qa_t2ieWYjF6USQk-R78LkDrg8uFuc4AfuYaHhKH9SGe8kCDTxQ>
    <xmx:-U4Qa4JBcojo-4goFKK3uyd-ZJ61XChW1_pvv3C3fybX30BndyI_fg>
    <xmx:-U4Qa0_ABkLpxlfCCrE5MtGlS2nZu6P8917zg1qpOYXAWXLRo5eBJA>
    <xmx:-U4Qa85gJMEl_wuIrtkO8ukI40NRL_qLeT1LYKjr1A8k6kCpqrHAPzOm>
Feedback-ID: ieff94742:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 8068170006B; Wed,  2 Dec 2026 12:01:45 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: Ag4FU-lxcIVg
Date: Wed, 02 Dec 2026 09:01:25 -0800
From: "Andy Lutomirski" <luto@kernel.org>
To: "Valentin Schneider" <vschneid@redhat.com>,
 "Steven Rostedt" <rostedt@goodmis.org>, "Dave Hansen" <dave.hansen@intel.com>
Cc: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>,
 "Linux Kernel Mailing List" <linux-kernel@vger.kernel.org>,
 linux-mm@kvack.org, "the arch/x86 maintainers" <x86@kernel.org>,
 "Thomas Gleixner" <tglx@linutronix.de>, "Ingo Molnar" <mingo@redhat.com>,
 "Borislav Petkov" <bp@alien8.de>,
 "Dave Hansen" <dave.hansen@linux.intel.com>,
 "H. Peter Anvin" <hpa@zytor.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 "Arnaldo Carvalho de Melo" <acme@kernel.org>,
 "Josh Poimboeuf" <jpoimboe@kernel.org>,
 "Paolo Bonzini" <pbonzini@redhat.com>, "Arnd Bergmann" <arnd@arndb.de>,
 "Frederic Weisbecker" <frederic@kernel.org>,
 "Paul E. McKenney" <paulmck@kernel.org>, "Jason Baron" <jbaron@akamai.com>,
 "Ard Biesheuvel" <ardb@kernel.org>,
 "Sami Tolvanen" <samitolvanen@google.com>,
 "David S. Miller" <davem@davemloft.net>,
 "Neeraj Upadhyay" <neeraj.upadhyay@kernel.org>,
 "Joel Fernandes" <joelagnelf@nvidia.com>,
 "Josh Triplett" <josh@joshtriplett.org>, "Boqun Feng" <boqun.feng@gmail.com>,
 "Uladzislau Rezki" <urezki@gmail.com>, "Mel Gorman" <mgorman@suse.de>,
 "Andrew Morton" <akpm@linux-foundation.org>,
 "Masahiro Yamada" <masahiroy@kernel.org>, "Han Shen" <shenhan@google.com>,
 "Rik van Riel" <riel@surriel.com>, "Jann Horn" <jannh@google.com>,
 "Dan Carpenter" <dan.carpenter@linaro.org>,
 "Oleg Nesterov" <oleg@redhat.com>, "Juri Lelli" <juri.lelli@redhat.com>,
 "Clark Williams" <williams@redhat.com>, "Tomas Glozar" <tglozar@redhat.com>,
 "Yair Podemsky" <ypodemsk@redhat.com>,
 "Marcelo Tosatti" <mtosatti@redhat.com>, "Daniel Wagner" <dwagner@suse.de>,
 "Petr Tesarik" <ptesarik@suse.com>,
 "Shrikanth Hegde" <sshegde@linux.ibm.com>,
 "Dan Beimborn" <Dan.Beimborn@qube-rt.com>,
 "Pak Hung Vincent Chiu" <pak-hung.chiu@qube-rt.com>
Message-Id: <d9e8e440-a936-4ded-ab21-b3f944fff805@app.fastmail.com>
In-Reply-To: <xhsmhh5gxntnh.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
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
 <xhsmhh5gxntnh.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
Subject: Re: [PATCH v10 00/10] x86: Quiesce text_poke() IPIs
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: DEA0C180014
X-Stat-Signature: ae4a8zi9e3675b5paf73qrc3jkyzjm3n
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796230908-824250
X-HE-Meta: U2FsdGVkX18yCdiNGw5RD7413uTFFcHtYYfRRL6lgAoDBYNlI0HQF5d7w7HiRu8A6uKmvwmMt5n10k5o+qPYxXb/YZVpj5zu3IfgmLb8wviQF/OLWiixpr+TQYBa0PDUzmQRTguiC8SQ9MYrvz6l2L0gh5fmeG3dfRFBsppeDOLvSCknOcdRnFw1l2Wk1WGovVPm35GFTlBN8u85fF4gslMoKoD2RkRItB7hduszlA33fs6/C4SIUQGRAvcU5t9YyJyo4zChfXHSgFwbH8A9vJpz+4A32ubTnwFUOgFbIsyb6VSik1gpZjuK1FlINbHznV9jqgehP1m43H8qCTLbM/jCLEY8l8vkWO22osMxUGPhAeT7x09QoVilbephZYwdc5ni0kUStLmkxsKcoNcIqJqd/JLJ96tO8TOjH5qfQaRyYT7mOdsODcjVt6r/jhLbtX6jOqy7x5qRQpNwHPyLA/YpxMAdP4MCEIkHBaFiiJumBHICTV0ap6U05sVU/iDV+z88NfTXhWTySnY06BGlCXMLCOQtDs6HN+Tg1JC7nabjE4n9KYtjHmMuwHEF0aMtJHKPvg1VvK4MphfDE1Yd0CE+xsasSOAj+qasHOMPAoGPhN9he23wiDF4jXChoaCBqBRZ9mTIr+ii6cQE2irGIS/ZUHNMrm4rp6LknxDw6bfDfsufVTL1KEL5Yn84p8/STaMNLeSfm8psjnJmzJCmvVB2HBQ9cloh7SaLEiM67iywZGvec3SEOBmkAvhcZeICtslSBN3VJFhVujrdWvZ/3oIXIlIlZD++eT/gAX5PNzyE8dbmzMBrB6XQzv1JpYsyhuTq+tpq1+5RcCX3vNoUzGvtAjhLjGPRWKPFzhsvaSQyH2fD6QWMhWg6XGd76DR2lRBP8TCF9w8zl29itb5SMuXecYOFPm9xCzZCwn4Fac9Aq1/pSTJ6d06E45zG9l/RUBvZ+Y/B9FcLtRmbnlh
 t15b58TQ
 wwaPZE9gfikEgQ/sQI7rGCUYGT9Z8mMnBFZYjVwPzvwO8hrFCugz5zBLD5XspUN1MACmlsd6luBfgC6MqZ+8jKrYIhISAot5MMgj5iMaAgr0AmIgP2Ca/SbsnxzMS5XDaXyiUzi3jLXSOTjrHcyQHQlMiBi9IQm/idN4tUp4Nu37jm3KPFJJfFKEXzIqlnDZ41V5FChwDtuabU6C3eeJJIXH5YouCR+a06nmWf084jwdzNVFYNvkPHCqgkatB1F6Cm5vw/vY2bcWWQyXaq4Aqii+HJMZ4UqGGPOFL3NH34/B/7kZP4et21SkprNYAfZISUo510HoTXQxEBTQaf3aLIBchzqrCzk4lbdg3+azAqpugBnqmIdXnt3ThX6ASF08KUrWHxDCQrsMMy+wOq+dWt5frB8C2K+FegiyaohdVrwaZy17n9i1/4gVm9kXyEr890K2zYsi2W6fT4iWVDd9phMe0xZoo0jhvxRZWvAOZC271I+74keuR2Gas5hvwKV/UgzyhTBSOw5rzfJk+BbLup0WstKuDWP7/R1OEgLOw/3wh8PhmQyKJDfkOgPz3rAIhOCyZAwIVXm4H1FJ6HzgZA77L7UT/qQUBPTHEIeqe7AwLN8E=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026, at 3:10 AM, Valentin Schneider wrote:
> On 30/11/26 15:22, Steven Rostedt wrote:
>> On Mon, 30 Nov 2026 11:40:40 -0800
>> Dave Hansen <dave.hansen@intel.com> wrote:
>>
>>> On 11/30/26 11:31, Mathieu Desnoyers wrote:
>>> > 1- the kernel needs to learn about quiescence of all CPUs (e.g. context
>>> >    synchronizing instructions) when it does code patching.  
>>> 
>>> There was also an attempt to "quiesce" the TLB invalidation IPIs. That
>>> one means that the TLB needs to be flushed on the way back in to the
>>> kernel as well.
>>> 
>>> There are a whole lot of moving parts on this one. :)
>>
>> Yes, and we have an awful hack to get around that one. As vkfree will
>> eventually trigger a TLB for all the virtual addresses it needs to clean
>> up, and reading the proc file system causes a lot of vmalloc and vkfree's
>> to be called, monitoring the proc file system from the house keeping CPUs
>> will eventually trigger a TLB shootdown on all CPUS! The nasty hack is to
>> delay that until *after* trading hours have finished! :-p
>>
>> Yes, we really rather have what Valentin is proposing!
>>
>
> I'm replying to the tail end of that thread to clear things up somewhat;
>
> The whole x86-specific grubby kernel entry tracking is *not* required for
> text_poke() IPI quiescing. Thanks to Josh's objtool patches we can actually
> validate which keys get used where, and that means we can shove the
> catch-up sequence (serialize()) in C code. For reference this is what I had
> for v7, leveraging context_tracking:
>
>   https://lore.kernel.org/lkml/20251114151428.1064524-4-vschneid@redhat.com/

I don't think entry tracking is required in a correctness sense.  But I do think it might be required in a don't-make-a-giant-mess sense.

The issue is that we have at least three different things that all uses IPIs and that, with appropriate care, can skip the IPIs to "quiescent" CPUs: text_poke, kernel TLB flushes, and RCU.  We have "context tracking" for RCU and we're talking about introducing a new thing for text_poke and maybe IPIs.  Each one of these has, as its primary overhead in the no-actual-IPI-skipped case, a full barrier upon leaving quiescent mode.

I think it would be REALLY REALLY nice if we could unify all of them into *one* full barrier on kernel entry.  Then we could consider being quite aggressive about going quiescent in all three senses in userspace without taking an absurd performance hit.


P.S. I have thought, and I still think, that any sensible CPU architecture MUST have the property, even if undocumented, that a TLB fill from a no-entry-in-TLB state on a page of text is sufficient to make prior writes to that page correctly executable.   I have not convinced any CPU architect to confirm this, but I also don't see how one could build a CPU that runs userspace code correctly if it didn't have this property.  If I'm right, text_poke IPIs could be changed to RAR or INVLPBG invocations.

>
> And on the plus side this mostly architecture-agnostic; AFAICT arm64 would
> need that too as of at least:
>
>   cfb00a357864 ("arm64: jump_label: Ensure patched jump_labels are 
> visible to all CPUs")
>
>
> The real problem is those (kernel) TLB flushes. I found no way to
> check/validate when/where exactly vmalloc accesses can happen in the kernel
> entry, so the only sane approach was to have the catch-up sequence (TLB
> flush) happen exactly when any vmalloc becomes possible: at the kPTI CR3
> switch.



>
> All of that ugly ASM code is to pretty much reproduce context_tracking but
> at CR3-switch level. If we can somehow validate/confirm that we can live
> with stale vmalloc entries down to where ct_kernel_enter_state() happens,
> then I could have this all be tied back to context_tracking() which was so
> much cleaner. Unfortunately from what I understood from Dave regarding what
> the CPU is allowed to cache behind our backs, it's really not that
> straightforward, nor maybe even possible.

If we can tidy up context tracking to run it early in the noinstr entry code, I bet we can pull this off.

--Andy

