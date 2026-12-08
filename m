Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E4B64606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 02:41:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mhjEjKUQ
Received: by kanga.kvack.org (Postfix)
	id 057316B05BD; Mon,  7 Dec 2026 21:41:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F23EC6B05BE; Mon,  7 Dec 2026 21:41:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E12056B05BF; Mon,  7 Dec 2026 21:41:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id B4C486B05BD
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 21:41:43 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 24855C0B5C
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:41:43 +0000 (UTC)
X-FDA: 85519265286.19.6B07950
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id 57B9540007
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 02:41:41 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mhjEjKUQ;
	spf=pass (imf01.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796697701;
	b=vIrSPUmPnEt71bhoA1QwL2adhP4rO9GF+b+ZeqDXr0+eibZN4onbskRJaykTvUjos7iyLu
	OCsy7ZF0KMId1phxV8ybqK6QcbynmNolaHhrzoTJ2kcbNRTsCpQwccvTJcxI6PYwdqV0HR
	SnxlE/CVcC1mGqU+qL6Pnr1n8w9eXL0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796697701;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=twNfndoPF7NEZyfBQ+5aGZQ4uuaUoX8nTgsb120iMws=;
	b=YOuXRv7d/BeGvDWhT5LoITVWYPqqc6pyWpQHB11KG4U7mhnWFBuMq+cETY7F7J2hD5EaCg
	ZqewpCrdwQFQD1FAMslbLn16v5iZUtAkq7VTQ2djL44nDX42Jfe9QoU3ynS+Q8hNXKZAE5
	o4NT3NbSPVeeVkFk9+hwkKGFfl5/YC4=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mhjEjKUQ;
	spf=pass (imf01.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8182C4066D;
	Tue,  8 Dec 2026 02:41:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 338121F0092B;
	Tue,  8 Dec 2026 02:41:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796697700;
	bh=twNfndoPF7NEZyfBQ+5aGZQ4uuaUoX8nTgsb120iMws=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mhjEjKUQbPQ/ndtCbvA0V7iVuOUOxQYHjYmlkSXz9E2maVUx7QM8ogt5bfvUiN4ua
	 qtdPM5ueI/yqzdZUhGx2jzVcmKieTpFOYwcVe64sT5EZWYKuChIvwHWtjqt5ejIHVE
	 HqXTpOW4sCK21iAhEske3BniNOvnCkAIbjq2jsWzpb1qE/5srZwoZKPK3o5k8unUFm
	 xNnTkoMXMU3uHzQ/uQyS7ucgdX/nlS1B7BQ9mUBEH6hVigYHYl+8dpUWdQEVCZtUM+
	 3TQD60uw9D53IDWPHTIbsi6gJ91B0HlkgJStkUZwz5P2+B/clBVKYHd9Z8q2DiVkoI
	 mnUd/jg5Cd6zQ==
Message-ID: <sashiko-outbox-255652@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] selftests/damon/wss_estimation: handle early
 access_memory exit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Enze Li" <lienze@kylinos.cn>, sj@kernel.org, shuah@kernel.org
Cc: damon@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261208022729.135613-2-lienze@kylinos.cn>
References: <20261208022729.135613-1-lienze@kylinos.cn>
 <20261208022729.135613-2-lienze@kylinos.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 02:41:38 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 57B9540007
X-Rspam-User:
X-Stat-Signature: 9y376ec3xjjomdftkx1adb4rnaspouk3
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796697701-100274
X-HE-Meta: U2FsdGVkX1+7pnB086/hX+n7pbF6aStmNV9NIRnt1nguSVNos9QLc7truu31V7dh518YJaTtUVJ7tvt3o82dhJ6sTbCWi7e0ChT9fM3+21mRuopa011xtInjtN9ADnA543Kr5HebwW9tfsCDrW8VM/0aCFJOvDMM2aH57KonC1S72JLM8HfK2Sn1JHr6Rk7XFZajTtz7XRAXeFrBNlYLtUw8XrnblKmYC0Fq+LmdcfHv7j1G8+QkA5yWSUZKXZzYdEptRqsyHv461U6inhkO7GCsvKiAH/Qv2U2HMQ+ANDbMcQ0gvypJWYskHgct7QgGpdYSOGv2xN5QqwmFmgC6mmhN8dXB3z84G175aloRLUinf629HcLZMh9H7rbOOPn6YRQIZ4l6uehDmL9vw0ooy+b5BzLMxjXxQHeCx4zwjhTfPC7bpMok3Zqn+KUtYVk8JJSUuMlgv4ich1ZPxKfqXgj0JtK0FgRl5+/nBhhl7LpF/gtUiz8/wR29ZpQ2dUtS7KWM0gWiAam5RRLvbCA6g5AUWzWFIKbMoODYfXycXhNSl7gHUaAjWPxEctT6yQ3AFdAir+ajPejTAkvt+4Q3vygUjbB/39777UUMlfnqc7/k8RYPr0ysQMrEl9HxfQ5sZ8a+rs9EIyubJLQncSLIRTGpJTuSBJ8cCCfHgpPc6r4bql5RzTP2h+w7XaPNjrHV8QdvUEwVEic077Gkzjt0mHU17kXiwT1RJW0HxM8r3SoDTmvvMKpjbxDUPhd3cJ8OF/boOD7t3Pb9EPHQE+b46m5QgmNhpNZB5elNvmp+1AikhL2uZ1umPm1yZxXhl9D+j6i8f9OHTOxJRM5TlCfIvs0FcRtwBJMc1NRNagFPnyLjB50HKxWmuoNnrKWGeL/JmX8uVC7MTFyoPAWDkNbo5RoZ187NO/vO9EgkTHoNuPWo7PgIn7cfT18ja3tYdAyleJhvzxmN9Pdb13rsZTZ
 f768QBqn
 ONWdT5myi/bRCxSVQX0dSbJZphXtpaF/hwYjJL7zw46nEThFou+fAGmwf1A+MPZ72bIdHIHwcwHLUjUStBzXtgzhgr070lQ6pUX1084sNXM6XEwCLXp8ASi0ooVbysQ9QZYZ9LGFXCkDS5cAixOh/jXSOi/44Y2l2fJlaODF5Qbcljkv9lEN30F6S+LpbL1qla5myUfLj/kjCFYHLZUkahhD0Xw28g00+HMehiJ0cvDBdDupgyhr/Ruiclv0oi8U2eZIYuYiib9S/ZVCNQiWQIt3n2miKP/GvzUz6/w3hz4jpOFQx0o7sz7OP0UDvqA5vx7cGtMgxy0ZQvF9gZD7s3LZny0YogvXlGUC3bqeZi/S4JX6QJkF4TaeijNeeBhabVJbS0cjxYB0N+eSWhzrko95hSLdk5ZLVeIL0KcyVGtF7aNoTFdkpsHYsV00TnQNdMYZP5dXdSBI0xDYZqGhy/pFTABF8RMdhN9O30cmCezIr9moNKJ38gY85CmvepQVcT+JpbvNUQroJNCvuaO6u3zsF3vL9YSj57iJ31AW0i0//haA0MRV+IvRQpfr10EI6Ez+G+oPebRjCdcYBJo8KjRUYsytuxhAM+92tnRspB9c7CPN55uzJg5THkadQGfzAY6BcW3o3haW8pVsVCiaieLeTc3uPcprJKhdDIp7iAkUK/xHik7ZPIZqup1j0tX3zM2zL06VHPNaURhW5cf1XcyAI2J9qudEHKpUCc8t5CpDiH7QBjAutPlaftnLzZ2GwK1rog1rK1/Az2karJc1VtBlMfXO8kRq0T7LLGBgziYF/qanJ/PMGYKPaM2G/eVDdhJKQ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] selftests/damon: pass_wss_estimation() masks crashes and
  prior fails as skip
- [Low] selftests/damon: pass_wss_estimation() swallows kdamonds.stop()
  failure
- [Low] selftests/damon: 40-snapshot skip check breaks stable backport
  to b5906f5f7359
--

commit 83a8bffc35b013a1dc65ef49f7bb4d78889de981
Author: Enze Li <lienze@kylinos.cn>

> selftests/damon/wss_estimation: handle early access_memory exit
>
> If access_memory exits immediately, wss_collected is empty and the
> percentile check at the end crashes with:
>
>     IndexError: list index out of range
>
> Skip instead of fail when fewer than 40 snapshots were collected.  The
> target might have exited after enough snapshots were already collected.
>
> Fixes: b5906f5f7359 ("selftests/damon: add a test for update_schemes_trie=
d_regions sysfs command")
> Cc: stable@vger.kernel.org
> Signed-off-by: Enze Li <lienze@kylinos.cn>

[Severity: Low]
Will backporting this to stable trees without 57525e596bdb
("selftests/damon/wss_estimation: ensure number of collected wss") cause
passing test runs to skip unconditionally?

In b5906f5f7359 ("selftests/damon: add a test for
update_schemes_tried_regions sysfs command"), access_memory ran for a
fixed 4 seconds without repeat mode and normal passing runs routinely
collected fewer than 40 snapshots.  The 40-snapshot invariant and repeat
mode were introduced later in 57525e596bdb, so this change should either
target 57525e596bdb (or note the dependency for stable) or only guard
the empty-list case.

> diff --git a/tools/testing/selftests/damon/sysfs_update_schemes_tried_reg=
ions_wss_estimation.py b/tools/testing/selftests/damon/sysfs_update_schemes=
_tried_regions_wss_estimation.py
> index 36e7ae5f826d8..ac57028503197 100755
> --- a/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_ws=
s_estimation.py
> +++ b/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_ws=
s_estimation.py
> @@ -39,6 +39,14 @@ def pass_wss_estimation(sz_region):
> =20
>          wss_collected.append(
>                  kdamonds.kdamonds[0].contexts[0].schemes[0].tried_bytes)
> +
> +    if len(wss_collected) < 40:
> +        print('not enough tried_bytes snapshots collected; skipping')
> +        err =3D kdamonds.stop()
> +        if err is not None:
> +            print('kdamond stop failed: %s' % err)
> +        exit(_damon_sysfs.ksft_skip)

[Severity: Medium]
Should an early exit from repeat-mode access_memory fail the test rather
than skip it?

In repeat mode, access_memory loops forever and never exits normally, so
collecting fewer than 40 snapshots only happens on abnormal termination
(such as an out-of-memory kill or a crash) rather than a missing
prerequisite.  Exiting with ksft_skip here also masks earlier failures
in main(): if estimation fails for 10 through 80 MiB and access_memory
dies at 160 MiB, the whole test is reported as skipped instead of
failed.

> +
>      proc.terminate()
>      err =3D kdamonds.stop()
>      if err is not None:

[Severity: Low]
Does the early-exit path swallow a kdamonds.stop() failure by still
exiting with ksft_skip?

Stopping an already-stopped kdamond succeeds in
damon_sysfs_turn_damon_off(), so a non-None error from kdamonds.stop()
indicates a real failure.  Moving the len(wss_collected) < 40 check
below proc.terminate() and the existing kdamonds.stop() check avoids
both hiding stop errors and duplicating the cleanup code.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208022729.1356=
13-1-lienze@kylinos.cn?part=3D1

