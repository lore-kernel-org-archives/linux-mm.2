Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C6425606A33D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 20:53:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G6xj8BwH
Received: by kanga.kvack.org (Postfix)
	id 9023E6B00EF; Mon, 14 Dec 2026 15:53:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8B3026B05B1; Mon, 14 Dec 2026 15:53:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7A2096B05B2; Mon, 14 Dec 2026 15:53:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 547686B00EF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:53:16 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id CD3DF1A0355
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:53:15 +0000 (UTC)
X-FDA: 85543788750.30.61BD198
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id 3F94920004
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:53:14 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=G6xj8BwH;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797281594;
	b=xE7nf9sIsT1QqQf3XV9QxgTNbPldimWXFnQRlwgltWsbj5ST/a95yS4Z2nArcBOHZ3ghL5
	cmNM1sT1iZ/Zows6nSAMwu/6+oB+NePZtCAqj5XbrVL6wMW4aeHabyu/3xQC7rU/o73AZ9
	hk7QeEB7UJpXh1dApshwyjJBjkv9ezg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797281594;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=foTvaFFqBk53HoKXoQjNbEcDhWbrlSlY0Up572Zbb4E=;
	b=N/TQi51VUzcOaYcZH19rywDyTjQghhlB4jv6eNmH7qvIzO1zeHWjdNIJO1a/Os85Vg9NWM
	7KPj1wxXAnGbGbP76dEPXZwlbQp0kh/mbr5uCRUgMkHSH+XnMnoMpDxzJOjCHHFzZezoq6
	39fDlzDXrefSV8opGdjL/Qcpcsy9Bq0=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=G6xj8BwH;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9C31460F34;
	Mon, 14 Dec 2026 20:53:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACEEC1F01565;
	Mon, 14 Dec 2026 20:53:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797281593;
	bh=foTvaFFqBk53HoKXoQjNbEcDhWbrlSlY0Up572Zbb4E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=G6xj8BwHsYOmvr8zwfU7oBjTT73LHuWM8TYA0g65xE6A/mgaza/ppGGyMmbYr9WN2
	 rXoZiQL8u0hEfIOdG9kYAHfKIGQDv0T0sjJFBjads33+AIk2npzCdKpKSe9r96u+o+
	 snw7hg68UQ25c/d0ZXHRyCoLhXwRPN1B4l8h7DTvSnIFqN5WId00dI/uIop5w3BiXa
	 dtjOAZrTNacrkT7qqIA+m8NfuQERPBZBBeGinLNy0rQv3DVkNGOH3ES+dX50MdpoXr
	 QQ15eQqz/Pl1Cir1DuJ3OVkYSx4NvoyWuftHS2+V6uI9OGdl1P68oJbPUjtBcxu2Pi
	 eKivZUEpFeurw==
Date: Mon, 14 Dec 2026 21:53:07 +0100
From: Christian Brauner <brauner@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, 
	linux-fsdevel@vger.kernel.org, Josef Bacik <josef@toxicpanda.com>, 
	Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, Thomas Gleixner <tglx@kernel.org>, 
	x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, 
	David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org
Subject: Re: [PATCH RFC 00/10] lockdep: don't allow page faults under marked
 locks
Message-ID: <20261214-relikt-mahlt-entzug-3b9aa0297eaf@brauner>
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: x7mkjp4ezwi4xjgqbetyz4u879sm4ny1
X-Rspamd-Queue-Id: 3F94920004
X-HE-Tag: 1797281594-472389
X-HE-Meta: U2FsdGVkX1907wlert3aJpPv+OvS+TefqKzS8eEey3umE1F96VrsqSbq6aA3JmvSIHJ6KgqkSRMVZFPFqQaugNbG2Pv84ZcRpJdmwdhGIqsOMxDOsTOGFsD/ClRN4odvXODtY5kg3pli+K/s71sCsMA3H/bNy8E8Pa8fdZP0zLGf88pWBCCAzO7kV1szpRCMgm0UpMc7z4tTvclDlmptJhu72md6L7g6udKDN8VSLxCJTHXYCa1BiBtLT2vSQhXXAdCwMDQ+k4CF/1CGC6oyDhJIX1IMlrNrLupu/liyZ6xCDvjB6fflVW6h7XPV0wrswYeNd6yAk6MxtofJclVSP1ka7FnLvCXsbJhnIZ6bik9ouu39l7Y3Nc1bCrXW+CcVwtGhTcTsvDkZK1SQHck5WiZUPls57UCKhgn56dlYUNOBsBi77ixjHrpualY0lJsU5ujw/qZIjj38bTygG5Uxp5duBS9n7vh8Gkz3FrhtWZg9h2luOGgk71e3cV1/w0n1zJdsQEs/a2w9PdeRYEIpRAKIad83mq4UZPnDrcWF1A0DaYmrr3K6WCK9S+zth4aPpU1fn/OOD/kx9SbRmGBtjjUr6TBpIcaVh+bbg0q/2E0+aH1Gk5JeLxdoPltM/MiWwdwGJeOO7u+Ew6JQjKFbwMzCBe1HJhgeCcz6uyhV2DHZTYYUd5vxUdcuhlBffRCCoMiRfLkRja7viX2WQP5zZ3jlc4oYNgqkbVGSdmf0YjHv+k23Hcl6a0of1OfTDMlfIs49ruStiTNwLD+nZONGWP8fDCGmaDNZlYYAWv3ypvyqAh3Lu2QaUzPJRk+SoDefdVK26iy+jFraaL7Z8dWLIX7ri46TTZU62X1mPpISFzDKcrQczGKUZd383EQmeClBrko62KY/M9tRro40gvjWrSGZhn/+WEqSSa2obCwAkVch3qDi82YQDnejEAt6V9VBFJzbH4om2t59vfCzG+Z
 JNQbbmLg
 97InT+CcPIPKsBJymU6MiVvLq0c+AHm3xtxq9fgsfDho4sdGZVDSEP0MGDRkZ8ICoaFDOaWsjAgrgF0SFzpiw3sFhL3Ag1wzf/1/00nFPgfV/0d9+oSmE4NaVbEj38D6DBPLvItRav6ybaZc861yOWL1Ajrsx2xExIzkdo4/gvFOuLJEOcNuk5OLJlIE9HFPJdtsLhS7ElVeB0JHlsOI1PgsfryDMpWcq94qR3brMGiOW6LJMRqnGRbg2xeYIE5NfWMPWHRL9/FEozA7lf1kxipU+Nvso5R0Wfi2PkU2i2g7mjzXM1CeAC0RLxtY7jw/cdJPZ3OBPphsH1WRyQ4gO8d11jwjOtX5dD9pCR21XmxGOpr6507gku81Zc0Kk3Zm25MA1iyIu82naIPXd8Lrs2N40PVxj6TqfuNb575Ta3puaXho0YIB6JILbqQosUR+XIqAijCgKTiHX7pF4q74XjUlc+gZVYHPWr671GO/cEsRyQ7vwn3LHZWpkMXn76PofqncWHfZDxUyZNzMFNpHWzTuIGfR9lqdViyqHcQO7alxmbiU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 10:52:39AM -0800, Linus Torvalds wrote:
> On Mon, 14 Dec 2026 at 10:39, Christian Brauner <brauner@kernel.org> wrote:
> >
> > I'm not attached to how we solve this. This was the most obvious
> > approach to me but I'm not a lockdep expert. So guidance welcome.
> 
> Honestly, I'd prefer something that works on a source code level
> rather than with lockdep.
> 
> Don't get me wrong - lockdep has been an integral part to getting our
> lock ordering working at all, but at the same time the whole "test at
> runtime" has always been a source of serious holes in the coverage
> because it only gets those common paths that actually get test
> coverage.
> 
> So it would be really nice to have some *static* checks that don't
> depend on particular hardware or configurations.
> 
> The whole "lockdep didn't know about X" is just one random example of
> that kind of lack of coverage.
> 
> I wonder if we could have our automated friend simply build a full map
> of "this functions XYZZY calls functions A, B and C while holdsing
> locks X, Y and Z", and then just generate a complete lock map across
> all architectures (and all drivers).
> 
> And then statically see "look, function Q  does a user access, and it
> was called from P -> R, and P took lock X which you should *not* be
> holding over a user access".
> 
> It wouldn't have to cover all locks - you wanted to mark the
> particular locks you wanted checked anyway.
> 
> Hmm? Wouldn't it be nice to also catch those random ioctl calls that
> nobody actually tests because they are special cases that are only
> used for some odd thing that isn't run on the test servers?

It would be great if we could get this. But I have zero idea how likely
it is that this gets done in a workable state in a reasonable amount of
time and I'm swamped enough as it is.

So can we maybe do this in the interim? It's very painful to chase after
people introducing more of these issues. And syzbot and so on is pretty
good at excercising even rather odd cases. I would gladly take a
heuristic know and will happily git rm -rf it as soon as we have
something as pleasant as you describe.

