Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EDD8C606A687
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 17:40:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b98SEFzI
Received: by kanga.kvack.org (Postfix)
	id 253866B05B4; Wed,  9 Dec 2026 12:40:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 22B846B05B5; Wed,  9 Dec 2026 12:40:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1686C6B05B7; Wed,  9 Dec 2026 12:40:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id E2C756B05B4
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 12:40:14 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 649FA120460
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:40:14 +0000 (UTC)
X-FDA: 85525158348.30.2ABBE9E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id ABDE780007
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:40:12 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=b98SEFzI;
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796838012;
	b=JY8fsVtD6kJJysr+vGB6LupNmXMm1ztZ5c84PfTw4OUZEVPcYNCR6+7VEMyP/tR6jUp4Ip
	mhqDwIpV+SU5gBuzEu7CYXAwAo1QIBo9fGxef7wn0J9XtvrrhVeZRTsvHkzAsA4tsBohCK
	arkAB7omnLjjwjxnbJjI+DLi2XiDvGQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796838012;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=utO9Hh3TF/AXbvYi5jxdpUYuxvSAd8dlBjKPmyT4vd0=;
	b=48Tfzvc3IANSSLLk5n7SAI72ozQdxLFS05RIsRF3zKVWRRgDJwMhHuIEMzEarpfHstEgke
	pVQcdIIp4qtmrJBMDVankVQSzSoweG3NE85bOzodKVpZkxnpu+2hDHV4JowcKEornkzvyP
	Z97G5LnDOlswCB5rsl1Cvuh3M1rrxMs=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=b98SEFzI;
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 20ED261195;
	Wed,  9 Dec 2026 17:40:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61CDD1F0092B;
	Wed,  9 Dec 2026 17:40:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796838011;
	bh=utO9Hh3TF/AXbvYi5jxdpUYuxvSAd8dlBjKPmyT4vd0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b98SEFzIRTF+BTUXUab9FU3SsuMbNWzz1OZF54WAcKHYpAgYq6RMG7FQYgsBb5EmS
	 k9bmFZU4OiwsF6STzzFU7L9yndOg9Sctj92NRK1swYTWGy563XkzfyCTHMcLKgKOVU
	 A761dswSAdXys3ATpgUP3iewtMpO4a5nkrC0XOvlEFkwEzEHn4gG2D3Vy5WLcTjmDK
	 /mzZZ/YfKinF4mzzXnEb4MuBTBUvY79GBrlgEZYjQaKMl6AniH2iFzj1f8GV38JO+s
	 JGWm9JC66HbJHli07LTAcfNeHr2Sgfv55ITStwaKCnZpHaYZZphW6+A1X54WVYB2WY
	 sK3wnIcqz2ZAQ==
Message-ID: <sashiko-outbox-259304@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] selftests/mm: don't hardcode /mnt/huge in hugetlb
 cgroup tests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guilherme Pinto Barros" <bxrrosbusiness@gmail.com>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "Muchun Song" <muchun.song@linux.dev>, "Oscar Salvador" <osalvador@suse.de>, "David
 Hildenbrand" <david@kernel.org>, liam@infradead.org, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Michal Hocko" <mhocko@suse.com>, "Shuah Khan" <shuah@kernel.org>, linux-mm@kvack.org
In-Reply-To: <20261208173952.565813-1-bxrrosbusiness@gmail.com>
References: <20261208173952.565813-1-bxrrosbusiness@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 17:40:10 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: ABDE780007
X-Rspam-User:
X-Stat-Signature: 7ya5cx38uydr84c1ujwmox1ewf34nwce
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796838012-387369
X-HE-Meta: U2FsdGVkX1/vhYUSrXAbt51XHgGeHIyzmSneSS/fXdeBbGFjiopKGu8X37CDRnJ9JMxPEcKZhuCuFIU4wBHkRcdSey+GHDQGS8FlzbaKgw8eUp62HMS1Js99rX+QSQAe9G1wYDxr3osb55En/7elETbSjRrQY3TquyMYkO2XWMsvB22O9OudnqZs1ezaLoUfKzuyY/zPSylaPpCzThxoLwrsIKVnbM6f0sba7xRl7JMWm9XfhTgdGT0AH9AAwGgKvWXZLjaexzlWtg9rso8RM+zcOQJxkJlaZCrs8RovGm69MFN3zhejX4yI9owpUUl/FL98h8RMuyEutTnd8IZ1N2OZRxXsbd4r8AW5RJ/6KBUyYunYk2aDje1OzF4CLuaknozK6DddbJ1u9HJJoAyv0SdWbvl5iusBhnOSEmxklr91RNobdHHvX/1+DRdyNmHuxWrVq43EWbT0xKIOvw8XOSK6wr7usq2nOPHuMOxREIJsq0s+I17yQ/k9C/tlzTAIpTc8I1bt3oEmfKD+LVyjJiEuLwB7QTqGqumx9SBfdN5FQNC5zB5icCRNBMnrrj50HysV7vfvJSrgl1sBNLNPs0+W/5wqW+4tZonAxfXHq314nrDLP46VmER4lf93V+ETMBz07q3ckj/hUMHZEnAEe40nDGtjN7KcNP+cYZB4XsCI2iMAXaRp4WnFG3SabE5tWLcTTUP+2mBcaxAIi9exnGDGN834rTV/0Nw1ZTGXjh18UiffuaE9QuERuJI76O5ofeLKMY4e2CrUURd4v4B4zLOUEoDp9I7Qo3AXXwG9yJ7fu3TF03Tjnwk3UMznLgyCssXf5owys5uos9j3nMr+4kBfv66W5gvMYd6AY/n5UEK50fHYsNU6Zg0UJ5g5oGFxgACAz2KFIzIsFBq2fkrGOgEfiaooFLnmZKDH5RdAEw0fjEr6jALHA3w+0emhd8QID5rBwewkODFpz5O4TOa
 JTdonJTH
 kfMJzvfywlozVl1fvb9TepqJrH75yzb3esH1AdEFx12kNXkxi7u/uwuOHJ16+/gfuTeCy9B1D/lsFAZhZNgmPgTVqE9PfRifhC4K3dpUUQiOJbG/qsextWPMKn2uBOX1VURGMBTCDFZfK6i3sHONk33Sde7zetfc68u7Eyvq2iL9/T6NKiuNpd5+jhD/+HSbhB0XsT0QWecmU8sk5znBSyjsOuvIPuTxKeE1ejvtW/jjpTeo7zPnf1dMKk6NaENcDfFtQ4bnzCbqBS11lZ/filJEva7Bqh1GHmRJdKOklYzwU3RqGAgmNRUmEyJFJum2NUgKABlh+5QmEdCDJIVwm8ukgTcVD3krhZdhcLDA7dAenvr3VAfNBXfrvC9ExqCIgmBDmvFqwTFMx7xyEu1zumZ8m2Eqq3chkNTYXtX5FqWf0WTm01ipzQbyJUxHKIlgks7zecAjeyxYUa7GGXcZ/3hDo2+TkJiJ79i5PmuJO3ddv/jUv4UyFO7UTZMvZeXGYCCOP6BHwFPmFQJobqvOAuFwxN16u1zEekA2K+tBJCs6xkWYp22SiE6YZ2ba3YwvsqM085PiUlkBKhPcJg6VJTWxfahroCobleyKXn+S9ACbe5vSJo0DaHA2dT4MOBIHw+bAqFNDkZm9AhVBTtEAIP2hp/QnnRIbP1uwdQtbTG+ihcPvWNId4oS7TZavTnQIIJAYKH4DKOpRWUOmQGAZWJcX4c1L4QNJwWIewXnQ0qH0HSQ7+1KNXA0At2lat+EHTFaxSFDx02+VSR/0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] selftests/mm: mid-run rmdir and mkdir -p reuse of mktemp -d
  directory
- [Low] selftests/mm: unquoted huge_mnt expansions in
  charge_reserved_hugetlb.sh
- [Low] selftests/mm: missing Fixes trailer for hardcoded /mnt/huge bug
  fix
- [Low] selftests/mm: exit_cleanup() trap uses MNT before initialization
--

commit 90cf8b6c98426c1cfdfe37ab3c49c0f7bef13f35
Author: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>

> selftests/mm: don't hardcode /mnt/huge in hugetlb cgroup tests
>
> charge_reserved_hugetlb.sh and hugetlb_reparenting_test.sh mount
> hugetlbfs on /mnt/huge, which they create first. When / is read-only,
> as in a virtme-ng guest, mkdir fails and the tests fail:
>
>   mkdir: cannot create directory '/mnt/huge': Read-only file system
>
> Use a directory created with mktemp -d instead, as both scripts already
> do for the cgroup mount point, and remove it on exit from the existing
> trap, now moved into a function. Its commands can fail when nothing is
> mounted, so ignore their errors, as charge_reserved_hugetlb.sh has
> set -e enabled by then. Also use the variable in the one place of
> hugetlb_reparenting_test.sh that still had /mnt/huge written out.
>
> In charge_reserved_hugetlb.sh, only unmount when the directory is a
> mount point, since it now exists before the first mount.
>
> Signed-off-by: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>

[Severity: Low]
This fixes test failures on read-only root filesystems and the remaining
hardcoded /mnt/huge path in hugetlb_reparenting_test.sh.  Should this
include:

  Fixes: 29750f71a9b4 ("hugetlb_cgroup: add hugetlb_cgroup reservation test=
s")

> diff --git a/tools/testing/selftests/mm/charge_reserved_hugetlb.sh b/tool=
s/testing/selftests/mm/charge_reserved_hugetlb.sh
> index ca84c353e28fe..600125605871d 100755
> --- a/tools/testing/selftests/mm/charge_reserved_hugetlb.sh
> +++ b/tools/testing/selftests/mm/charge_reserved_hugetlb.sh

[ ... ]

> @@ -65,10 +71,10 @@ function cleanup() {
>      echo $$ >$cgroup_path/tasks
>    fi
>=20
> -  if [[ -e /mnt/huge ]]; then
> -    rm -rf /mnt/huge/*
> -    umount /mnt/huge || echo error
> -    rmdir /mnt/huge
> +  if mountpoint -q "$huge_mnt"; then
> +    rm -rf "${huge_mnt:?}"/*
> +    umount $huge_mnt || echo error
> +    rmdir $huge_mnt
>    fi

[Severity: Medium]
Does removing the mktemp -d directory mid-run introduce a /tmp symlink race
in both scripts?

Previously /mnt/huge lived under root-owned /mnt, whereas mktemp -d creates
a private directory in world-writable /tmp.  Removing it in cleanup() and
cleanup_hugetlb_memory() (and in hugetlb_reparenting_test.sh's cleanup(),
before setup() sleeps for 1 second) releases ownership of that path while
later setup calls recreate and mount on the same path with mkdir -p.

With the default fs.protected_symlinks=3D0, an unprivileged local user can
plant a symlink at the freed path so subsequent root mount, umount, or
rm -rf calls operate on an arbitrary target directory.  Keeping the mktemp
directory intact until exit_cleanup() removes it, and dropping the mid-run
rmdir and mkdir -p calls, would avoid the race.

[ ... ]

> @@ -326,11 +332,11 @@ function run_test() {
>=20
>    setup_cgroup "hugetlb_cgroup_test" "$cgroup_limit" "$reservation_limit"
>=20
> -  mkdir -p /mnt/huge
> -  mount -t hugetlbfs -o pagesize=3D${MB}M none /mnt/huge
> +  mkdir -p $huge_mnt
> +  mount -t hugetlbfs -o pagesize=3D${MB}M none $huge_mnt

[Severity: Low]
Should $huge_mnt be quoted here and in cleanup(), cleanup_hugetlb_memory(),
and run_multiple_cgroup_test()?  mktemp -d honors TMPDIR, so unquoted
expansions undergo word splitting and globbing if TMPDIR contains spaces or
metacharacters.

> diff --git a/tools/testing/selftests/mm/hugetlb_reparenting_test.sh b/too=
ls/testing/selftests/mm/hugetlb_reparenting_test.sh
> index 811912ae7d975..39891e17b9d4e 100755
> --- a/tools/testing/selftests/mm/hugetlb_reparenting_test.sh
> +++ b/tools/testing/selftests/mm/hugetlb_reparenting_test.sh
> @@ -12,7 +12,12 @@ if [[ $(id -u) -ne 0 ]]; then
>  fi
>=20
>  nr_hugepgs=3D$(cat /proc/sys/vm/nr_hugepages)
> -trap 'echo "$nr_hugepgs" > /proc/sys/vm/nr_hugepages' EXIT INT TERM
> +function exit_cleanup() {
> +  umount "$MNT" 2>/dev/null || true
> +  rmdir "$MNT" 2>/dev/null || true
> +  echo "$nr_hugepgs" > /proc/sys/vm/nr_hugepages
> +}
> +trap exit_cleanup EXIT INT TERM

[ ... ]

> @@ -48,7 +53,7 @@ else
>      do_umount=3D1
>    fi
>  fi
> -MNT=3D'/mnt/huge'
> +MNT=3D$(mktemp -d) || exit 1

[Severity: Low]
Can exit_cleanup() unmount and remove an unrelated directory if MNT is
already set in the environment?

The trap is registered before MNT is assigned, and the cgroup checks in
between can exit early (for example via exit $ksft_skip when a required
controller is unavailable).  Creating MNT before installing the trap, as
charge_reserved_hugetlb.sh does, avoids acting on an inherited MNT value.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208173952.5658=
13-1-bxrrosbusiness@gmail.com?part=3D1

