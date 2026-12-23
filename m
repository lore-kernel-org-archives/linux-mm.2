Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 70D65606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 02:53:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PG8AulRV
Received: by kanga.kvack.org (Postfix)
	id 0DB7D6B05B0; Tue, 22 Dec 2026 21:53:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0B2DD6B05B2; Tue, 22 Dec 2026 21:53:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F32206B05B3; Tue, 22 Dec 2026 21:53:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id CBF616B05B0
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 21:53:01 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id AFA51C0483
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 02:52:59 +0000 (UTC)
X-FDA: 85573725678.08.51A9209
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id 1B80D80005
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 02:52:57 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PG8AulRV;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797994378;
	b=eczerm4gL3/44LgswwNV4ed72QMDmUMeJyvvaU7iCEjO2nJgQStglZvppaQMCj9JhPZEKt
	ZT2FcIftQY0y3k0bZwoVIeE6N3owavRg8wZfVO1zFCx/HiE1nyd12EHP02/Q/uNJg8x01W
	NkgIG8EA2aposP5iqGtilV5+JqGFryo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797994378;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FYEHab7GkXWk7u25mrKZJMyTGxAAoXIFhazazh/Iu+Y=;
	b=yFjwc8cOBnYoMBsb2LRwGFUTyVuQ0t8nB5VRTWKUkmvJYDqKvIn0QfLtTaI2U79vZbyVQu
	Mdt5RZQfRiVMBpH8Gujpdw2pH1vtoHG8Z1/6P1e4sMBIxBgdLafsHOMWeIY/5XtYgo7k8Z
	k0YOsUrAcuPtkd/c5r0Ef45o4sH7PoQ=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PG8AulRV;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AF9666122E;
	Wed, 23 Dec 2026 02:52:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C01F61F000D9;
	Wed, 23 Dec 2026 02:52:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797994377;
	bh=FYEHab7GkXWk7u25mrKZJMyTGxAAoXIFhazazh/Iu+Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PG8AulRVWugBR18X0azpj3P0eplZDyJ+YY8+2Xh93i+lY+LpLfQ8Gw4pAkZugd6Ni
	 ASnihftVJGO1glHMImv5yeGCo3ymEMIIdnqxtAM1YCmWEdg3jmuJSitZE9lI5TnqTx
	 8uATpnICpFSTSLeJ+6TUib8BOtUUiqaONWOIcXTa+/Z4N7vzv1Y7EkssFUvmv5rken
	 QeiX2ZAqyafQco4Bj3hzV0cajdyIKjWYInrKvRnIM6Y/jIXB35/KxJLMa4tDaS51J0
	 pfcNOr0uZ4sHdAf2yqkBw8AyUiq9Wx4b7pfexJP/DxKAa9b6ebE/SmFexT1grUIkIS
	 uL/V/eTUrnbYQ==
Message-ID: <sashiko-outbox-285295@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 05/15] mm/swap: introduce swap device iteration
 helper
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lian Wang" <lianux.mm@gmail.com>, linux-mm@kvack.org
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Chris Li" <chrisl@kernel.org>, "Nhat
 Pham" <nphamcs@gmail.com>, "Baoquan He" <baoquan.he@linux.dev>, "Barry Song" <baohua@kernel.org>, "Youngjun
 Park" <youngjun.park@lge.com>, "Kairui Song" <kasong@tencent.com>, "Jihan
 LIN" <linjh22s@gmail.com>, "Kunwu Chan" <kunwu.chan@linux.dev>, "Kees Cook" <kees@kernel.org>, "Gustavo
 A. R. Silva" <gustavoars@kernel.org>, "Thomas Gleixner" <tglx@kernel.org>
In-Reply-To: <20261222102026.16f384397572-6-lianux.mm@gmail.com>
References: <20261222102026.16f384397572-1-lianux.mm@gmail.com>
 <20261222102026.16f384397572-6-lianux.mm@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 02:52:56 +0000
X-Stat-Signature: mgsdb17kniyhpb1wudrkqf8fz1n375cn
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 1B80D80005
X-HE-Tag: 1797994377-653757
X-HE-Meta: U2FsdGVkX19gcQTlWmP2gfXgXvaaqWM5yT9VmZkWKEkHNx+vjn8IVxIRqKdmTLh5EfBj5butp/8wUnSo+QOAhcr69mha9OVvAs7y5mopV6OGTn6ZSBDtYWISjF9rDOj+GgFP8pDT5JAwOEjgxR3u2Z7LCnhL5VMmM3TUCl6gQdsh2w7F8o28dtCx4ljpht2iC+7n3Py3GAGnJT8wJcjxMN7QbGFTrreaTBri5HBpWRfZICtuDs4H4Qk9xembws3nkCa9moWQ28kxthpHMOkiCtK7PHQt01iK0VtkzuEFZjAIznyMPNi7HNVptlwC254KIvyYmZhJki/HRCoRvnFDizy+boNS+oo0zlrSrBiVOMdJweSzTPETjF1RfLs2SlVMyIzuYGuZksB7IwHQuQIYDeNyUBJDn37ektjKztVquVA517bCntDCbM4HXUkNcihsxpMWpdzH+622/jy057+P/f8KJ7TnT3SexIn8xQBPz8HhZQ6RqjSgW1EBY3QmdzxX59qb1ReO0FESZDc0giJc6GSIidAkstStinmEXBrAjvBoM7H/LKsw2dw3q++I7xjOqx6JnVTs/5kVQz70b4LV1bJNJxUJjDz8hBjQ9cXR438zst/2afZZg79mpAr/x/I3+dUJkqGsS1nQJ/U/cjJFg0VXw9AQ/fQMM+6vpgxpFPMtAMgSKIPWIMrqCS+KMKo0s7miVWAMIyZci25Xoecxs61d1gxKBh441C8Gp8CpaY5nc1x3VBjvogTAd8JsuY5r+JbOOmt23U2Y0bCuLEXcXYtHs1ILrGGD2Fs527M31sC1MWfc8a5Xwayio163hQOT7d1/FX7ti9fU8/yuCB/XYhj8D1gsV7mqIgHuC0UvEI7lWxZwAWISTkV8UCEUPVr77xjq2WLxhAyjlW09m3lukvVaTeKF6xW2Guo7/oaqfSTVOQVOg11p8bYBzpytBc4+tVMC9BWgt4QUE/mfxTf
 38hIywOn
 Rdtge7Z/konr2UrDNPsagCa1PQ+UCBhHkqwjTiwZUGj/vCA8PR6qbWjsAnL7zg18Ks9T3GXfZBfewa+ff+nQ75q4HkPgK5PgEms5E0/0kZDf7GcY4P2hvQbCjh1NhETDRnvKVIIg3ExFuUnD+s+Fgr8+MSsKY8nScLluiQkqH2yDjFIrdgH3ltUwp2LbjJOg6paZIjLlp9Rl2jAoUp+FUCU3l8+gQaDcINlTC+i3qyNMsfOMGwrCzP8/2LCrLvY+9jZzjqw/b0dueTLnXALSRvjT/jZVg3svj796KYMFhwFXYs0exRNrwLnQY0QWV5xdhK1G1dYkv2+RMWVEDHKyURqE6I2+Q1+Oxh/jOdUesMpgOUIouKJPcq1Pgt+N54grxuhReIV72dqJmMi8jzqfykIdaweE3rEayfpxbFC7WJ3sGB4qmsyfT16TKpXflwNRADUQxmqP/u1VuRkdjzjFmrsfSVaWxx0r7FImuLt6FmrLVZ5TI5XYrdmJCt7qUj/hB2EficfSCnDM5GMfYJtdN99NSDAzKKH8LaXga3K/boK1JYNT124MAPJjMKDNRdPi1elpwIdGrJSVFR4Vd8F/KLl+zZocaAHo4GbzWe6xIQrcreXWlcxX/mUCCgK+SX0n/geBujZ6rHHhkYql5zIz7fOYrN8rYQ6L290xGNLkSZljbYVxVneIj/xXORGBAMysBu16RjxxNiqxEBG/ZxYgsfJxDrGWDsxX1cj4s8xVFXdAwDgQ5WqpY+lZpCtGbJ+fjS44euEsTgiaxoy7T9wLJCaq1tPf3gtWin92oAIpBOCof9MZc2Ifr9F1714G+oZbOvBBh2zS6bs4IU9d0HHufvBcJ6iR5A6NmxkAOrHF7j2QFDzcJfaARR0jzUg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/swap: unpaired READ_ONCE(si->flags) races with unmarked flag
  writes
--

commit 2aa82c536b241e90f4b0b92104f0cc313333b7eb
Author: Kairui Song <kasong@tencent.com>

mm/swap: introduce swap device iteration helper

This commit adds for_each_swap_dev() and for_each_avail_swap_dev() helpers
that iterate over swap descriptors under swap_lock using READ_ONCE(si->flag=
s),
and converts hibernation lookups, drain_mmlist(), and si_swapinfo() to use
them.  It also moves the live-reference warning from __swap_type_to_info() =
to
__swap_entry_to_info().

> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index 46f7eebfce2d7..f1eec98a8ad48 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -106,6 +106,41 @@ static DEFINE_SPINLOCK(swap_avail_lock);
> =20
>  struct swap_info_struct *swap_info[MAX_SWAPFILES];
> =20
> +static inline struct swap_info_struct *__swap_iter(int *i, unsigned long=
 flag)
> +{
> +	int _i =3D *i;
> +
> +	lockdep_assert_held(&swap_lock);
> +	while (_i < nr_swapfiles) {
> +		struct swap_info_struct *si =3D __swap_type_to_info(_i++);
> +
> +		if (unlikely(!si))
> +			continue;
> +		if (flag && (READ_ONCE(si->flags) & flag) !=3D flag)
> +			continue;

[Severity: Low]
Does adding READ_ONCE(si->flags) here (and in si_swapinfo()) leave a data r=
ace
against concurrent unmarked writes to si->flags?

After alloc_swap_info() publishes swap_info[type] with SWP_USED and drops
swap_lock, swapon() updates si->flags outside swap_lock via plain
read-modify-writes in claim_swapfile(), setup_swap_extents(), and
SYSCALL_DEFINE2(swapon); destroy_swap_extents() also clears SWP_ACTIVATED.

CPU0 (swapon)                     CPU1 (sysinfo / hibernation)
alloc_swap_info()
  lock(&swap_lock)
  swap_info[type] =3D p
  p->flags =3D SWP_USED
  unlock(&swap_lock)
claim_swapfile()
  si->flags |=3D SWP_BLKDEV         lock(&swap_lock)
                                  READ_ONCE(si->flags)  <-- data race

Marking only the readers with READ_ONCE() while leaving concurrent writers =
as
plain read-modify-writes still triggers KCSAN data-race warnings and risks
store tearing.

In addition, alloc_swap_info() reads swap_info[type]->flags without
READ_ONCE() under swap_lock while a concurrent swapon() can perform those
setup writes before acquiring swapon_mutex.

Should the concurrent setup and teardown writes to si->flags use WRITE_ONCE=
()
(or hold swap_lock), and alloc_swap_info() use READ_ONCE()?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222102026.16f3=
84397572-1-lianux.mm@gmail.com?part=3D5

