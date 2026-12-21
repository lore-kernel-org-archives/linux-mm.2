Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7AC16606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 01:25:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NHmEXAzT
Received: by kanga.kvack.org (Postfix)
	id 920136B05B1; Sun, 20 Dec 2026 20:25:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8D0D16B05B2; Sun, 20 Dec 2026 20:25:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7E70A6B05B3; Sun, 20 Dec 2026 20:25:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 55D246B05B1
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 20:25:01 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id BBF5641316
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 01:25:00 +0000 (UTC)
X-FDA: 85566246360.03.37CA12E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id 0CB1BA000C
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 01:24:58 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NHmEXAzT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797816299;
	b=0cSzbLzdylcJeT2+ABOVsIBeEEbd7dDN8jS9eWq4p5377btqPArwdX9Xrmjvsp2svPrj/I
	7AOCMFm6JQq87Oqn7RV7oy+RtB/lSoJrPhzNpV2gMNBlbK6CT2WC7CNn6U68q8fv9e7G/D
	Tx26W19Gjn5siNdDev2PcEsNhv2SROg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797816299;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lQlpzZr68f/YcefKpqi0ID3+C7tAtWdGwyunsTTyeTQ=;
	b=XGiAciglXlOM8/i6x+1U9ypqLOhiMqzFqObEeQZyhhY2O0Zjfeetiee59lRI87l+mc4I3y
	iXnPSVd6PGy9w+lbVQxgmPQg7sOKJaYIAsftbHzeZANO89/oCxVHAS8GALZhmxdMKS3lpX
	jKmshDHEZIky9G44d+HikUPmJR5TBg8=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NHmEXAzT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E088A6111E;
	Mon, 21 Dec 2026 01:24:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C29131F000D9;
	Mon, 21 Dec 2026 01:24:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797816297;
	bh=lQlpzZr68f/YcefKpqi0ID3+C7tAtWdGwyunsTTyeTQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NHmEXAzTxPvbvxAqaIWlUCrDpmFAgtc5S7obCDyAOnBUuEDU/AnDKEk+Zfa+l/Mue
	 DprAYWiol4GebGN4WXRbVk/Cb86ETZ/giKXuMJ/MoMY8wleuE3GBADLUyQmV/FGtHC
	 rN6xj7rj1z1EdMKt8ZQEsh0etnK7Bu/nHWFp00k1KEPgUto7YkLxhtdOthBlk0avk9
	 5t34S2tszTh3owM5CUHFmyshQVrzPlaSn/mr5hkRodKFuDHYHY7Bp0NFN1hj2+Kq5i
	 L6nOysshYg5jKRzhIFdSMMbi/SWntNhQSra3PxUPSKHsl6weQ5438R1XbO2++L9E7U
	 T/rzmrSzKRagA==
Message-ID: <sashiko-outbox-280807@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFCv1] mm/mglru: Remove protection on prefaulted folios
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gavin Shan" <gshan@redhat.com>, linux-mm@kvack.org
Cc: david@kernel.org, liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com, akpm@linux-foundation.org, kasong@tencent.com, baohua@kernel.org, qi.zheng@linux.dev, shakeel.butt@linux.dev, axelrasmussen@google.com, yuanchu@google.com, weixugc@google.com, baoquan.he@linux.dev, baolin.wang@linux.alibaba.com, peterx@redhat.com, fdeutsch@redhat.com, shan.gavin@gmail.com
In-Reply-To: <20261221010121.157247-1-gshan@redhat.com>
References: <20261221010121.157247-1-gshan@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 01:24:56 +0000
X-Rspamd-Queue-Id: 0CB1BA000C
X-Stat-Signature: 9jaftdtjwojecpbim8sksisstmogda8x
X-Rspam-User:
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797816298-166148
X-HE-Meta: U2FsdGVkX1/SuxRI4yJffGpn390wqjXMrjO+6LjEXPsyQMASTbaWb2YQcZ1zKlWv6lJCG969iFa1Av5J12FRTDZK2EEnBDUkvNoGzUKecNXlXQhJ6Mt3CWhthljkCe+5mKMyWkgLNTFEQmGJUfYxFOnsiCmSh19VfrOk5qF4t2wX2EQS5toIshIntHffGLHRYVtYUe0A4RZS+f+6GuEXHpkfoCFcVC9qvXeKIkpM31hEmREp13YSeamyiVqvGUl1LjmiHkt7YPs/pw8mM9dBjcVYxAHp3pRDYCmJLdxRnVXbvL30syMavGNgQxX5W9jyGfiej4imZqimRELvEFHEbePef2bAVKUakKJa3rfLn2InMGvEn5J6/dHU76BnReIGGnFdicVr3PChNm1bMveSWtd8PBi7ODCj5z/3lXZJXkpt4ZsIw5fT6qZPGN/BbWx81gwIzubxYFTfUSlqoVeqBnnaT4SRBI2H53bAwMabimtOZWz4U3WbvJJRbySNqyY8bczU5JVsk93XxbWt7O8zH0MXM7XeMR84UDYY8zE9Gokp4Tm5fZTEFUSal/ub5aSMHf+ZG+oMByRAX4oLQGx6eP6O3x/YaatnHyiZVG7CFfUVrVF3XUksUoondi2f2dwDgGD5fSbdu4R/s6t375H28XxfI00aRcn/sQsdQkXaLFPkvq3R3yFWMVUROH+DSFQvsao0YQQ6KEIkP35j475SeZHHwnIegyne7tNXGMHBJ3Wvb5bC1YKSfUxAn3eLrmiBwK6CcaQZ5dfPvDAJtRqNB4WBavCgKJRsTUu3MpvoIKCExrm5Cp2uQB6I2+vlCW1sHoaoKvVd8bXnzaxzturU8DAiJhrh3CvuD6PHD6RgejdYNlaNjLXM4OEHfEkJPRJeiqQcbw4+b2n8DgIIxvvL9TukjOOPwy+za5uyEFrabOVo5tuV2DH5Qzbpr9QpJ2RhG7lduJjeS7bKgCqtmzc
 AyJO4N7L
 lR79QuXgK6aaRlQI+iXm6gtJymutfNra0vq9rPnhDv/vtfXeo2zYosSSzdeekusXAQAr11/dd4SvopYVAt1i/bV1AOKAn+oKLjG7r/ZaZnds/rFaNtlEBApydexZTNSAFE+D5Yy0ydN6gv6I8vkWEBJUTJFOJ6cPc2F+/nI7ygk2hOXBRFmO1C5Bfl2wNLtmEWx/vxsLiQdN/q8eVWUmMBQq/Yrgk3XsiDMabRsNQmbMSMMtXzwFia/DBiRmD8DuRAQu0urReXPO+mSR0oGorwWhNNz0pC3fCDDqkvRFks4xOiZEmY/EAJYppS7ckyLpvs51MJwpC0xIcuL0GglXRIJ6UF02FeD+0KjBZIscVYIn8ur82DNmbqYWuVW69jh6Q8xdBYXA7l+tAqX97viiFHRGncgzbuqrJCsK1OOQ7TEf4x2FUfcCLwuUHZjHAFPGv+bGZPRcEKFlvxXTuMVOp1cGKt3q1ucRJDS0F281le5MfISGncC9WajAwQqz0vcXrdZHnXUiJQCyeum75ptfBBSTUTfEAYeNxcCsbkdB4zQ6WBRm0NkyPcvwPYDch6NP+lrekPe246vyKyb0WmWs+GAFvlE5ueEYBC988FsFZX1bOy83NhyFw0Q38Lr0qTHoNTt2FZznAqMvAC7AwzL2TmQCoaFOMQZnHZM5HmzTObKLMp3tUh1wDrNQ2UxQD89E+6x8/USN66kF2QmF6TH6XNF1K4QKf4muuMNVubYLhbsTaiFFXIdTyrWN/CIrejyD4sf44gyrNIDuzNRiya9FF5zAuVFeD9JiZ/DwoG4XmAQswWr2E1Cuj4pKrqU+KoATFwM681ud5t0u181NgtmqeLCjjUQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm/mglru: incomplete revert leaves stale refs check in
  lru_gen_set_refs()
- [Low] mm/mglru: lru_gen_folio_seq() diagram contradicts active
  generation logic
--

commit 91d595c8548423171ded5e3601eb7332cf7216e3
Author: Gavin Shan <gshan@redhat.com>

mm/mglru: Remove protection on prefaulted folios

This commit stops calling folio_mark_accessed() on newly faulted
non-workingset folios in folio_add_lru() and stops treating PG_referenced
like PG_workingset in lru_gen_folio_seq(), placing prefaulted folios into
the oldest generation.

> diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
> index 71fa0596ff6f7..fd10b03a19e15 100644
> --- a/include/linux/mm_inline.h
> +++ b/include/linux/mm_inline.h
> @@ -313,7 +313,7 @@ static inline unsigned long lru_gen_folio_seq(const s=
truct lruvec *lruvec,
>  	 * +-----------------------------------+-------------------------------=
----+
>  	 * | PG_active (set while isolated)    |                               =
    |
>  	 * +-----------------+-----------------+-----------------+-------------=
----+
> -	 * |  PG_workingset  |  PG_referenced  |  PG_workingset  |  LRU_REFS_FL=
AGS |
> +	 * |  PG_workingset                    |  PG_workingset  |  LRU_REFS_FL=
AGS |
>  	 * +-----------------------------------+-------------------------------=
----+
>  	 * |<---------- MIN_NR_GENS ---------->|                               =
    |
>  	 * |<---------------------------- MAX_NR_GENS -------------------------=
--->|

[Severity: Low]
Does this diagram change contradict the active-generation logic right below
it?

For PG_active folios, lru_gen_folio_seq() still computes
gen =3D MIN_NR_GENS - folio_test_workingset(folio), so only workingset foli=
os
land in the youngest generation while non-workingset ones land in the
second-youngest column.  Removing the divider and PG_referenced label merges
both active generations under PG_workingset.

[ ... ]

> diff --git a/mm/folio.c b/mm/folio.c
> index 7a3394e7c5dca..7d37ddaa32c27 100644
> --- a/mm/folio.c
> +++ b/mm/folio.c
> @@ -501,19 +501,15 @@ void folio_add_lru(struct folio *folio)
>  	VM_BUG_ON_FOLIO(folio_test_lru(folio), folio);
> =20
>  	/*
> -	 * For refaulted workingset folios, set PG_active so they
> -	 * can be added to active generations.
> -	 * For prefaulted file folios, folio_mark_accessed() sets
> -	 * PG_referenced so lru_gen_folio_seq() places them into
> -	 * the second oldest generation.
> +	 * For refaulted workingset folios, set PG_active so they will be
> +	 * added to the most active generation. For prefaulted folios, they
> +	 * will be added to the most inactive generation, waiting to be
> +	 * promoted if they're really active enough.
>  	 */
>  	if (lru_gen_enabled() && !folio_test_unevictable(folio) &&
> -	    lru_gen_in_fault() && !(current->flags & PF_MEMALLOC)) {
> -		if (folio_test_workingset(folio))
> -			folio_set_active(folio);
> -		else if (!folio_test_referenced(folio))
> -			folio_mark_accessed(folio);
> -	}
> +	    lru_gen_in_fault() && !(current->flags & PF_MEMALLOC) &&
> +	    folio_test_workingset(folio))
> +		folio_set_active(folio);
> =20
>  	folio_batch_add_and_move(folio, lru_add);
>  }

[Severity: Medium]
Does removing folio_mark_accessed() here also require reverting the
folio_lru_refs(folio) > 1 guard in lru_gen_set_refs()?

Commit 6cbdd9726fb5 ("mm/mglru: use folio_mark_accessed to replace
folio_set_active") added that check because folio_add_lru() pre-set
PG_referenced:

mm/vmscan.c:lru_gen_set_refs() {
    ...
	/* Promote on second access */
	if (folio_lru_refs(folio) > 1) {
		folio_set_workingset(folio);
		folio_set_lru_refs(folio, 0);
	} else {
		folio_mark_accessed(folio);
	}
    ...
}

With newly faulted folios starting at refs =3D=3D 0 again, a second access
reaching folio_check_references() -> lru_gen_set_refs() sees refs =3D=3D 1 =
and
calls folio_mark_accessed() instead of setting PG_workingset.  evict_folios=
()
then resets lru_refs to 0 before move_folios_to_lru(), so these folios land
in MIN_NR_GENS with PG_workingset and PG_referenced both clear and lose
workingset protection under memory pressure.

In walk_update_folio() when walk is NULL, the same guard delays PG_workings=
et
promotion until a third access and leaves stale refs =3D=3D 2 on the activa=
ted
folio.  Already-workingset folios with refs =3D=3D 0 also take the else bra=
nch
and spuriously call folio_mark_accessed().

Restoring lru_gen_set_refs() to unconditionally call folio_set_workingset()
and folio_set_lru_refs(folio, 0) once the initial unreferenced check passes
would match folio_update_gen() again.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221010121.1572=
47-1-gshan@redhat.com?part=3D1

