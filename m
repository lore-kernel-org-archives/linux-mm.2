Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 94B43606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 08:40:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mz7n944W
Received: by kanga.kvack.org (Postfix)
	id A90B16B05B7; Sat, 12 Dec 2026 03:40:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A3A856B05B8; Sat, 12 Dec 2026 03:40:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 950546B05B9; Sat, 12 Dec 2026 03:40:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 23F376B05B7
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 03:40:19 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 0DD1940C6A
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 08:40:18 +0000 (UTC)
X-FDA: 85534684116.24.2BE8049
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf29.hostedemail.com (Postfix) with ESMTP id 634FA120006
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 08:40:16 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mz7n944W;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797064816;
	b=N337412FMHIHKRx81+AUuEX/WSIBuBZAm2ZsbllOTiARX2wIVVhnefqkkGi9mPcUzR+TVs
	E9tA1rg9AWYfNthTYXhCHV/nuJPMJuh1enp5pdNC9wFZt/XiniYTy5AFkXSGlPlNZMhqUm
	zt43rxL9rzIe2Sul+Meg87iv//yL7CA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797064816;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BXXKnc/gTXFJJEt10QG7iRI6MSD0AlkxMSF4M/evEOY=;
	b=iHAoRFVst1z57SvrJlpvunPmHNTtynrnns8R5OzFWZEXU1LqN+hkLQh/RtSeHTCPhmk04p
	qMu7BgbAgtOXRkZcmzXUso3SmM2yD2HGQOiKLLCNKpkxCaKUGCrov5qXTNnDsvSQWGNuFp
	8u4YwHL8WPUCKo4guqsZCLmJWSAlg/k=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mz7n944W;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F24D0612FB;
	Sat, 12 Dec 2026 08:40:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DA201F01562;
	Sat, 12 Dec 2026 08:40:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797064814;
	bh=BXXKnc/gTXFJJEt10QG7iRI6MSD0AlkxMSF4M/evEOY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mz7n944WH5vXrxHwtvCr9hBkq9qHLDUWl+C1A5+kDRT1bzOctt8YAJ0S+C+U4A4J8
	 PFBHqJ5FFtSlIYF+5zKw9kAKGaW8IHZ10b+3iaovFRV3EcceZHNJOPtaR0aNvqgiCy
	 Pv8+jVjKo3d2kKig4An9HH93hdZrO69kF9iicFZhHz9ePCJGhmOJvcgGi+wTl0SJIe
	 3ZiH5YGxo53spXFBBKgSjzh9zMgGqrHXwR0o0fw8L2QACTp1hEjUtalLlDhW5YNfU+
	 p0WUwQC4vq/MOQELbq9FBSoeg3a06CJKqVPq945PLp8Zpwp7tW36n9B30IF+e+j+9g
	 yNq11Ve7qd6mA==
Message-ID: <sashiko-outbox-265232@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] selftests/damon: support 32-bit systems for access
 pattern age
Reply-To: sashiko-reviews@lists.linux.dev
To: "Enze Li" <lienze@kylinos.cn>, sj@kernel.org, shuah@kernel.org
Cc: damon@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261212083126.596414-3-lienze@kylinos.cn>
References: <20261212083126.596414-1-lienze@kylinos.cn>
 <20261212083126.596414-3-lienze@kylinos.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 08:40:13 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 634FA120006
X-Stat-Signature: 8pkfzyj696px3f7nmp68qgyz3em4greg
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797064816-870748
X-HE-Meta: U2FsdGVkX1/SNiso2nnUO/HdIs9lCMJUFl1JLK9lBGsfkhAvlmM3iUvm4PVtk1nAO02e47R4BcnwqMvvSkZovVTh2LlxXfidYPcp3dk7zKC+M39t8Ba09zN4Yd7ToEjURjc+Bj+zESVzYB+CDbanhc79N0NFhLuupmQPnmPT2ClrDS+l6b5Gk+aToVWN8WnQLs+iZm3rgR56Ve3BFWcSIecbkG6FY9AcRrwJkZexTtuydTlK5jA+vdxu0EU1oroh5DfIkoGwfdgLogFcItLcHQoI1BgWh1rMcs1d860930kEPM4JfQfmbf9/sbbhjsQXv3nn9Ls3ZUuvGwtfqagjF4MZv/xu/jmx9C2PG37Kip/7yZSpJWoyJ1bPvyq4Jzuj+No2G3DqomMydiBPmYcv1V9/iL38iNJEQsM2y0HwcKvm/W9CfRdtmwgHnwzsvLR2bI6y28Q4YZl+MUiU3n2lj7KmITaOoj8VUelV4EiXsyvylY/tFnWF7gwcg3R4YI+x/Hh9qhs/WKHRUB8FbzYpAHjOSXAUoRtNxBmOviimBJT7ebCQ47cXBTWJsYyHOI5TsISFCKNBr8Ggh85smcp1PSOTKKqk6zyQqyCqUeBHG9fFrVoIFWraZAWo9wxyV2+igikxxgBvEgGm6vf5yLmpUM4YqbazbmrzSrHu0iZR4DolRQF6ZVbNFJHrO3N5BxqUFnGB1dQsXj6Ik8Hht75c0KbATqvOQzqOoWz3YOY0rII40o8kg9WE+5TNe6mI5Hgm8AFv0yIvhN4DbhfmL+X3yak5oMlCiQHTwU70/jxa8Ia/Fc/e5ECWw8VBse381ELLBsXqVPygxd+BIglq8XaDTdiwIGNObfSy2Uf5U2XH6F94KfC/Eu/m0HTGtwVZAQlp0JyG0bbwYeOURQAi+v19YwufGI7ienqqFoVRiSsSjYf30IFdEGHrQGCwJDcq8xdN7R01kZLmb2V97+3AC7O
 LMkcdbTB
 G9nR8joDaJT4NNMcDQV9FIlIkZ9u/Li4PuTLyeeZrMEcSdCuxKe1ZDoWh9OVN3Sv8+4BXgQbBwyvhsV+XH9UNWA/M1yBmEHnG3qx9sZkiX915JULBE7rYNjJ3Vorr9SEblt7L7IJy3wtrQcJeiSxnV2usXAA5A6FBPKmsQojKtWbzl6C4l0FyBFgzy0GjsuzrNDICch6AhPS+8b01Uf3UN+7cHqXJZODFVKffVoOEWpwYgQqtimlaCtIX1Md9TP+sE7JsD7a1boW/CLuEOihidtcCNnxS7tX0st00rJBc2uhlZ4bzYxuV7zACQYyMZXsNxE0lVMbKbaEN5TCvKE8EWCRcQzMfNJ+BQrOxXdTvM/W7W3anct6Trsc0p68AgGf5Y2xIn7KgjGSzLaTYWVkLUQYiKiURjKulH5pi9uT5BRqPJsiI5kflZvXW1LJKeMTDg0+8dOrjp8sYjbCLnflhL1E8lFGWT0Zkv6isF6vh8VVkaC+PFgof8oiR/TccUMzaczFEckymUHKc5aKdSrzcwBjSOmEa6XK7xT1cKS/J4upOj3W7vSXOLIYrMolUaO23p7560+G4lSXSNGvJ8+PF/rWrcqBqo91hWLOKUKo6XmtdI7EWLO62XdnJ0Xn9Irtu13la1W3ijWQdycxv8TCdjg0Td7S2OXsVKW/b+yN5dnyEMOV5R0SezW26E+pi0C4c4kbOx2UdJuX+BZ463UphIuMcWaZ8BpyjlcnpTPXs27j7rzo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] selftests/damon: missing Fixes trailers for 32-bit age maximum
  fix
- [Low] selftests/damon: age max uses native_bit_width instead of 2**32
  - 1
--

commit b5a338ff2c17acd4d85b71b4c1f1bc250760ffff
Author: Enze Li <lienze@kylinos.cn>

> selftests/damon: support 32-bit systems for access pattern age
>
> sysfs_update_schemes_tried_regions_wss_estimation.py, damos_quota.py
> and damos_apply_interval.py set the age maximum to 2**64 - 1, which hits
> the same -ERANGE from kstrtoul() on 32-bit systems.
>
> Use _damon_sysfs.native_bit_width for the age maximum, as done for the
> size maximum.
>
> Signed-off-by: Enze Li <lienze@kylinos.cn>

[Severity: Low]
This fixes a 32-bit test failure in three existing selftests.  Should
this include Fixes trailers for the introducing commits?

  Fixes: b5906f5f7359 ("selftests/damon: add a test for update_schemes_trie=
d_regions sysfs command")
  Fixes: 51f58c9da14b ("selftests/damon: add a test for DAMOS quota")
  Fixes: ce7a2834659f ("selftests/damon: add a test for DAMOS apply interva=
ls")

> diff --git a/tools/testing/selftests/damon/damos_apply_interval.py b/tool=
s/testing/selftests/damon/damos_apply_interval.py
> index 0ad110be0fb94..b8f0c065abb2e 100755
> --- a/tools/testing/selftests/damon/damos_apply_interval.py
> +++ b/tools/testing/selftests/damon/damos_apply_interval.py
> @@ -23,14 +23,16 @@ def main():
>                      _damon_sysfs.Damos(
>                          access_pattern=3D_damon_sysfs.DamosAccessPattern(
>                              # >=3D 25% access rate, >=3D 200ms age
> -                            nr_accesses=3D[5, 20], age=3D[2, 2**64 - 1]),
> +                            nr_accesses=3D[5, 20],
> +                            age=3D[2, 2**_damon_sysfs.native_bit_width -=
 1]),
>                          # aggregation interval (100 ms) is used
>                          apply_interval_us=3D0),
>                      # use 10ms apply interval
>                      _damon_sysfs.Damos(
>                          access_pattern=3D_damon_sysfs.DamosAccessPattern(
>                              # >=3D 25% access rate, >=3D 200ms age
> -                            nr_accesses=3D[5, 20], age=3D[2, 2**64 - 1]),
> +                            nr_accesses=3D[5, 20],
> +                            age=3D[2, 2**_damon_sysfs.native_bit_width -=
 1]),
>                          # explicitly set 10 ms apply interval
>                          apply_interval_us=3D10 * 1000)
>                      ] # schemes

[Severity: Low]
Should these age maximums use 2**32 - 1 instead of
2**_damon_sysfs.native_bit_width - 1 (here and in damos_quota.py and
sysfs_update_schemes_tried_regions_wss_estimation.py)?

Unlike max_sz_region (unsigned long), struct damos_access_pattern defines
max_age_region as unsigned int, and _damon_sysfs.DamosAccessPattern
already defaults age to [0, 2**32 - 1] since commit 80d4e381075f
("selftests/damon/_damon_sysfs: use 2**32 - 1 as max nr_accesses and
age").

Writing 2**64 - 1 on 64-bit systems currently works only because sysfs
parses age with kstrtoul() and damon_sysfs_mk_scheme() silently narrows it
to unsigned int, so using 2**32 - 1 avoids relying on that truncation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212083126.5964=
14-1-lienze@kylinos.cn?part=3D2

