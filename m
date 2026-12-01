Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2D85C606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 16:48:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ilZWURDv
Received: by kanga.kvack.org (Postfix)
	id 5508E6B05F8; Tue,  1 Dec 2026 11:48:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4B29B6B05F9; Tue,  1 Dec 2026 11:48:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3A1736B0639; Tue,  1 Dec 2026 11:48:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 2048F6B05F8
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:48:15 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 45479C0F19
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:48:14 +0000 (UTC)
X-FDA: 85495996908.11.7E02462
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id 992A8140010
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:48:12 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ilZWURDv;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796143692;
	b=K770VoxuyGTl/tSaV7f6/2Cp7bH70XvHiRuvRQloHoEj5sqmPXNFPIW0PpF0SQuHdhXlpT
	Bvc3D0JMranuWlGHuy7PPD+nKrFHEDs7iLoxWA6v9EKgc3FlU6Sp173yPN2R33xmvv6xoZ
	R2wtTVMSTEThkcQ/Yj1Q6fB4kJRkSR8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796143692;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kllBb/l+erg2iFLLR5WWW0TwhcOiF+VM4YMXsoBaiQM=;
	b=z+2GEf6UL4AlZW9CGzsjFMQWYQmVCRXrAWzyOqstUf21uj/qybCKrIfknW8bc19v35Cn9A
	njU1gZCGlp9sbjdAysw+f3Cdph+HyIESaPAloTSAQ9BK0xkwr4HpERH4K+2P5cMzNC71kY
	iMpRO+ReCmAbo2JRbg5FCWA/GYJyzzU=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ilZWURDv;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1BCC9625F4;
	Tue,  1 Dec 2026 16:48:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E9A71F00897;
	Tue,  1 Dec 2026 16:48:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796143691;
	bh=kllBb/l+erg2iFLLR5WWW0TwhcOiF+VM4YMXsoBaiQM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ilZWURDvJ8Kjntr+T2lvRYXk3hObI3rlxwiFvd17Y3tme4HHlIHYh7oIGgLzazuFH
	 D4WSPELWvVBiUD/6ANzeKJXkWNl+dhj2DzSkrfXL8EQ2dVNi4kMzps7NfxSvH4h4Vd
	 dxLz6fcMoSPBVrgc3k9F1TesFcMrSBA0CnHKwAm0OkgPvJga9mFrTIzTVu30tjVv7t
	 F1nYM7AsvWSF5OvOkeIptvvu5WqotAgs+gVAWI3xp4Szv/R+1cg1oMNUuDMjdoiR5w
	 iQnTIf/XJoOxAks+xLLyzaNcHW8KXEYaV63eishluVAHhP1nP3/hN1beUGoDeScpMJ
	 /zS7JkISLn5Uw==
Message-ID: <sashiko-outbox-243736@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC] percpu_ref: deadlock when release calls exit on an atomic
 ref
Reply-To: sashiko-reviews@lists.linux.dev
To: "Egor Shalashnov" <shalasheg@gmail.com>, linux-mm@kvack.org
Cc: akpm@linux-foundation.org, dennis@kernel.org, tj@kernel.org, cl@gentwo.org
In-Reply-To: <c94764bc-a8c9-4771-a649-ccebded0844e@gmail.com>
References: <c94764bc-a8c9-4771-a649-ccebded0844e@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 16:48:11 +0000
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 992A8140010
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: pdgooe1urrpe5q864feydze6886d13d4
X-HE-Tag: 1796143692-335175
X-HE-Meta: U2FsdGVkX18iRfQYHUCdH0T2fDUsyQzbc1+i09UhSJVQC4ytiyHNVOaQiKVKuYPaQNK4chlYr9K+WYWij4E1ju/y/4fOc9btuE/sSdQxXw0mFpU/+HeSUS4vE8ubtJaIckE5mVANYSsKXjpoKGt5T8ACpVAWWx9DjiRDighkt7Y57Sc1A7JG6nTa7eMizAFKM6KZ3UDvRgDn1XpHIbq5+/5/hZWwx9PMmj39NLEoUqm8IdQTrRFxzJ52nDGjg1C+0OArJ7I/wPltxCsfBb5c3ykKe4mYVTzDUIX7pXxTI1mLUrtOB1rrRSOPbNaRmfILQ3rqXpXa9rv6ioNYeyJ+7VsobV6wQ5JQz7G+ijtYimYLpew/hyE99au66E4/YrKYymwyqVFMYv3Glmfik6KwIAsgMz7HBZtQMTHei8/ufr5ifE4piKZLsOtY8Hghv/AWOMogZ7Rr7/cGgZD1QozIKDmGlqogQkVbxHTC5Wf30QWpGx+XZeiKfdvegyMuniqJzBsZGna0KOXHOuD82ElxVDYzjIa+B1/b2So/Mp45iJ6NS45fer2/4Ffq31NtxutgZS2tNKXah6Q2rhaWRyS6Oms7l7jzBbjZLqEA25odv1NvDjT1WIoAcJL8GHHrwXFnNLrWj1Uog6Ts32hfVUJJkU6eOIh3rhNxUW5UODiNqzIp/fsv2hYU2g/C3TLPbVDpAp/ELPJaxVtorUvWA1RpjTnxl6cu4I/lTIi0RoTvsfpn3Ygerg8RhP37fcZFAxK8VxigdhdhgxkIpGCsn/XMs6+Le8QTXtXadgvfQ6VZ1cRaQl6ym9g1SlytngjKWX3JwnqDM+SpbMOHi+hxEfWg2jfj+wqCRFc+4iUfyinEICAU4cR+yTc/hACxXO1i+mOCKyqeYwAnzSWtMRioYMVYhNgd459OSHKsVHIY6tN4Wb/kIzeyRQBNirFae/tdED98LcDD3G3+0qO3kvVl0ZU
 1pDLRU+p
 XBKwpK1CcnjBHF8BTdmd6d4rqR86dRqeMJtITCAUUfQ6MPUen0aZ4tSXKHKJ5Zti/Ygox8ucM8yIg54su2/u9rL6WmUbkR9ONBK1LzE/CxFy7SlsrnTpsLuVrpUXzXvgNwf8hbwIe/gQM1++cOPWlB7yW0r3At2VS7GD0RJUe7S5ETa4b+0IXtrJ6OHYJHAN055w7lyk5nBNRtpebV7PnTBM4hYiVwa7/s2siiaSuzgHms1hT8Yc3P0MRK0u9t8FGeE4PTKUTvBgNg24zHShBQT98VRLX1aw2ldocGRTVqU0xCSDiJ5/ES9NDlFJJivYOMZopEC6KixERkpfi1CA1lK2mRLEv7kyzLDd6W6n9lFrJuuzNSmN3/f4Yg5r0wABosRr7vklKSygs6yEwrczYLN//s5TSm6BZv7Pho+As1RZDyQMy2UZKLtX0p5Pbq0ZOBS7Y5vplZ8UJ3oEzfT7JyDTViuu/pTtzE+NgElBV9h9uDdlM0wF1t2u4n/tTzWEktCHQ00nHp3KRNl4+7R3ISFgoHaoMGjKuuDHpMRiKls2p/uPZUqEFfG8i7XbzM65pTM6YFT/FAx/hbuRmIhhYA+1TgNvBV3kgmyE4VxNcMPKNRlGgNo2hA9FFfgstWVF8w68Hi6nyib9Zru/b/V4t0lNgXE1lFjU+KU0qr9wUSYDLUIc7IHf7uq2yaFoKg9y/GtucBJzy/zeBHQ00xj+BoGPCqJLoQBNtMbDejWTUbV7B9Q7+9KO8lX9LOBTU1a5OT2UpKTca8lEWMP74wS/7VaWYe4vB7R2dtluvW3g72ufMKEc+2GS45NMUfENABjjgd/NMtKR9xeItba+EofgaCeMtv9fRQTSBGSNq7aZULfUH4D4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] percpu_ref: missing Signed-off-by trailer in commit message
- [Low] percpu_ref: missing Fixes trailer on bug-fix commit
--

commit a5a8e856aaed90127d6381609b067a69b8547fd2
Author: Egor Shalashnov <shalasheg@gmail.com>

> percpu_ref: deadlock when release calls exit on an atomic ref
>
> Hi,
>
> After implementing hashed switch locks, I continued experimenting
> with percpu_ref and came across a deadlock when killing a ref that
> is already in atomic mode and whose release callback calls
> percpu_ref_exit(). This also reproduces with the original global
> switch lock.
>
> A minimal example is:
>
> static void release(struct percpu_ref *ref)
> {
>         percpu_ref_exit(ref);
> }
>
> static int reproduce(void)
> {
>         struct percpu_ref ref;
>         int ret;
>
>         ret =3D percpu_ref_init(&ref, release, PERCPU_REF_INIT_ATOMIC,
>                               GFP_KERNEL);
>         if (ret)
>                 return ret;
>
>         percpu_ref_kill(&ref);
>         return 0;
> }
>
> percpu_ref_kill_and_confirm() holds percpu_ref_switch_lock while
> dropping the initial reference. With no additional references,
> percpu_ref_put() decrements the count from 1 to 0 and invokes
> release() synchronously. percpu_ref_exit() then tries to acquire
> the same lock:
>
> percpu_ref_kill()
>   percpu_ref_kill_and_confirm()
>     spin_lock_irqsave()
>     percpu_ref_put()
>       release()
>         percpu_ref_exit()
>           spin_lock_irqsave()  /* recursive acquisition */
>
> The same situation can arise after explicitly switching a ref
> to atomic mode. I have not identified an in-tree caller that
> triggers this exact sequence, but the documentation
> for percpu_ref_exit() explicitly says:
>
>   "The usual places to invoke this function from are the
>    @ref->release() callback or in init failure path [...]"
>
> When kill starts from percpu mode, the transition to atomic mode
> takes an extra reference, which is dropped from the RCU callback.
> This prevents the put in percpu_ref_kill_and_confirm() from
> invoking release() while holding the switch lock. No such extra
> reference is taken when the ref is already in atomic mode.
>
> My codex agent suggested the following fix:

[Severity: High]
The commit message is missing a Signed-off-by: trailer, and it still
contains email greeting and lead-in text ("Hi,", "My codex agent
suggested the following fix:") instead of a formatted changelog.

[Severity: Low]
Since this fixes the recursive percpu_ref_switch_lock acquisition between
percpu_ref_kill_and_confirm() and percpu_ref_exit(), should it include:

  Fixes: 33e465ce7cb3 ("percpu_ref: allow operation mode switching operatio=
ns to be called concurrently")
  Fixes: 2b0d3d3e4fcf ("percpu_ref: reduce memory footprint of percpu_ref i=
n fast path")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/c94764bc-a8c9-4771-=
a649-ccebded0844e@gmail.com?part=3D1

