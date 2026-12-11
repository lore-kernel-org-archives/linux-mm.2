Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 72DB6606A681
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 11:00:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=q479Wgzw;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=nxMUbCGb
Received: by kanga.kvack.org (Postfix)
	id 75D396B06C5; Fri, 11 Dec 2026 06:00:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6E7406B06C7; Fri, 11 Dec 2026 06:00:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5898A6B06C8; Fri, 11 Dec 2026 06:00:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 89BE06B06C5
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 06:00:22 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 14B4E1609A7
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:00:22 +0000 (UTC)
X-FDA: 85531408284.04.CE032A9
Received: from fhigh-a3-smtp.messagingengine.com (fhigh-a3-smtp.messagingengine.com [103.168.172.154])
	by imf06.hostedemail.com (Postfix) with ESMTP id 00E2B180005
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:00:18 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=arndb.de header.s=fm3 header.b=q479Wgzw;
	dkim=pass header.d=messagingengine.com header.s=fm1 header.b="n xMUbCG";
	dmarc=pass (policy=none) header.from=arndb.de;
	spf=pass (imf06.hostedemail.com: domain of arnd@arndb.de designates 103.168.172.154 as permitted sender) smtp.mailfrom=arnd@arndb.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796986819;
	b=NUSOtEaUDBHUd+0gbkWZkGZpBFg+hruPXpdUBmTV9VzUdnET2pOfzNqySup8IcTtN4LpLK
	mG6eoI7qSAe54oz19ikHvMj3Rf6xcg6UBrC2fea1GrGT6qEXaAqwgsPH6PBUFF2ryUQ/5B
	ilsak62QfZX0bF7ueZ2BpsWebZ7NCl4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796986819;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=x7kn2VyK6YSJ+BwM4GHFuQKD3iur3TQmnT3wXmXwbKg=;
	b=pLe6Q+EJT47nFoz45+yiUoigdvJ0rDBGAZaYGvj3xF/QNVeMywJUFuHwJ5B8Gax49Y+YQ3
	7JSkThgnhnbuyJPmhkwNl8Gz6VD8MR4KML9Gef24F4dyoF89QJ7vpemL/eZXkE2yub4lvD
	kmAOKiEYOs3OeeRMRMbsNg3D8V3bnAI=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=arndb.de header.s=fm3 header.b=q479Wgzw;
	dkim=pass header.d=messagingengine.com header.s=fm1 header.b="n xMUbCG";
	dmarc=pass (policy=none) header.from=arndb.de;
	spf=pass (imf06.hostedemail.com: domain of arnd@arndb.de designates 103.168.172.154 as permitted sender) smtp.mailfrom=arnd@arndb.de
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfhigh.phl.internal (Postfix) with ESMTP id A9B631400284
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 06:00:17 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Fri, 11 Dec 2026 06:00:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796986806;
	 x=1797073206; bh=x7kn2VyK6YSJ+BwM4GHFuQKD3iur3TQmnT3wXmXwbKg=; b=
	q479WgzwdWMxHYT5S3bK5ZB3OLr84XJ57q5iGKRncQwkC7D8j0mBjsdKHEaYL4RD
	bUKFh/mGaWbL3q+ulh/JB2ZXYukG9INWxd8iwYju9PyFh8c5qcjZHvZ2pfTrz4UH
	ppUlewFz0GS8iAoWrGZb+EViirlA4ezUlfG+9MMKUODRAx4THmk7oazK3pV1IcKH
	7219DeP10p05MJjB7H6OaTCN2mMVO9CrrtJOAdf1G+w1dEt5gNYdpTnquqZuQvII
	GEvdC491wAOHY07qDS6vvNTHE0aNtKZdaP8UmxcY5sIG5LycYR8kF3/iR1GEXcPE
	m9bBQxo2fyo907+8OfVdTw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796986806; x=
	1797073206; bh=x7kn2VyK6YSJ+BwM4GHFuQKD3iur3TQmnT3wXmXwbKg=; b=n
	xMUbCGbgR5Z6coE9+ogXhpbz625LfY2AMbKk18rbz8MOARUrORm1tyRjGVDyNxq/
	Y6rvOa98uwIinGhFPORLKzn+U37TG++qKxOPGsaG4E94sInP85GIAut1vC5F+ZBP
	k1vYfnvDelgNCgmqyuTVLc9f0BjqDpKv87r2Gk22QGTaN9/4EL/11faZSHeUcPzV
	0W+zc0DDJGbn74U7Bsvfr9PWjpX65ccVr2i0HSSFOf6MlWNb+ylgKXcOmz41Q2kO
	HV7HM70JvpLuVznrhhQme+ASVYR4DK4DFCQYdVKLhwXgO5aoWNuq3zmQp+oXPqz3
	/tCWF20iopXqs1FDo1rug==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796986806; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+; rt=PGxpbnV4LW1tQGt2YWNrLm9yZz4=;
	s=fm3:rsa-sha256:ogkCdUBTYZGJmAk/rm1AN1kBvcixH57xN3VespwGwRgtw2c
	WqrqrIpp1LCuuVzLHF4aYZs8kt3yJ20GIzht0jwrbBaTvvqP0bfVswdHmUfw7kaZ
	H6J8vprcvfyum7kZj9tjGSRY9h+MAFVOL8SZPPpDbl+EbG72bU/yaPXn4nvVYBCP
	Bzy/fPG2bWxFnSdV9h5GNUrNEZJNq88g597pHe4JmbxWxqpsUJbE5yQ+kQm1lztO
	Zm9F7C7U0KM0SjxZnWM3zSZObA16a/0dvygVuKjG7rhfj/S8bhIp+U0fVf8g5Cd5
	4LzSAEtzRlcQfe6nAAUctxUkKW1PMlnQ7b107og==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:HgnNjHIgnn7w2hLBjaOzGapP3A3bqcUz3hBFNUviBGQ=:dLqbeHy476D87dRcXUxcY2u87+BGoCto+UGMQgxJ79k=;
X-ME-Sender: <xms:q9cbaxFOt3MN9QW0ZbPSeo139ZMzeun6gDMWZrCb8HLoAyPED_qkJQ>
    <xme:q9cbaxJXaobwqvQrrgYjHdKsEHKLxqnG4CHwWc5o4AJSgewOdtrvnb_ngxOykkA5U
    NrrovAIw5VXTZYVoPd7EArUs_YVJty5cipXh9J4nCEee2Tba7HL07te>
X-ME-Proxy-Cause: dmFkZTFFBKqqCh46POjBpUBDvAtGAUTokep40M2+knabB68jqFw0Eg2rK/nSlPPzT+Mi7a
    xul3FfL6OxvTIb2QjclTRLtFo44ftwL5Mdb1Sr4v7uIupyc6/XaUHLsGny/GOV/oX23NkT
    JRm/Do+YnnqkiwsImY9A2l0tVKSrI+utTflhi73e+FaHNEybKo9zKJqG1NcFsezORS1aHT
    GHtSWUPpbT1xmzC4+XkuYkCGP8p2QeMQj6UOiPK/iIAnAdQBEkmu20ssOmCES+coWbBBc7
    R1Uw10DUVrFe8aAIRp7lTcaEEUHRdnvWFhugpfQjmXEcpyDkBkL/agjIL9Z5QSdLkHwBSi
    5HkwkfV1L36rphbsIfdhOkRMIHkIz0ZhRb3p6zxtoGvM8hGFb71Z0cSdXkBeRvSp64wkXJ
    WeJC3z9P1DZ/IZrYFkx4XzFw6fuQQyNxlbZdpZMzU7iru2DQjfJQPYR2EGNQUP+8qDJDe7
    3yAWmOF8MnmvSD1EASSrhsXFZpuo+Oqez0dM7MwwMs+wBeo4Mpgy0EKTZe5EaecNI/lCCQ
    zrZ0+hWpI4A3K4GLAX2jdvJ93Warwk0daoLZxAEAuiVw5smwishaqBqZzP2hbaiDKMWN4t
    3objEfdQSWpKEHBScaX9ZbCHkfiyaPohwINCXJPn38vNFQ57kfVYWQ8geTEA
X-ME-Proxy: <xmx:sNcbaxnD8uXWBOf3GjgHqruT9BqCTwUBdz4nERdRaST67qCt5qPrmA>
    <xmx:sNcba_-J1V-FVAAlCIwV4Ui58moL7xPiO6LTC0x31MIqN6G8P3W6ow>
    <xmx:sNcba1FtOyXawVK5NMreOd4Qcf4UDKKRPKdmjLuM3BrWWrrStUHQUg>
    <xmx:sNcba2LQUlJBp3HQB0m-Opyn5mpR5WoPCvF_JUGk16h9LlLA-IsWcA>
    <xmx:ttcba8a5vLf6CeueoyTpQFrOIKPjYmrblZZ2UweCfjoyUMlEryopXTB6>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 2481332A00A0; Fri, 11 Dec 2026 05:59:55 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: A3GrfuC-YVK7
Date: Fri, 11 Dec 2026 11:59:23 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "James Houghton" <jthoughton@google.com>,
 "David Laight" <david.laight.linux@gmail.com>
Cc: "Andrew Morton" <akpm@linux-foundation.org>,
 "Alexander Viro" <viro@zeniv.linux.org.uk>,
 "Sean Christopherson" <seanjc@google.com>,
 "Paolo Bonzini" <pbonzini@redhat.com>, "Jim Mattson" <jmattson@google.com>,
 "Jens Axboe" <axboe@kernel.dk>, "Christophe Leroy" <chleroy@kernel.org>,
 "David Hildenbrand (Red Hat)" <david@kernel.org>,
 "Chris Zankel" <chris@zankel.net>, "Max Filippov" <jcmvbkbc@gmail.com>,
 "Dinh Nguyen" <dinguyen@kernel.org>,
 "schuster.simon@siemens-energy.com" <schuster.simon@siemens-energy.com>,
 "David Sterba" <dsterba@suse.com>, "Alexei Starovoitov" <ast@kernel.org>,
 "Daniel Borkmann" <daniel@iogearbox.net>,
 "Andrii Nakryiko" <andrii@kernel.org>,
 "Eduard Zingerman" <eddyz87@gmail.com>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>,
 "KP Singh" <kpsingh@kernel.org>, "Matt Bobrowski" <matt@bobrowski.net>,
 "Peter Zijlstra" <peterz@infradead.org>, "Ingo Molnar" <mingo@redhat.com>,
 "Arnaldo Carvalho de Melo" <acme@kernel.org>,
 "Namhyung Kim" <namhyung@kernel.org>, "Steven Rostedt" <rostedt@goodmis.org>,
 "Masami Hiramatsu" <mhiramat@kernel.org>, linux-mm@kvack.org,
 linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org,
 linux-btrfs@vger.kernel.org, bpf@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org
Message-Id: <a8b39a5e-485a-4c7d-ba32-fb2c04408b44@app.fastmail.com>
In-Reply-To: 
 <CADrL8HWkjKOL7W5s-Psk4YGYGOmJBS-m9fa0PCKHyOAO0V9JYw@mail.gmail.com>
References: <20261209163830.476066-1-jthoughton@google.com>
 <20261209163830.476066-8-jthoughton@google.com>
 <20261210100636.08ecfdc4@pumpkin>
 <CADrL8HWkjKOL7W5s-Psk4YGYGOmJBS-m9fa0PCKHyOAO0V9JYw@mail.gmail.com>
Subject: Re: [PATCH v3 7/9] uaccess: Refuse and warn on user copies when current->mm is
 NULL
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 00E2B180005
X-Stat-Signature: ng97b61gthqxczw7xf4uk1k6eicsybo4
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796986818-960551
X-HE-Meta: U2FsdGVkX1+oviqgAN3REXC0bIDQg1/lFHV6wCcO7G8+VX4DNrVLDdnJkBjzO0WDn+D7HEKMrQFnwf5XAY8wEUe2JK1T6LSEiYyx/ORZBe4FO2g4M8KiG+24ETmjLyEc5zJX84Z0nPkknPGDqBLiMYnj59VSj+vJow6Q0hFkcxUR3qnvuxftHmgCiMe6fzuNv26L0ayGoBQ3MJVs1woPx9JvlRW9tpDl9JkRG1hCp/O27W2p8b4VWOGFa+jR0dnt5VronBhbxjoGmWvzZ4tOp4cia9Z/w2yaU5/3+Bhr1GHSx3kCHOXqSlo5fjoe8ikc1KCEp3uoEd7Ch1pgTU7cqrr1mMXtYCugau83P4qmnByU7ANArBK4c2fs1VF5mFDyaysj1YFR90e6gEsu1Eh5jqOrkUrRxF3NmNRkbGcmcs7cj1tCOY0W9UtY+IQ3/JL9nGFCSTwdIx8vW9E8JxoKm5vvvs94N8pW58X+is0NG6PXkD5+TRhVDDdVHkFgauAIPA55XHb11oRKFaqiCC0DiTQIF0mm89QAtkU21pXHSkWaOITwX1CWMezr2mX71ne+zMN63YtgrF3QCjU0yNl7AYAY8ECmHPF+zr4qBX6uvjGtOCcQ5kXZNjV5KVzAjZVtA5FzWD3z95wTDJaEjNvqsanIm4t5HS4YxPyYf/aqoaJV4xh0p0SUxCpArXS4JomYwg3dZXcH9i3l3JKVGZIQgIF/lxYp3Es3b81UwPLaIaEJ4BnSpN5RkVbfhqoLuq2fFL4qOxN014ol07VArxfhc/g2ubYRNah+IhdMV8hjMDbzvQMeWWViCxh2mW2raCgYD0uBO7XsGHcG6/eJAeJUnmE0zW+BZJvbJKYAXr2sTEdJPTdovYOdVgDlfTFz4d/HmhL9oxiqQhv16YhOePkaaEWNWxVgxOipsKxpQzXvsTP7McQ9ysIpTBrPst8T8j/t7bO6PlBo0fjwEWqeul5
 R4ugEZIn
 Rc+sV4os2PlfGKMJo4QGF1m4orkqI4LB0GSOvxFPgpdrEhiV8pZrP0UVUidCKlJpjmgYuWh8e9OnXHwxKqQ22waSZ8KeBo4xY54zQJLSQV23j8vaAB8SVDAv3UWwjLB6ua4LnC/DeGHP4JQJcxZjZCoqbpTHlLjgJguMqmQsSK5UZZTVtGepQRfHFRgu0hAGc9UC9DPmbXj189gO+awu0kVQrKrzfSM68auZIZgyMM8Rhi8cSZjKxCkkC9EQLE9GTJZUDRfQJdsI9OUVWKIQcsXleylmRiL1rjryR/rMyFSZPJCj/4t8ZVL+Z7gItoYOJCs4heHwVg04J2wTO3jakcACmDANeQJJawED0LOLJqMCJiJfiuZh+DiDxgF+IPPAEO2zoeMq+SAkfpwayDUa7PCqdRJMoeIULzJGCiQaDKw8YbnAdKZxUvi6QqkjOLD8nZlZCjd9ryoUvc8UCzkXvQwT1SMpGf5mQ9QkZgLfFoE3DL/9lrguT/rG+/ccjSHMncdMNxywfI4ZC+L6Q+uIKQpOU3LQMxUkah0sZzBkdgFPmlCBqSbkmeeD6jZFAVY7GPd7yP+a/hdhJcmw8krpkBUpgveyiM6ZqMJug5G+fElgxtfv3+oozJBmywWsWvsUki5pO
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026, at 18:00, James Houghton wrote:
>
> If we could make "runnable without an mm" compile-time enforceable,
> then I could get behind the static analysis argument. might_sleep() is
> a useful preexisting analogue. If might_sleep() could be made
> compile-time-enforceable, then we could make the current->mm check
> compile-time-enforceable too.

I think I'd also prefer a compile time option here, but perhaps
one that is default-enabled. CONFIG_DEBUG_ATOMIC_SLEEP is usually
turned off in distros and mostly used for debugging, while
CONFIG_HARDENED_USERCOPY is already turned on by a lot of distros
and by kernel/configs/hardening.config, though the default is off.

I'd also be fine with making it part of CONFIG_HARDENED_USERCOPY
itself, as both the current->mm check and the object size check
deal with runtime detection of usercopy bugs that can lead
to data corruption.

> +static __always_inline bool uaccess_should_fail(void)
> +{
> +	return uaccess_without_mm() || should_fail_usercopy();
> +}
 
I'm not a huge fan of mixing these two concepts here and think
keeping that in the caller is more readable:

@@ -114,7 +145,7 @@ __copy_from_user(void *to, const void __user *from, unsigned long n)
 
 	might_fault();
 	instrument_copy_from_user_before(to, from, n);
-	if (should_fail_usercopy())
+	if (uaccess_without_mm() || should_fail_usercopy())
 		return n;
 	check_object_size(to, n, false);
 	res = raw_copy_from_user(to, from, n);


     Arnd

