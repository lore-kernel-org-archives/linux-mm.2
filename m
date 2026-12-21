Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B436E606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 21:57:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQqiiI3W
Received: by kanga.kvack.org (Postfix)
	id 740296B05B4; Mon, 21 Dec 2026 16:57:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6F7376B05B5; Mon, 21 Dec 2026 16:57:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6095E6B05B8; Mon, 21 Dec 2026 16:57:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id D01066B05B4
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 16:57:30 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 505A9A1686
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:57:29 +0000 (UTC)
X-FDA: 85569352218.28.648ACBF
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id 7BE684000B
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:57:27 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TQqiiI3W;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797890247;
	b=abVs2/N+Xyz68Sy7YpXzq4XH/JQWKMJxsJDy3v8vDeU/dxPiGYXUHIHMwweXvP+qxOuuku
	Ym+4ZxLCjatGrz5Ca6URPGDBUIq+lVT0fOwYUxHXJ1VOtgqQP7IpnvdKVeUnJglxmQG1OV
	np201RSK/OdcjgiShSfZEdhIqYOUqNY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797890247;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kqbJRv8x4XQltEL/SQJNoJPDBbw1RL9rbCOoCD/Bl+M=;
	b=It1C1Fg/LL09bJYBiZGecUEBoRquHd5WDWE48rG4RtzWmsou9Hd5R3HWG7jA7I+FNGp5ay
	BYN4d+jath4VTC2K80BamsbqJ0amTdXvbYz4S5e3Pr3ptSuvCQipmxZr1ODie5u5NRcLas
	A5B6lzabDY3l3infHsMwCDbN249cRzo=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TQqiiI3W;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 08921602C3
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:57:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2FA11F000D9
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:57:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797890246;
	bh=kqbJRv8x4XQltEL/SQJNoJPDBbw1RL9rbCOoCD/Bl+M=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=TQqiiI3WCEX/IG0INli/lc2R6AoHICe3WYNrelnkYniazoiQJ5ZtsEXGMMcQ/q2Ua
	 QkL27Cnl9XE1UeEne+CcCkF03PRskkOQ6U7SQyoIS0Kf26bArrbwg9paLGbnyRSYoD
	 UyxiKWNQ+fC5MYcNck+lxuZ19xorQC0UuQmHTaMNuDWWAV3HreBkyWxx1g3zi+DKN/
	 Z5pgDtlCoODWzkOLpJGq8h+ld1Yvu2EnKpAGZx3Ul64uD2ssUq1yPnGQUcS/qy3/wu
	 1nNI+OmIPf1iCkYS120aDEmBzjK+CDj3FRGnNTMUGAXMGsZ45XVe455rvRbnOppNTW
	 QfRKvvtDkUwIQ==
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-930c0f9c1b1so11576785a.1
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 13:57:26 -0800 (PST)
X-Gm-Message-State: AB4q+uEbawqqLdolwJXNykZVYSZwN24pzWabS+MnJHKq8QhsXzoxonF0
	xlMagwyuf4B+/pNxDBrksWwtFcIoKFhBAFLRH5GWVk1BFoOUzHjEE/ayPilURZ/Wb44JjWWe1KZ
	3jq9lRWDzBnQwUlv7jYDJPe6Yaqd60XE=
X-Received: by 2002:a05:620a:6301:20b0:93c:6534:d04d with SMTP id
 af79cd13be357-951ddbabed6mr1088626885a.35.1797890246151; Mon, 21 Dec 2026
 13:57:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261220142710.2727-1-lianux.mm@gmail.com>
In-Reply-To: <20261220142710.2727-1-lianux.mm@gmail.com>
From: Barry Song <baohua@kernel.org>
Date: Tue, 22 Dec 2026 05:57:15 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4y5=ZM4FjVWKY+yhJ0J4EiEVOMsewhr0oPUBGvr7a+1Qw@mail.gmail.com>
X-Gm-Features: Aa3M54rWFNxCj_m7OB2rZ9E3y3-3N7kTg3D4xA7ZhwQks7_lB5Ad5Ql2RH-wkaU
Message-ID: <CAGsJ_4y5=ZM4FjVWKY+yhJ0J4EiEVOMsewhr0oPUBGvr7a+1Qw@mail.gmail.com>
Subject: Re: [PATCH] mm/swap: mask the off-list bit when checking whether swap
 is full
To: Lian Wang <lianux.mm@gmail.com>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, Nhat Pham <nphamcs@gmail.com>, 
	Baoquan He <baoquan.he@linux.dev>, Youngjun Park <youngjun.park@lge.com>, 
	Kunwu Chan <kunwu.chan@linux.dev>, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: 7BE684000B
X-Stat-Signature: 73mb5nnio4dn1itpne4cbjuiznuc8agm
X-Rspam-User:
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797890247-399714
X-HE-Meta: U2FsdGVkX1+ECRDZI0B/enXbjcN25jf/JOjAGkOZK/T99yge7SuthHI3xIfYh9MKo1QYarpD5p3gP3jqlHdI35mociRISp+G1/Mr1JsGap+GymVJOVWF0I/9w1OJECGgAuiPt/hjx5+1MH/Ag0beI/J78NWmiK9NaXAgVpW5pY94rp8mw0ZwGCgGSjQeeT2QEKcC0kVmwKUCzh9o86jbzE7T5+xaZyPDzqzKtMJdWzNuMxOgw9AbVwGDDSAXGlwgkoR5BUUEZznWUSx+z8rrUTMJSNWgnmufriZgph/D8+aIWgPISbjCTVfQqyK14aJ9opxNAW0rEAudWQ+jEQypvEUY4BdtZ4S61Fs2l52QURMA1PKk0hWJkXNN7PnmJwUNYr9KIkUegNkBexZuWVohKKD2ZK3x5wKHTgdSP+MXsVq6TA44Fen7O30ZNrcBtt8I31PaKVPAziPGfrhgsvmWpFmKN7s91qQkZd3OEfQpEyn5a4l5wcuIY/G/Vm0MEUHgtq4TgdS0V6nvISHzGWt8qYgHMTFwFd0t14aeOuMOS3DjtnoGxP0QRSwThEJJt8FoWcIEELL2ru7auVypePOrIkG8cknOvGvszssL6OVPLM0GqSIwUQXnB1WWcFOIA6w+FqPfbbNziQyGuidQ4HPtVnnpgDfPerur0FBIYnscLtVAHCObYghRsawhYyFUIRed1bSA0ORhor+YZuzvKWO4BCNZJOoHKYkmNp2Xc815BQAIbg/klCXPGmw5lizOhFG0eJ/GpEHHiJtj4EykVEwSKY6DRlOqzpcX2zI4eJcn3jz6MrDvPZYRCDBvP0JasDa1Vx0Z99In5IPYi7tiNWjfIJhMb+My6QXfBzXZlWj8+1RaCpf/k84BDsEPs3PoJGyt8CE9fdwlnU+xWlvRnnh6wKATxtypxKt8jTJplB31xJxIf4AYYa83bPZRVl2891CDsM6o9mJUoyAbOph8DF1
 0cXMaoz4
 VtqBBkwgHHz5xRSGn1aY12OjIBYcMwJUCArdWF1/u+BF5i5Q1P4aegZQFb1mzitfcnEybdffLuTcJtElub3m8ROBWypiH7zydKPbNYeKdJULZnSJOmzhDW3ZVTpb6rZWoVii9048rsonWJzqbomT1eyfuuLVQ5hpcNrHNv6dEEonnUN/9Wh4W/bU+duISRz2ghsKfPOrnnfdFTPcBkdG+166hM9x29ZY7IVfxHM5+b8CacGyvNqNLLOjR2KS7/rlvlgiMNrthUFfhGBs/krc/uFwRHmefqdGuGB0lmo9oV82f3QBVydb2azYCztWat2ZysdoABvfagbzlvwPizlX0ibjJ4HQnZKBG3K2/7DIXt+TnBs0vx0HV7p+vFMrL/v0uPO7cBJ1N+uAXL3d9XffP6/5y3hkKU99kI4CbkCqDAmgJWoltfvkvnCn+jLWQOH2ycgiVE8UehluGrbluBfmtXzuPb/ddFqaOKOlm5e/3rkmXtzeKoFr2EVNOFxkE2yduIO/kZqVXH6f3WApYLO88P/VsN4CvWB/DwlLZfXxCD9Ym6w0gwghYxhRjOS3unvNypFHLpSPTvDTI0/OmXuC8rxaNLtcYqI43VShQLz9k0QAeF/MpOKBuo/k0bA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 20, 2026 at 10:27=E2=80=AFPM Lian Wang <lianux.mm@gmail.com> wr=
ote:
>
> If try_to_unuse() fails before freeing any slots on a full swap
> device, swapoff calls reinsert_swap_info() while the device is
> still full.
>
> add_to_avail_list() clears SWAP_USAGE_OFFLIST_BIT with
> atomic_long_fetch_and_relaxed(), which returns the old value with
> the bit still set. Comparing that value directly with si->pages
> puts the full device back on the available list, so subsequent
> allocations can keep trying a device with no free slots.
>
> Mask the state bit when comparing the page count. Keep the existing
> cmpxchg so that a concurrent free can still make the device available.
>
> Fixes: b228386cf237 ("mm, swap: clean up plist removal and adding")
> Link: https://lore.kernel.org/all/f53b388e1bcf6840457fe5041e989a3c0d0cc4d=
f@linux.dev/
> Cc: stable@vger.kernel.org
> Acked-by: Chris Li <chrisl@kernel.org>
> Signed-off-by: Lian Wang <lianux.mm@gmail.com>
> ---
> This was patch 10/19 in the v5 swap queue series [1]. I'm sending it
> separately because it also fixes the current plist allocator. The
> one-line change is the same. The commit message now describes the
> swapoff error path.
>
> The xswap v8 series also includes this fix [2].
>
> [1] https://lore.kernel.org/all/0d61898075921b05c626accfa34a60e16472b556.=
1795439990.git.lianux.mm@gmail.com/
> [2] https://lore.kernel.org/all/20261203164336.864691-3-baoquan.he@linux.=
dev/
>

Reviewed-by: Barry Song <baohua@kernel.org>

