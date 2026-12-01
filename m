Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1083D606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 21:28:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j/fJkgMP
Received: by kanga.kvack.org (Postfix)
	id C10046B063D; Tue,  1 Dec 2026 16:28:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BBEC16B0641; Tue,  1 Dec 2026 16:28:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AAC7D6B0643; Tue,  1 Dec 2026 16:28:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 37BED6B063D
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:28:52 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id BD1A21C33CE
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 21:28:51 +0000 (UTC)
X-FDA: 85496704062.12.FB67CFD
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf08.hostedemail.com (Postfix) with ESMTP id AD8A816000F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 21:28:49 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="j/fJkgMP";
	spf=pass (imf08.hostedemail.com: domain of luto@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=luto@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796160529;
	b=D1fX3MKFn4Jp7lofBHosRARpaS/ZOAbn92O4EFs8nfoDWO1vI9cVJ4crn/7JM8DcH1QvzS
	VgSU0w34ytlp0e+VgprAgyn6jvQIf2eN5B8dn3BJpyO9X8PMySEgO3azkjYFR4TEk4T86d
	xtwILzWQl0b47AG81BRi6KOcVSxaRvY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796160529;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/JR0tyZZKakxq2qojJkXszabcBRdz7XL4ubl9kpYu8s=;
	b=6WKEoDnhCbMz9T2Se8veeZUBSGhD3dXU60J44t3KTEsYxtSlvS9wpZvqM23mo8FrrHeBul
	uSxewDPoAvWUnk+hd3CJ/uzlePd6v7/FB/ne+SDx9qQnt7s7N0nLcHMm1aNJ8psJ/KNt0O
	6OJ1yXgLAEKDuUKmjNMlZOhMo4ZpWIY=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="j/fJkgMP";
	spf=pass (imf08.hostedemail.com: domain of luto@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=luto@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D7FE943E45;
	Tue,  1 Dec 2026 21:28:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A68201F00898;
	Tue,  1 Dec 2026 21:28:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796160528;
	bh=/JR0tyZZKakxq2qojJkXszabcBRdz7XL4ubl9kpYu8s=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=j/fJkgMPzyUCx+stiAfV/w+SJ4avmu/30oX8gU4j2pu9/s1i4XtX1pG29i2HuL+nn
	 yhfKqA9Wpx53mhc0syxijL5Srym90RlIwoZibxbdX+gb8kSc8pCgQ601aQngWHewuB
	 PP1xEWCexj7AotAYOUDYRA5EJ+QReaCkASebDaBTATSpuOcIw7VzmNHOOpIlknMRR5
	 /hLCfve93vA/fH3iwhxGYc3ZGr5zynu4hFuJ/6vlj/k0D77l7y+AznLp3KIEPTIw1a
	 xy38w/6gIlM23p+waczmLwUJasxCD31++RLSbXsMuBVInuV/Y/0PjmOGqZP/q2HaNV
	 OVWhZKuI9nEbA==
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfauth.phl.internal (Postfix) with ESMTP id AB279F40066;
	Tue,  1 Dec 2026 16:28:46 -0500 (EST)
Received: from phl-imap-02 ([10.202.2.81])
  by phl-compute-01.internal (MEProxy); Tue, 01 Dec 2026 16:28:46 -0500
X-ME-Sender: <xms:DjwPa72xZ24eK0ik4meCSFqCnuIy5X5fBp7fvcFJDUsD_ER6_QZg8g>
    <xme:DjwPa05Pocew3ltxQXJICeHQIB3KJuwSF_4TForLK-e5HmWI38R0bB11Pl-Tho5gD
    PxE_3JOa7Bn1DQDpU24tRMk9KRX1kZ7p6gfpfgCh8E-iTsM3y-U36Kg>
X-ME-Proxy-Cause: dmFkZTE8NcsxQPry36TOwx2KLE4dFabtSwboOfYq8g/xb3XFPzaFRq4yduahgeTzM8D7na
    hebospxGN4YrGrEF7I22h0lzWi8ulMWqqFC+Qyej0VV939bmycnUh1YJb+BRzkyfv6iLcx
    X+p3/2NL6UNWQvNxWuhMOH8xQlGD+sS+bMBBxeXhRa2Wj+dYTHw6pmieBuVHqn634YzMiJ
    JwBnC3rxLFt043OA+WDSut5AH0Q03bQqBcjDT9JKEf52tfuki27ZEOC/yyXLiYh/gdqew4
    y4tPX5bGgD5leEpK6UOsrgr1W9Xqkia6ypMWtP8a5AS+EDEWA3b+hKAtYkQcANnDDLiVqV
    N1gW1mQH26EMw2VaTkNaLXAk7qVgxiqh/SGvanXgwjgs9HtzWXfYY5V9M41yrskKlv0Zpz
    XfjvA/fdKwx9RN8IsoTNjk9F+rgHYvCrdLf7EosrPrRUZr9dgMFvNKghxSN6xXFoB2c+i/
    Y/tmAQU0Bn1xGcusg0YONxDi+SwX+xB3vAp0YvCK97FmAil1m/T4R24iqLonP5kDfPxqJT
    p6Pu5C/I03E9/tWtAcPYrwtwi7YCyA1TO9MZ/Y9slNVDihzMcrORQSis6NT9UvEC5QdbSn
    t6/3aMR+QvaWu/CG9naQFAhgjISZ/MaSQoxA2sGhwmMKcFgwFfXM5USH49Lw
X-ME-Proxy: <xmx:DjwPazz7o2SUE2LHFHBYkRtMsBLsK933cK-0xjcyMovt783ntRbIdw>
    <xmx:DjwPa0X2S_anVvFBlXtlq-D3bFUA0dqXEaZj374H2k8zDiLOyDxD6Q>
    <xmx:DjwPawTw1u0AGpjsyzT1mlsUbmwn0jwt98vMGlE0qd36VmfkSdBjYg>
    <xmx:DjwPa6nZhX4ri4kpaLyzl1GZoyZbKKXRH5wvKnNCaWovJ1Xva8WbvQ>
    <xmx:DjwPayAIAR-QY_PMelkPMqser9RXl6YkrOkDwT465BL23IpB-uJ8w_0J>
Feedback-ID: ieff94742:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 7826E700065; Tue,  1 Dec 2026 16:28:46 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: Ag4FU-lxcIVg
Date: Tue, 01 Dec 2026 13:28:25 -0800
From: "Andy Lutomirski" <luto@kernel.org>
To: "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 "Valentin Schneider" <vschneid@redhat.com>
Cc: "Steven Rostedt" <rostedt@goodmis.org>,
 "Dave Hansen" <dave.hansen@intel.com>,
 "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>,
 "Linux Kernel Mailing List" <linux-kernel@vger.kernel.org>,
 linux-mm@kvack.org, "the arch/x86 maintainers" <x86@kernel.org>,
 "Thomas Gleixner" <tglx@linutronix.de>, "Ingo Molnar" <mingo@redhat.com>,
 "Borislav Petkov" <bp@alien8.de>,
 "Dave Hansen" <dave.hansen@linux.intel.com>,
 "H. Peter Anvin" <hpa@zytor.com>,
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
Message-Id: <7b67ffed-23da-474b-ab62-f9b87fb61a15@app.fastmail.com>
In-Reply-To: <20261201125524.GO2668804@noisy.programming.kicks-ass.net>
References: <bd44c11f-6f2f-4b72-ad3f-a8a9af23c4c2@intel.com>
 <20261130124446.72136a89@gandalf.local.home>
 <75c1f916-5696-4ac2-8c47-5d44fa567e98@intel.com>
 <20261130135027.364e6272@gandalf.local.home>
 <85c2ea19-a274-4a64-b8bb-b30ba3b7ef55@intel.com>
 <20261130141551.48e2a4a2@gandalf.local.home>
 <cb598f55-5140-4ebc-a14c-aedb5a808b15@efficios.com>
 <08791bec-73d8-497b-8bd9-4787d5325421@intel.com>
 <20261130152239.154d8f0f@gandalf.local.home>
 <xhsmhh5gxntnh.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
 <20261201125524.GO2668804@noisy.programming.kicks-ass.net>
Subject: Re: [PATCH v10 00/10] x86: Quiesce text_poke() IPIs
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: AD8A816000F
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: aahjq3yxpmn4ngahnaxgd7gkts63s4qy
X-HE-Tag: 1796160529-196388
X-HE-Meta: U2FsdGVkX18JEkyWPIYmj9G2WmhuoBjckYr9UgHUdpC1mU5v0uqVrcpyeqjMvMJgBMKEnRwfPpkwdLWonoYAEbiiK1tn4QFJJOuDgShRRB69RD1uEqJp64FGYSIIzn5Wrpz95gu1/NZiD0UAqkSVUcDRBrn6WX8Aj7TLZH9qdJWc+cKqqLEoW06IpJIohX3WEXWSYocpWhEmu6B2aOVvSKMJjGRQH0cgJTidbkn+vfGaYtN35B+LvjJcWlk6cqVJOb34EI04kF8srEMopiHNPrOmvrXmrCADG8/B4vjJtrrMbwYlhoqR1doM93Tasi+LOsWb6GkpvB5hoPkk4f6s0poT9MeV8cSOdNmNjwCXB2R72Br+q/pCu7QqzDYZEOoKtlCd2Y26MYZZhWfXI1ovcuBhZgz5roV1jNy/O1qZzI62BwtP9g6iTm93mT8CvE6MkcWzwGgi3710W7/xptIPAXeZNl1ovhVz//sjmcrDIC9834pVUO3vu0HyaWTtz43xzyUFnTxcA/r77gZ1tjXlDPxMWzK2vJNBoEMHN2niSDv8KpXBHivNB1DJhnv1LB+Yfn5GnMPgU8I9sg6niIXzWvMivBl+5y6rkcSeL0EA4edaqbH1E52BMPdb0iD1rGyp+SOVfs39g7/1Ci83TawNnuj9LAQBZ1YhV/VudEfysqcetKQrrgpk/YNWRFi7aLf1t3zqSwRxtKyAQao7P1Lp50m05Mo0BqXAPc89DklMK+V7fXL0S69p3tue3Cw6NX0kflQ7/wUF716XLwQoXlv1hs5SybOw0XEGjoPke368rRcvoYem0l6WF2yg547Uk/VrdQgMByFEBCZ9QKMWQmyVc7esZ9pzyC6KbQ5e7S2JYDt8HdJRcColx3Ttd9cP0mdBZ0hs0YOZSHUIl1yhbc2HfkgYnnmX9DeIEA3ocf8l10+3DChzlLQpvlsBNplQI5e47XYpyhgRyUAg1FgZIJJ
 i4XidPyl
 s7ahm1HR7vYo9AFbQjlkRLqTABySvTaoBp8we7lxILv4S2DyDkarubs3PWbOJ7kXeHaSOBXmJy4NDP/jXLCCpk7fGp1xvEQRYhaRU25pMXlMKrqqt7D+2V8BPLwLnqf1o0e6LEWR8YMEei4Ch1zLx0jPpidOLt6QhFzTZ/YMxY7ccnuQ98eRLgCg6RXirFRuxrOn36HLoNpIKdxjdsZkk8HM9lBpthD31FWwur/w3RT8J+tZtswUsXcU+7+gSPURhauOs99srH+YcjZD3ORlsTNaj6MKpWUYuq4G7nmEEl8id7wdT3AlmqvzpeQZYfTUsR6ad9belEmjuNOKvw+SmsIkuYVZOYR1I+RF5NeA0Zx7eAATFbaxcTrgwQxnt5KBtL2rOm682zes+FCbJJOBf6pHrWerXXPVyZDFo51Z81Yqaftc30ij70aEf9X5AGhSyHqf8iD5QQvyQ3kOGkMTawvD3a5XTnE+NGY4fIhkSJSqYe2jyiG7r7eQTYcGnZq17FWm67eCck9PcI0TwTyazw0IQjfGSRHuwXzWegGQnvNuaxyo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, Dec 1, 2026, at 4:55 AM, Peter Zijlstra wrote:
> On Tue, Dec 01, 2026 at 12:10:26PM +0100, Valentin Schneider wrote:
>
>> The real problem is those (kernel) TLB flushes. I found no way to
>> check/validate when/where exactly vmalloc accesses can happen in the kernel
>> entry, so the only sane approach was to have the catch-up sequence (TLB
>> flush) happen exactly when any vmalloc becomes possible: at the kPTI CR3
>> switch.
>
> Right, so the task stacks are vmalloc. So since you didn't qualify what
> vmalloc accesses are problematic, it is pretty much the very first thing
> you touch.

I spent like thirty seconds contemplating exactly how nasty it would be to try to implement all this cleanly without touching the vmapped stack.

And then I decided this was a nonissue.  Consider how we actually reach the enter-the-kernel code: we start in the kernel *on the task stack*, then we run the exit-the-kernel code, then we maybe go to userspace and come back, then we run the enter-the-kernel code.

There had better not be anything in the kernel that changes the task stack mapping and relies on an IPI that runs in the interim!  If there was, it would surely crash us just as crashily if we were just executing normal kernel code, expecially with IRQs off :)

IOW, the task stack is just about the only vmapped thing that we *can* rely on to be coherent wrt the TLB.


