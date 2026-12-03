Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C82E0606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 19:44:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OwlZDWhg
Received: by kanga.kvack.org (Postfix)
	id 8AE266B05B2; Thu,  3 Dec 2026 14:44:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 85DF66B05B3; Thu,  3 Dec 2026 14:44:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 776EE6B05B4; Thu,  3 Dec 2026 14:44:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 13C0E6B05B2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:44:46 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id F33121A012A
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 19:44:44 +0000 (UTC)
X-FDA: 85503699288.24.652143D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id 5DB6FC000B
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 19:44:43 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OwlZDWhg;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796327083;
	b=PshSRSCvySF0vxdTlqgfEol2m1z7GxoqL6/n/JBylyaHWjpJb20FE6WjwPovfPx6eKmxxT
	z8eu3Oh/yDS6Hg0mr90SaqlMh9Y5o9PYmQ20x0TET2RByrlTuJOyU9L0uvQgZmzfzSBYtM
	AQLcTHLQxFRPgBa+rKwWW4pibfF1olg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796327083;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LE1WklKsd+GfisjtUIh8HBn56NWwHyKG0R/ncgtc57g=;
	b=FGc2DyIP2KrIt8awTnR1e9IJ/Ynx3JTg4FZmVcW9VnJbgpKhRRMiBkPSHdqTzzOLjc4EGS
	SxBEVi3vuJkURfNnLRNLJxfGMDOb0uL2MtXQ+/eENLjflnxVbPyb50cP7oTja2chJr2aux
	ZSvMawJK90FtsfSHxu/ANZzVn9md7KE=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OwlZDWhg;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F09E9600E6;
	Thu,  3 Dec 2026 19:44:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D772A1F000C2;
	Thu,  3 Dec 2026 19:44:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796327082;
	bh=LE1WklKsd+GfisjtUIh8HBn56NWwHyKG0R/ncgtc57g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OwlZDWhgWjJxzfd36BiT6ymR7Ec97GoPJjwLpTVghp5R7J0db8Da2rKW1ypjhOKm0
	 6c9LpXXE0BI2+6MGL3SZ/Ar9uQVLhYKA7l0LcXmXeIqgwiZ1Pg/nbuWq90y8es53+A
	 uTgUJPj6SjI2CdingIQOvlrrsuyftucOufh90PHBdva0DeLQ0oVGegr7pgnaYPYpOP
	 JMdOEYUnsZ1WktxEK0TYHBCnzpX82Q41mKaI0vN9nSXZPx2Bjj4caHWPb8kshUSrcO
	 +XbqCqzrP2qL8ZCanzwwCUj/pi0apip3tDCmpi8t4i7nduTNCw/Xt6T10OrrQCbED8
	 Ns6+rOanGJTiA==
Message-ID: <sashiko-outbox-248538@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 01/10] mm/vmalloc: allow the vmap unmap paths to run
 in atomic context
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hao Ge" <hao.ge@linux.dev>, "Suren Baghdasaryan" <surenb@google.com>, "Uladzislau
 Rezki" <urezki@gmail.com>, "Dev Jain" <dev.jain@arm.com>, "Andrew Morton" <akpm@linux-foundation.org>,
 =?utf-8?b?RGF2aWQgSGlsZGVuYnJhbmQgKEFybSk=?= <david@kernel.org>, "Madhavan
 Srinivasan" <maddy@linux.ibm.com>, "Michael Ellerman" <mpe@ellerman.id.au>, "Nicholas
 Piggin" <npiggin@gmail.com>, =?utf-8?b?Q2hyaXN0b3BoZSBMZXJveSAoQ1MgR1JP?=
 =?utf-8?b?VVAp?= <chleroy@kernel.org>, =?utf-8?b?Uml0ZXNoIEhhcmphbmkg?=
 =?utf-8?b?KElCTSk=?= <ritesh.list@gmail.com>, "Shrikanth Hegde" <sshegde@linux.ibm.com>, "Alexander
 Potapenko" <glider@google.com>, "Marco Elver" <elver@google.com>, "Dmitry
 Vyukov" <dvyukov@google.com>, "Dennis Zhou" <dennis@kernel.org>, "Tejun Heo" <tj@kernel.org>, "Christoph
 Lameter" <cl@gentwo.org>
Cc: kasan-dev@googlegroups.com, linux-mm@kvack.org
In-Reply-To: <20261203092728.157806-2-hao.ge@linux.dev>
References: <20261203092728.157806-1-hao.ge@linux.dev>
 <20261203092728.157806-2-hao.ge@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 19:44:41 +0000
X-Rspamd-Queue-Id: 5DB6FC000B
X-Stat-Signature: edimnk19zha7jis1jhfczanrnchgxsn5
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796327083-943511
X-HE-Meta: U2FsdGVkX1/bRE5I+qHMrJTXKIq7fzpTFKIbOySOu5FhRyoM6jpHPDa2dfJ6VJR3fcpxBZLhH4jVIMy5E2leFknDL686Xtf2KxN234qxkK5uzt2Dwjm/lJoTd8UDWs8a/gOmdZNPaKskIfAyB1nvbPBi3p6IYzI0/D4P6Fu813HlAgDPcoLcxknwNAXZlkvAnZVLk87/D38+jLmI+vn0cPV7YVNphA57bqDKfMBGRE6D8ZKgEdktBGbvTlGD2X0O8ec+slzLn3UCwLbGWXLgCkaL5i1vchq2zYXT0uVcEBpVUCLwxJchym5X6XVLxiF609MGaFR5ZBmsLeyNkvHrd4/p4QkIbZ8Kc1158kStUWpBtoZUphDJS8pu1NmhSx0kxJRsS7wUG5xVW9J/l3piwe+CttMAnRuPKOgoaEQ06fgyolXUnnmECR5NpHePDE7W2k/47z2X+TJdyE0lbpLtRxTTKMmwytS5TjNv3eCfsfdETUyuAYmWrYOvTWi2TEnL4esboVvSO16AuIMQsAiLlQ+S5kjB4Cs/rNv0zpibxgCLjts1LRwspv/0xQRBsmO3j+JaaVAsovGI3YvOVowXrR4uGmpeowvQPCCKUsxfq62sbCUZBXZMV+J7ltZOUkO9cd6/f8m8BQkdehpq/bND+nkR0WAIghHAQ7L1Fn+jpjVRUA9lNLEWcUHuGh35DUOdHLYok+BAWYazkgZTS9j01k3Lbsj3RmJ1N6lApg6oCVohGsUO6M7JVtuGGpxORJEIOVnzviQJbltwkrcerO1tY/wBLIpuIjl+/9vXcofKDHYJFxGBAm+xHN8FVA8WbifxL0J1abgrWePnpNXIjgbMtQxhw7SuOXBTUHd5yky2BN1D24/CXyvVeyL1j1rG7/6KQdk7Y8zO9FQy2NyCMhRa64scNEnE266f+sWFvx44LYlDaVhsquAEgfkdJ5MgRxf3cAUM1clTRpb7CMe3OTO
 G20wVlw9
 VIslp+Hqg/eIzSxk9Qw2oizdeSQPr1uWxNi0xjAdooX9d3pk37/PDXR6m+ZoUAukCXBbtKRL6LXWdxtPX27F5XvttDCFsEfiH4UDzDtKhpXmzb0ECIr/t2ft6OlGnjXHBEb2HQ2ds2p1qY8Bt52qbB799hX0PWX4PMae1r0xgkgUfYayWOsnoEHwqy4u01d6BrEmV7vhd+/kiTgMhAiK5neNRiWYey8ylORJjqZ4uAKkmzLl0+3FcnTEl4V8m1yZdbxqgR5ABCVRlw9qgNhjRibziNsnmgzOuH5Tu3tkMpTTFpQm3jUUy3h8XTc7xFxl74sS1XtCys6I4aCaoDiAHIeY5eJfCsgoBep3x+hobFKTZQHcLy+BessUUPpnA4HwQ02qjdYQYIJdQx0uodZNT0M5MTCFfTKQaIcn4QPaPkRm1Paa3Wx1XjhOFWPHaj09B7PEtN5aVpvD0YhowlvHJJIbNtlQ+sunS6KMlD1qjKDY+Y5bhYZz4D8mPtnNP6lHVrVBrrSKwJAf6irNhA5Sm5e7/uMOP4+5YwXLvdLX/HH/XKR5h8UTwLDNAj0UyYNGaXjYZzrFFyXvLZpjN+IPxG6OyzcXy38GeLQzBdasuP5LhAKjcROE1wyAMgfn7Z6zPaNtTDmUwSnTSjGuTooHmIjovcoUKppE7QY+7djUo2+sy4r4Qzd+nYjB+xBzvfd7Qip5CyW8HC77e0OROsRV/Eyznwb0Z0KH8wmsWIdoNoBoVc3AFA5Jh+LvtDIioDVw6DsY3aWBRJ1HcAuzDCnOi+Vs5xfoqVzbbJsWfJ6stRepH8TVTo1tLgOp1avcAwxSGKwSKpF0lQvVA7JPE1ML9T3C8xF1qk62pQMthfbDErAJqn/lQ7jn8OsIQxiWA2e9M+h7rqo9gSgfijXH+QIjyeVYqCNj5tUiY13OXp5991hHD2ws=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/vmalloc: missing Cc: stable tag breaks stable backport of
  patch 2
--

commit 44c3c42d46b29f727590eb43e59883360aed2f9b
Author: Hao Ge <hao.ge@linux.dev>

> mm/vmalloc: allow the vmap unmap paths to run in atomic context
>
> The vmap failure paths can be reached with GFP_ATOMIC or GFP_NOWAIT
> since commit b186a94227b7 ("kmsan: remove hard-coded GFP_KERNEL
> flags") and commit 8da89ba18ed4 ("mm/vmalloc: handle non-blocking
> GFP in __vmalloc_area_node()"). An undo of a partially installed
> mapping has to run in atomic context there, and the cond_resched()
> in vunmap_pmd_range() cannot schedule.
>
> Give __vunmap_range_noflush() and kmsan_vunmap_range_noflush() a
> can_resched argument and skip the cond_resched() when it is false.
> The existing callers are on sleepable paths and pass true, so nothing
> changes for them.
>
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/all/sashiko-outbox-178439@kernel.org/
> Signed-off-by: Hao Ge <hao.ge@linux.dev>

[Severity: Low]
Should this commit also carry Cc: stable@vger.kernel.org?

This patch adds the can_resched parameter to __vunmap_range_noflush(),
which commit "mm/kmsan: undo the shadow mapping when the origin mapping
fails" later in this series calls while carrying Cc: stable@vger.kernel.org
without listing this patch as a prerequisite.

Cherry-picking that fix to stable trees without this commit will fail to
compile against the two-argument signature, and adapting it to the
two-argument version would call cond_resched() in atomic context.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203092728.1578=
06-1-hao.ge@linux.dev?part=3D1

