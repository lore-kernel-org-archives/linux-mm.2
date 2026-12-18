Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 95601606A690
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 15:26:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TSMGbLoO
Received: by kanga.kvack.org (Postfix)
	id 9C7F26B05D0; Fri, 18 Dec 2026 10:26:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 99F786B05D3; Fri, 18 Dec 2026 10:26:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8DD2D6B05D4; Fri, 18 Dec 2026 10:26:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 6BADA6B05D0
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 10:26:18 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id E4416A0824
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 15:26:17 +0000 (UTC)
X-FDA: 85557479994.07.1525711
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id 3D3DCC000B
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 15:26:16 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TSMGbLoO;
	spf=pass (imf28.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797607576;
	b=vS63qXR33BakCYVr4Xn25RcgcVxeNtodyV3PRD5c5H29yZbsI3K1gJlyvTgRap8XNP1vGi
	Z+5D4FpfHziWwIAID+nIdJB5v8AfXE7X1Rq44syLUCt+Ov+J9XCwu3qhJ4+kpWuWY/4Mg4
	zuDV9gGeT1/rGrkp6KUO9lO2M5f0yG0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797607576;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uSJAnjVfu+3yLqF3GlfxX/7lgJ/9njVH6c53w2qKD/0=;
	b=ZrTFz4AFtaV+IGZdsEXVxxjVJxcqYXolnpkiw8zuAmC5j3p/SksW0vh6KD2Meytj0ItFoe
	lFzo+/5rwbsRSKwmFK8gtnCp/TPSZOi35hx0/5bB9jRI6defiim4gAa9TAgDCCqbhpLQts
	UttBG+4kZei4/iqrCgHaNpRQxp23ugY=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TSMGbLoO;
	spf=pass (imf28.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 582AF6216F;
	Fri, 18 Dec 2026 15:26:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72F071F000DB;
	Fri, 18 Dec 2026 15:26:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797607575;
	bh=uSJAnjVfu+3yLqF3GlfxX/7lgJ/9njVH6c53w2qKD/0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TSMGbLoOPgXMYZ2uPCNREkbF1UdSXdLYyRo0FkEU8SPL7JYUHgGFA5KLSmjfY9ZLe
	 cng0wF+LNTfb6n1Wtkcv75QHwkPMOl+CxXadKTVfNk5hatS7s24l40vperkOdGoh83
	 Q6xov2NWgBChSwTDnbFaprg11nqzEMW95bDbUUm0/mePMb/se1xpQ0CJgE+r51wE5K
	 e3s+T3hRmPAyxDHQNnh5ONe1EWkg6MGQBRh8bzf7mR+5+wqcvwk+sdLnsM3hOz8h2H
	 mXQsvyGJdcHcP9SCfr/zqz0s5vDWs1QNUS/gzS7dUN88V6E2acY+mSUX+UGQ2zaljn
	 k7u1MThwA1ZHQ==
Date: Fri, 18 Dec 2026 15:26:05 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "JP Kobryn (CrowdStrike)" <jp.kobryn@linux.dev>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, oleg@redhat.com, peterz@infradead.org, 
	jannh@google.com, eddyz87@gmail.com, memxor@gmail.com, mhiramat@kernel.org, 
	jolsa@kernel.org, akpm@linux-foundation.org, liam@infradead.org, surenb@google.com, 
	david@kernel.org, vbabka@kernel.org, hughd@google.com, kees@kernel.org, 
	mingo@redhat.com, tglx@kernel.org, x86@kernel.org, gourry@gourry.net, 
	martin.kelly@crowdstrike.com, andrey.grodzovsky@crowdstrike.com, 
	linux-open-source@crowdstrike.com, linux-trace-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH bpf-next v2 0/4] uprobes: Don't stall fork() when
 mmap_lock is busy
Message-ID: <ayVQdeotgdsx7ZI9@gremlin>
References: <20261216034126.786115-1-jp.kobryn@linux.dev>
 <DNMI008AK7YW.1EILB8ME2WB5D@gmail.com>
 <af0c8f42-5a02-4c19-9e78-ff5acd6b10af@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <af0c8f42-5a02-4c19-9e78-ff5acd6b10af@linux.dev>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 3D3DCC000B
X-Rspam-User:
X-Stat-Signature: h8ow4kn5zo7r35i39y7xhjcxke8y8sij
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797607576-961554
X-HE-Meta: U2FsdGVkX1+HTWW7vvHifWH917ySQ7jvTpr3eVEF/5cNKiovjcBTxUfV7QwwmV/x8PtSWwFBxDhRTMPX4vlM1n4taGrRZvXLz4FkG4FCOg+f5X/JvKSy9z248IBlnERxqu07xoNHlLUvjySuNP43dDegSI/n51JcatuTIpzH1P8bsIFlGSyNxpkflNaCvhzWfou0jdSQ2wutpaMSLyg70xCndJTUXUL66At4ufFkb3GyvByseYzJ8b4HPdAPJHFwr/ixrxYgMOx2nIjDgML0r1gIR8xOXGNCMeD9pwgHqPfolT4/4/3lGwKmJ7MIqhQMRjMzJYEdVI83mlOjNeBt84uc3dCrR+agM7xzmUADF98DBhkLvzGv8oRXxPBAqD5r8PmJGZD+NflUKJ6+L+MJN1+WPtB7tj5kk1tR4rre+ZRGq2aJGvruajAoVE1UuohBF05CD6v1ASg0sqHu1vjNxZgMvsYXo1Md1R4HLx7mPdXZECNvdxwZF5tu0uAgFIamC6vMH8cioVwfycdoXcl/F9Yk3pGKpvJYidp9zyNMMsdwjsTqLebbGyMblAaHWeIhQydNUXuQaSENYxcDG0ihgZHvctc3mIp6TwQtpuh9hzZSzvg06jyXbg9PacH10ibkMtPqTaIJicnvTKCbKKq3jhSZZzzta5lmg6UlQWh7iIYG6h2gCGHMDNN5K7hWFqZpMJBzqfrU0lHL2Y1ioabrsEe0SDrsiETEDJppXB/iF5F5UxkHsNHluX5R5Apw5arUFY4QNmY0lH9GdwyaHsn4VNI6SUX7AttKxua3VHnB5TGx6w5IhMTgPaMMBWlaqt3QSkiZrE3td65cMrkJA3RBsvozgmN3tJsYxOn1Bp2Ef/kiogl+S/b8yWKghOuLbE4LZKjumbwNbteMpmhqgKN9gL/QGCxIWMaU/N8GBJ8awQb6ST3Jn05MvEpnjeQzZson7d/NhwKgsz4acu+2bye
 dnBX00Wj
 rAyAGkXd7cvYdtMWm4qyI8rZJWLwfETXa07OUVj6twvb2ZTbBO0p5yUFCEBEwu9SuDcDmrF3Nx4FdLbagFu1n2inf5sgD+SBmzKoqXtaXGXYj2NwvRvSrISOpnegyQskikzdBrl+OkLIJRjhIaBISKmd/v0ekaQZsMsvQ4z+GqWETBFx9MWcagcBA1CQ84aBdxuWk5s3QF58R7Qr6kIVUZQ8m20i6R+hUyebNY+n3Y86Rlbng0fVt4vSg3eYVo7kaJ5rCsfosx0zLYYeZgHlO/uAwO+3eRHa4z0kwhRyOv1oCwQ8zlqEY07kDk3wue0I+ZdzXO2CWAjTbcC0vN/A/Hue/iZ0KVnLh1JYAE9VAZzLnQhaGNEUlN+H2BOUpyiNBsmv+KHsiAcjWzmQu1VZlDe4lPe5NHtN5bAoQRzmsjF3YHrP0GzRsYjB1AKgJnFytk+FVLWFLwRRI7QsFdYUW49UhzGCjOc1KJmwLg8mvpyB+c7ClCJNCoI+zm8Xno5n3uNgCp2GrF7Im87+VlC3NrHNMCc6Ik/iTYcqjeYuC9TA7mJRJgyIWDxmTKiHu/3eP1kImgNEATgFZ2YE8AOqj7eHc64+itOid61e3
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 05:25:05PM -0800, JP Kobryn (CrowdStrike) wrote:
> On 12/16/26 2:08 PM, Alexei Starovoitov wrote:
> > On Tue, Dec 15, 2026 at 07:41 PM JP Kobryn (CrowdStrike) <jp.kobryn@linux.dev> wrote:
> >> Just as v1, this series targets bpf-next so that BPF CI runs the selftest.
> >> I can rebase onto another tree if preferred.
> >
> > Once you respin the patches 1-3 should probably go via tip tree.
> > Later selftest/bpf can be applied via bpf-next.
>
> Ack. Will do.

Is this targeting 7.5 or 7.6? I'd like to have a glance over before it goes
forwards.

Thanks!

--
Cheers, Lorenzo

