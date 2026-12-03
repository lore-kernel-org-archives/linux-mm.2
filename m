Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5EE4F606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 16:55:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bf58sJB8
Received: by kanga.kvack.org (Postfix)
	id 4EC696B05B4; Thu,  3 Dec 2026 11:55:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 475D16B05B5; Thu,  3 Dec 2026 11:55:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 38C2C6B05B7; Thu,  3 Dec 2026 11:55:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id EFBE96B05B4
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:55:05 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 7CCFB1606C9
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:55:05 +0000 (UTC)
X-FDA: 85503271770.24.7EA67D2
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id DCDE41C0003
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 16:55:03 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bf58sJB8;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796316904;
	b=bzZjgIqlTP3G0axG3ahRom1Pb+S1G03TsEpedBfhJw13ghpm3IDod4pqZoA/gxs1X7mnu1
	Kp69hvEBbzdidYbxTehwrGbtC5X/+lQzNGtUPFUZM1XZ8E6o9hxSq9Q8OLiwRadzhnzE+1
	tDDxBwNbFjcD5uL6Rsj6dH3yj4yqx6o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796316904;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uKKnjLHQemJGmzlLnyLLRwzCxFbmogCO3kbNgsmLDQs=;
	b=2pDPHsZt5UljZAbvYpsmB2eN+VePp4G9klhaKBrHEXW/TA786A4zTIDIU36xpHqKVxos5z
	Y2lnlsEqmV5Oz66oixR5WDfkHI8NcwExZedafK9nTVahxaqONWtkI+SrAFYdH+O6WGKhx+
	ghZ41rDcvCaeDU44csNBVHCiIa/hSpg=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bf58sJB8;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 343AC437FB;
	Thu,  3 Dec 2026 16:55:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4419F1F00893;
	Thu,  3 Dec 2026 16:55:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316902;
	bh=uKKnjLHQemJGmzlLnyLLRwzCxFbmogCO3kbNgsmLDQs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bf58sJB8/GYU6bsKeLtddJ/R2MFG3ZAlirAJRD7yKRTP1Ri7i1v4ZFG848sI4Qusl
	 tmbwEB4jqAsyB+PpzfWovha93Xt+OCBzxyPKbX/9JPbisQYRAbtH98r3Zg1uiKcrQg
	 acmW+UVivDI/+9LcJzoBdkFV5DjkxhUxy57dvt6CBc+DM3RSyE8oi6J6l5xwdN0hMm
	 c9Lt7Szd8clbZ2SjXZnHx2E/A63yKiLNUGV7IEMQ3wpWygF+U0/13vduELZPbxdYzr
	 v5TF3f1VfTrrymUc8v5n0sEGAAt2PGQfWFiSGOurVAQMy6O7231ow/+9hcTTNCfzq2
	 7wns0GXLkS/jw==
Message-ID: <sashiko-outbox-248221@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/fake-numa: fix leak of the distance table copy on
 errors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mike Rapoport" <rppt@kernel.org>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "David Hildenbrand" <david@kernel.org>, linux-mm@kvack.org
In-Reply-To: <20261202164612.1573222-1-rppt@kernel.org>
References: <20261202164612.1573222-1-rppt@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 16:55:01 +0000
X-Rspam-User:
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: DCDE41C0003
X-Stat-Signature: yrfurhjx56ci11g9yf7darsbge5hscw9
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796316903-992876
X-HE-Meta: U2FsdGVkX18Tw7exzN6DAOhzldtIWoFzpy3T/sQ7YSA6WgSJEVS6U4Ki8lhRpmmL1wdmuQ6YoGbB4TLck5kGt8cNqzNZuA495hCPWX4PeBrCnVJIPcmHltqyINZh2SzT2cxPrtXiNKU4q320fvn4V4FQcMFZf8nNS5InEkU0RWLJ9UISrlYR37t0Yb6UAKt4UigO7eO1RkN8OjCSjecjUMBjrpf6asGociuX2PitGM2+vyy3oMIgxPmT8cZtZRHiq4yU1QAGqy9wvFpimbVD7F64yRiYsNsAKHruE7letxXDqxLxJXDSlUFbQFE4R+G3PeSb3NN4MoIFT8UIAI9vfALo4lwQWF7ueoSv5dAHDq+4g3lYJZ9c026Vz0ZXiPYNGeJhQYnZqrWMLaMPxcDMojwyuXEMzJZcU6eM/0aCm+J46Y58hUVt0CAXeTOaYeT9j/ONHzRP2XD4PUKPHVdsfITHW5AKVKS+oX9sShsS1A7BEEz5ywgVrB/w9FGvU62HFZM+LrA51R4Ajc704R6AMTU8AJU5se1twG/u1ogz8CCwQT22nagwxGadsrXMNCKmXbIQIa4zDpi8trVE8z8l3KnnJAQM8N555c8kvHlx5LOKS6WQQMdyAJrqmCRjcsaFcNb797eoCcFbdBTx/Tw9oIBOq5hTECo0do8KDbpliJJ1l3PjRGWfyPeRoUxGb8MgA5KIxaHsk9blQK9D0busHmWdVy6jj8j27hQUxxQB4MNR1iBHvFDKFm0cHA88/uuREkWyYM56op8OPn4f5zS246n4YEibS7t3Z5eoHO6mkEO/tdhETxUZip0yJfmFbPwBt9NXXixmyy5F3F3StAflTL7NAN/plBSQxnulrW5MLpt1d1QXysat2XUydpQiONWatFAjaH13u27hQlIsp9ru4Z07EwpJrDCvCsMGr/WD3hGfIXxJsje8tbQv+KgS6xUNBzpDnxdRAqIP9GdMDsC
 bU6qNzr3
 CSBJVyxIJd5XGjzjMGhtzdYxx+4TFt9Mrhsjv3C4H4Iu/odkp8lVPAK287OhLZoAsj3B6lScZzJdWFCIZVGYhX9IMaWLR2l58v6TpNboSHL/YbhsPyokwCpUK+44FfPkzYjtrXy+esBWj5GpBQXuaSE7b32TOx+ke36m27ZRk8bmU3UEm3s5TopWrAj/KV566kgKyYnYXBJkPnmF+IVao16eSz9l2VEburCfXiEftTgCPaF8t1FR2fph22Dbx+jPp2kLFHL4Vo0/UOzTqn7yezl6uZd3Eklh+J6F5nsXbje5lmVQXJaiAqApLKrjWHrWCnMoqJ748hMCzmfb2V3cMGUaQi0pekY/a+lNeBKoeQJxLFUknplKfJ5lTyLoxZRz3FZgPEbvA5KnnHzGn3SQdnz2aarEa8Rvg8ofjPa6ikbPJIMkjddCgoqqf88RjSf5gQ2dVq5voIfIH5v9EVQn03WHSz9JYTOVLR9sTVBE2BoKQCr9WHhdYlLhQCaNS/g75fmVsvqggqTtwKNtn3l9QTvCTMYCcEoevGRA6C1yLUi/4rDPAwuKObEHUwrVn2o2pgvFoVsWG1XXIpf7sIPhsenclxwVvKW6pf1I+YbePZYFKYhY8KkK2oqSsHfbYHpyCyp1RwpcCGjnjEwtTRXEZLoLre1MmsYSO0tJpFwWX4KWCQd2xqvEts5fwHTungjGK+U2bx3tbKtyVLuWD7IN55fwPp1ug6JL/vo7FeCeuKezByWJI0l9DbP894u0MzvlSeKRFFYi5GnkBl2tmrGcRcMXxiOzIgDbpjsRBC3Ye6qdkf7myFv8om2Rljg==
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
- [High] mm/fake-numa: missing Signed-off-by trailer in commit message
--

commit 6fee39a2a55ee7144e4b3c511eb81670693a5b69
Author: Mike Rapoport (Microsoft) <rppt@kernel.org>

> mm/fake-numa: fix leak of the distance table copy on errors
>
> numa_emulation() copies the physical distance table before calling
> fix_pxm_node_maps(), but if fix_pxm_node_maps() fails, the copy is never
> freed.
>
> This only happens with numa=3Dfake=3D setups that fix_pxm_node_maps() alr=
eady
> warns about, and leaks a single page on systems with up to 64 nodes.
>
> Free the copy at no_emu. memblock_free() ignores NULL, so this is safe for
> the errors that happen before the table is copied.
>
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/bug/linux-96a473a0-2815-4091-910e-970513fa6467
> Fixes: 63db8170bf34 ("mm/fake-numa: allow later numa node hotplug")

[Severity: High]
The commit message is missing a Signed-off-by trailer.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202164612.1573=
222-1-rppt@kernel.org?part=3D1

