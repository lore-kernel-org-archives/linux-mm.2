Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2C967606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 25 Dec 2026 02:06:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CZnysz9r
Received: by kanga.kvack.org (Postfix)
	id 69D746B05B2; Thu, 24 Dec 2026 21:06:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 675016B05B3; Thu, 24 Dec 2026 21:06:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5B1C46B05B4; Thu, 24 Dec 2026 21:06:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1D1E06B05B2
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 21:06:07 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 2CA811A0CCA
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 02:06:06 +0000 (UTC)
X-FDA: 85580865132.02.415453F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id 7FD9020002
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 02:06:04 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CZnysz9r;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798164364;
	b=wvRes8jdyUGlY9ot40ktfL7lw+0bZBZO7N10ap0595q0Jw8zcq05YIgK1/hzWFRVP5eUOW
	NPpxf40FQd3W8BddVVqmX/is5xC+vf4XRLAUz6y7FaoJ2CQhXvuZjq9wzvXRD4l9fXARFe
	+QkcjiyhsCPB2HfqjaqHX49j+fu1PN4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798164364;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=96L0xE/5S7aSt520sKoh46PbfERSPukC6TwoZK/oanU=;
	b=13KOzhOLSH2JLGMk6BKYJjCiivhaqG9rSNS01sKLcs0aq9o7uRv6WcdDgmfMtFXOUMfkHu
	qDijya0DDpJ/T6JJx+GYpug2jABvsjVHkeocszsJHvY0q77Ubhw903us/6qSmNsud/25nw
	KUOwwy35avbGMH1CL3zyzc9AABBz7zI=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CZnysz9r;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5CAC543CA6;
	Fri, 25 Dec 2026 02:06:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B02441F000DB;
	Fri, 25 Dec 2026 02:06:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798164363;
	bh=96L0xE/5S7aSt520sKoh46PbfERSPukC6TwoZK/oanU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CZnysz9rmZbEWTqAXxP3mxMxTTDybIYlOJcUXGAyxsQYPTFfQkCRD5jM3ZxovpPhG
	 Ik25NIDdE+O8PB/2RIF13mPenWEHsR++i+zzXEfmcW6zSDYtQkCVPkU365zVIkmTsP
	 yX+L7BaphIQ+0bJpMD5jrwUMHq4l8hv1FA/UvAzf8sXgpZFq78eIf1t7rmNSdsB/vK
	 9qJPtZLlc4ofOwo8Kogly92i14+G0/Hv1QiEk6oq9JDNv9+gfgOkoB5vSeqrHObgU5
	 NGhshX8Le6O8fbhQDTrP7rPd2tJLUsuAhqOsnQP9SbeWK0kzoqofVgapLZn+lG4ZGm
	 hLTEvigP1wDcg==
Message-ID: <sashiko-outbox-287846@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 3/3] of: kexec: remove stale kho properties even
 without kho support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pasha Tatashin" <tatashin@kernel.org>, akpm@linux-foundation.org, baoquan.he@linux.dev, pratyush@kernel.org, robh@kernel.org, rppt@kernel.org, saravanak@kernel.org
Cc: devicetree@vger.kernel.org, graf@amazon.com, kexec@lists.infradead.org, linux-mm@kvack.org, liveupdate@lists.linux.dev, conor+dt@kernel.org
In-Reply-To: <20261224222938.811248-4-tatashin@kernel.org>
References: <20261224222938.811248-1-tatashin@kernel.org>
 <20261224222938.811248-4-tatashin@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 02:06:02 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 7FD9020002
X-Rspamd-Server: rspam03
X-Stat-Signature: ghawdjeicdckxp6kkco6skzgg3kjaedy
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1798164364-316031
X-HE-Meta: U2FsdGVkX19QFm3s+umIHFDYmM3l5fm+B8G8OnuJOwlHqjSMpHrkQbGFzgcHJ9yn7/wXAkhYUHZVsDSwVbAa3c1SzjlPDdBg00COz55XoaMTapexpx0iEfc7pZIHiEF1Bory4deJv0JKIv/knFTDJKtAgjVUPmgMRYZh1dikF3fR8oNK4JJQ9htfljnfkOWcU5R9PCGI35SdlPSJBnC+VtmMVmmNLoIYmZPcX3VmBiBPrs/BLxdom0HAnhHYqJCHi6X4OTDTa1ZQCa7crCAWshQGfpBsyHr62859dfzBL+PluZbNEvmjx5lBR5I2yPkIJoz2JcvtbBO1RLfmAbDo8mKKGWOXevTYLrrBeBVjDm06QRwFR9ydZcGfTdq/9C2TDyUoT1wmKoHLQOGRo8A+QwOdTWcovLTMmnUZSjz6I2Z3UCvOMt/4yZ/nPfLpuZxCdf0PASrapLhTPKctNnGuN0oFDUyJ995XqvxR6XgFPYx70MykTEWuBsT755qSmcgsO1ItMbur/0dIGAR8J20obS3cANZAKLyb5WR282oYTPXlp/Xu/eISFZkjlWL7wVDznxtoxVgDkm1qnY+nCExJTuvksUAYNZ68nk/9YkaWuIC01YoBKhuUoHlk8Acj/IdP0uCHEGdbqT7cJ8QSaq7oSDMLCiFi/bG2xrEPKSbpvrzbJ3bWhcL7fIxvWn2WCuXmfAHOf1sE3WZEKzKNPOVYKSUacllOZCWwwAOkSTAWeGu+/bYE8QlcftjCe1MbsD/6PIhjKqrnP12No2DyBsl6zagk7We42Vilh/NXx4fVa2cHIDMw6Ay25M9ye7vZ8UYETfHR+ZvFtiniavEj2EREJ1nTFjE/dXE5NFocCFy6/HnChTyQ8T6zZ6WMwOHvK4KbtjTPanOX0TlHfLYvFghf9v5djCWZXJF66cN6508Ap9xwk8+pc4RPQpRy1LAzkVCZAs50aY/CYMnTEM5jZG/
 c3pEvwSN
 4WHyDr7Uh4kcEJvgF+t6jWjckgOYWUT7R5yzodmrkQkoAgdEi4LG3GKCnCNjuBBjLJowW1NWYp5ht4NvVGI1Ednr+AG2I79QbFHNi2Ul1F9vDR2/DoWTLxfqvNyhwJ4vu1xUDY95PfzWSAoDi0Qo+68boz2J0kQmf8V7uzKGEG9vFqhfPa79m/b3tVkOZJ4pIF8HfPEVmJo0kQLjjHhu3Ks3w/2XZNTMlcjK4MpMcga9YLAtJZxwVZZ3l47x2BwYuGWv/tPB98yLNQ9TFgW+NTkF6EYmArPxtq36K0z2sfgWT2SxQQ5wJ+tsu9bzoaNZRzgcgtU01OgtCmU5399sEeaZTKKOd5YdBFD4pjiBrN7NdiFFHWcG95KtR8eK0LnUBADVncS1ycW1WqFPFgKmvNcibHWbdvOPskgmcy2+lOQYjagE5l9ORndMnL2KfFdv87mqOHEF9GItsiyTfsE3I7/cjW6zl/FvEUPNsmD1D+GcERwu+yN6ax9r/Qhbv1sdnXM901kgyWUQKtAkGsrTmBhJsgIqoZtTKT5SmZ2Vh/XEdFoZeEYMNaVg/6YAc/iLQiLOJtiskZBZH5inBJM4ZaWaGNM4+ywLT1s2RlHzB4JxMjJ2o6yq4mxUn45drux8RjImCeK6TQilq3S5q+ZU8cOFRcWM8fRU7I0fewsCqY/f/hYA3E6neRvArlKhamxNbQYcNQyKhoM5T6YZ/zEyItRueS3rAcXYg+/n4anmZyU/vsYjCnMryDBtSeci0hiH80VkMR4DGzzmaJvojU9p9WD7Iuy3suygdSQlbN+0PVckx0mb+ROD0Ln9PlR3UbF5NqAkq7NfzD7M6I7ziAAwmJghKaCJ/ZIiqgpdA8ahylXosIeOcgZx09kNx8RdmXQ1oBnCn
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] of: kexec: missing Fixes trailer for commit 274cdcb1c004 in
  kho_add_chosen()
--

commit 2596e94217a7389e8b307f90f3772c7b48d2baf0
Author: Pasha Tatashin <tatashin@kernel.org>

> of: kexec: remove stale kho properties even without kho support
>
> A kernel built without CONFIG_KEXEC_HANDOVER ignores the kho
> properties in /chosen and can reuse the memory they describe. On the
> next kexec it copies its boot FDT, but the code that removes those
> properties is compiled out. A third kernel with kho enabled can then
> try to revive state at addresses that no longer belong to the handover.
>
> Always remove linux,kho-fdt and linux,kho-bootmem from the copy. Add
> new properties only when the current kernel supplies a handover.
>
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>

[Severity: Low]
This fixes a bug in kho_add_chosen(), which was introduced with the
#ifdef wrapping the fdt_delprop() calls.  Should this include:

  Fixes: 274cdcb1c004 ("arm64: add KHO support")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224222938.8112=
48-1-tatashin@kernel.org?part=3D3

