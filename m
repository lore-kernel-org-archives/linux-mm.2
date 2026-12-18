Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BB489606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 13:37:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XBpLfnAH
Received: by kanga.kvack.org (Postfix)
	id 72AB96B05B9; Fri, 18 Dec 2026 08:37:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6DB6D6B05BA; Fri, 18 Dec 2026 08:37:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5C95B6B05BC; Fri, 18 Dec 2026 08:37:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 2400F6B05B9
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 08:37:38 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 77F311C412C
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 13:37:37 +0000 (UTC)
X-FDA: 85557206154.29.4474FB3
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id CF3288000D
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 13:37:35 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XBpLfnAH;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797601055;
	b=100ewQbL395p7/xrN+dblXHQO/BAJPB10ZZlFCCluuXpPeWSymQJzNC3icvCdRSw8xyeFf
	J6d4pg8KyjB8YnhreqWT+Jf0/4KZh3mHzkgYzI0U2lzRhgGpbcw9zfW77P+BHyg9JJdarz
	Jz0E/KybXm8kIUbmBnpsxyntDHtbftM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797601055;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+ADtTjA9f331ldkr1VwY8EoGTGzosLfavnzzBCAHEcM=;
	b=Q/cjdIptA6CxUfEKvuZe3daC0tpe5BLSNcNOdps4PqEPKuZe03HJ2ChdOPYSjkNNXE1y1H
	RoBPg5N8dh8JlOUptUQE/nE/nacXPiEgeOMKplnv+7AY8TF4f07dttKAFrTXCQYhty86rk
	tVFm/sFgKSC1vew+zQ3pSLsS1bVrAKE=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XBpLfnAH;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4A86260E8E;
	Fri, 18 Dec 2026 13:37:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 136131F000DB;
	Fri, 18 Dec 2026 13:37:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797601055;
	bh=+ADtTjA9f331ldkr1VwY8EoGTGzosLfavnzzBCAHEcM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XBpLfnAHfvYhjiUEsNTwhEZRZ3I49Wox5WYxBfQRkMAoAUJahJGA3Fr1JOyYGYjsr
	 Gw4NxkIPBye5RxB+LSr8hJ+ALfNVHodoVUmF78v1Uci4L0VERGKdnuK7Gvt7YLJF7k
	 Hgs1S1pwHB8nvx87zgLNnEQnEjjjg2ngPoOsT9xNBWzXvE8XbnpTOvKJqNEKT+haNs
	 qxeIf25X2dXoRrIDxEXokpVoJdJEZ7+JUb5zJZUetbu/eYSYDdgLc5W+pIuOT3w31N
	 NLBtmEfb3TvoNJt1CDOmmB8He+9BEUtveOOu/hAJ01P+5WLQu6lIRqQyCxSUCroiE7
	 3Pe0xBxfebJIg==
Message-ID: <sashiko-outbox-277802@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] mm: remove folio_set_referenced() and
 __folio_set_referenced()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zicheng Wang" <wangzicheng@honor.com>, "David Hildenbrand" <david@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: "Kairui Song" <kasong@tencent.com>, "Barry Song" <baohua@kernel.org>, "Qi
 Zheng" <qi.zheng@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Axel
 Rasmussen" <axelrasmussen@google.com>, "Baoquan He" <baoquan.he@linux.dev>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "Liam R . Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Matthew Wilcox" <willy@infradead.org>, "Jan Kara" <jack@suse.cz>, "Hugh
 Dickins" <hughd@google.com>, "Johannes Weiner" <hannes@cmpxchg.org>, "Ji
 Zhang" <zhangji1@honor.com>, "Tao Wang" <tao.wangtao@honor.com>, "Kunli Lin" <linkunli@honor.com>, linux-mm@kvack.org
In-Reply-To: <20261217133700.659986-3-wangzicheng@honor.com>
References: <20261215094233.2328761-1-wangzicheng@honor.com>
 <20261217133700.659986-1-wangzicheng@honor.com>
 <20261217133700.659986-3-wangzicheng@honor.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 13:37:33 +0000
X-Rspamd-Queue-Id: CF3288000D
X-Stat-Signature: iue47jpzo9gemmu1egr8zrpza3tp8wf6
X-Rspam-User:
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797601055-507247
X-HE-Meta: U2FsdGVkX18UX8AaJe3olXUnuUCr3wt8nGZ5NjJ2RnO/zjgeYDQye+ZWcAe8pp1Asa1nraVmweTtDdHQ0T+xSez+6bopIzczCB8YQazOSay6Czxr99QhlXLZ8Z7Xkeh/q36Ym1yaSFGm1+S/zq+hriZZrU2aKdXQfrxeK9mli+40B1CpTNS8IEhtLNr3dIo2lzMGOkLGqQOUPn60AxJGnOXgw8/VrrraQoqBTxdXv/o9gv5jwAY5wQRFhPpU4M26PhJXv3zhR/Gw2j1D9q1MDsyUKullKDLP+Tl6+vsuOFFvTygLuKa53adrpSmsDAQ2zrGkjFZEq1idSum7ohm/9am7xqnh5PSa72kHABTXXyFcX1AcR5wss8+7TqAs3B4QCR5nTSCebykmSCuv67ig1PDlVttSFuOBMtSHKBTy2vJEYPx247S62IaAupoamp6S1O1FZDF1DEM5yIIbvu/ZT58RyJRS1YjqfpZ8f2tfIg4bmWW6E3dDqjIB5QmRyiduzib7MEWt4cH4Cd3+GpB5oc8eur4vbwBgPu4QzyEdmwPfjfQHF7oZcCZiG/UcAaZ3xLNTdu3LZQQGJEGqa0uEid/KlVJvbNtp6tMf4f9O8zGgYMWLTxcb/+o5O5deJXHdq3bvo5KJeo4v9cP1zluFOJT+fMwqdMqIa4DUVA689PovrtKhIdEKb1icjLDDf4jCuzULfw5JFHVfnmKkCVcRtiUKOuz26n0rEI+ZmpLRJQuQUE85G7tIVYW1NLXaLPiMn4eZHO1LaIXAQ9MP8OLnai8rd2dJbEJLkV7AEOUBwdh2++o2NrGLTqZsL1Kp5z8kKPEf3HVEARjImnlnqE6KFOxWDF9CxIWpe5Il6R9xzWl4Flucno6Vb+F9Hpq/bO9dT7YVDty+A32tTbAIo78jFxNOmDw+i9GoarqgfSEPPysfzVG4gSjhZAU4zwL3o3Wp20rOMjieJzxbG8wWy6y
 PmfYYbfD
 w6bbFG0dvF+2lZD0+8b07vlTOUWZM0CVlIGVKC0agUThmWQKhQVgwZqo6R2Gd8mED0Cn528xnlgMkQ2W/EFnvyfvXii1d2IrY5083ZKwJB8YarlKuzMPcYZTHb+2qrEHiiqPxGvDwlBnjdLMIkbwkhfj05xOYmOl4nXblhURjJ4zB+9887Ic+EoyIfxqMMwss4glt+36FSEf1gCZtM0LM/Jht1zmx0bbLvByZ6cm65tHLrj71kgzAAL/OU7ZYwpEtGo/vSHvQ+Q5d9QS8tkm8YcnN+/p+VZmuuCGwZ+DsydwvHP2HrpppmtRkptK78aZXqZLV5/RKEQYF06H/dxgn/EPH1ewy5bQN77a3cwUlOFkUL9zQTnD4LEzbrAdUxFIKkRGCSiBvbqJeNNjt2+1Xieop6oSGa9zdvjzVcxvdiEvBCYLCCxYmIRGVb1EWbWvbhVzVcGb9Ja9XYRNELPeUmej2+O57ThuVwGb/32v0kXkEUKK5WCtFct6WvXHvqeJvXyrMuby3VZE2pafhjbhJNCyd2JtveAzdg+QqcrQTIgxg0gdnurCvRMJF+7BUPzJ2yKF6SjLbzxjY01DFqqWLtpc2GGNDLNQNcAg1FzhaXigQQqIk69CB6yW1k7TYu9qLV4T3Rd31G70zu0WTqtcLuiCTTSgx+krgpthAi4+lTlSoyl9PtqhjbSXI53LYv4X/JcAIlbS+Nc5L/oH/ewAyNrOEqkJ6R6JzEF7QLnSXfTTpw9AdcUwmsfG/+IibqYedxPsdSiTfjtJKa02mJvga0SMgnAAdjL+H3CBQgKTzEqUXJ2igVcd4qiI2vEsXyKYls4RyENenq9VyZyz4IJSvR53U6a8ZGZwLWUwZ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm: folio_check_references() skips PG_referenced during MGLRU
  enable switch
- [Low] mm: stale non-atomic claim in folio_mark_accessed() kernel-doc
  comment
--

commit 723bf140c19f72434215d90e0dfec55e02f50751
Author: Zicheng Wang <wangzicheng@honor.com>

mm: remove folio_set_referenced() and __folio_set_referenced()

This commit removes folio_set_referenced() and __folio_set_referenced(),
converts the remaining callers in __filemap_get_folio_mpol() and
folio_check_references() to folio_inc_lru_refs_fast(), and updates the
related comments.

> diff --git a/mm/folio.c b/mm/folio.c
> index 367627e85b31d..0316ac99e076c 100644
> --- a/mm/folio.c
> +++ b/mm/folio.c
> @@ -387,7 +387,7 @@ static void __lru_cache_activate_folio(struct folio *=
folio)
>   * * active,unreferenced	->	active,referenced
>   *
>   * When a newly allocated folio is not yet visible, so safe for non-atom=
ic ops,
> - * __folio_set_referenced() may be substituted for folio_mark_accessed().
> + * folio_inc_lru_refs_fast() may be substituted for folio_mark_accessed(=
).
>   */
>  void folio_mark_accessed(struct folio *folio)
>  {

[Severity: Low]
Does the "so safe for non-atomic ops" phrasing still fit here?  Unlike
__folio_set_referenced(), folio_inc_lru_refs_fast() uses an atomic
try_cmpxchg() loop.

> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index ca2b39ccb1f35..57bbaf7297749 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -1162,7 +1162,7 @@ static enum folio_references folio_check_references=
(struct folio *folio,
>  		 * so that recently deactivated but used folios are
>  		 * quickly recovered.
>  		 */
> -		folio_set_referenced(folio);
> +		folio_inc_lru_refs_fast(folio);
> =20
>  		if (referenced_folio || referenced_ptes > 1)
>  			return FOLIOREF_ACTIVATE;

[Severity: Medium]
Can folio_inc_lru_refs_fast() skip setting PG_referenced here while MGLRU
is being enabled?

During lru_gen_change_state(true), both lru_gen_enabled() and
lru_gen_switching() are true while lruvecs are migrated.  Because
folio_check_references() gates its MGLRU path on lru_gen_enabled() &&
!lru_gen_switching(), reclaim falls through to folio_test_clear_referenced()
and then calls folio_inc_lru_refs_fast().

folio_test_clear_referenced() clears only PG_referenced and leaves
PG_workingset and LRU_REFS_MASK intact, so refs is not always 0 as the
commit message states.  With lru_gen_enabled() true,
folio_inc_lru_refs_fast() returns early when LRU_REFS_FLAGS is non-zero:

include/linux/mm_inline.h:folio_inc_lru_refs_fast() {
    ...
		if (lru_get_gen_flags(old_flags) >=3D 0 || lru_gen_enabled()) {
			if (old_flags & LRU_REFS_FLAGS)
				break;
		}
		new_flags =3D old_flags | BIT(PG_referenced);
    ...
}

A folio with PG_workingset and PG_referenced set (refs =3D=3D 3) drops to
refs =3D=3D 2 and is never restored.  Although folio_check_references()
returns FOLIOREF_ACTIVATE, lru_gen_add_folio() clears PG_active and checks
lru_refs_is_active(refs), placing the folio on LRU_INACTIVE instead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217133700.6599=
86-1-wangzicheng@honor.com?part=3D2

