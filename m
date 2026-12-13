Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 721F0606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 09:31:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YRX21Mxi
Received: by kanga.kvack.org (Postfix)
	id 6F8AF6B00EF; Sun, 13 Dec 2026 04:31:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6A9256B05B1; Sun, 13 Dec 2026 04:31:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5BEDE6B05B2; Sun, 13 Dec 2026 04:31:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 33B3E6B00EF
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 04:31:16 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id A4A171A0CEE
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 09:31:15 +0000 (UTC)
X-FDA: 85538441310.17.D5B482A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id E278F1C0003
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 09:31:13 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YRX21Mxi;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797154274;
	b=e2BjMQuqk1ILjUW5pTM5rmcXyQtoGkAPpQeBKr5EEre1ae80hIwzS5IgPH3T0fBjopmQDp
	DS1icFyEY5aDypLhVtdrXS033d+AGpsBFDo84DOJDDtSiJ8orZgaGqpaEoglZODOY+Zf1c
	Glj1UiaBdNDN6K3oszAzey+6FYzSAOk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797154274;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zHqwcrh4v/6qGn9MUEA/kFd9TuglwvVYGVG9umzWmyk=;
	b=O139cwY1tixlV6+3z1NC5zTOgzFBdHpr/1IlMWS2sC8ZeqRJc8giK2ulseCz+o4+hJ2eGG
	nW0VGO4Nu/ldTYDU/WqNgQEpSvyvTxYAM48WHak0Z8LhqG4BYGeyQjxhfGAI+sBAxM7n1f
	+IUNb//XzDQHv6szFtC3s1SHChA201E=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YRX21Mxi;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D82604470C;
	Sun, 13 Dec 2026 09:31:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42E641F01567;
	Sun, 13 Dec 2026 09:31:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797154272;
	bh=zHqwcrh4v/6qGn9MUEA/kFd9TuglwvVYGVG9umzWmyk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YRX21Mxie60YyAsj/WBa9a722U4EzP3jgxIyKN/FSh9BGer4JoONIZgrhBKCcGePr
	 zn9qOZVuCzqTMlrMuGBc9mhRg4SmWW+Z2n1rOsR+fz4MwG6n+cLo2Mf4SyYZVaw80g
	 zCU2IlCMkbbcZ7gBSc2sq2Aw8uRfQ48qZHlLlVwkgcxYsK48Nlh0KOJewtu0hrUcn+
	 8eHpd6VY72TVm5S1r83j+CMaUBOBXqigknefQqHOZYK6wbMv97/Fmg59Z2lJaLTe+y
	 N4ttMsVIUVgM5DXrEShucC0w1kf9F8Zu+D5/E4fMIOalZIR6C7rADddWoWbE9EUq4X
	 Z0Tiv3qFUS7Mw==
Message-ID: <sashiko-outbox-266563@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] mm/hugetlb: exclude pending charges from the subpool
 minimum
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aveline Noir" <jm5905938@gmail.com>, "Muchun Song" <muchun.song@linux.dev>, "Oscar
 Salvador" <osalvador@suse.de>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "David Hildenbrand" <david@kernel.org>, "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Usama
 Arif" <usama.arif@linux.dev>, "Karl Mehltretter" <kmehltretter@gmail.com>, "Ackerley
 Tng" <ackerleytng@google.com>, "Zhao Li" <enderaoelyther@gmail.com>, "Jinmeng
 Zhou" <zhoujinmeng@bytedance.com>, "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, linux-mm@kvack.org
In-Reply-To: <20261212-hugetlb-subpool-pending-v2-1-1be9842c3842@gmail.com>
References: <20261212-hugetlb-subpool-pending-v2-1-1be9842c3842@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 09:31:11 +0000
X-Stat-Signature: 6wes5qkhyfxan3u35ere3jyhxu3jb1p6
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: E278F1C0003
X-Rspamd-Server: rspam01
X-HE-Tag: 1797154273-761526
X-HE-Meta: U2FsdGVkX1+J4I3Z8Qm1cpaL0AyxhCfu09g1SZNPoXlzcNhEHr8kYSM8D6CjNhSuIIPMHXatcwG6y6Kbc5yqxHf1GUeBhMOznlXKZ2WYcqv3y7JhAsmD+2CJ/6nOph3B6FrkAWvxWYrRGiatZ24yj8iSIqC4UyQExivX0pJkPZPCY5WDNdNcydSHAW01oaOjAbkhAYg6YCWhCxMuWHehD3d/d8sUWEBdGlau7gwgJK3zrReSfsvbHIWzsNxwaFuC9ayUd8lvVPXF9/irO7Epgp0pJUiL3G4Pu70wdKIZJIFaOugAFEC82IjyK2fM9V1HIIyxRElxpqmeGL0LN3bYFlfDqv2Wjr6Qyp3hYmLPSmjKZkXDURH8WQVqSOZmuZx9tIgDZttbHwIx8mr6uE5nlNUb5LlWMQQDTFxx1BPA/WNlE5uWHS0b30lHRZORcKReiaouRLTrAkWakXh8G8cwnv77VpKb9n1+PBNfG04EjApwyfTgezvVyawxkDchs4zL0vEZioYi/9kUCLQtTHnRgOqCe7mH1UboslFAG2KAkSyIrE2Zt6k1OJ2/ZsUb1+5k/9x1M0ASYzpYwxGnPZKttvEJxOgSEh5JpXxRD03q+sUQ+IEiyAE37OTomXsE0bFOw5T13EsamCNoQfgP63M7rwgttxnNPmXar1U1v+WeNqm8IsLjxIX2aynFGjRdxQfiP/saYzDpk6smzI1JL1P74od1qEIK8WvboytLyFs0yFh950heswDuZtN80/fZzCSmAcdhD0tB7jZ4COtczTNn6qz6a5qbeSoUCvPo3Fsu/ATjwreoHAZgrDD3e3aYeFHZfmBP6+gzLerYId1qkgtbQ83w/SRJVVXd0IWJNQzzEVPvzu03WsVN5AgG01XL3JF7xksjUQIBh2XQ1Wf2mSq9vYbqjqfszhEDDeuYBjcHMR7LcJxvNBq6epDSsgJcwi7w3B6qDRO4neTiDwJC+8v
 Ygk7Mm37
 OWC17JUq72umEbCczBv98XDKShFJ4UFH6zNqPl25J0ZrMyyVdfe2lEu7VWdY+QUIVtH2BXfOS4pUHXlGkuikZAnTK+i+LMMSINteqOPrLAeo88AsXLb0LIwd3jyZpEkgPuBqa7o0MQPuxQXTDlXEWr4iShHecdMkuqavSx01HQaOujNeAkE1B277h8VeucoLZofEP/SpxCVo7bVOQmcAaKNEeuATIZ8AME2/BSR+SR9dOfU8pTGR15Op37t21FtnQ4b9TMZxJ+1P5OT9qXcHf+4obsiM8ZC4xfOsBUx6HZ7bX8jO5Kq3V7D2QnPEuQMN9nRllCs1IQepxsV1sIRD/NeVbLAbsOElkD1ZFBPcQuNOLTGTO0/6xkiCLTFPmf3zw1/x5upXcbq8KzYS2xEcjxRKCq5cJIVC4no0OgeA83cDojJg97vyqOb49U2MuwMrPq2SE/3GNhAI4/ng5fuXlmYZV9YYDlfDVZ7rk6rfPLtXTmLByojU82T6Z+85hF+trL+wi8QiS4hFWZjoxlUqEA3FHdUjh3goYxG9qgnT1n4E/zdLbQ1rf8D/cBKPRbemVKSZxpD3R4B6bWKiNRxxD8QbWESG0VcMfSM05ISjWDon/j19BSMknm0d/DfDtl23BIckeyr0brRXzHS6eCwvzzX7C2d7D223HZP62+e52PCZwSY1juchSJNRNYc2gwlvvX4b8Dv4ONgCfmZcgIqCTiYenLVjD/5fGzY4ulHR/Sk3AGsl/pijVxrXIf90Ma5Sv+0oBojgRhIrzz9jb/ES0OopYPWbpreoPzO00/Qn5UdVP/mpNlCdHRMvJSnBgFSJlyes7qh39KHtianEaYTDBbYLfmjj+fmb6HgzTDCuPm4/e21p36rm1ITw4VA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] mm/hugetlb: leak pending_hpages on failure in
  __alloc_hugetlb_folio()
--

commit 1480ab6c89a4258c2dbac55a907126b6912fa1a3
Author: Aveline Noir <jm5905938@gmail.com>

mm/hugetlb: exclude pending charges from the subpool minimum

This commit tracks unbacked subpool charges in a new pending_hpages counter
on hugetlbfs mounts with both size=3D and a positive min_size=3D, moving th=
em
into used_hpages via hugepage_subpool_commit_pages() once global backing is
obtained.

Link: https://lore.kernel.org/20260927170103.2381-1-kmehltretter@gmail.com

> diff --git a/mm/hugetlb.c b/mm/hugetlb.c
> index 0c9e6a255ae4a..2e43cd09be2cf 100644
> --- a/mm/hugetlb.c
> +++ b/mm/hugetlb.c

[ ... ]

> @@ -3285,6 +3326,10 @@ static struct folio *__alloc_hugetlb_folio(struct =
vm_area_struct *vma,
>  		goto out_subpool_put;
>  	}
> =20
> +	gbl_reserve =3D hugepage_subpool_commit_pages(spool, gbl_chg);
> +	if (gbl_reserve)
> +		hugetlb_acct_memory(h, -gbl_reserve);
> +
>  	hugetlb_set_folio_subpool(folio, spool);
> =20
>  	/*

[Severity: High]
Does this leak spool->pending_hpages when hugetlb_alloc_folio() fails?

On a mount with size=3D and min_size > 0, when map_chg is non-zero (for exa=
mple
on a MAP_NORESERVE fault) and spool->rsv_hpages is 0,
hugepage_subpool_get_pages() increments spool->pending_hpages and returns
gbl_chg =3D=3D 1.

If hugetlb_alloc_folio() then fails (such as when the global pool is
exhausted), control jumps to out_subpool_put, which only cleans up when
map_chg && !gbl_chg and leaves spool->pending_hpages incremented.

Each failed allocation permanently consumes one page of subpool quota until
the mount returns -ENOSPC/-ENOMEM even when empty.  Because subpool_is_free=
()
now requires !spool->pending_hpages, unmounting also leaks struct
hugepage_subpool and the mount's min_hpages global reservations.

Dropping pending_hpages in out_subpool_put when gbl_chg > 0 (sharing a help=
er
with hugetlb_reserve_pages()) would avoid the leak.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-hugetlb-su=
bpool-pending-v2-1-1be9842c3842@gmail.com?part=3D1

