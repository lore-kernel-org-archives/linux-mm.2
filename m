Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4AE44606A324
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 09:12:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OrWKFbJf
Received: by kanga.kvack.org (Postfix)
	id 51EB66B00EF; Tue, 15 Dec 2026 04:12:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4D07A6B05B4; Tue, 15 Dec 2026 04:12:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3BEFF6B05B5; Tue, 15 Dec 2026 04:12:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 0A2CC6B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 04:12:06 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 76B8240F0B
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 09:12:05 +0000 (UTC)
X-FDA: 85545650610.13.D4F87FD
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id BA70D120012
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 09:12:03 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OrWKFbJf;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797325923;
	b=YzH7UhbyaeM0OMLxThc0OSxWTLaUK7a/1v7CGcLN9vO4/EPGsY5GHdMZ7oAPE+Q6dDvQdh
	3arT1IIEwS95y6NA0tgCCbht8uGjVOBP72vQM73c3kaoSQdZiXMsMsDZU/EYvl+2lXULwp
	mQWRW1nAJR71REp5sfuPb3djVKcML2U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797325923;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Q6zDXdq66bVSPaffDBlMFbnP3OmOm7KyyoXRGRTmxqs=;
	b=H02ij6FHuRWFHF9Bx9HS94uPxicyB5c/Q13JzJDqgExQFoHlKrTSQVwfT1z0X2MsIPMc2k
	61G51iDu4zF7s7o8rVto/eC/OrMFhR8vjGstZ7eTiZASRgIb9CUNjXnY8YIC26KFdshjae
	JhYzPD3GCkWJ9OopXoEY8JMmKGgiBKQ=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OrWKFbJf;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E703441879;
	Tue, 15 Dec 2026 09:12:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99B441F00936;
	Tue, 15 Dec 2026 09:12:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797325922;
	bh=Q6zDXdq66bVSPaffDBlMFbnP3OmOm7KyyoXRGRTmxqs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OrWKFbJfO6VMAdwg1hQv0Um2Rb3dg0S8S9f3N+KiboEWIO4lDfbg1mPwcWaJE27M0
	 H0b+E71h2UwcUKEVikR7k6OwZdjumOrI9W5FX7nVgsimpKVHyCd1Bc77ywBlSDUWVD
	 QxhwMKt4v8EESmgvm8tLE75vS4I/bzjEn/s5Wl3HryHvUdLNuEz48Lru2LWueqr17B
	 cGhYoCqEJlYJMiULBv+UwSp9yr5iBtCQZ7RFzzN9v0BEIlFdyle9IMqfC/UcWJ3pAB
	 9ZUa2HRtsgD7GjvdYIAsYQl6fk5/AlAPucoKSwQp7Lt1YJfhc3/ogxZiwLcGRgiSvk
	 JGm/AeIEyxHoA==
Message-ID: <sashiko-outbox-270278@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] selftests/damon: skip drgn-dependent tests when drgn is
 missing
Reply-To: sashiko-reviews@lists.linux.dev
To: "Enze Li" <lienze@kylinos.cn>, sj@kernel.org, shuah@kernel.org
Cc: damon@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261215090246.686895-1-lienze@kylinos.cn>
References: <20261215090246.686895-1-lienze@kylinos.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 09:12:02 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: BA70D120012
X-Rspam-User:
X-Stat-Signature: ozkekgbbetohk6ir8yj47kyzkqoq6cq7
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797325923-251585
X-HE-Meta: U2FsdGVkX1/trmHlazfTBhVuB3v+syAIWRwPEZ3PMWvg+w2j2M/krq/HZgUtv5pKGkcjdZl95r8fmhd/DCSv0RqnE+u9fnuhsqFNeNJb5fXY1dvTVezNiL/xhFw+JJD/D58BPYj6ZSckbUrIxluSJ8beD5ZhKj/Aoy/GkcVV9dOHqy8SjgytJiPa42ZFrYAKT4r0eqFrY3kq2oaqGS/TzGIWpcIUPi8QCVulXRZJN/lPQlR7RTvrmRygofDdi0o84Cn4ZJRpPs1yp0qBSr+eV7wviEHnw0rxk1ssXTfGKJvq85vHUmXplb+JMJtKzXm6umZz3opRhwgJbS1RZa7qdGbULikSFzfroao+HEb78c12lFKrSL1t788bsPutStFXZbR5OCsP3D9jtBedipxSgScaRsUKydYN85ZjEbysH7E5LHj5dV1OI5xU9uQHg2dczbbdk5ZMoHJ6N3Jd64qlc/lMe3WvFxsYoTocQaPTkyUHC3y4WmXlYoYCxqOFUlCpN8G744cqs9AsC9wrhw4fW7W8B9+6h8w47VMNhxVFiK636b3Bq5MdFLpVC2JpJKXvgznMz1/qa7kdQmDToIxjloPX+dQUGcYuY8xfbpwOJiInTBPdjB4sR6seLWFKWXfFvY0BK0n8VqDkSplK5E+mx5lAaW6DCtczLIGMX9sNJ4gacMt8U2Mk0NWWqymFtpvQBrBSb1fOu21afQAT2KkMG0DCgxO4MPfzvqeVymd0BexvhIHYZLSWkqLCsCF1ZfqyJuZrkEOJ/Of8jHBHkJEPDjA0KDqJTbjxiGYUz+A+VsLYQz+EohzDtz6ilOOwfjBUgYFTV2GLiXHn/P0mpKd7mbxgCSsJDXVC0caOh4/IwwFwXEkliwAIMMm58HvURXeytdUCURZjKPpmkfKSGe9mgW1JKFUI8CRBiMHW5pp4KbBakLxEP6V8R5iVuUWTZPdljWGqlJ/W5RJVbcVKfKQ
 mrEVuquY
 e/1qUPIxVM2WGhQu10tWuMXYLWzP1Hf0CCTvI/DmJ579LXGpL5zWdzH22XODmmxk8lOTN3aHQPItZUyz6+ETg0ZO2nx+hNb/9WQ4d8HPVcQwGC9mgYRKDRmD5D7g8UHkBWgGKVj5tLSHi5OjVDcJkHudDnVIHXM0mhGuKlCLL9RissyAWNzPoOJheJa6MlGcsT3CfuJW6NUGohL0+CiqNmLoKyZh5j5kI5wHT2A+UIgcYZzXSdJvHYKsJNdBl3Z7sUxB3NZv7bbMxFWp8VAo+jUgPie4TMpdYq29SU+rpUJN7lOGA5wIrUHFRSHi3pz73O7/YeZY3yZGGHu7T2XSeAnEiXFMgDTfYBU/mA6yHwQ56kpkgF0jKidjTiccEY4RkYaMm3RW5SUl+ciqvnKgsu3bK94a/3CS/0MOQ/nhmeHgkTbe3vDU/uU3F9k8SuFb1BcBMYK2cqO9G/VbKYsV4da03Wm1mfNNuQuTIufyXvyZAGOEFAlmASNM/jONjNfAY+aXW5BgcIYxj4uWgY8jlq6g20mz6M6FkjX/FJGtApRjPQ+2jvf1uTdYIN35sF+L/VlGA1Y7q6OsnZ5HkMvga53Cbp7IhAhVZSljNgV4cZpDt7794LQ3Dxdx69hIxLFAFb0yV4xgmNh5+fnWshJYZNWAJ/t9QHeWcoxJLyuw8qE6qGTahGRtzfNVZNeKsZWZYABNOQfVa0g9qkVM1dmgNCrtQnFycxjuzxjHJKtatz1Z6dmdYElOPH6YXgQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] selftests/damon: drgn_available() uses external which and bare
  except
- [Low] selftests/damon: drgn_available() checked after starting kdamond
- [Low] selftests/damon: missing Fixes trailers for drgn-skip bug fix
--

commit a92f6b94b4ea8ca61e6a3422701a67509d3bab03
Author: Enze Li <lienze@kylinos.cn>

> selftests/damon: skip drgn-dependent tests when drgn is missing
>
> Both sysfs.py and sysfs_no_op_commit_break.py call drgn to dump DAMON
> status.  When drgn is not installed, they exit with 1, making the
> selftest suite report a failure for a missing dependency.
>
> An unready test environment does not mean DAMON is broken, so these
> tests should skip rather than fail.
>
> Move the 'which drgn' check open-coded in both dump_damon_status_dict()
> helpers into drgn_available() in _damon_sysfs.py, and call it from both
> tests before the dump.
>
> Signed-off-by: Enze Li <lienze@kylinos.cn>

[Severity: Low]
This fixes a bug where both selftests fail instead of skipping when drgn
is absent.  Should this include:

  Fixes: 4ece01897627 ("selftests/damon: add python and drgn-based DAMON sy=
sfs test")
  Fixes: 10725cd2b09a ("selftests/damon: test no-op commit broke DAMON stat=
us")

> diff --git a/tools/testing/selftests/damon/_damon_sysfs.py b/tools/testin=
g/selftests/damon/_damon_sysfs.py
> index e7095c3365245..432c8c8823f0f 100644
> --- a/tools/testing/selftests/damon/_damon_sysfs.py
> +++ b/tools/testing/selftests/damon/_damon_sysfs.py

[ ... ]

> @@ -19,6 +20,13 @@ if not os.path.exists(sysfs_root):
>      print('Seems DAMON disabled?')
>      exit(ksft_skip)
> =20
> +def drgn_available():
> +    try:
> +        subprocess.check_output(['which', 'drgn'], stderr=3Dsubprocess.D=
EVNULL)
> +    except:
> +        return False
> +    return True

[Severity: Low]
Can drgn_available() silently skip tests even when drgn is installed, if
the which binary is missing (as in minimal containers or initramfs
images)?

When which is absent, subprocess.check_output() raises FileNotFoundError,
and the bare except turns that (or a KeyboardInterrupt) into False.
Using shutil.which('drgn') is not None avoids the external which binary,
the subprocess, and the bare except.

> diff --git a/tools/testing/selftests/damon/sysfs.py b/tools/testing/selft=
ests/damon/sysfs.py
> index ce54fa21c09fe..1e68f0e193f42 100755
> --- a/tools/testing/selftests/damon/sysfs.py
> +++ b/tools/testing/selftests/damon/sysfs.py

[ ... ]

> @@ -237,6 +233,11 @@ def assert_ctxs_committed(kdamonds):
>                  kdamonds.stop()
>                  exit(1)
> =20
> +    if _damon_sysfs.drgn_available() =3D=3D False:
> +        print('drgn not found')
> +        kdamonds.stop()
> +        exit(_damon_sysfs.ksft_skip)
> +
>      status, err =3D dump_damon_status_dict(kdamonds.kdamonds[0].pid)

[Severity: Low]
Should drgn_available() be checked before starting kdamond rather than
inside assert_ctxs_committed() (and after kdamonds.start() in
sysfs_no_op_commit_break.py:main())?

Right now both tests write sysfs and start kdamond before checking for
drgn, so if kdamonds.start() or kd.commit() fails (for example without
root privileges or when another kdamond is running), they exit with 1
instead of skipping.

In sysfs.py, placing the check inside assert_ctxs_committed() also
repeats it on all four calls and exits before reaching the non-drgn
test_memcg_filter_memcg_path_staging() subtest.

Checking drgn_available() once upfront in
sysfs_no_op_commit_break.py:main(), and in sysfs.py:main() after
test_memcg_filter_memcg_path_staging(), avoids mutating sysfs just to
skip and preserves non-drgn coverage.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215090246.6868=
95-1-lienze@kylinos.cn?part=3D1

