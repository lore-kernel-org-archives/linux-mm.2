Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1F5DA606A339
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 12:47:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gniadek.dev header.i=@gniadek.dev header.a=rsa-sha256 header.s=ovhmo4746718-selector1 header.b=XNwQ4GWy
Received: by kanga.kvack.org (Postfix)
	id 168DF6B05B4; Thu, 17 Dec 2026 07:47:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 140E86B05B5; Thu, 17 Dec 2026 07:47:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 056ED6B05B6; Thu, 17 Dec 2026 07:47:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id D943E6B05B4
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:47:23 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id E6FBAC0278
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:47:22 +0000 (UTC)
X-FDA: 85553450724.16.760DD3B
Received: from 7.mo561.mail-out.ovh.net (7.mo561.mail-out.ovh.net [46.105.57.200])
	by imf21.hostedemail.com (Postfix) with ESMTP id 25A481C0004
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:47:19 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=gniadek.dev header.s=ovhmo4746718-selector1 header.b=XNwQ4GWy;
	spf=pass (imf21.hostedemail.com: domain of michal@gniadek.dev designates 46.105.57.200 as permitted sender) smtp.mailfrom=michal@gniadek.dev;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797511641;
	b=dC6fFCSQw52H8M4CfGKyRKLof6VluarSJnDdH3kNF7kOZROJMW4L5ClL+An5ngSEraeGmd
	atnaIDw3n1DbwZ64YHn4T4Mx5R4+pdLTTyV5GxUmz853BFwvSMaozLrlw3rkC73JLhntGl
	Wlygb2+QHtmxYd+SACKXPeVtgOwwzzk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797511641;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=c7gtCrm/Ooo5rq0MueXgrGoF+IkcJQFZ1h9NGk6+lNg=;
	b=zyxbmX7iyylilLuhlgxvWGoarPPsNd8fLMad8dUMi+kxn93aAuCv4mxQuqzPoISImU9S38
	KRvUBtT4JsOtE4rUgOMaK5Z+McpR3kR4l+A0KaQhHMQTy+5Y5MbgqPQHuFUaYBobYWmYQt
	zz7bPwvcNfF3zsvRMnrXuqr3x2T+Nho=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=gniadek.dev header.s=ovhmo4746718-selector1 header.b=XNwQ4GWy;
	spf=pass (imf21.hostedemail.com: domain of michal@gniadek.dev designates 46.105.57.200 as permitted sender) smtp.mailfrom=michal@gniadek.dev;
	dmarc=none
Received: from director3.ghost.mail-out.ovh.net (unknown [10.110.37.31])
	by mo561.mail-out.ovh.net (Postfix) with ESMTP id 4jqrCV34h9z5xxx
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:47:18 +0000 (UTC)
Received: from ghost-submission-7d56dd4568-nx759 (unknown [10.110.37.128])
	by director3.ghost.mail-out.ovh.net (Postfix) with ESMTPS id E6A49C0339;
	Thu, 17 Dec 2026 12:47:15 +0000 (UTC)
Received: from gniadek.dev ([37.59.142.114])
	by ghost-submission-7d56dd4568-nx759 with ESMTPSA
	id wrpQM9PZI2s+uAQAD5RMMg
	(envelope-from <michal@gniadek.dev>); Thu, 17 Dec 2026 12:47:15 +0000
X-OVh-ClientIp:51.77.4.25
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 13:47:15 +0100
From: =?UTF-8?Q?Micha=C5=82_Gniadek?= <michal@gniadek.dev>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, "Liam R. Howlett"
 <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport
 <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, Suren Baghdasaryan
 <surenb@google.com>, Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato
 <pfalcato@suse.de>, Jann Horn <jannh@google.com>, Paul Walmsley
 <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou
 <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, Nathan Chancellor
 <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, Bill
 Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, Andrew
 Morton <akpm@linux-foundation.org>, Peter Xu <peterx@redhat.com>,
 linux-mm@kvack.org, linux-riscv@lists.infradead.org, llvm@lists.linux.dev,
 Andrii Nakryiko <andrii.nakryiko@gmail.com>
Subject: Re: [PATCH 0/2] mm/vma: ensure VMA flag operations are
 constant-folded
In-Reply-To: <20261207-fix-gcc-vma-flags-folding-v1-0-fe21254695c2@kernel.org>
References: <20261207-fix-gcc-vma-flags-folding-v1-0-fe21254695c2@kernel.org>
Message-ID: <4d2d0859f3a9305f7548c945d21fbb68@gniadek.dev>
X-Sender: michal@gniadek.dev
X-Webmail-UserID: michal@gniadek.dev
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
x-ovh-tracer-id: 15696733552780610576
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTGFHFKfaJ31RD91UOHCSGXvzk5jRBAh1XyW4Gzj2mD5avd24Dj/KYsPkY/lIVndxCr9RT9NJ4LNDbRCyKPnzU1tAvf621N4kElSbHwFoOAegGt237sgKr0eGgeofPvjithVmJFDiDsSE5QbQ0V5FynX+aHuf62RMY5y34rf27ZC184lii1RQ8+HyHzzvxpKJOnl8+AWEiiSCFU7NsTY8T5dQ2HcLpafRyBQWElWBqLcapUuSbrANTqVC5QD5NTt57RjvSVpz9b4jymmXL6yd4lssaLGEUeDfna7YYe+qJTi3Q4xCax9n9b4iBTENMSmBXJRz2dWGPV9aVY2eNwtQMH1jyULlsiKJ2nUJ9SGFqpY3/k7GL2jlcPT0+jPl4RAfZBiRlfNpfK8fmEu8FeESLTGtFPujb7iInp4DLF3HATPt0mHvD+/OT/kFs2LcYoGsz2LTI1/ZrhbSdMuT7aLJg9+8uKoTqS7wxhecUfEk01fUQ7aTwofPSY0v5Wc0QF/za3a0qwQArlZxE66nckzB9J7rqQDJJd587+CilG0rDhwqteqfYhKWstWM6gfH0002mIEcllXexnK73bTlC/vbHVccLEI8vTowzep0EBt505vciv/XRsYYcOdrVAjJ5nxZdGDl4vbyr6DUPFqGHagfQBs1J0KFSRFvEOsPberGsY8Yg
DKIM-Signature: a=rsa-sha256; bh=c7gtCrm/Ooo5rq0MueXgrGoF+IkcJQFZ1h9NGk6+lNg=;
 c=relaxed/relaxed; d=gniadek.dev; h=From; s=ovhmo4746718-selector1;
 t=1797511638; v=1;
 b=XNwQ4GWyJSBFRtBNTdiOdvHMOIbog/1/gPMfHyEoku0u9jpkXMO0Ob2BOsVXhGKpJ+tnAFZS
 X5j1MnwGbOZqca5QgSC9tUsXIrySu5zvGETFe69YGEKwHBCIzYUmt8mqT6pptF+tHo04gyWnEmW
 I+O5AmKoToTN14CESdJLQW19NPq+1ODe6mdv+iwh00gB8MlqC4OvMoTs4AIq2/nVG7OS/O1tdyP
 R9W5uPB5TucmOdRsB8XeRtzfo6OMnEc/PY+QOdbHtyYgcJX+bsJzrrXyq+Iu1H4SvKA/gtjeWvR
 bEVDTfLWdKBOTpPo5GECzRLFNp63QncuxxodfgZCjSQ7Q==
X-Stat-Signature: 6ig5anbri5o4491ren5eg3qmuo19rmrn
X-Rspam-User:
X-Rspamd-Queue-Id: 25A481C0004
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797511639-872332
X-HE-Meta: U2FsdGVkX18pefNU/MIsEf3fa+OdUVeDrna5Man2cCc+nxVHLXb007SSXnXHYy1Fdi2GVQ9bp/l8cgQc3k7MeWniLDiycEGMn3Ofbn8BPt0uD0tmfhXYZo5aYfZwCgU1IxJPvy3SEbl9Cwswh/28XzR4w6zyHwzmyLL+2xZ6YlYlCHiR2Lyg5+XP1DAD/sTcOXMxsmfuei+0fZuinztoXNC8K5HTiF8Ki3xsy3BMaEJYZLlhcqMCbjbTsH5icQPEqzutf1iFZV0UypxS9FEB+gI16OzyT6ouEhEMgIOtLvCs/Zsf8/rMQCypbTsXy7lTn8CG14Xco2RQQ/a3qOtNXJUAPNMnXiN5ddzt+v5Cl16DN1XOd0n/QtQ3zCMFR3lqMYODQo7mg2qwUUQwCFJkRcayrVmEaRsjzWb0bGj9UGIVSoPKC9nJsaFuTgomCIEygCdi8/KtZNii/7FNOpCI3kSyzsBKztT9DA2e1vUkgzLue9Fqa1kRzbGL6pCbRjvXO1r4zGoHfU8xegKXmwCdDp2qlcwAR4fqOvmYIMbuw/LpszJyzJ1/cVehVcLN9Zt344wKgf6QG9qxPyiWXmYFkv+4uMdzxCfFcn50mOy0ZpeTqMk5T1chMdwFYK8LixtLlBhO+LBB08dC5iUJeAGMJ2uBKrgvat9X/q2sf56wMWwATTIn1BA0c00ysi7heCrEoZ3Lgi+G+ta9/Q5mcuwgihV2Ml9kcHrYpzC90NcRtZ8dbDA91og9GKj9Ylde8OpFVVEC7H007W0tgA4MUI80DEbkY7ecjWIfyyKltoyQ0LUR6YLkTLAPT55P93xKArSG7/yTwftOGkgPlorPgJvU7+Dgfv3LJlLajHQpxkjwnmIioyuPP4CcLY2P4/kBHlT3ebuhMFdXT8WZSqVMQA6YynNAAQlWn5LDfGB6vE2pWOXL6QqVaJLMQ9J/41jOCFbDKq9hlsQ8Bjmvv0qi6sJ
 TFk1pla/
 IkTefqMY1A9SlzQIXVgCKNnaQO3W7k7wBiy2gZK9dJwjMLHR2SfCpC8MhvCR/LOVrY/q+t4GhjyKho7ZnlfQEAl+qCq6JqejeBWjTcWzqBV0P/ThHeMlaju2W5WXFG64h5UevbEthsAJ5PqhOaZfrsD+VqyZbWpSO/H9nhc4FiOkzHke4BCuEZSUcB2TnGIh6M9XgwsJ5vbwets499/mP3MEEDFvv2V+fNFTyHIp9exfsjpoLAiIer++IlPsy2sv4pIkQiem+0ax39bfQ/FZ4jd2VmM9WR1HmHHApGmeLX2M+NWvctJE7htqpv4UcbkQZi2VDmEvOKW+MS4KB8TrSmvi0dHcPAoHwTt/RkckqaSa3ejfnnjfDEF4sa3Lz1AmJF8IJ7d5GL7EpSuIaevCogXITkY6z+obOoAmNP2MayPZ+kVsjhKxOASQPns4gpoS5ra4V3U5G2hSbGQdBmMX4aKM+k8K/NEhH+rUs3ko4gqDwEd1+vPw/ZEThTpdBSwJ5xU+9gz0CHbuF7LY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Lorenzo,

> Patch 1 has a Fixes tag but intentionally no Cc: stable - the generated
> code is larger and slower than intended but is correct, and there is no
> measured user-visible impact, so this does not meet the bar for stable.

There is a measurable impact on fork() of large processes: it is about 45%
slower on 7.3 and 7.4-rc7 than on 7.2, and this series fixes it. Would you
be OK with it going to 7.4.y once it is in mainline, and to 7.3.y if that
is still supported by then? I have backports tested on 7.4-rc7 and 7.3.9.

I noticed it with Redis, which forks to write its snapshots and is blocked
while the page tables are copied.

Median fork() time for 1 GiB of anonymous memory in 4K folios, using
David's benchmark [1]:

                          time      vs 7.2.12
  7.2.12                  14.2 ms
  7.3.9                   20.9 ms     +47%
  7.3.9 + patch 1         17.7 ms     +25%
  7.3.9 + both patches    14.4 ms      +2%
  7.4-rc7                 20.7 ms     +46%
  7.4-rc7 + both patches  13.0 ms      -8%

Built with GCC 14.2, timed in a KVM guest on a Ryzen laptop.

AI (Claude) was used to find the cause, prepare the backports and run
these tests.

[1] https://gitlab.com/davidhildenbrand/scratchspace/-/blob/main/pte-mapped-folio-benchmarks.c
    (pte-mapped-folio-benchmarks 0 fork 20)

Thanks,
Michał

