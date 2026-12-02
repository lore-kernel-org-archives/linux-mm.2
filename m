Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 57623606A323
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 10:13:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=gnbHeKTq;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=hz8+q713
Received: by kanga.kvack.org (Postfix)
	id 728D66B0619; Wed,  2 Dec 2026 05:13:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6DA0E6B064C; Wed,  2 Dec 2026 05:13:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5C9216B065D; Wed,  2 Dec 2026 05:13:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 375916B0619
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 05:13:02 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id C42F11C2B4B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:13:01 +0000 (UTC)
X-FDA: 85498629762.03.5E3E070
Received: from flow-b4-smtp.messagingengine.com (flow-b4-smtp.messagingengine.com [202.12.124.139])
	by imf29.hostedemail.com (Postfix) with ESMTP id AB380120003
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:12:59 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=arndb.de header.s=fm3 header.b=gnbHeKTq;
	dkim=pass header.d=messagingengine.com header.s=fm3 header.b="h z8+q71";
	dmarc=pass (policy=none) header.from=arndb.de;
	spf=pass (imf29.hostedemail.com: domain of arnd@arndb.de designates 202.12.124.139 as permitted sender) smtp.mailfrom=arnd@arndb.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796206379;
	b=Z5rEBIMxk/Ocd7G5CWKb0kzmP2KPtQ7kXYLbyPJU5XQlE8CL0RADay1ejwEJmXf2U4DN9p
	qegyILoWTIk5+XxP0+aSEO4Ai+Ol4NYcPYMQJ+WalE+wGKC3Rd5/2AoftCM/XAd6CplMmX
	1ZgSmBYXYEI2+pMkglZDt3xHA6K0yC4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796206379;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4riRNexaJ9OvAhaqSVW1jxJvgd9E7J3DQgRvlFnexO0=;
	b=uWRIdERXJ9BxN0sx0gyJ+fY6Aka1sD5+lgXogCr89HGO6gLbO4lKAbSURFnc1o78DJH50q
	PMz1rY/Sd3YL3JmfE+uXF3dmeFJgkSft9VUrirbUVDIiPsqhnfw5v7Nu0wQh5NUhbV4IJB
	hkszfxeU3Ej8xQafJ2GUMhj6Cb2hEFc=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=arndb.de header.s=fm3 header.b=gnbHeKTq;
	dkim=pass header.d=messagingengine.com header.s=fm3 header.b="h z8+q71";
	dmarc=pass (policy=none) header.from=arndb.de;
	spf=pass (imf29.hostedemail.com: domain of arnd@arndb.de designates 202.12.124.139 as permitted sender) smtp.mailfrom=arnd@arndb.de
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.stl.internal (Postfix) with ESMTP id CF84D13002EC
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 05:12:58 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Wed, 02 Dec 2026 05:12:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796206361;
	 x=1796213561; bh=4riRNexaJ9OvAhaqSVW1jxJvgd9E7J3DQgRvlFnexO0=; b=
	gnbHeKTqZmOWzLCc37QPjlg8rMNQ00TrEitYQuZRxJckZHJFdtpNsiZklUNTyNTr
	wNJkzMmghIxXXFAAF3+jVnsDNespZX9r7PQb5UbzdzmiWQzAv0ImIYWzIN4MXVzT
	auL/N+5jvQ3UntNzvZ2/mwDJfK20OGqeIloBYwvRZ/O8TG0BgfhJpwbh/vdsEg17
	Mo4KarDrtlYFBWq28v3CVzmquw1Rq68fJRm7cAdLjO5K7p1/j5kjgVHH1F8JC193
	puW3Pn+psBCzUwo8QuaBZz9iIWrzpkiafvwVoLV6pMJxsB55xko4i1/qO0TftR25
	rP/jlZL5w6hdF5SMCQ2+8A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796206361; x=
	1796213561; bh=4riRNexaJ9OvAhaqSVW1jxJvgd9E7J3DQgRvlFnexO0=; b=h
	z8+q7134oPP8mw7Xo0HisMMNGOaoh2At1/hYoplbAU+I9pCE6POgAa49sKXyylOK
	Aipd3ussTWI2hh/GZplZd7XkcSXg/EX2JwflerOfMx4OibFRkVZOaHinR7T0PgeM
	5KMlRV0+fvPH3XKzFhJ6kKluxKXd0hfnAhbBDERuMXgrmYp6pBQ5P8pGy6g8O1ex
	d99bGHPqEK6TevM8+YfnD/kuhpJMwayIveUrDtzkFwIWUCQ77f7+qTThj7YUzE+q
	NtL6A1q2dhgFUT569udzJHwL0Wx51+MwWzGz/50IrYZqyoRdz9wyw8XPsr9uWhdQ
	MGtEjOYd6IgQ5gx0GM2Rg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796206361; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+; rt=PGxpbnV4LW1tQGt2YWNrLm9yZz4=;
	s=fm3:rsa-sha256:AbHCrxOcHicINC2zziaZqWRup+AsXBcrBt3bKmPmEwMbJR5
	6cSC6Zin6nQGmN2X8yczzmKR3oV7ao7AzzIUkF7JXA9MM2V1o55l0qUSjgj8ZIFv
	hlbNN4CZhwcIjoLqZO8LDUP+QnkQ8Tfm9IGzCtfaHWNCoakH3d+JFM9NX80TfaxP
	kGftO87NiVhWUX2wUAubs7AWBKTsGYVfkgp1ZTQvulZjNEWhxlS17Uq5PpQegU7N
	E4zjCirtjheeQUQS+S/U6GeF5LqFyqo+DJKN/frpHvr8X6htg4XyKtD0idTrTHpy
	3BEhoM4B2LvEK8dsBhKJcfQKOE1cgvFVhjQ7Q2w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:CVm7yMYDeSSwHulXY2PBOfZncHrSlEZvGtLfpUsCaqQ=:4riRNexaJ9OvAhaqSVW1jxJvgd9E7J3DQgRvlFnexO0=;
X-ME-Sender: <xms:De8Pa2ZpYo0iXx9Oj0VUWWZdEqlRaLIvPo56F2RP-ozs2mrF1BlgPQ>
    <xme:De8Pa0NYLxc_0SOvSu8IltSSNIiakeE98jG4VH2XfRCmHQnZvMCtzZw2ORaoPG0ep
    OlSAKP6hmvibbXAHEQXPJNxBTtxO2Ti7_x5GhfzEw4RaS4sxc292QlX>
X-ME-Proxy-Cause: dmFkZTGBEQlhQB1LyXve94kGK5Hk2HEvNuzuza5zv0eZO8CrHj3HRzih/OjIvt8jiyMkHp
    CEMtWzRtMax8lChOT5lH8aU4uGEDwhR7qfUBtYeYtd/20352VgOnn9FdxZ4Y0xRuoEUqew
    cktea6zh7YVQZPz1bNf360H4GnRBOKHg1jsu+8mWRBHzNzHHz8FOFyal240jFFNC7kwKjt
    kIWRJrp170dFtWNEe7MbYP2uH0IKemVDkoKxf32wBrStvvZ4vGit3XFHrSEy/Wi9noBmBF
    eH21drexfjdd2L8y8BwyEJMz/FgvXl0v6JZ48UIP8Za4T6CLDQwGbIPUwVTTxIQWzbpHj1
    89hjrEOU4UebyY2nuYLWQv6AfNU91s+RN1kUqi9AoB4arandGbWImP7btjxYWxkj0tWJJ2
    yORRu6p6G2dPXcyTODccL+loUw5ZMTJBy2iFo3nl1lhNbAgATwVHxKraOAgVYVdVaXb0hb
    CquIdbVenYjZeVM+IzHPljftF+/nJQ5LvT9w1d6//HHcGmBVVNhCUEMVI6NQvTGlbTF3vh
    qmr+tDi+tq37JIq1pp5WYKVf1YxXmdHLaMzO/cWe881EhlljMcWB9TvQ9uMtG2KWiGZhew
    m0ukph3Nt5T4P6XZnkJ9VTndvRTMUx0zs3djL9VwC1iaVcPh63uKwfHPdXiQ
X-ME-Proxy: <xmx:FO8Pa_ljqTI8U08EIa76nQM1mhz4fzVnJ0Pc8kCoRS03tC4tVY21fw>
    <xmx:FO8PaxF38bCpS54AirFJWIKhSS0VNn-uBjwqqXoBJ3Pfcgl1LKy85A>
    <xmx:FO8Pa-zvPWjhKYFwq0rEdf_jKB3KQdm-JHuuQ12UUmpRu2Pj91M1Rg>
    <xmx:FO8Pa4xZEmtzTKb0UkDk4xO_TmPEYsnyjgM7UUkjY-SHDU-Hz2Jl4Q>
    <xmx:Ge8Pax79ydBshHxt68FItWu0YtwUzUaJt29Va2K0yGVxLDztIBzbsQ8Z>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 014A832A0099; Wed,  2 Dec 2026 05:12:28 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AmLOnDnrtCF7
Date: Wed, 02 Dec 2026 11:11:58 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "James Houghton" <jthoughton@google.com>,
 "Andrew Morton" <akpm@linux-foundation.org>,
 "Alexander Viro" <viro@zeniv.linux.org.uk>
Cc: "Sean Christopherson" <seanjc@google.com>,
 "Paolo Bonzini" <pbonzini@redhat.com>, "Jim Mattson" <jmattson@google.com>,
 "Jens Axboe" <axboe@kernel.dk>,
 "David Hildenbrand (Red Hat)" <david@kernel.org>,
 "Thomas Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>,
 "Borislav Petkov" <bp@alien8.de>,
 "Dave Hansen" <dave.hansen@linux.intel.com>, x86@kernel.org,
 "Catalin Marinas" <catalin.marinas@arm.com>, "Will Deacon" <will@kernel.org>,
 "Paul Walmsley" <pjw@kernel.org>, "Palmer Dabbelt" <palmer@dabbelt.com>,
 "Albert Ou" <aou@eecs.berkeley.edu>,
 "Madhavan Srinivasan" <maddy@linux.ibm.com>,
 "Chris Zankel" <chris@zankel.net>, "Max Filippov" <jcmvbkbc@gmail.com>,
 "Dinh Nguyen" <dinguyen@kernel.org>,
 "schuster.simon@siemens-energy.com" <schuster.simon@siemens-energy.com>,
 "David Sterba" <dsterba@suse.com>, "Alexei Starovoitov" <ast@kernel.org>,
 "Daniel Borkmann" <daniel@iogearbox.net>,
 "Andrii Nakryiko" <andrii@kernel.org>,
 "Eduard Zingerman" <eddyz87@gmail.com>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>,
 "KP Singh" <kpsingh@kernel.org>, "Matt Bobrowski" <matt@bobrowski.net>,
 "Peter Zijlstra" <peterz@infradead.org>,
 "Arnaldo Carvalho de Melo" <acme@kernel.org>,
 "Namhyung Kim" <namhyung@kernel.org>, "Steven Rostedt" <rostedt@goodmis.org>,
 "Masami Hiramatsu" <mhiramat@kernel.org>, linux-mm@kvack.org,
 Linux-Arch <linux-arch@vger.kernel.org>, linux-fsdevel@vger.kernel.org,
 linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org,
 bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-riscv@lists.infradead.org, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org
Message-Id: <6b1c50c6-9f10-41d2-b92a-100e6de84274@app.fastmail.com>
In-Reply-To: <20261202023920.595207-6-jthoughton@google.com>
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-6-jthoughton@google.com>
Subject: Re: [PATCH v2 05/12] perf/core: Don't unwind the user stack without an mm
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: AB380120003
X-Stat-Signature: 6wghpozmpk6x9ckojzmurhzzoyswqhou
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796206379-315377
X-HE-Meta: U2FsdGVkX1+6fVdl8j/WY/88VrPr5KsfGcXYx+YeH7l7pTmCKNy7OWc92UiWusejEa/ok8yMo56bfM3VBbigIeS8473F1Fdo4xxqxi9vJSdzcJPyIvYeR74NPNdLE1LzyVPqKbnZRtczK/IMjec9tPXxYQe8SsJt0TsSVdAz+7M66DIxMGD2BSjBuaVLs+t3x9p4x5OgqkJCo4cpANKD5m4XrKFygpUKMBG99Cmw3xj4qfWc6P4x9H/2K8+mof6HTCISwKkLX4S/luMxcO8RDEyvj8SyvP8lrrXR5d17TJ+w6DrfBhesNetXq0LcW6qEvp0W/+44Ll8cdiMFSZCWOmALpgR9ZDGegFDMF+pFoW+W9pV6z0UUwJ++JYDPYgBYfE+1bi+yrha/Bo4cT9NuPWCLTYQ9ngLks90ZrKlWAwXcOjscRtcnV+u5aCCetctL3qzWccB3iFxK/pGQE2JhjLOC7zLoX0GFXMVpCH750+Vm8QRtTMbmTLSNO0m3S3TwxKil9GLbIVtZZQkiYaeJucNssGpT0YU6jhrVUtYyal+wjxSyEE1emzR09jhcP/wFQIGR2V3U1VEqRPcxYJIyqNpiYXypOdAkr6RZoA8xYNx9WDX4yUXE3g5fmWvZ+gHdWw3jtBcH5NYZJp1rpX3q0fYYQ4erAKL1DfHIAeTeLES4pRXxb8TO+KMnLqKVIgc8mgUDZcRC3JD1+UUQb8ZjhSPq+9jBdepxiVI6XtQPfCYDpoOlItcTzmOJ8RItqxyQyfaVnGUK+5/c5P8Ps7vwBc7I3Euj7VrGG/VWXBZrqDP1IjYY09h0AeNEVDWhKVVRWxG6aZzcX1y5CtMj0NrmlNs2eGsrGSXo4h66O+KGOd54FNvr8s1gEqtVQ7hffeRRq4VdjNIBYONmwFGnMa1kUGNQDxg9NlILaxRNlLv/ZJoAm/fM1V6VnMCsB05MFz7tf5YU9M22f8fAiYG5ImG
 cFRThn+n
 2D2ylUQLXneRTlkHa8We9kSPCuZolsbLBeFlVukkbDf33/S25s4NmTRhPNlWX+2nBOf/7Z5CjOLNscihTyGTkH5rcDzgJuU0e3HG5lgcmeUSK4pOtpvtc7qmdFST9scUf2N8PVawnJmWGV5134hxL3qr5VRCjeFWNgW0HLfIzfombrfiUUg6bxYdAQJmPI95ZQYRy2n6mEAAO84J0YQUvKy/Kzf8+IKxFdswtHVobIzbzcXo760r9DNS+YeaYrE5X00NRhW0jMxysyausNOv1g/XBRSGHJaD99I0TW7TiZ3cLg04oxzNt7vzaLh7vo1fKnYiOOc5V+rHQsf/dgfMRlu1N1uQZ1xmcB4P6c3i4b2e2z6Bir3xXVHcwTWcJF95aCdH4BPOMQnq1T2VM7TSXRJbFD4TnX6BYoA48UMRDU5osnJhtIZ5tEK/7fCKn9J+4chrr7ElcvIlpnNOo+pPJqmrYsZCRHA95Nbx8h0BMt7oTlYzbpuYgnUYGtwFQDYLdp+Fq
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026, at 03:39, James Houghton wrote:
> get_perf_callchain() only checks is_user_task(current) when the regs it
> is given aren't user mode regs. That's fine for perf events: a task's
> own events are torn down by perf_event_exit_task() before exit_mm(), and
> samples from CPU-wide events go through perf_callchain(), which already
> skips the user callchain if current isn't a user task with an mm.
>
> However, BPF's bpf_get_task_stack() (and bpf_get_task_stack_sleepable())
> call get_perf_callchain() directly, passing task_pt_regs(current) when
> called on the current task. Those are user mode regs for a user task even
> after it has gone through exit_mm(), e.g. when the helper is called from
> a program attached to exit_files() or to the dying task's final
> sched_switch.
>
> perf_callchain_user() then unwinds the user stack without an mm. That
> access does not reliably fail: the user half of the address space
> belongs to whatever mm happens to be lazily loaded, if any, so the
> unwinder may read another task's memory. This affects e.g. arm64,
> riscv, loongarch and csky, whose perf_callchain_user() doesn't check
> current->mm itself.
>
> Check is_user_task(current) regardless of the regs' mode.
>
> Fixes: fa28dcb82a38 ("bpf: Introduce helper bpf_get_task_stack()")
> Signed-off-by: James Houghton <jthoughton@google.com>

Reviewed-by: Arnd Bergmann <arnd@arndb.de>

