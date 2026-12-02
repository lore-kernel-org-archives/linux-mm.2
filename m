Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 95971606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 13:02:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=DrxqxdiZ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=v+AKyt3R
Received: by kanga.kvack.org (Postfix)
	id B3FA16B0609; Wed,  2 Dec 2026 08:02:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AEFE56B061F; Wed,  2 Dec 2026 08:02:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9B7A86B060C; Wed,  2 Dec 2026 08:02:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 2EC416B05FA
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:02:58 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 84D5F1202CE
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:02:57 +0000 (UTC)
X-FDA: 85499057994.01.440977E
Received: from flow-a7-smtp.messagingengine.com (flow-a7-smtp.messagingengine.com [103.168.172.142])
	by imf08.hostedemail.com (Postfix) with ESMTP id 25A96160014
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:02:54 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=arndb.de header.s=fm3 header.b=DrxqxdiZ;
	dkim=pass header.d=messagingengine.com header.s=fm3 header.b="v +AKyt3";
	dmarc=pass (policy=none) header.from=arndb.de;
	spf=pass (imf08.hostedemail.com: domain of arnd@arndb.de designates 103.168.172.142 as permitted sender) smtp.mailfrom=arnd@arndb.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796216575;
	b=FeSDlDJzP4dQP2ASbyDjhaDzroacoT+TomrIaEH91Oh2MH6mHlmTWrrfd3NQKbCRyAXwrD
	ZpfOhu9lJLFziJNZbzhMWzJxegn9kUFGAq3rgALZIaYmw92LsvvXt37mgv18giCGA3FRKy
	n2evebALC035KaOVXiioqS0GpQ4pGf8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796216575;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9/IJK9IQi2sMfSUf13p3tXoXfvY7TZQPpcMg/xNGjpI=;
	b=BU4NKGP3PVUxCNCsB6TlxdoL2lAomy1I2AKHuaG4Yu7xGoIrCZWmh07ph1dlQ+eKlm6K6h
	ARiZbpeexEpEDH1W+ocDwm52igwdmess/CJQ6M0A/Gp6vAWLO3aUC4nKKfKj47esMNbmLo
	SQ1UPPyLUm8684yt9mn0gAJ7vYlBLtk=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=arndb.de header.s=fm3 header.b=DrxqxdiZ;
	dkim=pass header.d=messagingengine.com header.s=fm3 header.b="v +AKyt3";
	dmarc=pass (policy=none) header.from=arndb.de;
	spf=pass (imf08.hostedemail.com: domain of arnd@arndb.de designates 103.168.172.142 as permitted sender) smtp.mailfrom=arnd@arndb.de
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id 46DCF13801B3
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:02:54 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Wed, 02 Dec 2026 08:02:54 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796216560;
	 x=1796223760; bh=9/IJK9IQi2sMfSUf13p3tXoXfvY7TZQPpcMg/xNGjpI=; b=
	DrxqxdiZnilK1FP0mAQBHZGKlgYgweqhQn6Ra/EefmZxyRdArW4QkTEbamBg6VKD
	UtKUn32ryP2c8JW8aZtEYv/VdjV0SZ2X7ysG8XbFnwyIOSUg1CQ/w/fvqIXvlKDG
	SxNmS50JoRWOmTc/X//xoevjUB0s+nlmsMd8EBVUS1BRh7DksT34MRR+sR8KhFAB
	OjcHs8qgMA8THVpwe5nY+o96LvV9z32NI2onpe+/CCozsXlIrzH5zGisnPtDFwCh
	eH3mQBlE//9h6m0q/tnaGtMJ/m69FOmFjaRWjBd3BRaIFACoegSO0SDTggG8o9H/
	8IHZE6xUDIFy7Gsj94HQvg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796216560; x=
	1796223760; bh=9/IJK9IQi2sMfSUf13p3tXoXfvY7TZQPpcMg/xNGjpI=; b=v
	+AKyt3RqZPc+f+5l2d4pjV+aiH5hBMHhgmPLtvu231uKIOHg4slOcTNeTkH9FIu8
	b+SM3tmSZnpKt3Ep4BCRxeOoODYdKOL/tz9dfxdAtWB5+Vf1bX7l/CiLvUfNXpjn
	6CVnIUNoMF6OiDEBT8e+6roCpXtg5hzfzUhlRQSN/239TXxOPcpk1f1v0951Vq5Y
	/1KyFZOfUXRjmLvjWYgFnXaN1zupWJJaGu6wBScy79FUMbr9VBooh3uS6rWDbXvE
	4il1mf+aAX8Y4mYXBZyGZj6GsafK+5rw104ilcXA11vszsgm95fz3l4s1tZH/r72
	8gNC/6AOUKArre/K/t3OQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796216560; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+; rt=PGxpbnV4LW1tQGt2YWNrLm9yZz4=;
	s=fm3:rsa-sha256:p362hgi7oycGCZFAgvOPhBD1TR8JJlf8CKr9+eduPphK+l2
	IhJhN825GhmoeA1zF7XL9PdKPNO8tbMAYQ0u5kp5B+oVCYNEmafVwC4okpqT8sZG
	yvxVW/v9rfbyiXeSI/nOMj4YxX6nhcNVZQonnA9R87Au1KEhmU9Kc3xK13wqEv11
	jA0eVUPdkXc/OzCVBkbiEGAxkP3+U5gaJxrbEAkpPhdm7sGVBhfYiAOERa1zkvOv
	0NSexGG33Z6TdIkV9+gqATEpbtnlilUFU11vVCyvfcSoHdWnQ8GAvRqKNUeEIGDP
	ClJBa90FPHBzgG1H+zycm+uHIIIEv2WGeQ6VI+g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:jCLoQLoV5MS6Nd4eYahFuc7OtU+ezT8n0HGoIeKAnIw=:m9RlZYhnmQfg6KfBh7/KkP96RGAP/CmkWNXlaOZ6EjA=;
X-ME-Sender: <xms:4xYQayNbckU3AVmBOglDa_82Eq22SZBgsMIktwfVXxPK-32hd8-X2A>
    <xme:4xYQa7wTZYniiV4ke37p6zgE9rzCCsZQhwJR-jE2N8Mo_DIEn1XjPc8dWVPonR0p1
    DKJpRT-JOWxCnU-QvmcqeYpuh2wdLrbsOtnD33U0XYG2F4NEZTPxsQH>
X-ME-Proxy-Cause: dmFkZTE6rcEl3VN3Sh7oFHz0l8U3C7nldpd1EAl+fQ3vs0OZn7tKs5ADtsxPCtsJrlFXh/
    uu4YQR2I3vxboxosuASTQ5Sug04uc+2lxedqCMkivctIYEPbBQaP26vEeqyM3Tic5/XG0t
    ouS5XAsMwdK/36nUgnpCVKwcfmNhcBndwdjFB/9WDLI04KjTn1C5fo/m/I9u921w2phGpv
    4IYJcttnPR6X27UrGVFlwU9gyhiAAy0bjZZhwNdydjt3Dt/NuP5r23oTuTxVEPUP4yo/Y0
    EMUKs1HTGxa4ucSaOoliX52Bn2+q/+1j9X4wSO/slHZZAcIuDbBI1qf3Mn43KrbFZvL+BS
    AuYKT1xYeDoFrMDVNnRqvSLu8z420/g+DCcKHTWtqeJ8vJqmJdGZrD8D9Q94KYIJLnJEYN
    N9J2CaSsqygg6dqBCzk66T+Y9dmV2J6iGuuoICYDKvJvxho0VCw+Z2hcfV835Icm0iHH7Q
    bmXRbPcd11OhX0HoNR8Res4r37BCLXX0Xx8cDNjskSu6iR1afQp0Gdz3zZZZMKH+PgAdzE
    gvrOxzVydVfhPtEPeYV/z22CVU7DwvQzJ0a4DZr5OqRGh6VuEkyrKMboOb6B15Y4HKPQno
    EstLGJbYQf/WDvXdj6WHU+tvcfaejaoC+SLCWs7nBeB0vE32kiqXBn88An8A
X-ME-Proxy: <xmx:6RYQa74YB1TC9NXATHassoP3YYdLIqfwjnqCQUWulOX8aqlvAiBpiA>
    <xmx:6RYQa_Js3JFpdskpGlRWBgeXH81_r1oa7gL2hmpo8j2WwyHOrsKQEg>
    <xmx:6RYQa7nGnA65yvnoVQ3P8TCoEsDNJvXNrhaF9wuNXEGCM6MxnU89tA>
    <xmx:6RYQa9X8a0EtcfSq7_zzHC3ypStKPYXixrH2xoqvLRDeq7K2os4mvg>
    <xmx:8BYQa4pLYL7V_axr4ux7uPhIWYaPTYAOpHt51ncqIaerSt0lLAYxmYQc>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id E664732A0099; Wed,  2 Dec 2026 08:02:26 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: Aosl1Dtb0UaR
Date: Wed, 02 Dec 2026 14:01:46 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>,
 "James Houghton" <jthoughton@google.com>,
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
 "David Sterba" <dsterba@suse.com>, "Daniel Borkmann" <daniel@iogearbox.net>,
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
Message-Id: <a611a1a5-e20f-4ff1-aeb1-520a307e6d30@app.fastmail.com>
In-Reply-To: <DN9Y8L5AIGLD.W827PTR0U1KG@gmail.com>
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-7-jthoughton@google.com>
 <DN9Y8L5AIGLD.W827PTR0U1KG@gmail.com>
Subject: Re: [PATCH v2 06/12] bpf: Don't read user memory without an mm in tracing
 helpers
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 25A96160014
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: npcjajokt8tyhyc87hoaxni3nk1asb6o
X-HE-Tag: 1796216574-140984
X-HE-Meta: U2FsdGVkX1+En5tpzILF1x9RaKV/ykF5gZwVooNqMytAeozF6LyKbIt6dnxIAqm01S9wbt8e33aLZzyeRRyqfBxGw47lijQMJWCTpGEDHNoXHmdNJ3wf7BCcbMMxeipsuzaN1o4FKo6G6C0srjrj61i9gwdirVMesAiwrRjMWQ55S2DiBTUzcpizdS0xvOyJ0MGgfZpSPoLt+sEc4G+xKFgRgK0F36QcGnyhHXR3+ahaPKyqPZJPyWbbMpwBFpdMRLdEoTnPawxp22Eq5ukw0STigy4UFfnoKUOAA1gJyqjCmn6m2KyH42TI+G/JNf7JhQsciwNquASfr4pzo7lwKLSX0B09ZdTCWiT9rqT8RXn1uQznqaywbRNxiNyrHSjTCGNGNLK0wYs2ksGqbtaYfzgv1wA/uH5Xrd0wAe22VNcX7+CEiUluHD7bwb3qg6kESDm/QBMMl5M9j/+RnUoTZvVFtEeXCnCzUb5ZK6LLMv2ukqwVnJ61LxNSjujyPEbblI/zUltUqf2/R12vC06w2cLaVUv84nZoJZ9h1v3rOP98+oBtab+WfjRFcKnFuQUpQAeTdAfPg2BHAycA0ZoCjncjtwjVe5uTN+WvBOBaGX0i76WQiSK9q3j92t/DP7OXoyw07chlNkvOEOlxvwxGy4I5yhkxm0kNOH4wfzIkKOYud7Hq5Wk6XxmK1t1FuSylBWbKBUEhQveWBHFHXCjlwMz6X1us396O+ScbS+3DZK+w0ayaav10CBqj3jo5R54XdxeJNpPdKb7ouL2e3NrZlbAd0WIuP6okWOUM/BgP89GJ7t5M9IztrnUB9ZLL6OBw9Dqsno5GccrodQk1HZUCLY8M3pQHWeKEukoTuX+V4wUjnQP+hbph6EwGVDVMUXQmg4f7f2coz0hevmOupZibWD3KEa6v7Wl1xKyu/tW5CankFE96rhbdwxKezXYHzjRvFu2wUVRcw8MzLXdWfW4
 VtFMgNHI
 hLHP/ghVaZ7X2gthKWnYhce8Uj4Ezgk8K+WklYskB1Dwo+HiOQSjksVF5rWbv8bfNHjr6feMb6cXnYVkAo3WqDfdDeubPUq5KYGRE3vpra1VjAXQj4AYjnUJH8GcP1Gz0XEF0bc0wfgi7ORi4LKqOu1OPp4zuHQ1XEo6+QdW+3MunOqf2IuJWNF/yMt5/i3BmCN7VftVyNafgC1zjWWdEWRHcFBwdaOefDp/7OBxwXw2eebokjU68vLyuJT/8cdl3+fugO6r/MNXIELmXulWpaSMu+1lHC7hnMiXquAoRsOESjs9tKNyRLX2UgrkF/UvJc8vAkR3QzGFepwx3XZdRMBu62zaIoV0FQkKzHfg40CWuxYCTRAc2OnyYc9qjbiuZSxF8CVKcWIRath3VG3pxocwWqMyzD13/AWbdWDuX/jjErjeHdjhLWk8Kis2IwpAKR5O9oD+j8J//GCT8t51D1LAVB8tQdg4MOJlCWtwS+xdPKBlmYVbRNeM0b8yYDsnMB0N2JYPQSchcrokDUnfKPgqEEr65UNJ01ogvshBJwZNjLgvCx1CW2ythzIn7hUwjto2oNtSiXs2dAnU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026, at 05:07, Alexei Starovoitov wrote:
> On Tue, Dec 01, 2026 at 06:39 PM James Houghton <jthoughton@google.com> wrote:
>> +	/*
>> +	 * Tracing programs may run in any context, including kernel threads
>> +	 * and exiting tasks, which have no user memory to read. That's not a
>> +	 * kernel bug, so fail before the user copy helpers warn about it.
>> +	 */
>> +	if (unlikely(!current->mm))
>> +		ret = -EFAULT;
>> +	else
>> +		ret = copy_from_user_nofault(dst, unsafe_ptr, size);
>
> The nofault helpers exist for callers that run in any context.
> v1 had the check inside the helpers. That was the right place.
> Nack to v2.

Looking through it all again, I agree with this now, as it simplifies
the rules. If {copy_from,strncpy_from,strnlen}_user_nofault()
silently fail on !current->mm, a couple of patches in this series
are no longer needed, and James has checked the remaining users
for correctness.

     Arnd

