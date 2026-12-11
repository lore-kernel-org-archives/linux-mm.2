Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 50469606A325
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 21:26:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=MDKzwnsk;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=3TNQ2nPM
Received: by kanga.kvack.org (Postfix)
	id 6E7B46B05B1; Fri, 11 Dec 2026 16:26:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6C0026B05B2; Fri, 11 Dec 2026 16:26:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5D62C6B05B3; Fri, 11 Dec 2026 16:26:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E22BD6B05B1
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:26:29 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 7436380835
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 21:26:29 +0000 (UTC)
X-FDA: 85532986098.28.4E39D04
Received: from fout-a6-smtp.messagingengine.com (fout-a6-smtp.messagingengine.com [103.168.172.149])
	by imf05.hostedemail.com (Postfix) with ESMTP id 26FA410000A
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 21:26:27 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=arndb.de header.s=fm3 header.b=MDKzwnsk;
	dkim=pass header.d=messagingengine.com header.s=fm1 header.b="3 TNQ2nP";
	spf=pass (imf05.hostedemail.com: domain of arnd@arndb.de designates 103.168.172.149 as permitted sender) smtp.mailfrom=arnd@arndb.de;
	dmarc=pass (policy=none) header.from=arndb.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797024387;
	b=CT1V9lxdp8Bvkit75zetgpUF79gb9DV/jRVlOQNzcaaOsMsJunvRabfQ52RVGeC0g1kXCS
	lWtsn6RL7cnrvdBYZ5KviffMEqhopxk+hPf8NESPgNKKwkPuGGlS4cZ0bQqggN2hCfFtk0
	r3vkVpGrxH2si7MagJFhsBHpLZlERMQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797024387;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZOwI3JEmURQ+rb7Mfy/kuj+ig7hB9yf40taIrFuJHXI=;
	b=JxSrmky/JCrPr3Rx1VS6phP+Ef2jExHcadKHhJE6vBMKFFsa0m8j8nBM6+dUiUeR+doz4p
	5HplEF2KJcOBKZcZEuNLuESIm6Mr6sqnifJmNv61JglD3R52KFa0dAwIaQOkpiBJPOhIxc
	fWJuGpYT7CvkMZw+FO7dlo/u2L3Sc/c=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=arndb.de header.s=fm3 header.b=MDKzwnsk;
	dkim=pass header.d=messagingengine.com header.s=fm1 header.b="3 TNQ2nP";
	spf=pass (imf05.hostedemail.com: domain of arnd@arndb.de designates 103.168.172.149 as permitted sender) smtp.mailfrom=arnd@arndb.de;
	dmarc=pass (policy=none) header.from=arndb.de
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.phl.internal (Postfix) with ESMTP id 519BBEC01B0
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:26:26 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Fri, 11 Dec 2026 16:26:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797024376;
	 x=1797110776; bh=ZOwI3JEmURQ+rb7Mfy/kuj+ig7hB9yf40taIrFuJHXI=; b=
	MDKzwnsk9tUsXPzxYG66MMTn31IdjE0l4AZ6EXXom+bxD5uQTv3wQrbzscSMTbNH
	M5as+hWSOiRnam7rN3zuTQWqajlFTMtJ9OIV49OGRtNzqiB24DN1WZF0JUUGitBa
	TzJqFuvTgGTUFg6aAlzQ/ghAdzrXua336hOvqR4b5xifMkrFkn5cHM3iecyQhXKX
	nyY/Bv0wEMUmwnXmA/sqY6ovpvXatsW2RwI2wbOr3R70Fkcydy29KPuhNjsGxaX0
	BMrz0Rmw0qpZaVf5Pc/SYHCPR/r7FqO8py+3wfYmNxq3sVbVSnRCDpyl1xzmr3bs
	KxErZhDflwUmSPCQsCfVGA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797024376; x=
	1797110776; bh=ZOwI3JEmURQ+rb7Mfy/kuj+ig7hB9yf40taIrFuJHXI=; b=3
	TNQ2nPMqFHxLgblPkbW1k/MHOs+SD85II4KQP29ePXWxYKU9UDKdRHw9bj3fyVc4
	x3YVXrGJE4pPgvWjd4gbQEgY0kBC4Z3rim5LIuUf7wwidd7o41rH9T5hHU/JB6+J
	aZmqzsHxRCJpdTtfFOhBeiu+OoKWxa5EXNh9IOuXgJF0+2Vn/n7LTa6QSpXmsBwM
	pP8SCpuMevLrE+11WIcSh9W4ZSPG9uLsKnVp85F1iOm8VoVtrkHOhPLdfa0pCIZK
	cBYQeyPE4lqXTg0mfadrHThDSGUt5CbgG+eOuypswdqFhfl5r3qQ1X1elIlh1L9I
	gqpBpkQmmmo/2l0VjNDVg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797024376; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+; rt=PGxpbnV4LW1tQGt2YWNrLm9yZz4=;
	s=fm3:rsa-sha256:tZkQb0KO9L/OILtGfIYU9aj2CzrtmQS47Fdnl3iRRGIuAPY
	9FJyxsUd5UPvZGZgBhZibXEdgKN5dgn9A46Eomyd1QX6nmDbzWCIBX4asM2TF/B5
	l4lrXiOnxsrmjNRgOKLLMmO/3Mib9+lGpeBtZ4Qm6/+SCdXOUukze8J5VwSmSvqy
	c6Gu50YZDat/nMCVO3uyjz2uBC6p+bltCtVcaqDD8VmAiTpvHH5PcvE9DNmSltGx
	T01+IisHnGua5vyUttAB5I+ZAxcknP/+6QFNNp2zNEAA6g+4KEJVAtFqtKOSDMVk
	BqotmE4c0E7xT90JEXND2M1tJhG7JSRYRrFVCCg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:geBU2ylk5b8iSatfb0xIoGzRkTh37yt2ypJljcGreSk=:TVmLoRyIP0U0wVPn9uPxpac8U8dvmg/YzRkW9/4oTYk=;
X-ME-Sender: <xms:bGocawcnMvfMLYERd5oZphw17F2kwq5cZ2tmea1UceoDEs57zLMjvA>
    <xme:bGoca9C7bTf9qYtwciZES-ZR4FfynnwZ_GdBelGZbDE3TT67Mt1_g-3SNunl_MMJZ
    AG79K2ky08nGjl-lBXICkPIYu3_MdIoq99ezTj0Ekq7Tjr3YSNLoNL-sw>
X-ME-Proxy-Cause: dmFkZTEQJ6LxGvFwe1PnDE+g2Q15OghgRprsJWcAvFT6xV8XfoZJnm5FDpiNRDK5Pp3N7M
    Zfp+dF4Eybd/5EHgvYw49XZyuyU8CblrxmLa51YnQSUa6lY7FEemgAJVNE+gNbO7TQL8zX
    RW3tMu5aAhrmMz/hao4bQ2dL1Ehh7XD+kKyK4IOHyJiJ8xmI0qgC5fHzmfY9Vbd5KaBwGN
    mIFxHGBuvIGxVOjNGEZ2G9IoouTh7bSBxlcVddFPzHUKkRdfmUkrZy8uxdZwSD2uGVRsRW
    AnEXiC4/0za1TcR0egngl8ndyYVviDDDldk5pIRST2asQbtCR9efnVZt5hlqQ1yrWz6KCv
    1pG1mnN9/NYM9MGqg31RjNfNxUZKeLdJMrewP0PWwDVIyxXuZsKuElQ/b9g5LV3b6mRrb8
    r/vxoGSex7Wvif5CFJmC3q+FFMC/1gbGZ0RRhbAweMXYrDxEZSurT5xVdBWFBRDlEL2JEH
    qwxYI32UbkiG1YZit9fIA9oKTO2QHiFTFSAMXrFvxalkSQoMknNeT+mx9Pywby4f0T9aTX
    dz9HGuGi7kNwtby4jvluIfQKqr7lcLjWwjQBycbikvvT7nRReS7aHHWxnTgRxlCVM5QP0C
    0btPrEcKwkJsk3FR1tRexYdWUgw6dxKsCcHfqtxi0P6FNNATFk4XPbPrgEcQ
X-ME-Proxy: <xmx:cWoca6-ws5takan60byUJBTxg0YKr8VHStf5jcXY-b4vJ_BNhmB3gw>
    <xmx:cWoca912tzIMk-Tfzmsnmm09UjXcIQVmTxHXnjttZFGKKDMtoCbGYg>
    <xmx:cWoca9e75Mp-Ny1OftHNTxmvUqgmNR4i6NYyMasJJdd662XEPogbwQ>
    <xmx:cWoca3CjfY-kh1WXcG_2AUEgdB16c2TJzE9XiPhHDdfMspxSzjPAwA>
    <xmx:eGoca7RnLaKsuHmMxAxQFj1M-DWgQPE4Lwto1DCCv2QBOzkdkG0hj2Ip>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 8FFEF32A009C; Fri, 11 Dec 2026 16:26:04 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: A3GrfuC-YVK7
Date: Fri, 11 Dec 2026 22:25:44 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "David Laight" <david.laight.linux@gmail.com>,
 "James Houghton" <jthoughton@google.com>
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
Message-Id: <7fbb1a2c-6806-471c-8520-214fe20a1e82@app.fastmail.com>
In-Reply-To: <20261211163818.108a6263@pumpkin>
References: <20261209163830.476066-1-jthoughton@google.com>
 <20261209163830.476066-8-jthoughton@google.com>
 <20261210100636.08ecfdc4@pumpkin>
 <CADrL8HWkjKOL7W5s-Psk4YGYGOmJBS-m9fa0PCKHyOAO0V9JYw@mail.gmail.com>
 <a8b39a5e-485a-4c7d-ba32-fb2c04408b44@app.fastmail.com>
 <CADrL8HV0hqxHxeVo8iq9OyMu40omNUBMwdW3-smjaZDzttZBxg@mail.gmail.com>
 <20261211163818.108a6263@pumpkin>
Subject: Re: [PATCH v3 7/9] uaccess: Refuse and warn on user copies when current->mm is
 NULL
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 26FA410000A
X-Rspam-User:
X-Stat-Signature: ctcybko93uon9jxq6bp79kkmj6owxctz
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797024387-831173
X-HE-Meta: U2FsdGVkX18nNBAnLvo6Vj+Ne97RA959rGhW1oHXHuPVJpQr0nLxPF0jrDlbyvRpwiZN6BPGruhUuQMaCfmkAm1ypACi+6iWvRxH9cnUNzNdY5RGyi5oZPgU9zg8gglMtNHLWplZcqfhl+UL1z1qbQ0rcC06nnRilC2M1OzVMHq6xtgUdDKIdCKOH7rqoCcLKTXZqJrSwvqETGbiP0W6j5iUMvqNFasZ0wIBidjKFadMMiQRxqvuJz93wEXOnk4TrUMCFLxaIgMTFYkK25jumWQ4nFXQK+ukcNTTIClj40Q7X3+neMuW0/6yeP+4eM2VPijclEfPWLzVR4MEJ3pbiIycdrVC9yPHuMQZd+3xv3MUiF2kHhkoI1G58+fmuf6K3ZPJoZLmGGW0Hx4v4T6FbXggIcA6scVOlzs4623ox8WnWjtL3HLgxQAsXFSOi6YJjVXRpjWnWIjJvkd/iBuQtcSZmQdrmPwAFTAE1NqU5k7vyq/IbxisxURVXbpqaLktI9/zwJQyG28fDm4e5+lFtFgH3k1pVXQuiwKXA/S0qaJYQR2EUJHqP85LfOjaGWSdP2tjcAubvIcWe0wIOVyneCG4gZs6zomp9aBtBWAoIM7iO5ERVai44/1yPG3EU/Sn14ZwJxISrkn0aGqhQxsR1cK353q0BgqzmMOmLRtHfoQYJyAdPPlsvAOR66Vq2M3aFYYB8QAVqnFYJfGoYv5sfvL0jqomc7VcBRdkV2Al5FecEw+AKE01ECYQVGp12EXskCOhTG8jxI7gX6uGRFLN7I+2FLTDQmLiiemrYqAzZxd7VrlfbXc3kBNoNAaph9TPzdB9ObOGLb9q/wTNsi9mh5HDxa+CZG+Ks1q09b9G/GNIOna1/draujOkWlWSjd6RI2Q6QMT8J3vxDltC+2BoJm8zp3F9B8rTn3Oo6UiwKLKdUiuzSuHxU9Kev9I6WDFbRxLsukKYWyD5nUE8i7f
 S/E28lcN
 Cd7Fr99pZ535b/0hKCl99yog1ijmv7Uqu7y1JFGEMtJ7l/FqjninZVMqxNPdM6JbO6czUvo/4IIaY2q5vv/OLB8hArmOuHZo0SQ4XzO/rkVXHg0429jprlYsGMp7IMSBQlQKF5LvK3e3XTMlF9Nic+SauXSwer6/G+jyMwjU8nDZoXDG2FJTXnwaacfMvsrN4xp1hC1sx/IKhb+uu3jMuNSSDhQb0C7GVj+9zdOFcRbCILtk9JdeGX71thjH84UJqtEXEwP49BfOC+2mcKyBtdPYTZytHe/WM7ZrYj8+Bw9DAhRLVQxhZVphf06eTVNTZ2XPlv//BIabsuOt3cgnr2HUqUCpyM6WyPtJH7bBHTh2uCyEVIdVkT0Hj5ASUPj0LPbSpYPc7350ahACtU0jzufLY+pHBE3fsCQ9iKTRDTTZ7SfPAApx9S4Vd95CWWVHabxtWSFfjwpY83XFpUg/gqKA7CTU5hi6vSyqgRY8vSEdspWfpexP3/5GxN4Ub6fq9YYAtDfHn/9oU57/DtxA/YkXuT5WpORrwYSVUrIg2Tt5A5i8lc5oJscyw6tWystALN8x5uwYub5wSwKL3TQCdcYR1nygPm5NLupra1RionGyI21KcLteZre85+0uiPy5rYv0TarWnIv50btdX0VdOrVA9Ib7PFW2q1wtRbZv04wLUe3h/ezRUnt0APytvvTDZEeTHRNC61J+96bI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026, at 17:38, David Laight wrote:
> On Fri, 11 Dec 2026 10:32:26 -0500 James Houghton <jthoughton@google.c=
om> wrote:
>> On Fri, Dec 11, 2026 at 6:00=E2=80=AFAM Arnd Bergmann <arnd@arndb.de>=
 wrote:
>> >
>> > On Thu, Dec 10, 2026, at 18:00, James Houghton wrote: =20
>> > >
>> > > If we could make "runnable without an mm" compile-time enforceabl=
e,
>> > > then I could get behind the static analysis argument. might_sleep=
() is
>> > > a useful preexisting analogue. If might_sleep() could be made
>> > > compile-time-enforceable, then we could make the current->mm check
>> > > compile-time-enforceable too. =20
>> >
>> > I think I'd also prefer a compile time option here, but perhaps
>> > one that is default-enabled. CONFIG_DEBUG_ATOMIC_SLEEP is usually
>> > turned off in distros and mostly used for debugging, while
>> > CONFIG_HARDENED_USERCOPY is already turned on by a lot of distros
>> > and by kernel/configs/hardening.config, though the default is off.
>> >
>> > I'd also be fine with making it part of CONFIG_HARDENED_USERCOPY
>> > itself, as both the current->mm check and the object size check
>> > deal with runtime detection of usercopy bugs that can lead
>> > to data corruption. =20
>>=20
>> Putting the new check behind a Kconfig (that generally =3Dy) makes se=
nse.
>>=20
>> CONFIG_HARDENED_USERCOPY would be a good fit conceptually, but it BUGs
>> on failure (and its checks are more expensive). I think many
>> production kernels will leave CONFIG_HARDENED_USERCOPY off but would
>> want the new check.
>>=20
>> So I think something like USERCOPY_CHECK_CONTEXT (bool "...." if
>> EXPERT, default y, in security/Kconfig.hardening) is probably best.
>
> Hiding it behind EXPERT doesn't seem right.
> Isn't that usually used for options that are likely to break things.
> Can't you just make options like HARDENED_USERCOPY enable it.

I think hiding it behind EXPERT is fine here, though not absolutely
necessary. The "config ... if EXPERT" pattern is common when there
is an option that is dangerous to be turned off for normal users.

    Arnd

