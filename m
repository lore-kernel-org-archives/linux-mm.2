Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ACE45606A333
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 03:53:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UcitjWlg
Received: by kanga.kvack.org (Postfix)
	id 0BCBC6B05BE; Fri,  4 Dec 2026 22:53:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 094466B05BF; Fri,  4 Dec 2026 22:53:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EA0F26B05C0; Fri,  4 Dec 2026 22:53:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id BEB986B05BE
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:53:08 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 3843B405C3
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:53:08 +0000 (UTC)
X-FDA: 85508558856.08.5AD8361
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id 93D7B140007
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:53:06 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=fail ("headers rsa verify failed") header.d=kernel.org header.s=k20260515 header.b=UcitjWlg;
	spf=pass (imf23.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796442786;
	b=B4Bg6D5QCwkkmzKp25dsLSMdu2KbwOTAiKxCrYdg2oSneym6TBAHFZwJqr0R3fTHget+aX
	YK/QeZlDzFy/sGs8DuNP0pLhm8M6rHrYUvWoYUc6Zc3IKL32A811oSuAWsRtXAT4kqI4fG
	TyHafzxKoLUYLzozu4ZwtFO10vZYyvY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796442786;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lAH189zvweuQFybAfrqLHL+FxPL3WvHbqYrp9/delAU=;
	b=LwNqVA8wi3Z/3/Rk0nFGME1d/34/0WnuIfkGvGZSjX485J470MN+gWq68Gsy+AkOvE74Iz
	2QhECFGMoe3q9POPIO0Hq81f3KDEHeLniFe3ngReoOyyEvf6wZSH+2n3OA+e+mVqoiIn2r
	a/RmOqfSEg9dGFUPpLP3qwAHaPAJmEo=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=fail ("headers rsa verify failed") header.d=kernel.org header.s=k20260515 header.b=UcitjWlg;
	spf=pass (imf23.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BD11445F31;
	Sat,  5 Dec 2026 03:53:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E49C1F00936;
	Sat,  5 Dec 2026 03:52:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796442785;
	bh=lAH189zvweuQFybAfrqLHL+FxPL3WvHbqYrp9/delAU=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=UcitjWlgDTpSBeIOitb095u2vu+KcMtAwYEtpRrDgdMLEKdb8GqgG1gTA1/pbzKKH
	 VKF/Qp6xQgzjA7ga9sAGLcz2t2wvpUvn8sQsFIGPw3inEZJxC1sqyM4kpIAWRX9ycd
	 o6vaEDBY2C6cUi2+rZIAnr4jmbnJ7IL0rcNnpU90HLnhg5DeFaVkK09uwDHQRIvS1s
	 7wEJr0/prYpHVUO+9RB2trEfMXnjYKcYTBHQvos4xF8R/7MslFn7xnGz5fV7fvvIZF
	 EFm0i7D/S21o6e+68/fZl4468gluy7g2YqgEQwEvpeekmIrlMrWXE+AhNzCP3AJWkK
	 2lOgZ+ZmfqTMw==
Content-Type: multipart/mixed; boundary="===============1338737120893096628=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <a679d457866ff79e81c4e12b19c7994d98604fef846acef678ffee3c2e6fa0ca@mail.kernel.org>
In-Reply-To: <20261205032633.1702772-27-jarkko@kernel.org>
References: <20261205032633.1702772-27-jarkko@kernel.org>
Subject: Re: [RFC PATCH v10 26/28] ioctl: Register the runfd ioctl range
From: bot+bpf-ci@kernel.org
To: jarkko@kernel.org,fsdevel@vger.kernel.org
Cc: jarkko@kernel.org, bpf@vger.kernel.org,
	containers@lists.linux.dev, linux-api@vger.kernel.org,
	linux-arch@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org, linux-security-module@vger.kernel.org,
	aleksa@amutable.com, alex@amutable.com, viro@zeniv.linux.org.uk,
	ast@kernel.org, akpm@linux-foundation.org, andrii@kernel.org,
	luto@amacapital.net, arnd@arndb.de, baolin.wang@linux.alibaba.com,
	bsegall@google.com, brauner@kernel.org, daniel@iogearbox.net,
	david@kernel.org, dhowells@redhat.com, dwmw2@infradead.org,
	dave@stgolabs.net, dietmar.eggemann@arm.com, eddyz87@gmail.com,
	emil@etsalapatis.com, ebiggers@kernel.org,
	georgia.garcia@canonical.com, giuseppe@scrivano.org,
	gnoack@google.com, hughd@google.com, ihor.solodrai@linux.dev,
	mingo@redhat.com, jmorris@namei.org, jack@suse.cz, jgg@nvidia.com,
	jlayton@kernel.org, jolsa@kernel.org, john.johansen@canonical.com,
	corbet@lwn.net, josef@toxicpand.kvack.org, a.com@kvack.org,
	juri.lelli@redhat.com, kees@kernel.org, kprateek.nayak@amd.com,
	kpsingh@kernel.org, memxor@gmail.com, lennart@poettering.net,
	liam@infradead.org, manfred@colorfullife.com, martin.lau@linux.dev,
	matt@bobrowski.net, mgorman@suse.de, mhocko@suse.com,
	mic@digikod.net, rppt@kernel.org, neal@gompa.dev, oleg@redhat.com,
	paul@paul-moore.com, ptikhomirov@virtuozzo.com, peterz@infradead.org,
	rdunlap@infradead.org, serge@hallyn.com, sergeh@kernel.org,
	skhan@linuxfoundation.org, song@kernel.org,
	stephen.smalley.work@gmail.com, rostedt@goodmis.org,
	vschneid@redhat.com, vincent.guittot@linaro.org,
	yonghong.song@linux.dev, zygmunt.krynicki@canonical.com,
	ast@kernel.org, andrii@kernel.org, daniel@iogearbox.net,
	martin.lau@kernel.org, eddyz87@gmail.com, yonghong.song@linux.dev,
	mason@kernel.org, ihor.solodrai@linux.dev
Date: Sat,  5 Dec 2026 03:52:59 +0000 (UTC)
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 93D7B140007
X-Rspam-User:
X-Stat-Signature: 4riy6gbwssk1bua5df1gq49n7a3peago
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796442786-938588
X-HE-Meta: U2FsdGVkX1+6s/NlSJygKJV3YIT8XCUDUR36g8PVC2Yvz4SEwcL9wLZ9/IyivL11MZpBzpuYzeu08ONeM/b9TbZsWRffYnLkL6Kkb4Y+peNcSCTXB922h6zuCDs2yTGTrl5U0U42kKtgYQvbAv9FiuFw3NiUgvf58N9tEIne0wIEfQNxkidZlvgCbATrAWiaqBAkSG+nmJll2Ma/2VRu1LYUhLLoV63srHy+r4SHjmPZrGOuREXtf+76H1F/QRWuwhbYOQtfCjvD/ZKYnDd7yvKHM+VizoLYpawcb6DEsX6vb87iQs6pErcLjRvbjRCUUUGPK9baDAI5OY5YPyN9wOQ0N2VOHUNLIhH1BFGUhHVFM2n8LKjlmUr7555SV26VgJLrVlucJ3PYoRcwSMPWRI4TLF3+VIUjrtQ4Oi7IH8h4D0ALcXbH6Rv4H1XDNke0EZuqtH5niaLtxPIVBs/WsqJy7MmjxuTV2QYc5pphSEkNCRYdYh/WOSWtYC9qBo2Xd1udmyxUqEA4R4rU3Hm5L77W3kzPRwNldidU9ZwmUPOja9jte3LQSCSO24zwc6PfBHH2sPFemfcfc71xZOyegxwqlS5PSNXwlHg+iafFXAwbsxpUbn+S23FgxdeddEt2AAAfG2DzI94fGx1ktxHNyHbI8wDl2M0gPMfCieO/XXM62mAPzkIgIxBjqOp+yn6768nX6i9YJtmYWGVSjJKlDgCJQ25y0eqahzgp2xs8D4gMg20FTDrIK0x9rXAiL7qlwp5ek3i+zBX5Zr6VwOgFtgocbnsgv55fy+4pSIrCfs3qXac4lxweqJsn+q/0GB8paTAcJFymDAW7kiBQ5AV6bu4igwbGHCHA4RP7SNwMpF+iAlU5RXpZ4gqG0d6BXa37jUA9PO7wsHIiK2gI8ISMXaOcY5VnxrLHHtK7anKumrLAziGe/8Fy4Y7QsWI8m1Fj1uiMnYS3kq8rTrIn1df
 cy57eqTh
 kGe0YABdP+AHYh7HL6t4Y6Okn5qwwa4KmgN1aykDEbXXAeYhIac6Dy4T+O7i8/VuxRCoAxfj2bK9JNsUI4+6KJPSJt57W+WF3Ov7KtUfR10HkVNzdk5N5rOwwh5aMwLHnZhwnbmxqYyBpHBR1ILPcp0gwDq9N5ZyhK0zUTGtaXJ4BD7BpSNAun327Q6XBYDjMBd1HpdvoyzPomTSWvugwdDHnMBtiTa278W0mkyIfGhBgZcAFKBiZCSXXupASXf2gfFGPnFoNk/TgsAEvc8Sk5wOsBgx9Nigs8bsXhLekWcBmUyfDgio81MFeidYpAadibQGF+mDp78AWHa04nepybGc/eb5RvxGWPhFXr26BHJDab7D5tigPaZGbyCZaHWQnC0o7IgkQoEO9e6qibokaWBfVIkvn92r/fwSYIIsS/dTDlbd94krnyHd+xozxNE4hKMVKKaRJH4CiJo6PdEcTOi14JctKAIjDPdo8momlB12789n4zH9IoQzj+i0JMWA3TlyP5w0arOuBGa+Vjf/pVTphPtlUjOhowvAEfWCV72Q/qMU4UWS82pbB07ENZEQrHsZpQP3aGBRp0BwYxOfyHfpB0zEEfJSu7zgO6juhpWaV63QQ/zVywyvs3ZA+x6h9vNrdRBOchSrxT0LC1G4ZG2/W2kgdCUaVj2Ufkaemawsq+Wx34/6zdiQcRL2/e1rb6zJm9NZ0cGNAyAwUmNFUJcxZQfAbkUT/WrTlu+/PhzRDJS2h1uHtO+m4q6/ft3JjzSV1tD3hJl1cNsY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1338737120893096628==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> ioctl: Register the runfd ioctl range

TL;DR:
- Possible misaligned ioctl-number.rst row may trigger a Sphinx docs build
  warning or error
- Commit message ioctl names don't match the header (RUNFS_GET_NFSD vs
  RUNFD_GET_NSFD)

>     ioctl: Register the runfd ioctl range
>
>     Reserve ioctl magic 0xB9, sequence numbers 0x00 through 0x0F, for
>     RUNFS_GET_NFSD and RUNFS_SHARE_NFSD.
>
>     Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>

This isn't a bug, but the ioctl names look wrong here.
include/uapi/linux/runfd.h defines RUNFD_GET_NSFD and RUNFD_SHARE_NSFD, not
RUNFS_GET_NFSD and RUNFS_SHARE_NFSD.  Could the commit message use the
names from the header?

> diff --git a/Documentation/userspace-api/ioctl/ioctl-number.rst b/Documentation/userspace-api/ioctl/ioctl-number.rst
> --- a/Documentation/userspace-api/ioctl/ioctl-number.rst
> +++ b/Documentation/userspace-api/ioctl/ioctl-number.rst

[ ... ]

> @@ -385,6 +385,7 @@ Code  Seq#    Include File                                             Comments
>  0xB8  01-02  uapi/misc/mrvl_cn10k_dpi.h                                Marvell CN10K DPI driver
>  0xB8  all    uapi/linux/mshv.h                                         Microsoft Hyper-V /dev/mshv driver
>                                                                         <mailto:linux-hyperv@vger.kernel.org>
> +0xB9  00-0F  uapi/linux/runfd.h                                       runfd uAPI

Is the Comments column aligned here?  "runfd uAPI" starts one column to the
left of the Comments text in the neighbouring rows, which puts it in the
blank margin between the columns of this simple table.

docutils can report "Text in column margin" for such a row, which would
turn into a warning or error in the Sphinx documentation build.

Could one space be added before "runfd uAPI" so it lines up with the
other rows?

>  0xBA  00-0F  uapi/linux/liveupdate.h                                   Pasha Tatashin
>                                                                         <mailto:pasha.tatashin@soleen.com>


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47474652355
--===============1338737120893096628==--

