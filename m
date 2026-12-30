Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 707BF606A68B
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 08:56:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PtULdTeR
Received: by kanga.kvack.org (Postfix)
	id 88D4D6B05B6; Wed, 30 Dec 2026 03:56:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 865766B05B7; Wed, 30 Dec 2026 03:56:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7A2936B05B8; Wed, 30 Dec 2026 03:56:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 5C4E86B05B6
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 03:56:43 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id C94FD120B3F
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 08:56:42 +0000 (UTC)
X-FDA: 85600043844.15.AC5C975
Received: from out-129.mta0.migadu.com (out-129.mta0.migadu.com [91.218.175.129])
	by imf04.hostedemail.com (Postfix) with ESMTP id AFE8A40014
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 08:56:40 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=PtULdTeR;
	spf=pass (imf04.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.129 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798621001;
	b=o2/aF52m/ce21vREYnTSVu6XH9q+hTFGpBIaIyi6R8/KioLf95q7ds27k14JIPqxs54RmT
	ZnIlYXyiDopry6NxupF56hFCNfgm5wnY+D7tG/C3KdaeWe1H46EPEll1uaBUJibQJ5k9C2
	HTHG75KlMYBkEzvy4WPr4qB2MO8QDvY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798621001;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DikMFxxPLfoIgi8X+wOaRqaloAGDWZxtTCHZa8W1mWk=;
	b=sf/l4iYiTDiDltljqp9LDYaIpbY7ArWjpBDaiv8J3UlFGMksTzbYOtV/a99z6ptzduupZr
	gNrhENRdV068d4fkoScyZs9rRXpeLEDRK943nm1fEfeKafcw4S+oxKIQeSwre/Jofl1fPq
	6sgIx4szk8RCmGxLhTtumTVG33TwMt8=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=PtULdTeR;
	spf=pass (imf04.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.129 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=DikMFxxPLfoIgi8X+wOaRqaloAGDWZxtTCHZa8W1mWk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798620999; v=1; x=1799225799;
 b=PtULdTeRKcmvgw5F4Rsx/5VAZPpQJGwK28hm5CzcrRAO+8yhALf/irszEcOxGI67mcyy7F6u
 ZiBHddx2AtLbN0PAcegR90dJSFJjkr6LEudr8SO3Ky1IGp3+EAr2zpD9nQyqLxVmyJjxGcbSanh
 CqeVeTEIv3GuN1yVMFLGn6ic=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 2300ddb1185676fd;
	Wed, 30 Dec 2026 08:56:39 +0000
X-Mizu-Trace-ID: 2300ddb1185676fd
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.300.60.1.1\))
Subject: Re: [RFC PATCH 1/3] riscv: mm: Add an option for global non-leaf
 kernel PTEs
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261229093249.78801-2-fangyu.yu@linux.alibaba.com>
Date: Wed, 30 Dec 2026 16:56:21 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 pjw@kernel.org,
 palmer@dabbelt.com,
 aou@eecs.berkeley.edu,
 alex@ghiti.fr,
 anup@brainfault.org,
 David Hildenbrand <david@kernel.org>,
 jszhang@kernel.org,
 Andrew Morton <akpm@linux-foundation.org>,
 Mike Rapoport <rppt@kernel.org>,
 guoren@kernel.org,
 linux-riscv@lists.infradead.org,
 linux-mm@kvack.org,
 linux-kernel@vger.kernel.org,
 kvm-riscv@lists.infradead.org,
 Yunhui Cui <cuiyunhui@bytedance.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <01765099-C8BB-4191-BA1B-4616D2A95410@linux.dev>
References: <20261229093249.78801-1-fangyu.yu@linux.alibaba.com>
 <20261229093249.78801-2-fangyu.yu@linux.alibaba.com>
To: "Fangyu Yu (XuanTie)" <fangyu.yu@linux.alibaba.com>
X-Mailer: Apple Mail (2.3901.300.60.1.1)
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: AFE8A40014
X-Stat-Signature: jxy8mponewszc66rf1kdfecyho4hqpab
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798621000-430644
X-HE-Meta: U2FsdGVkX195RtFzeMkQr3XUnaag+KdE50T7o3hSsUJAWUY3yMNuJgbZOsPfHffbrLbYe/o1y3VEd8C+2TNUqwKIzAqyhpWAvwzB6K1YnM7AbmI4VV+Y3t/kEiPFyASI0GyLUI8GLtdzeSsG6wB36Drv4VLnBFGQVnOM40JJcMP/S1Z+ebzVb/h/OeBzzgflJ4Got46mxJr9XQecvY1Ga5MRiPjUBYXqJqh8r+Go8XehLEm2uSPZei+SmvP6QvnNrfpJJk0/v2OFjd3dKxV2jUY4TfFj8p9p9Yk1TD6NQmVkBgZ8Rj6TBrakrNmuL7VJ98IXDrG0Nus5fOpZrTZ4wvCTV2pHQ4Xi03DMSanzpzATIi1YqLLNT9Gw10ZLU1cbLJ7iPPZa5x5YHclgQpwzPJCYZD0ZvExQRWZrmnBrC78fAbeCytI95c9aQbrOKlI5cxNiWe9GUTxO1NCzgn7bs2FzNn5Lk4GeKv5tAWxgxWEf4V/7ASzJdPARar8qO7uyJNaGLFkwu0jo6X7uHuKnWDCWF1MTUddOS9OW+aNCtrm/HKH/SUGVu9+gV8P63V/eu+Wf6ZywZbqRRmwMvw0PEly3rTfwuvVp6fzIB82KeFWY8EshrWDCarRTGMzwEaTXpJ9/UqqTUjfe1hW5hXcaIByiA5rywspn/TqAdeLfV6LjpBx9Xwgscc4yuwo3a7SMuKoqi9nJdqte59eIkwvDt3uGBA0eBze2MCo3/NaHNAlOfxxJacOwX6ou6gDdPhVrkA65FKsVfvtRbgHYz14X+bGuDEkwT47oPWlxZxeYauTfUR8JNbVsruxfmqdUhXazJ1L8dd38iS8MwUNCy8vAJGy5mgp6DNCH2sWK2dGHsajIHLOqQ1n+mpyUoAuO8yRYPvxa75bl5upZY3yI6kTRKpivUtE7sPME8vBa6UO9Y0YDrIcxSLdX14EYXJ3H+xNQJHR9yau3OcVd0SHVtMo
 uaaPtx4M
 OHXvXrDBDkPNFLdCrQvynRA11/TLhQQK3kYEJ4h8Lvfj0Q74/wUF/u12LnvjjGvWWKUdm8Gy7NsIRsAamCXkjtFywZYe6r+WN3tgAxGXme6dHWl+rncfukVDUG5vCPA8hjihaTMtaMidkgx9fXpgSR8WcZ18Ufy5sGSY2N3PpG32UjvF3azXtUHFwjckcJecTCDzPtG9pUfeqUKpCz3rsNRp869EJLFOW5Seq/TQjtf7wgh0FG0GsvQBUuWZDgdjBtPIdLy4RbjPVnZe/LPak6fCXFdCJvYLo6nngnG6QlB9fvJXO0jX3AW9PyXdSXcY8LgMlfmbh9XvcVdwOd5XexJn4PDS/zv03fOdVbTDZzjCG7cCvOymYhT9bGXJtUA1BRLpKwfvC3X+MzzbhPJsaOGCkTObFuxKC439aCfX9lwYF0VGbyswCzMxnwHKG729h6P++
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 29, 2026, at 17:32, Fangyu Yu (XuanTie) =
<fangyu.yu@linux.alibaba.com> wrote:
>=20
> Setting the G bit in a non-leaf PTE makes all mappings below it
> global. A page table walker that caches intermediate entries can
> then reuse the pointer across address space identifiers (ASIDs)
> without first walking down to a global leaf.
>=20
> Add CONFIG_RISCV_NONLEAF_G for RV64 kernels with an MMU. Leave it
> disabled by default since the benefit depends on how the hardware
> caches intermediate entries.

Do you have any performance data to support this? As a distribution
vendor, it's hard to decide whether to enable a build-time config
tied to specific hardware behavior, since it breaks the generic nature
of a distro kernel.

If the worst case on unsupported hardware is simply no benefit (no
regression or functional issues), why not just enable it by default?
Otherwise, if it can hurt certain implementations, handling it =
dynamically
at runtime (e.g., via an extension or errata) would be much better
than adding a default-off Kconfig.

Thanks,
Muchun


