Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6D01D606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 25 Dec 2026 02:06:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ehpXgvtt
Received: by kanga.kvack.org (Postfix)
	id ABCEA6B00EF; Thu, 24 Dec 2026 21:06:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A93D96B05B0; Thu, 24 Dec 2026 21:06:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9D0946B05B2; Thu, 24 Dec 2026 21:06:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 6AFE26B00EF
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 21:06:04 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id ACBC4A0CFB
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 02:06:03 +0000 (UTC)
X-FDA: 85580865006.26.DCF727E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf29.hostedemail.com (Postfix) with ESMTP id 0B46812000E
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 02:06:01 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ehpXgvtt;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798164362;
	b=2UW/WA4IywEH+HlKn0jDUlUM3jg86cKhB6ShaStMLDkmxWMwH0Z8m/QNSpuKS9XzGE8IKA
	owQ2lcYwCMkiLGGlFuYeRejQSGedNJ+8gJNwkj9pxNnj5nk+Gp16WvLOHWWWSHrNfZT8ac
	VBTT5ar+qO3afgRVsZrCIPMUS+DlTnY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798164362;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Dvdz4vjPLu/JaFMGVKkWZt7D/Mzn4kIMGwuouha0h1I=;
	b=e/Yjpq3+G1LPY2zxBgfzOXezew0kliTey1kQtwMnnDd3CvvqcOhIDMyOOXnKPNEVfWEbQE
	/KC4+09acIMCyYjDX2Amy9uIq2iE8SxRQ0kjbsmfcxcbFZzbZKA/x4AG4RGII2YaVrYJRt
	2WqIlDkl+cSGPFWYxvwlELOFLJHXRx4=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ehpXgvtt;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 72F006112D;
	Fri, 25 Dec 2026 02:06:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B2721F000DD;
	Fri, 25 Dec 2026 02:06:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798164361;
	bh=Dvdz4vjPLu/JaFMGVKkWZt7D/Mzn4kIMGwuouha0h1I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ehpXgvttk1cfuS3gFY9b/t5xEm1B4iivjuCibORdczzpJLxeW3OaIM2EoHjrEak7U
	 mwVN00c3kxNcSzbKPosk1nqKe4lAhC5lCWHNqCryGuiv8s6e9Ca2Ri9tSvT7tSeHNY
	 eDZQ0srkzwxOJ8zx9NiZXuY/E56MUZoPAaoYUvMEYaeCCNjJtCxC7y8YSYFFXi/RQS
	 w/USvnech8E1BOMD2nNzyQcMb3PpkMTtEe8Da8HQvhEWdmMtsnpRvsLINFtFlEE2lC
	 Xc+a0cRiQFWPXsUCE2yvRA74mrVUq14nVgAZx/GfqZ2VW+RQmWtZ1qcfz9IG/KP0L7
	 64gnhaLdu/DhQ==
Message-ID: <sashiko-outbox-287844@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 1/3] kho: read 64-bit subtree properties with
 get_unaligned()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pasha Tatashin" <tatashin@kernel.org>, akpm@linux-foundation.org, baoquan.he@linux.dev, pratyush@kernel.org, robh@kernel.org, rppt@kernel.org, saravanak@kernel.org
Cc: devicetree@vger.kernel.org, graf@amazon.com, kexec@lists.infradead.org, linux-mm@kvack.org, liveupdate@lists.linux.dev, conor+dt@kernel.org
In-Reply-To: <20261224222938.811248-2-tatashin@kernel.org>
References: <20261224222938.811248-1-tatashin@kernel.org>
 <20261224222938.811248-2-tatashin@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 02:06:00 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Stat-Signature: zmcdp3p6pc8q88nptn38qpj11373trec
X-Rspamd-Queue-Id: 0B46812000E
X-HE-Tag: 1798164361-98352
X-HE-Meta: U2FsdGVkX1+gdxtVIEKJoT8ICZ8KwgQPApcmTNJd91LgX2tvPhPfkHsUwO4OQStxvVpDi5cA5WEKuHU4pUt6R1h/9x94UL7V9YzAUTtBsKwYVpsDMPDGCsQvpMMJ7lORFTt3UiKtYA0ZMCYTp0wI+9DJXbPQZj0Bg9gzB39biltbpfynsuVlmQZ2/OgaTI0uxOhSgbHdQj3mZc/ZSQBzqEWvXMffTULVLjJILnbYgevpLVX82YddsIwKqjodinkmmz6p8F2r1zMIAvrSC1fx7l6hV0jydilwhpZzVstvw1zLJPGu20e5l6sxr4Pgmur4ldFl7GxCjrHx4K64y6KceJe8yhquY9A63HhtYnyhY/S6e5CAm4tEXTi3T+C77jh6mIzjih3V/4Ub07G2Oq6wL9hP92UMJywSDS8qilHDygJ2ht+6TDTuBRauTIRQFKVI2Cw2lqM1f7SD4rkCf9/mDVn8vozpHdTcC9Zf+7VdisEyo/FMy22D3aWD+mWL0bPLEY83dVVuc4+7Jdpzv5IdcmSCVptpCIYU/+FZy769QSK2ChV+91hYmDoRtQHaQ2vlPeOrrkhflar2EaPRP8A0zQjOS1VgDji6N+kH2bA/xqmBIpILD0U0cUW/vGrqcCTtNEMJu+ffMfx3FPUb/h6KY3qu0IJY34GUVf3dwUm+RGYVumxOCURADiktApPLz7WkSf0t4qyBn2zEIUu/M8FhlghJBRAzjx3AeTetbf+HhGMu2hnTe7Bp/u7jD0ZJzEzo+NdXpBYT8rzBFTxpPyfu9c2aUtOV7ITdnpy0YjcMcpuQgWSQ8Wny7K79aNKn0QyqVbfeIkhFYy8Hwnbx40CnYSiaY2Rui49I63y9LlhsYzDPttYs+YY5tJ/xyxElmw2/uIF2E1C/Dfzd9wbhuXLn9I7bR1+e+oVrO8VxS5toXqZdQ31eo5rGzDKXTAhzkIWvWxSP6YGXMEhoK8hPMrc
 nHu4I6vA
 XuUktGPgw6J6l8nj4ZirqIqdTGa45j3n6IWjpwfU1G6GnN5s6qLA4TQDObarGDvQBxFFJNfK3AeTGXO4TEmRRwhE/C5ifiBPn6lLqyuYMOkrQqTFJltWmoVa2PoCOQrnBRXq6ERP1lKYridxMOIOIA+6xLK2tfWepE1YJDxSZXEE31n4rYlMhUl+aKQHokFYmJ08agnue7WeQO/sVMEjpRGV8S6UpSLnGJa0WM2djfVgpuXi44tdQfDiWObQRboDhK8vSyGsBfj5DGnUhouCLJM0/QDPI8PE/uo6I/1WoWOumT84uK9cmLjUijzDReBCnDg4zPHscHtd5IMSuBupytsPGYBTGe6I48ief2CIr8ROqOTLPoAm7AB6/dkSH6lq12n3pTWiHefbhl7HgDpqFyiQc9SRF4rj+7Br61mnbdZhFsK9emPDOPeLrzdT9adcDIEcUnKLXSM5raDl6GfL6Y/NPlUAIwXR09cZEfTF8cXZXDBu+6+86lbsK1LLGnzYUsH15UXz/lSHogkGB41bMr7nAlwFCpNrwRI1rgdfrmnPSgwHwS0VAicCIMavHXq4DonVVSSPCP54flWpOakuOwY6nAjTZjAoVM4Qn/Jx3QLh2ewG1jYQZbXUM+DKTcXQXYhN6lMGUIWFIYCUqTJ//8NvROlC7gUbb+8m4WtW895QKF5A/SP9SIzO4QsoS97gu2FiRRJcrWoQKhDjSMRn3gZmg8UmNPIk76RW6vTBxrGB7lpTDrTWg4iw5r5vQsWt3fm/8yhNdIPvjUNiY9cBxYzMRGUBluzReF66I9SjhAvJtSOVQ7633m5tlcMU+xylOJADGL9L8cTuv2W0gwduIC/ojGjbX9NtgajZs+rAFJrhD+7tiqX+lyHXu+Bm6rv1IODBChdSj22GYW6KeTneJF5hVJi5uU/08Ac/wlpgMAt6xwXI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] kho: missing Fixes trailers for commits introducing unaligned
  FDT loads
--

commit 37d6328e89c44f0893ebfda84c495dfc2d54e586
Author: Pasha Tatashin <tatashin@kernel.org>

> kho: read 64-bit subtree properties with get_unaligned()
>
> The FDT guarantees only four-byte alignment for property values. The
> preserved-data and blob-size properties each have a 12-byte header
> and an eight-byte value. Their values are 20 bytes apart, so one is
> always misaligned for a u64 load.
>
> A regular kexec with CONFIG_UBSAN_ALIGNMENT=3Dy reports a misaligned
> load in kho_retrieve_subtree(). The same access can fault on machines
> that require naturally aligned loads.
>
> Use get_unaligned() to read both properties and to compare the saved
> address in kho_remove_subtree().
>
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>

[Severity: Low]
This fixes unaligned 64-bit FDT property loads in kho_retrieve_subtree()
and kho_remove_subtree().  Should it include Fixes tags for the commits
that introduced those dereferences?

  Fixes: c609c144b0e8 ("kexec: add KHO parsing support")
  Fixes: 8e068a286aef ("kho: update FDT dynamically for subtree addition/re=
moval")
  Fixes: 85e41392820f ("kho: persist blob size in KHO FDT")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224222938.8112=
48-1-tatashin@kernel.org?part=3D1

