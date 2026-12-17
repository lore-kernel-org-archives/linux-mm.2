Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BBD4D606A322
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 04:06:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IHWKRFFD
Received: by kanga.kvack.org (Postfix)
	id BC6DF6B05B4; Wed, 16 Dec 2026 23:06:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B77D36B05B5; Wed, 16 Dec 2026 23:06:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A8DDA6B05B6; Wed, 16 Dec 2026 23:06:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8090F6B05B4
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 23:06:48 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 156421A01CD
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:06:48 +0000 (UTC)
X-FDA: 85552138896.04.0F3EDAA
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf05.hostedemail.com (Postfix) with ESMTP id 72809100004
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:06:46 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IHWKRFFD;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of kees@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=kees@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797480406;
	b=57cpDKWYaLBJxc5430flxwBzBXc+w3S5/HIlV73iyVLnCbV5GRgPQZqLFckm1u9WucW4ZY
	rk/nqH7PTNASu8vIeL1yBGM5Omxgr467KVW78AJtxylGG/+4LVSLK0vQec84eWmKD47DwF
	eVmxBOnrMo3z9dvrZsHmgvRIZfTlS3w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797480406;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IYp9WyPhUBjm+AlwVp+BwNDK3CmX+HZpgCJuYQI4HZI=;
	b=e/MM3NWXZ1/wDs+cURXHV0z9gjFJiuKNW6o5zFbzJwywP+G69sc/ERlQdkzx8kVx9eNEqS
	wAPKmkWg6mhOFpgFy3yfAQDfZMKF7+ZuuLKIKpJa1+UFqmggc36+ml6vBPl85vtwbcaOv7
	86RMYH+36dBCpxPoPfxjVlNUwi4HdmM=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IHWKRFFD;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of kees@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=kees@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CC073601F6;
	Thu, 17 Dec 2026 04:06:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 843561F00936;
	Thu, 17 Dec 2026 04:06:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797480405;
	bh=IYp9WyPhUBjm+AlwVp+BwNDK3CmX+HZpgCJuYQI4HZI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IHWKRFFDs2Qubj9pbuew+u1eEWrLVQbH5DDsFd6B+Xv+d+HXvnuKVjBgBUMIGsRkR
	 +k7O6g+pDnYaa65uHHOlK0xd0Qjx1/0AM2ExpVprD5V1j4wqp49Uii6c+zkMqJxaIf
	 waygv04c54yNKuMfYP01LZcDTN+Houvtp0DLodhSN8CRtFBT8St1+JeZSBr0oH2Vu9
	 XKqi8Y+oau7ShYslL+w0fNrlT3BxnOiDpsTCLJB7aerMMTdfYMVmrJqGHNGqCk7AJ6
	 sHjgAIhCzm+RYhEJgtjn0TN0FCkuwXxJy4KBqhbPaq2A5mSgGEw+AoB66Sy/O9LWr0
	 S+dxriEsd1GGw==
From: Kees Cook <kees@kernel.org>
To: Josef Bacik <josef@toxicpanda.com>
Cc: Kees Cook <kees@kernel.org>,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH 0/2] binfmt_elf: don't ignore a failed unmap while loading an image
Date: Wed, 16 Dec 2026 20:06:36 -0800
Message-ID: <179748039510.56421.2479121047935768436.b4-ty@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261030-b4-binfmt-elf-trim-v1-0-dbd8683bccf9@toxicpanda.com>
References: <20261030-b4-binfmt-elf-trim-v1-0-dbd8683bccf9@toxicpanda.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 72809100004
X-Stat-Signature: ztcb7najku3415z1fz35jj87rr8sew6c
X-Rspam-User:
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797480406-610891
X-HE-Meta: U2FsdGVkX1/kA3rF8ZVj3MouAxiptAbDwek7oSLEs1VzlogTBvkAFaTkyO4/3Ygu63IqECRRsqLFtTqtbsc/N9aaGaDX/sNRNYU6QMhfzR6tcN729OmSm8JsgD6ClUQ1kKy5rmI8BRfm9BQ6gzAxPnIN9gHSW73asRiySKO1IKkQtSlok4nOofchuTpX4jNda99GX6lzFsAcGG9Bdfll8Sp2KvS5U4/piiiU3KAfrQQ3JtF2cKUuM6+89zN9uiZU9G1SBSXgyJMICXNKGqQSOKTwLBX8Sh2lK/V2G3HKcZZcxb/HhNjUFP8DzZjldTeRZpz4IxFtROFh22e4qnqmGy4sRAg2EXLJDIcnZis0vVjKlVTxKnHQGE8E+OyL0eILlx+xAoOlD12P1mVpn0elj6bspGSOQp9Ewiowr8SNmTpR1yM69PWjBZBw635Ht09ViefUSiSwDQuh0+DXfi16ZUsbc1bRE9SivLg3tWEM0MCQF8ndFA4kqHiw6tY/5fvC56B1ddIRy5m9DvuedEb547E8cLF4ZXlyVfL0h/WRmFLT/RATcYlcDdFy9oNxQPOpQeqnN8/jJdGsoKLB05aRO3Nsfbu0QX2pPxXeJKPOJVWLuv1BraTwX8rwWZzK09OJ3/c3nF55dJ0GIDgACph4bqHQoTIfxDpwKAA+c75dqDc7khJaGBoPM0T40iJhkXnvaqIhHIHcK1VB4xqszPCKIYP8BDCL6sImTNHwrSR8BAnA4SMyl4/D8awz3cT3SIyjcCxttux+Txal8IkgFtwQkMGuLUfU22MV0HehKavUXY9GulFiGmsGIM11tcUogyLwpWeSm8qnN/KaHBgI3EN3w92VonYX5zuPpTq9BP3GpWFkWkjb+r6c5d0UfI+jRmElm2KmWj2owXi/5sXk9dboIgF4SAX/9c3OJTKRtHvIIaLflKgKWQoUq5faXjPIkPpkeeCyl1q19Th1EL/E2TA
 FVfOvXBh
 yBlNTM6qt3ftoRhgpbeebCj6y9fUpkZS0wbOEfzZstpUEmOuIBSdt8XcwlkwlBsgiQd5BVltLmmRQTbPFrzGLbgkxsItaSnct/XUiE73/OvzpeZLEBLdCexKT1XN+g20b8w8wfrfv+U7SyRiHPCdkOMa47tCA1A18lvQXmoNXOtydRcAgtL5zwicXpLlKLCbx5U5czdY11M8ClsCsiNuXgH05cFNZ454sE5TWlGZeQtD7gKOsd/zMg2vgLFpCQgmZUtd/vrqCACsuJEMT2Cwj8BwK5GlOzYQPKQe1qOOr2jCQP6yy+NmRErEDjSrii9GaRHn9Z03qb4gvlfV6df1NTmAIbwFpeIP5BzznH+VdvI7jpbgTadFcRGzWqBczYDSHijuwI48bsD4vIA0PjdBmvWmuauAC0LKm1e7IrkC3NR4chlMiYUn0t+NYIO9LSCUXee3sV1IU3Qr2nGn0f1d8Sz71RsqMfoRtB5+HINdmqhF20A2573cCT0y/HRo5HAACGu4AyNlXcCLocBs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 30 Oct 2026 14:46:03 +0000, Josef Bacik wrote:
> I went through everybody who ignores the return value of the munmap
> family to see who can't cope with a VMA split failing, and the ELF
> loader is the one that stood out.  elf_map() maps the whole image and
> trims it down to the first segment, and if the trim fails we carry on
> and run the image with its holes filled in.
> 
> The second patch is the same thing for the mapping we use to probe for
> an aligned address for a static PIE.  That one doesn't need a split, I
> only found it by reading.
> 
> [...]

Applied to for-next/execve, thanks!

[1/2] binfmt_elf: fail the exec if the image can't be trimmed
      https://git.kernel.org/kees/c/f76267cec9ff
[2/2] binfmt_elf: don't leave the alignment probe mapped
      https://git.kernel.org/kees/c/ea226bded98f

Take care,

-- 
Kees Cook


