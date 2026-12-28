Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 38E51606A31F
	for <linux-mm@archiver.kernel.org>; Mon, 28 Dec 2026 12:25:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aPYzgpuF
Received: by kanga.kvack.org (Postfix)
	id 1B60F6B05B4; Mon, 28 Dec 2026 07:25:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 164B66B05B5; Mon, 28 Dec 2026 07:25:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 07B356B05B6; Mon, 28 Dec 2026 07:25:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 961B96B05B4
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 07:25:35 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 92297160600
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 12:25:33 +0000 (UTC)
X-FDA: 85593312546.21.245BCD7
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id E4DCB18000E
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 12:25:31 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aPYzgpuF;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798460732;
	b=R/3CYwX+KRyZjWbh8XMSOdixWZOg2/L6p5Yr6F8fhELuh1GSXq47fuh5vFMcmMIEHoFkwE
	rKjDRt3uE8f/FzfWpuYRYEVk6+ilgUhTbfW8LE3uOzKzekTgMuck0hNC02GjGuamaSvM/8
	Ry9jkULvJzGpRzOOrq6NlCgsUTXU7nM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798460732;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TlulIEDzziglHp0boehJy0g7PbRrjhBBZi+XSdGz8Lo=;
	b=cSHHWm6y5jqZwj4n2QOeKZywGzLDGnrwdZ8Ewox7yoaUkYsBFRGn287VM2K4HBunIkryrC
	7iN38hvhl56LxtqqZQMoDfvvwu1fu0kt9X1l2h1YuZz2opYC2eV5nFU7i9L/nKryDKBXH5
	FobZBulNvy931OaGBd6OfM/elYECtog=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aPYzgpuF;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CFD3F43D22;
	Mon, 28 Dec 2026 12:25:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C7921F000DA;
	Mon, 28 Dec 2026 12:25:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798460730;
	bh=TlulIEDzziglHp0boehJy0g7PbRrjhBBZi+XSdGz8Lo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aPYzgpuFTk97rmS6L+dV+Z+VYH8eBV5dRQngQlw/BUmVGTGJdmZFhB9GfCA+oHzlJ
	 zBK4zxxtT6UnXPI2nqYr9H0JieRlhjIBL7Vj6eFtudQEDxd1GMMLtxEWYcFyBfbkuW
	 MOCbo+c4XyuHznm8EinhEdp47SPfn09WYoF3E+bavVcpnmWQk1wtT7t1Qe72KvbZ62
	 K0QGeNxO8cSREIjDZ5bef/SWER8TykTxaht97QcqmfQsZKJQi3wTWwu/v8fZnAWNgL
	 oJYS1OKvnp6kCW7Yj7d5JKn0agC1WR+paaReExIRPZXVuyeil1/3jW0ieY7zUxWSlM
	 JaKUPu7nNuw8w==
Message-ID: <sashiko-outbox-290369@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] selftests/exec: report binfmt_script failures via
 exit status
Reply-To: sashiko-reviews@lists.linux.dev
To: "Suchen Zhang" <suz62063@gmail.com>, "Kees Cook" <kees@kernel.org>
Cc: "Shuah Khan" <shuah@kernel.org>, linux-mm@kvack.org
In-Reply-To: <20261227-binfmt-script-v3-1-2e07f5234586@gmail.com>
References: <20261227-binfmt-script-v3-1-2e07f5234586@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 12:25:30 +0000
X-Stat-Signature: un6x1ni3qcw3txwnmocod9hf6ccocd9d
X-Rspam-User:
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: E4DCB18000E
X-Rspamd-Server: rspam01
X-HE-Tag: 1798460731-897168
X-HE-Meta: U2FsdGVkX1/gyQVVP+N/lYwt4UHnTQWYdzu9TY5EFnMDQdhN+aeWNjsTslZA5r88u6hHA0gz+gQN2T6MNGxyBimoLV1LLk8o+X9g/2RnPPx1nCiPd47UrT/RwW2WG6QrIQf4RKYtwN2oTvvGg3G4PhNk1EwaO7+o3sXBbSyluA9fkot+ai7eDv5ohflFUCPxky19y0X5elY4Pb3BIjNsLv6yIAqKeBOHYxfyDHJWV/Xyw86ImdNRN6wgClUbQOaYRgE96Ol7daYHkTp2m3jKoHGC5Em7Zgw8m4wME1sJZsY0adLfsQm3nnlORW6aC1WTBk++q065ZsZsZB0pV9tgfhkE+1k1szPMC1YwYFXSWfkbeGVciz3sfJ4kj6NcMzHfSgRSKQrhLMZ93GLFptRuHHwPmn205KnPggUtrGLcVJARfhnTVXb4OPI82C88P7AlLvFW6iEl71tQ7VkVb3eaq0jaYbqe7eC34XVyqyPOa2k7lZ99pxYJtv2ZbM+0V3JQWNuWwnDkSBlK2otXZgZ93MXqCeBJf4o2Du/hYf/V1MFyu9W8XaTiagbVSw/FuOrU0C+Vj0aiu6bngV8vA/Gn5QwDNM67w2+2nJyokekKFUd0XH9qLYoTjzGGI963c2pUw0GCtVbSLACZ/79A/dkiVskqtlDqKypovrcvYj/U10omUmcxF6WFHVMu+HZlagyTj/GOsW01Q6fZqIpXw2DRUo8twh2mucEep9Ovuk5HEMoX/7wxb75ZV8HV1l44Wimoj8DY8WJLorq6Zz+jqsxFmtcfH8NJB8QRmkPMXdkwxOWdRDnOr/i64bPmBMApnfCjjsk+r+Dj6BvSHNL6kmYP/TaoU3+9IkQT+cvid/5L23UmcgyfBxzpSlHmvWOnguBwq5M3hMujpZUx9m0aR8rk7ZbFCTFkibDp8Hdy2YCOcclwA8JLUm0J1vxgGtkGAe6YzU0CvQ77ZRmba/8C1iN
 xX7qjxAz
 kiuo0Gma0MZo8JOIcInLEqlgy/pucCTMFTzxHwzWxm2nMx9BYCfKCLGiObteJRQDZZ8Kw7FBUBAcXXDhOpmmRL0H/AwEwLNhXZBn+M4OMAi0ETyAAhiQo8bEYlsckGSRqAEMtLEa0+i47WsNwHsV//16mbKjy5ot+XO0GL48GN4p5y9mcKsrtc7k1yiwtr3IxKDqGNcZ92laNcU5DXHtj8THJ2Uif0XLA1R+Zzod+20Qa7PCxLV11yw/OuEjbn4xHZuOfJ9QIqnXpmXS3tUvVk9xHXgc8m4SpUc9dEslO8zfE5x8Q+P9eTyDeWK9w4bxEX+gyWZFiDHmUCCHS/tPgJi7x59T+w2XqiJ0Ycm0EEVfkeSJhtmlFofZOzoreZH5Ijo1hxt08uxwAoOYtStlbZfkbauXVqC2wGVurkBDFDqFIbHZ8qX0QE+sAxM7S6Lg74VlxL62Bw1TqlCjtI7MxXwKXBKzm+Nnht+W33OUUnc5J7SMW3pt94PN9OCv4EVNYYA164R/bCrorzH26sVhavGJdB3Yc6+kwcoLnvnIzMyuHXkljw7rqjTX6uJGlHauKdvp2/MGO2JjfzIymSp9gBPpMTICN2NGfYhjQZkoaNvwhIk6XDE+V3ArodqU1geVVEv1kPdxDB+a2nuFhLgub/WLhQevNFKRuR3+f7c/9aiEuDDTVtY6X9aMOm/3RF8wRVawKi/MdcZxtzFtVtKQFzWsuqa7B8InuBHtQKLVaJPd6vbHcRHDIc/ANc/OIUR1ROJb1D2nZEc6ccWpyKkYBnFkILsJwcyPqCcCxBRq+bfQEtufkRy1+vbe3i7fzp8MjXir/
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/exec: missing Fixes tag for b081320f0693 always-zero
  exit bug
--

commit 1cab60ec2b920803049b34ffb88b50511f33cc35
Author: Suchen Zhang <suz62063@gmail.com>

> selftests/exec: report binfmt_script failures via exit status
>
> binfmt_script.py prints a TAP plan, per-case results and a "# Totals"
> line, but it always exits with status 0. The kselftest runner decides
> pass or fail from the exit status, so a failing case is reported as
> "ok" for the whole binfmt_script.py test.
>
> The failure counter is also assigned rather than incremented, so the
> "# Totals" line reports at most one failure no matter how many cases
> fail.
>
> Increment fail_num on every failing case and exit with status 1 when
> any case failed.
>
> Fixes: 99f5819bee67 ("selftests/exec: binfmt_script: Add the overall resu=
lt line according to TAP")
> Signed-off-by: Suchen Zhang <suz62063@gmail.com>

[Severity: Low]
99f5819bee67 ("selftests/exec: binfmt_script: Add the overall result line
according to TAP") introduced the fail_num assignment bug, but the
always-zero exit status has been present since b081320f0693
("selftests/exec: Add binfmt_script regression test") added the test.

Without a Fixes tag for that commit, stable tooling will miss older trees
that carry the exit status bug.  Should this also include:

  Fixes: b081320f0693 ("selftests/exec: Add binfmt_script regression test")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-binfmt-scr=
ipt-v3-1-2e07f5234586@gmail.com?part=3D1

