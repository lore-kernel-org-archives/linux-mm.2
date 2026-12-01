Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 987D8606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 10:41:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ctz0jk0T
Received: by kanga.kvack.org (Postfix)
	id 3775B6B05B8; Tue,  1 Dec 2026 05:41:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 327966B05B9; Tue,  1 Dec 2026 05:41:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 216296B05BA; Tue,  1 Dec 2026 05:41:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id AC8636B05B8
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 05:41:19 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id AF378140DD5
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:41:18 +0000 (UTC)
X-FDA: 85495072236.25.FDDE70B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id 24B4F40004
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:41:16 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ctz0jk0T;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796121677;
	b=tWeZFG8QnQW0ft1Ou7r4DKwgpIa/DFHchs+lY0e8GzLKGhrl2Jzu/3jdrHJjZJgGBDmvP4
	pdwx6c1mOxhYLpeH6Onr9npvLh2+xTlLa0cqTxwy83jOiYGwsJdSeRr6cKdFkhjW5sMPh7
	njQnfGxMkgcCil6m8KF22wy/TTUJex4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796121677;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TMls2m4mDQnGj4UbhrZ8Mr2W79PlZFYdhqdPZmSw8gg=;
	b=0BxJXZxDLgYcbZnPTjEiylSmtoGHzqRT4xbTW/iRyXzmigzWF2ukQ98ZudYpYFnqWBTLBE
	MALIql8jfRhZMV8GVjOO+JVUJW0+rFGkgbsbB1Q4hRTQ1i4hvVtS9k0NP9EkmCO1FEIRa6
	x0KQzPDsRcHghpPmgmrpf+ki2T4Kq+U=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ctz0jk0T;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 83FB142A1A;
	Tue,  1 Dec 2026 10:41:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C0971F00893;
	Tue,  1 Dec 2026 10:41:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796121675;
	bh=TMls2m4mDQnGj4UbhrZ8Mr2W79PlZFYdhqdPZmSw8gg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ctz0jk0TRoxPXX3wW2I60S1/PmXNKte7fTEzfxKEuZ3BTJtrV2++Dw29suwc4Hile
	 iPnCHC8I7iz6PrqSshhh/calQWYHoEHpeZb7npMdxXVY6Hmb2DyocRlajoRnBcLy1W
	 HoApnDcR07rmLLbOYeFZrOIcgCfDwd/MPDaEe3tDgADljrXd3mXSxTJRKoplasszks
	 U7xARdOr0uD54busmwepNxUmQiW6RCKYOEMfufQK+UVdCFDKMr6X5N6m2fbRZuCG5b
	 50j86ZKorxEQzue69laA+mJkkBcHd8WAsV4cIwZY/BMNSFpYPOl1NlS49+G76Tx0u2
	 apE9JTB5eT5xA==
Date: Tue, 1 Dec 2026 10:41:04 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Eric Curtin <ericcurtin17@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, 
	Eric Curtin <eric.curtin@docker.com>, Ryan Roberts <ryan.roberts@arm.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Anshuman Khandual <anshuman.khandual@arm.com>, 
	Ard Biesheuvel <ardb@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	"David Hildenbrand (Arm)" <david@kernel.org>, Greg Marsden <greg.marsden@oracle.com>, 
	Ivan Ivanov <ivan.ivanov@suse.com>, Kalesh Singh <kaleshsingh@google.com>, 
	Marc Zyngier <maz@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Matthias Brugger <mbrugger@suse.com>, Miroslav Benes <mbenes@suse.cz>, Will Deacon <will@kernel.org>, 
	Vlastimil Babka <vbabka@suse.cz>, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, Guo Ren <guoren@kernel.org>, 
	linux-riscv@lists.infradead.org, bpf@vger.kernel.org, linux-csky@vger.kernel.org
Subject: Re: [RFC PATCH v2 00/43] Boot-time page size selection for arm64
 (core)
Message-ID: <aw6dC1gQL9qK9LDK@gremlin>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
X-Stat-Signature: e367dmq3u9mtyyk5f71q73bzoj88gcsq
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 24B4F40004
X-HE-Tag: 1796121676-79498
X-HE-Meta: U2FsdGVkX1+gKTn12WsbHOZhTnGvy+fvqXtUvNNSdBwJ/EPWi+G6EUw2CRExa3+w20BkrvyvTH8g5n7YdhHtXNQlOdZz9GCvEHnG145cjr2dYwk3+dOCH6id0kPweL+qNedxcA5r6GScUs+OZg2++6M/8Hd+p6I3xdwr5ZfR40K4b9hlf5BbT8GhBBbB7Fwqnurs+aRQuysS49SKxa9qcGvh1vUU8A7hxgEklH4NzpdctyJOM1ovGTH4C5UZFQccm4837XY0d4E17zZZTM6JInPUILEyfJaXkZ2/Mg3q5q2X87SKRI7lOgKItDYc31vrM/emiA3Gb9gBLcvpGjh0Ha6HCtMHJb3kBUMhCpKRPIsPHxV88M9zD2yXX0cfFrGunPUtecvLGSu6Yw9RbmEGLt5rlI6sklQ3o7jKU8hDaAy8/mkMkqSqO4KSAAXhLXw2TY0FyhlJQr7MioVRpZTLVrOClU05L0Jp8W4ppuBMQRpHUPtrhi/R+CHNKHf5xF3vXd/LJuTqskA7UX20cn6fQV4/evoG4CofMTH8m3DsM1pfy6cBPFMZN5xJTaJduz3FvJTLBM7rX/lrJlD9qnuVFIHMyHgMNx4UQKmh1BXbnIe8R504o4KftvLIrt6Kzso7Xf6P8ac4xjP417a3CJXUYDkYLmx/mngzR0xwPxk4tSHNLcUvDAnCqwyFY7IHuqxeFxYXtKSGZMDUjhIryVnuwoe6DX52KvrI7l+ZUxOASX3eDodfb7ZFhg2APWuZXTpKYEhu/DihEKvSLUtIP3G8us5lfXlA8qT/N2qDkgLHn/7XdfvSC5ITNc7y8EX8AdudSGwQLWWUiQc4cBZtMXIZXKycUlbDocww0b0K26FFzMDa9KcyxpE3ndhCnTyjjOjDKnCQkqIsS0HTq1fuIiy2mWsBc+KK+hYFatcsu2I78WHRvSTSDcdlpBkFyFTs1B4od4TT2xtHE7ocPwl2ich
 L0Ke1Ynn
 Olh62op3qVk716wl8RzePC+1XK6dVl00xS+8xMi5Ih3klQsXSztOxGbwwQtuuOobChMcjHr9QOWfigLc9MEEOycHEorNSKMyvf51VIekkhfZSV1tdwrCVh3eUHFHBiUL2eYmfuJd1ZH18UT2CYENsjnoIoPsQS8qJn8CdjLZ6pbJFqdtFq9TrBykkl0Abc63yOZKuertFvMY6v4Rk9GUFcewjEsESoUKJ+zYi+sc11xhUC9mNMjSIa8d3trtWsj2oeK4IT81dmOYM0zEQJUa8eRaUbLKlJ9aiStiJrgzADjjgiaN+hzhB+yqmLauwGJBYwpE2XymJcwz34lS8OO5rLZ0HEQyveNCg5w0Pw5lWnGwr6tY06iQ2aF1pWjbxzOWz8gqMMAd/SeHyA6p4/9mNZcKd5YCrOEI9UjJh2TgY0ovmTeXx1wUcALr/qGoQDlWc8YZuMiYk76ZKnGrTQcAtH/D8YIT5JYMdL34WoqTC5LunZPVa/LpczfWG1VFt627I74axdYqfjsBSqkzm1ccIsUUR6g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

(Please always refresh emails, David for instance has not been at redhat
for a while now, updated that one at least :)

On Tue, Dec 01, 2026 at 01:51:32AM +0000, Eric Curtin wrote:
> From: Eric Curtin <eric.curtin@docker.com>
>
> This is a continuation of Ryan Roberts's boot-time page size selection
> series [1]. I have rebased it onto v7.4-rc5, folded in the feedback from
> the v1 thread and Ryan's v2 work-in-progress branches [2], and split it
> up as Ryan proposed. This posting is the core: the PAGE_SIZE_MIN/MAX
> infrastructure, the mm and kernel changes it needs and the arm64
> implementation. The conversions of individual subsystems and drivers
> (fs, net, sound, drm, block, ...) follow as separate series to the
> relevant maintainers; they only depend on patch 1. Ryan, I hope you are
> happy for me to carry this forward; shout if you would rather post it
> yourself.

Thanks.

Speaking generally, in mm we expect people to gradually build their way
towards larger changes before we'd consider more invasive changes.

I therefore wouldn't recommend taking a previously sent RFC and re-sending
it yourself :) This is obviously even moreso the case given that LLM
tooling now makes this kind of task fairly trivial.

This work previously got stalled, as I gather (Ryan can correct me :),
because drivers also need updating to reflect the change.

So it moving forward would require a concerted community-wide effort, which
given on-list volume in mm and more generally I can't imagine is likely to
happen any time soon.

Finally, mm is in 'firefighting mode' [0] so we're not taking major changes
currently.

--
Cheers, Lorenzo

[0]: https://lore.kernel.org/linux-mm/a2f584f6-e382-4876-aa6d-d5a34de6ee59@kernel.org/

