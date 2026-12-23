Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 67357606A68A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 03:23:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IdDg3Nr9
Received: by kanga.kvack.org (Postfix)
	id 142566B05BB; Tue, 22 Dec 2026 22:22:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0CB986B05BC; Tue, 22 Dec 2026 22:22:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F23186B05BD; Tue, 22 Dec 2026 22:22:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D2AFF6B05BB
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 22:22:03 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 5351F1C48A7
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:22:03 +0000 (UTC)
X-FDA: 85573798926.02.A15F621
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id AE65940008
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:22:01 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IdDg3Nr9;
	spf=pass (imf01.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797996121;
	b=Y/n3m38QqdjZgKTI90qGYkWgdt6E5C4R7kqOQwzwvWbsO+jvp/TWCJX1NYBxuEViDDmXSw
	mfgGLfLDPrroVtZ5JnKDDIHcski07ltbaLjSMaK+SyZ9OmQydFOTYlPF1nWgpdZ4N1HilA
	lf2BZSkbTx9buPuzT+dAYI2GuiH+Kxc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797996121;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8VhkX13xBlE3Z6x+11NJ27kI/gI4EX1+6p9LWibqw68=;
	b=uTbGeBLj/ePO0NgKkxZX84o/yVO5ioPfIY7GOnv+imO+bPelR0e+WwSYYDFi44dCWc1SFO
	IzdWmWABOwNV/KHGbt6Mucp2MgreHUGI/ixnOpYKqjS8d5ID6w5D2buwC7zYIJtXBgzLFe
	BtTjOZWP2sYCR92oho8ycS07YUTrlmw=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IdDg3Nr9;
	spf=pass (imf01.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4765B60098;
	Wed, 23 Dec 2026 03:22:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90D091F000D9;
	Wed, 23 Dec 2026 03:22:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797996121;
	bh=8VhkX13xBlE3Z6x+11NJ27kI/gI4EX1+6p9LWibqw68=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IdDg3Nr9B0ScSxydsltoUaOXWaEYSAOhZgblcUtbDgSmLq+H/Q/8zQQYv5itZY1q2
	 IENjGY+lJx8MlSNR+ANcRkDP+Shs9f1PZRDkW6p1EPUNMqEXSxaPjR0U9GYdJnatgE
	 gzaFq7KF5qumWKvfGnDljVoLSsdLnTNjJrEangRUf/4v4MXMayaLFY9ZEPMzaRnOHA
	 xHAiLWYD/JOPQ2l9g/HoYi4JehzqwFuiivvUPeylYc3xQAzlW58DhA4WyINfVglLnl
	 PFVbNO0Vyj4PG7EL4wtoKZsGvN3jYYWgmUt2vAYQpl7wGakgTttydCRnS1N8qKZS+D
	 8mL4k7RjxyDIA==
Message-ID: <sashiko-outbox-285355@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 17/45] mm: initialise VMA_ITERATOR() mas.last to match
 vma_iter_init()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TGlhbSBSLiBIb3dsZXR0IChHb29nbGUp?= <liam@infradead.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, "David Hildenbrand" <david@kernel.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Davidlohr Bueso" <dave@stgolabs.net>,
 =?utf-8?b?TWF0dGhldyBXaWxjb3ggKE9yYWNsZSk=?= <willy@infradead.org>
In-Reply-To: <20261222031645.121343-18-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
 <20261222031645.121343-18-liam@infradead.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 03:22:00 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: AE65940008
X-Rspamd-Server: rspam03
X-Stat-Signature: djhuxry9bisfiu1ju6nyjt1fcqfif877
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797996121-251627
X-HE-Meta: U2FsdGVkX1+nNEpr+KArWwxiUumxtOGCUCMzo/gl+ngLiRyKT2LkCSFtdEHZ5KkWTamkNPBG2i66F++xcrx0hIRA1XQ42/67GfW5+z7Rbp+IsN8W2aDgesekpUahuz0HKE3DX17lujJrLsFy9hxSWGJi6u9Byccb9NhN56kiEakVYT4eHZkmmy25dpAD+dE+A2TXlDq+1bImxce0U+vUB3qdjgwAqaTRFNUsGE5yg3P3YelMZyKfI5rpf9UdXh6fQ1sJ6gcToDnaIooRDzT4wEksZCyfZrg0N1xXw/dHaDUsQ6bFOqI+l1+zU4g5pfIW1KdE5hi49m//RTXxtIGHI/4YHPhgnPx8bGWyALgbeqhuik8/3oAvC2beiQT+bSRs54iavKDrNwWbCe9CPn4/jc1iRJa3j3lYYCQ1/GCaLb91tHRJ7VwzdetLiwqHAmTzUKQYyeTj2WDJ9NrB3DM+DIl1E4PO+6kTHTiTvOCq7vBPWzdElaWNoyIFD4pWypFo8ROP4xqq6bbMTxWYZlDyMf8BmZ2MYlQVuszM9LXJxYTvCcGfJKolLQPwZDdH8tPXFc9jauiPhBTJ/RtLqjFp/hSdHI3PrXZP6ece1jvHegF3oNhpDcgNcFG7snPu+cic9B3mN8VqJFg9EWhi9uailD60sj9yBlc+3/7Tk4WfvP4GyVPlH/tMCLu2r0P3MfbMhFSIl19/UHoCwJTC7s5I26RIK43hkfy2N/yMoK3u74TsKL4zOtb7hoIOijhU0aPfMAIVWUnmHdA8PAuPJvB46nsFew6p3AOiNacmTQ2QrmXHPf7q0lNujYt4b8bHDhnXrXKdUqdFtJUZRMWYTgrMaMSfUqVn1Nk8+PnLoEYKKB3CJJZMTg9Df2LR9rISkngncKNYwi0KxnIvCgvNAJRSiDeKOi6dchxtLcNPi67iWP4DaIshmGrmjJKiA4BeOx3KfdyTZBTmhO7Zbfx0OVJ
 6wvutYpP
 XgZI/0UtHCJu6w1AlIAUPWkKpQJDzGUzp/HvCXvH/YBGAmOXr6jdr6C32xVnonpbnutF8mpaulMDIbnklmXOXdcbU6F/jVufodqa1z/m8Omgt0GOAQlXameXJv+1sisOJr/HwCdAD/vB01Cf0kNewtQhIMMsT5V84X3kOFLnPfBUc3OWLNFcR/NJW3Kswf/qC/ZZCGa1eJYQsJEz6UPRBsUwdrVuA6J0kIsZ9w49BamdW8YM7lJNYhimWdxDisTiv0lf+uUPqnFLWBs28drvA2xjNyWsGzV5Q4m1+u2cNqg39G1wJdzDfRLgZI8W6Lz4h7xmyZSzRtTf2ihXfNjYUzI0+/Bcjd1yLCRz4Q7bpJlBvxUOe10j/eXPSJaa6q2nH5wAojUTGJ9ba4JzgFYYllZBFTEkaSHOlRXi56Vucx7sf2wYlbxZ2nR6J1Z1kJWOGHHYnACg3mLL6mxDdN3ys/OPGWlqnynokGmGF6LX+oSUYhJFRQnWSdbcdZXQ3GT/gD1db/x/b4ENdZ9E3oauc+8Hl7fowJzWbvaCOmXCwGgGxk4Pl8nbarHmrB5W2jx59L1kP+Ez7zep/gWvDUO8MSK5OwKL5vgBo9TtfYrd0kdVNBTJ9XnDQFdfQ4YT99t20fT5jp2TQnXVH/lcbxJ69rjN3jnLqBM6CUAJhTbme8MADbBhu9fsuOb/41PKlUVkeZJqtxCdAalHbXM7ScUii4v54MTuFkgwfKZgehARFL5v/RtrtC4G/xob/QJ4Pf5nmDpDtipTvB2+E9Cskaf7BRtDiGlTCrPDF5rl0ietj6b8pgyBE9RsA6Oasxfzj1H8enRj9RpV4+42SBbtE9iuZBsFBrSlEKkpwzEDJl3EAPtbCQzdco0iAOHymKRkHrqSB0f0E2h3fPRIYez8ZQBQrH3wjVuY7ttXz+wpuDeNQrmhX52g=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: commit message misstates vma_iter_next_range_limit() failure
  mode
--

commit 045ed2b56842882da8fa6a5bfb0daab4659aa65d
Author: Liam R. Howlett (Google) <liam@infradead.org>

mm: initialise VMA_ITERATOR() mas.last to match vma_iter_init()

This commit initializes mas.last to __addr in VMA_ITERATOR() to match
vma_iter_init().

> VMA_ITERATOR() left .last as 0.  Calling vma_iter_next_range_limit() on a
> fresh stack iterator hits a zero-width window unless vma_iter_set() ran
> first.

[Severity: Low]
Is this description of the vma_iter_next_range_limit() failure mode accurat=
e?

vma_iter_next_range_limit() calls mas_next_range() -> mas_next_setup(), whi=
ch
checks mas->last >=3D max to set ma_overflow.  With mas->last at 0 and non-=
zero
__addr, that check is false for any max > 0 (including max <=3D __addr), so=
 it
misses the early overflow and falls through to mas_walk().

Initializing .last to __addr is what gives the fresh iterator the
[__addr, __addr] window so mas_next_setup() stops immediately with
ma_overflow when max <=3D __addr, matching vma_iter_init().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222031645.1213=
43-1-liam@infradead.org?part=3D17

