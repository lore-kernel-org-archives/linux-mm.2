Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 22E92606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 25 Dec 2026 06:32:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MzF7deNg
Received: by kanga.kvack.org (Postfix)
	id 094346B00EF; Fri, 25 Dec 2026 01:32:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 045346B05B0; Fri, 25 Dec 2026 01:32:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E75FF6B05B2; Fri, 25 Dec 2026 01:32:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C11D76B00EF
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 01:32:12 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 335C11605FD
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 06:32:12 +0000 (UTC)
X-FDA: 85581535704.08.DFE98D0
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id 7BA0C40003
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 06:32:10 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MzF7deNg;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798180330;
	b=jP1vFP2wBKsT9ukFmXIk7zQqJvCsYKb2Cr2dJiwSzSum9X2w/coq/BFwtIgmvSfff/nV+c
	xcUuLnV0gtEdNxM2bkeDz60pa//ges6AWis843Hy+GCYJGvpaC21uUw/eazq6XEZUCxY1r
	lvckDHgG1Y6ucJ5bXFMl3A3fV9UapAs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798180330;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=++WLc/CaSHI9vbiVedp3GB9hKGGkXnZ9DirFAJ7cLZg=;
	b=3PvCUhQO4wWSmfXOVBDDPpM9ndcOKTFQdjXoPDnMWOc/yBdFNBUwm2hBpTZ0OI0ByLPhNX
	kGLhvF+5SyzbyWJEVspKvpRSi6k+6mOSUy2QhOvAk6yc9AmmqQcz38zokOXUT5jJUrpHru
	vtVyet/gutgbEFBFSLjQqG1ZoaxD22I=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MzF7deNg;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CFC40600F0;
	Fri, 25 Dec 2026 06:32:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D8571F000D9;
	Fri, 25 Dec 2026 06:32:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798180329;
	bh=++WLc/CaSHI9vbiVedp3GB9hKGGkXnZ9DirFAJ7cLZg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MzF7deNgYIDGlIQXSjqXmeK+0ZCwaJdYYc1xvA+ovSdLBZgKRA4zVqm+eHTY1KQ+O
	 vbHNkzyo3SkzjcDb23fDUt4k80USz2NfyKm44Pc1aZKpq4re4qFKVlbfmqbnZBxbvI
	 Pnsp31sYADiV7vTp+/jft574F31XIy36bv9R0seF3cUPWiaNwX3/jteaqmYJj/ZRLy
	 WqKHFQhpvMe+bdmXU+AhkK2+1siti0M4woHehQVggKGRKuEmNkJIn66udqkwa5tzfX
	 xrDdUXwB1AJpTlZkyrh/G6q0ifANBKoeWqPJ5+ip1Jw+8PcFTHmDJ39bLxh9BLuAS4
	 yREcSn32Ii5yw==
Message-ID: <sashiko-outbox-287951@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/mglru: update vma->vm_mm's memcg Bloom filter in
 lru_gen_look_around
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vernon Yang" <vernon2gm@gmail.com>, akpm@linux-foundation.org, kasong@tencent.com, baohua@kernel.org
Cc: hannes@cmpxchg.org, mhocko@kernel.org, qi.zheng@linux.dev, shakeel.butt@linux.dev, axelrasmussen@google.com, baoquan.he@linux.dev, yuzhao@google.com, heftig@archlinux.org, steven@liquorix.net, suleiman@google.com, oleksandr@natalenko.name, linux-mm@kvack.org, "Vernon
 Yang" <yanglincheng@kylinos.cn>
In-Reply-To: <20261224063133.2723749-1-vernon2gm@gmail.com>
References: <20261224063133.2723749-1-vernon2gm@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 06:32:07 +0000
X-Stat-Signature: o91ktmts1xhkafswtcxf7y4o7zqm9sr1
X-Rspam-User:
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 7BA0C40003
X-Rspamd-Server: rspam01
X-HE-Tag: 1798180330-400653
X-HE-Meta: U2FsdGVkX1+swf7yKidZJLdl9rTbgbjAXc4ATYxFcLBIehz+dbPmPmQGbm8nHy9ocfqOaA1gbSE/U1kPoOeY/cIdmL+Mi426jf4gLfUFv65zU65rfsCTJ8Hx4Z/Xxrh6y7aW3SoNy+hf6FrMkj/PzefbR4Wh1pdiu0L+vw05XaLUotr55hFojZtdoPcocuoa5LzMldXVUZKS4F2cE+1BwwFWLEj1vFnTocvrPhyc17mIoMuBObgy3YDAaXAR8h48RkzU9qL5uHo3vpoeVtbCrDVLSs6fc9KjjD4h4odXzdEklxdgnjSWedYgNd9KetvhMU/ewZ3/Sdl7wIbmFHMCe1MIs/kjtfb+FH5UmFKpj7TnkTmWaN8d5nkUrzS00LyKomUXGdJvPj+ljiGY1j44VKF6dkAc/KD6sOuIy2LXQjSHfxRM2P2BPjlyBI3HNk7/RjL8vBxy98PpgKp157gN9M+hKZqivjqTiOW07Ag04JT/WBD1fs0EPo9p1x0JBCkdrYWY6D6rJayMJrPmqtSmj8zf1xKRglQJJ8+3a9AZi9nM3+nWyM+3QJCV8J2vHlkp3eMHk2ftOGxgEhJb4590RHD0HHyFHM6BzSIhIn1mntL9pobSx1n3iuE+HASU0KazTw2bZ1ut+p3NrUiBdQXSBBSkLqYzc5c1Vu3fZMUPppRhEFQzcWPmdvA8sTzz9nyAm5xBXUyNqppYjEFaDeXU0SZKe2A7bSJ5oY2+H1WXTxMmDl+sSWqqmBy9j+9gs/KNHgnxuWvDjFQtiWgUhBXIwSP5Rx50/6fDC21pbsTdD35aO7knUckHvrrKmODNLH2fCgd4Hv8zrck7NN0BwatV5oDCgxRSPZTg+PbZHhSkythkIrn7pOXBdsiLTjE9pZKMedLWSM7X7rCwGoCfAMnnQ6HWkY1t7UO4di3YtTkLIMvITTRaHhEiP5rfINxwVWojVCC7o3GEx8CK6gFyB5H
 aQuNhkqG
 0uNuA8vDhEp1nHVu6Fjk8vjd3P49evC/cB/oAU+KMiV+pFftu+ZmwSqiMfb7RI2aebT2Hmojn3/gaUuY+gjFhSJPSgj+V08ye9tgApZiNhLZNMqqND64sORXPplvCPvdedX3TB8iokxO3M4te32sti0OAq8KzA96aiOturg8ODdvrW1iyK9NdRHaGBp19QYCckB9RtqzwV560YJDTlOFMShOcAfGDMiFRXnAkSEYTOutu0QGQ3Sd/jCHfPmMlEHL9vE8uU9h2oVHuw1RP+JXqg2B07auG5UaR94Bm8F/y0UkhRXyNnsLeqmmZIbiLLdpMdGyT+aPI0bSmpMh8Eu91nnPNL5qrfLCyn8GqUokAAgADPDODu6M0pGerkhdZpgy0Cns89GK7nJDLe1XWFw+p6C/YJQz1ESgIDi0gvHqUkiTOEr1EtNv6qp1c+ffqpKMVVarLKEHjzAig9Vk1SJ2C81+yYR/M20uVuroraux4jc9hoP/Uo7ykc5UivO/lsODxnmuXUwXpM0MA328J/f4/KgG5smStbg9+KvYCeI0m7CpYjTnp0X6TgQjQLW3Vpmc0nphdRvpm9p8QesZ0LXcy0QO7Wtux2znVPLfWwqYv/3s6pL13OrrS0n06uH4aLI3g5UIp3NnCeF1XDGXiXK3SYuMqXls+NX6UgTHi92KIBJoA35tllE1GAZ0cGGdpw1ntP1NAVg9vCIy5ApLrclnAqzQgTo52xCQAVWS1eeDmG0zfCv+JZPsQjla4r7GtxPjhuDcTgSEeMR5DwC/NKuXT3jYNDVA7XIxScV/xwem25npeQF8fWf025El+8XMnTmNZi77c
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/mglru: update_mm_bloom_filter() feeds folio memcg density
  to mm memcg
--

commit 0d7c66530014084b85b66c64bddf78fa0f9735a8
Author: Vernon Yang <yanglincheng@kylinos.cn>

mm/mglru: update vma->vm_mm's memcg Bloom filter in lru_gen_look_around

This commit adds update_mm_bloom_filter() so lru_gen_look_around() records
pvmw->pmd in the Bloom filter of vma->vm_mm's owning memcg instead of the
triggering folio's memcg.

> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index ca2b39ccb1f35..d8e2930420fce 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c

[ ... ]

> @@ -4693,9 +4725,8 @@ bool lru_gen_look_around(struct page_vma_mapped_wal=
k *pvmw, unsigned int nr)
>  	lazy_mmu_mode_disable();
> =20
>  	/* feedback from rmap walkers to page table walkers */
> -	if (mm_state && suitable_to_scan(i, young))
> -		update_bloom_filter(mm_state, READ_ONCE(lruvec->lrugen.max_seq),
> -				    pvmw->pmd);
> +	if (suitable_to_scan(i, young))
> +		update_mm_bloom_filter(vma->vm_mm, pgdat, pvmw->pmd);

[Severity: Medium]
Can this pollute vma->vm_mm's Bloom filter with PMDs that its page table
walker cannot promote?

In lru_gen_look_around(), get_pfn_folio() filters adjacent PTEs against
the folio's memcg, so suitable_to_scan(i, young) only reflects that
memcg's density.  On a cross-memcg VMA such as a shared file mapping,
update_mm_bloom_filter() still inserts pvmw->pmd into mm->owner's filter.

When mm->owner's memcg later runs walk_pmd_range(), test_bloom_filter()
hits on that PMD and enters walk_pte_range().  There, get_pfn_folio()
filters against mm->owner's memcg and discards every folio that triggered
suitable_to_scan(), wasting PTE scans and page table lock contention.

Until walk_pte_range() and lru_gen_look_around() support cross-memcg
aging, skipping the Bloom filter update when mm->owner's memcg differs
from the folio's memcg would avoid polluting either filter.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224063133.2723=
749-1-vernon2gm@gmail.com?part=3D1

