Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 64ACA606A325
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 15:35:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=ekv5uaKa;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=zhEez3Ud
Received: by kanga.kvack.org (Postfix)
	id 77CD56B05BC; Fri, 11 Dec 2026 10:35:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 754AB6B05BD; Fri, 11 Dec 2026 10:35:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6423C6B05BE; Fri, 11 Dec 2026 10:35:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3BB276B05BC
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 10:35:55 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id CDF5780A85
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 15:35:54 +0000 (UTC)
X-FDA: 85532102628.03.32FBE1E
Received: from fout-b3-smtp.messagingengine.com (fout-b3-smtp.messagingengine.com [202.12.124.146])
	by imf09.hostedemail.com (Postfix) with ESMTP id 6C6CD140008
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 15:35:52 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=arndb.de header.s=fm3 header.b=ekv5uaKa;
	dkim=pass header.d=messagingengine.com header.s=fm1 header.b="z hEez3U";
	spf=pass (imf09.hostedemail.com: domain of arnd@arndb.de designates 202.12.124.146 as permitted sender) smtp.mailfrom=arnd@arndb.de;
	dmarc=pass (policy=none) header.from=arndb.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797003352;
	b=JIrIIRe1qh7iYV+kGrbLZmEs3+d6xSr70lQJqIOEJrsm0PfNNW9byn/A2/AmvpOhUNkrLI
	TOI2/QGECTeQ7Yjq5/myUAD5e2RD50Q/mqVU761LRo2OPr7UAD6/MM4MVbtY1iJlXKVK5Y
	Sn3HlzvfPPk4YTW5vnV4mopuwqrf+KM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797003352;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=G95JVsVyTi5Cbe7ScnFQHrJq5p+KQ+FgerBo7IniFDA=;
	b=aMjxKpSe/etI+jTgcIwViDL4OSOIWIvWs+Q5imwDp8uN6r29OHNQzL4dEhSavSBiMvVyjL
	WAwwaerfXxLlyYjaZP1LmnCdUSAJ2bzpvPMZ1i0AQSFcXx87hlVRSggSVaxnIApqHeW/nA
	0muuyyIYF0W7iAeZhwJKFK1zKEh1PkI=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=arndb.de header.s=fm3 header.b=ekv5uaKa;
	dkim=pass header.d=messagingengine.com header.s=fm1 header.b="z hEez3U";
	spf=pass (imf09.hostedemail.com: domain of arnd@arndb.de designates 202.12.124.146 as permitted sender) smtp.mailfrom=arnd@arndb.de;
	dmarc=pass (policy=none) header.from=arndb.de
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.stl.internal (Postfix) with ESMTP id E8BBA1D001BE
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 10:35:50 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Fri, 11 Dec 2026 10:35:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797003336;
	 x=1797089736; bh=G95JVsVyTi5Cbe7ScnFQHrJq5p+KQ+FgerBo7IniFDA=; b=
	ekv5uaKar9J1Ex+HGX953DtdF1ftwRw67Cy6VDRAOiI55UTFCuFjnum4aI+p6y8Y
	QSwJYggthGuHFiRmGXhpK+2A0C3dwDHbkhbrY0pCTmOHW5bZu6MxzXeGUOl3eJIv
	7vqSiHxZKlOnxunWsUf8QeF+eEPsW8D6vE59eUtIDlT9dPlJJ7/CNEKEYm32KrH/
	sMNoyb8WcwtumQcgHWnC3gLMN41fW9a8u28rX4/jnddimEh/kzFipJHCTr9BkIrK
	pl9XNAoTwSO3/DWso+7Ijzk5l6PeDN0cvA+kd+XGg82IlbNs7mYvwT6nRE4zHb80
	eLeRkKPL+6vnD5lvOLXDzw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797003336; x=
	1797089736; bh=G95JVsVyTi5Cbe7ScnFQHrJq5p+KQ+FgerBo7IniFDA=; b=z
	hEez3Udb9p6vaxFjtFW2eKlldnYb/RIr5/W3EqWVxTTUjc7hSu3qDTpDfSzSmWRl
	ZZwQvwrAhJ2DYOsF30vk7PvPtBdcIratmq12r6H3yN+7czbVPPbKq1qLysH+rvG9
	AUci65mdaB5Z4a5jXFsbkRXHvgXgF694EbDUg27+4F9hf1+Ex+WT77wljEHgPyJx
	71KONlBa1FLIP/ly8y/ZQo6TwUnJJOqXhA4paC67IYPTFZBwbfu1uMyd4yiMKjuQ
	riokqrr5vDPGL9g53xEUbAw02R7l7Gs/4iO22gExTokR78t5WmAxt3s/bG3P9UfS
	/DRf2oJu70C2+hQPINl3g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797003336; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+; rt=PGxpbnV4LW1tQGt2YWNrLm9yZz4=;
	s=fm3:rsa-sha256:J5jTrsQK0dKr6ML33PyVvZ2N+7Yc9nO/sozrkPlkUrxZq39
	pwNDxQFrvI8pNBvtXkJ5HuTaKGJlX7kzhp8OoYZKpQnySEdTH0PCFIpkwgF+ZdY+
	pkpzjQXbfvjeiOxcICg9Un9d5PH4c0S1tk1lZaS6DNFyOJyjA70ID8/E1ese9ZXI
	taQ8LPYz1w/16KDRlrXcIivHTZI1ZLrcyyzmisA++coRrKo67ybzv50AsaKlt/Tl
	uhpvgjt9KUqypmETfzFWeiqBoWj7R5v4TQdO1gjxeObbsIDj85NeneDJLv9/XLhH
	k4bc53Fr6hE/A01HLzKpJh1boqqqn3HUtCEL+jg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:VIrmWrVCNDpG90AnNiK7GSq90cSs/Z5cmP4D6dUVuT0=:EKBzvZ7SOmO978QtM0gS2I60KClhGkYtKunxa1OEBas=;
X-ME-Sender: <xms:Phgca1HmsvJNn6sqZ1Yv5AjFT2JP3YDSjEFhXOAQrtBxEBxpOvgI1Q>
    <xme:Phgca1KqU33gHK-LAz7f1KZqDCNqVSzWYpImRreO4Jgf5B44qukIburiypvynL9qv
    LExn2OaMDr8liHoVrL69WWAIguDmUqW8jwACtMwt5QWnA7VCTSpQiVK>
X-ME-Proxy-Cause: dmFkZTGeO2WhjtE90leM6zqAOzrl8qBp43vtjMVxFLFe+B8X5PyhYsEW6IXvTkgnG0XYFc
    PhExiOWJK8nBBNokR6wUINbhtYopyTVcRZqLSZz3cmnd36H/cOWC9+9VF5uPB41cELqfwU
    v06qbnbudgxO0+uU7m4vto89j5RFLJ1sDSxFcxm4ihgpCOkPXbDN8rwp6f2QPgs272Jo04
    9kVz1lwxMvP+a4w7kfC9iyrI08U9b3yZ/ZMWhJqs8tu2dveylSltZ7FaXGwOfN2m7Fa+ZX
    EPLjaJKU9/HHEpPKqHKBiNVxnsjWRYE0epeASEYi42sCkb8+VqWPxnKMNGhfgdwPQ5dJgJ
    VukOcEEzYG8xgJPDrzN7ybycyJ3nK95cIgp7e381/laKllbfmGEkOwHs6pnfAivfHChGvZ
    oYXNyUnyuiB96ukaFukTvgcTq2cLlHEWVn88sY84UHt0cz8bF15hzGhhzBRhk0BIm18fE6
    Sv8CVTdquh32JS52jnYRz4V5Af4sDxNcWbaOib8I70gzA7wDpAHv6/o8sDI1nE84o0kSjM
    Cx5uN4pg/Ck+4dddhLvYlluhujaxeU2qOVRFHD0teSnqrg2c6B5C8Jhfz5xX43cSsPSA7N
    3dmTfmiyJhrq7s7v6SDgAniMrwOaUmI50O1n6WhPd8K1Z/DLwjK+KsBwOUFw
X-ME-Proxy: <xmx:Qxgcaz8pATNsAk3lmY8WG5rkz_G41R7K93sanlsz4VKYtPFW5CIE5A>
    <xmx:Qxgca5G74Y612v6vcuWtzieRx3gecqeDlfzxA3gtbZTWV7l-XSUKgg>
    <xmx:Qxgca6Khb1vuSyvMziaeWNgNxKj9A_k5U96tzWYCwTS6UrlzXMIWAg>
    <xmx:QxgcayeM9PEUG1N8tpo79zxECpJJn4zRi2zJMOrWKkABUTZI0LKHQg>
    <xmx:SBgca7iSye0haGi1skgdAv1K60I86WgzfZvV8DMOerh6rODJQrWnNVvi>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id CAF3E32A009C; Fri, 11 Dec 2026 10:35:26 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: A3GrfuC-YVK7
Date: Fri, 11 Dec 2026 16:35:06 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "James Houghton" <jthoughton@google.com>
Cc: "David Laight" <david.laight.linux@gmail.com>,
 "Andrew Morton" <akpm@linux-foundation.org>,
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
Message-Id: <af2c6268-c084-4d50-9b49-560262d4dd79@app.fastmail.com>
In-Reply-To: 
 <CADrL8HV0hqxHxeVo8iq9OyMu40omNUBMwdW3-smjaZDzttZBxg@mail.gmail.com>
References: <20261209163830.476066-1-jthoughton@google.com>
 <20261209163830.476066-8-jthoughton@google.com>
 <20261210100636.08ecfdc4@pumpkin>
 <CADrL8HWkjKOL7W5s-Psk4YGYGOmJBS-m9fa0PCKHyOAO0V9JYw@mail.gmail.com>
 <a8b39a5e-485a-4c7d-ba32-fb2c04408b44@app.fastmail.com>
 <CADrL8HV0hqxHxeVo8iq9OyMu40omNUBMwdW3-smjaZDzttZBxg@mail.gmail.com>
Subject: Re: [PATCH v3 7/9] uaccess: Refuse and warn on user copies when current->mm is
 NULL
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Queue-Id: 6C6CD140008
X-Rspamd-Server: rspam03
X-Stat-Signature: iauemwf1nti5moct59a6336q5unkdo4g
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797003352-306641
X-HE-Meta: U2FsdGVkX1+DDRBzX990foWB1M3OgbxDRYo1OFLvkK3cfgX5TpnuaMHpFQo2aELVLmzLwJ+KCUoTimyQkYbyUfp5rtzGp1c8SdIZKTJUrw8HFhxnET1sfPmUIKiYxFrc1tGcdS8kfdxTxww5aIwuNiB4IFoKhT3oPT8EXT79XJYWbKbuOWlfkSZEbZFE1fDf/bV53lZ34x+N5D6EydKxUCsUrqFEkYSa5lbJtQr+xNJqpGzlf18VKSzCgOovMW9bX74QEYQEX2zopQfD6/KnG+B8D4cGZzvB9OzyGKT31jzIgW764AaO5qwOWpKskDuTW0YSsYhNBJtqwMgGzaEtdq68VYIeLwmbwwvt2A3sTMnptMKFywWEuLs0R5XcJ3CMg6cizh6+95Wd/OP+kMYJTMdh+y59DXyS+CjSVjckH1WDJLuzO7hal9qMq0+CfvhBMRQAlYcwelNhFLDp0uzn0WxupO3bYvnvoZolt6m554Z0IpCYPL0wH/jCdw1uvf1BFnrLi0wBcF4yZ8k7kgF6r4Ta67NytYea7whe/jpQ+r4VLglFy1MU5in5eI5dYPcPIAO5JJP6CUsvi/EidrRhaSBTySV58GhS3ap4eM4L3N5zMS6CgGavMdDxQjYjR2oJuVzna9/BcDe2riu81Qx6v+Jx5Ph+wOAXV0dNdib44Dh8A3Rfkh8Vhp1/7OZTl/DNeK/R4wVEVPOxbAPBYc5pvhw6qDHoDY3ifXTT6UpftdyxpSJPF+xwyTrBcXtTmTDXMebd2dpDHA55EfZ9enXQvnuLy21G8oEwHNBxtBZ8HOMYMLQMHcd46IFObYgp1iLhuY83I5SyB5sYiQA2lM7CPT/gE3Jfl9EDdYdeQVlhtW0IS+LWDHrUwLl9Z9PYrCBU147UcsL4UvyQQ84391Xx//K5rMmseS2xiWwXz6l4GfuSCtx+gqKZfZyEqlXNLqE7+QGsjYgS9IRqmqng9s0
 54pzbLf8
 nj/wjS+3B0yq2WWVZ8ZR1U0cJhVUdTGoVxD8t7ciIyn0ObeGbV9ff2ScbHmdG1/qryxY/i1jHL1Cmn8GljSznDztWPiJ5XNvZZhqPI+5xrYeOVK2dD/q7+h9B1MBvTvoeZjHONUu8113ipfTkovzpRLAd9zuEIsT81M5iZvAQtwSVrDVb0qT1aSI1bQwGGKNbp3znXFHOXxa+ECPj1BQJz6uergDdVUVY3XK9HNblXEhwg/Yc4sJflSuJTtZ8wGAUtntuBjneXvNA0lsUe2LfNqF/PNTjNdhxRp7NTr09ERX+EeHsN8h1U907MCf85b5JYh+oBOFPTqYK++Los1znvN5ZoBlAf85y2Uw1bFNuKPCqzXrs1FKSXYuJJnLtO2153sXRzv34zq8A/3THp2GwS2JSXV7LL0qir/fKSlITfw4SST+2iQ7b0Iu56AQGIeoiTe6B+K+iZo1yN3qaddzxT0CZs6C78HqJ9XAVhe8mjr9Mox+hnIx+/lhsyFX9H4DfP/zo11z4yiodUgiHJfylUR/e4Xo/HvLNK6W+4GuxpMNYdvZmP314BL8d0RYMBnOo617AIdHywErQUTpq+pi+XpBRogt4HjmdaDdvMpmBHYPg3a6E1u6kD+8w/xBNqdiyKDrTPYJR6VvhGNHS6Mal9oKRMKEhfKUPtN+IRrMRhnCqxSAPZjpDhdyXKA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026, at 16:32, James Houghton wrote:
> On Fri, Dec 11, 2026 at 6:00=E2=80=AFAM Arnd Bergmann <arnd@arndb.de> =
wrote:
>>
>> On Thu, Dec 10, 2026, at 18:00, James Houghton wrote:
>> >
>> > If we could make "runnable without an mm" compile-time enforceable,
>> > then I could get behind the static analysis argument. might_sleep()=
 is
>> > a useful preexisting analogue. If might_sleep() could be made
>> > compile-time-enforceable, then we could make the current->mm check
>> > compile-time-enforceable too.
>>
>> I think I'd also prefer a compile time option here, but perhaps
>> one that is default-enabled. CONFIG_DEBUG_ATOMIC_SLEEP is usually
>> turned off in distros and mostly used for debugging, while
>> CONFIG_HARDENED_USERCOPY is already turned on by a lot of distros
>> and by kernel/configs/hardening.config, though the default is off.
>>
>> I'd also be fine with making it part of CONFIG_HARDENED_USERCOPY
>> itself, as both the current->mm check and the object size check
>> deal with runtime detection of usercopy bugs that can lead
>> to data corruption.
>
> Putting the new check behind a Kconfig (that generally =3Dy) makes sen=
se.
>
> CONFIG_HARDENED_USERCOPY would be a good fit conceptually, but it BUGs
> on failure (and its checks are more expensive). I think many
> production kernels will leave CONFIG_HARDENED_USERCOPY off but would
> want the new check.
>
> So I think something like USERCOPY_CHECK_CONTEXT (bool "...." if
> EXPERT, default y, in security/Kconfig.hardening) is probably best.
>
> (To be clear: this Kconfig only applies to patches 7-9, *not* patch 6,
> which adds the current->mm check to the nofault helpers. The nofault
> helpers are meant to be callable in any context, including without an
> mm. So the check must be there.)

Sounds good to me.

     Arnd

