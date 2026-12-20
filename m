Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B40CA606A325
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 09:05:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=honor.com header.i=@honor.com header.a=rsa-sha256 header.s=dkim header.b=WvRl4XqW
Received: by kanga.kvack.org (Postfix)
	id 7180D6B00EF; Sun, 20 Dec 2026 04:05:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6C87D6B05B0; Sun, 20 Dec 2026 04:05:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5B7526B05B1; Sun, 20 Dec 2026 04:05:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 2369E6B00EF
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 04:05:49 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 80C97A0FF1
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 09:05:48 +0000 (UTC)
X-FDA: 85563778776.15.081AF14
Received: from mta20.hihonor.com (mta20.honor.com [81.70.206.69])
	by imf29.hostedemail.com (Postfix) with ESMTP id C955F120012
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 09:05:45 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=honor.com header.s=dkim header.b=WvRl4XqW;
	spf=pass (imf29.hostedemail.com: domain of wangzicheng@honor.com designates 81.70.206.69 as permitted sender) smtp.mailfrom=wangzicheng@honor.com;
	dmarc=pass (policy=none) header.from=honor.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797757546;
	b=7X+bKODdbkSqItbBsnSQ3jStnbHt46d1t2N7kU3EW6Jn5AohDvrY9ZtsENl9CmZZ/AGGyZ
	1hqplVv773le/m3EnWvZmvNEyE6KU3Zx72KO4jb7nV8bIW51Kn/VyODIhZSC1q3FWkLIZj
	YHOCyhFuAjMAPrIwWy2MvsGykxPSCgw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797757546;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fYIk7Eg15Gwu/meL16kAebUjWWrxClsOyIE+87EYAZU=;
	b=jNsZutJOdwHmFLDWTqv3dg6N1YcwMH/dpnrEQD61uVRBtJS/JnUtwUyxJGMP9jS2lxeCJl
	ub/FkDqHSjLG4HVfMy9n9klLlXMrzsmKJZp/ng7w2QNn9ALpZcpHs66wDawzX0QR8y232Z
	vUeUc1T80+VWTzH4T1E1SZcvw5py/Ec=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=honor.com header.s=dkim header.b=WvRl4XqW;
	spf=pass (imf29.hostedemail.com: domain of wangzicheng@honor.com designates 81.70.206.69 as permitted sender) smtp.mailfrom=wangzicheng@honor.com;
	dmarc=pass (policy=none) header.from=honor.com
dkim-signature: v=1; a=rsa-sha256; d=honor.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=To:From;
	bh=fYIk7Eg15Gwu/meL16kAebUjWWrxClsOyIE+87EYAZU=;
	b=WvRl4XqW4FkoQ7Dv+1eKhTkUdeckILZIhuDhx/0lSpa0lmYkCB5hrvypbtA5gdpp2J8tPrWzW
	gPlLjheC3PoZXNaKWVwbkHiMmElAssHviww1yvi17esTlFWS3IfYvm0sJrXz29z2WIcT+rcLy2R
	W/MnsEBNW5OcontZE0rpc+g=
Received: from TW004-1.hihonor.com (unknown [10.77.232.85])
	by mta20.hihonor.com (SkyGuard) with ESMTPS id 4jsb8Q35SczYkyrF;
	Sun, 20 Dec 2026 17:05:42 +0800 (CST)
Received: from TA012-1.hihonor.com (10.77.199.132) by TW004-1.hihonor.com
 (10.77.232.85) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Sun, 20 Dec
 2026 17:05:42 +0800
Received: from hihonor.com (10.148.22.188) by TA012-1.hihonor.com
 (10.77.199.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Sun, 20 Dec
 2026 17:05:24 +0800
From: Zicheng Wang <wangzicheng@honor.com>
To: <sashiko-bot@kernel.org>
CC: David Hildenbrand <david@kernel.org>, Andrew Morton
	<akpm@linux-foundation.org>, Barry Song <baohua@kernel.org>, Kairui Song
	<kasong@tencent.com>, <linux-mm@kvack.org>
Subject: Re: [PATCH v2 2/2] mm: remove folio_set_referenced() and __folio_set_referenced()
Date: Sun, 20 Dec 2026 17:05:30 +0800
Message-ID: <20261220090530.2496838-1-wangzicheng@honor.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-277802@kernel.org>
References: <sashiko-outbox-277802@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TW003.hihonor.com (10.77.199.161) To TA012-1.hihonor.com
 (10.77.199.132)
X-Rspam-User:
X-Rspamd-Queue-Id: C955F120012
X-Rspamd-Server: rspam03
X-Stat-Signature: c7o7xoufes5n67s4gjnqii3fazar46ra
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797757545-951453
X-HE-Meta: U2FsdGVkX198eFpVvwCxEOy9wJLxcCP1swv/E1p1zseLwYwePbOI6YKlyzqD2wY+dckCHPEy6xP+Stsuei0oR+ILFc2Z3++NJufZH/Ym3CUQV/ponrA/02awUw+r7NsxuehkXMGBAkHbs9iFnCnfFSI7Ojl4n+JWW0zUnu5kZrOcxaJdlzmsk6XCzdiK9G3zcAHE4XV6xa5KPN4sxzKI/H5dr9oCe9RhTupjsYkjj1dA6v1yRu/pB6iH0aNNirI0QPlpmcw6GFOlG+2ZXHkrHoVz/WAafKF8n65OIMsWSkNxm8L8uJhPkoJvID8EgAVXs6s1F4raCIsP73RAd4sgysC+d7gEIhiOCv4RNTXc5S0F6B+limQbnJCsA/1uMzn+IZDevoiq3h7xWCK/jkBeJ+rMhSafNj3gc8N05/dC2MOyT3buUTpEITL3fYW09ErVIJ6YIXx2QtPK9nkf5BsdfABjigZjur9EmPvn3tx377vFzpWeE1lz97FKqYJw7ZAN9a57oN6DdNuUu+RnEULsKgqLAQ95kSBjZWjxkNLhtpm+LYiOHUcnXQKFDUmj3V7MGGdXK/QhWn0X5W8FA2rpMe7vIKUOOTwwWKEkVB7NYfXTHRnLKYSmYZD7sXySBJcYOLpRRr7/vBHbHASm9GiS8hbBXWAoEqmQuqPrqSSkYrZU9vbTNTB7fZduDffGn1Wi8WwP3QkNabCd7FX2BtPvPWkY5CjqpXOYOSx6QOeVq3l+bIxyW3Q7xtoeFHMvi4yclR+mjNmQQdc+UTkHe95jYfFZZHEX0EObCRwzqSPqCru33rTqzxobyt86bKgqJepX0rQUnxTIhP4cw5bcv/slRD1dktBIv+t+5QLLiUNwTFq9gcX+3ynOWTohVyK7m6M8aw1UjgGCSds97IWjQZxSle1haxmlx5zYFmy3Lw1k8xbhdgfw/AVpt1owE7rMkAbP8DQlX9wp24n82m3+ncs
 Fm9RhWxm
 GLcn+2dmdhNmPl2QNFoNvzTbapzs7bYSPSHKDumBH9S0nEPb4zys0E3ueoas7eVQV3JLkXn2WttrEldRztDgJCg7RVeQUJHZB9m2lTsPnvbuBxvZ/9208xjyKNAGKF5efyavHOOnOynsncJk7E86X1C2fM1E1+mS2P3XizeEEH9ayg+RGpDJH0oVJkBPTh1RUVNGqy1nzH0niOpFOYZ2C0OK/W0nHeSLHtHIRi2yJI7TfQkghQYiryTa1evQnOB3jT9BsPlK8SGK9/Va2RH32hN+TwsVi7UXpip873Q0QqjLxqe3EWb56TJ+C0tOr/fXeHSPJRVGIe3KoIpvWRm4XwZv3Aj5fd1pcD7yz5nlSDES9MFjaqmgDIIYd+diksYuK4Oo6as+oWzOJwag9gCYXZzQjggdLLjWEw2Qyaypk3q88+SKsSW77OqmXIp4vrlVw76iW2xK43mfevc4pSjlWJ8EEYqp/HAc6zmCjvatqMG7vz+Rkn+Soo09njuFUwH46OqlSHGL5qfPPn3IdbjhbxrubhvRlRLW4/Rw1K0SRJ3C4w15orqsuCvm5e5Rn76grE55vNB0TRM38rQz3KMWeesXoA26m1E4TI75jdbz8cr14OdMhRB4+fqPL470Wut1laR5IpD3yy+4vP2GTXA/sGUrypu1vVJ8px57/EDNH+jKPCwbN0JGXWil1u6tYUFZWiGIaO4dV5htLrPJAeCSJEVeXln1wctKNHKsqENlZYoeMNMyBLljemOYOJg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> -----Original Message-----
> From: sashiko-bot@kernel.org
> Sent: Friday, December 18, 2026 9:37 PM
> To: Zicheng Wang <wangzicheng@honor.com>; David Hildenbrand <david@kernel.org>; Andrew Morton <akpm@linux-foundation.org>
> Subject: Re: [PATCH v2 2/2] mm: remove folio_set_referenced() and __folio_set_referenced()
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] mm: folio_check_references() skips PG_referenced during MGLRU
>   enable switch
> - [Low] mm: stale non-atomic claim in folio_mark_accessed() kernel-doc
>   comment
> --
>
> commit 723bf140c19f72434215d90e0dfec55e02f50751
> Author: Zicheng Wang <wangzicheng@honor.com>
>
> mm: remove folio_set_referenced() and __folio_set_referenced()
>
> This commit removes folio_set_referenced() and __folio_set_referenced(),
> converts the remaining callers in __filemap_get_folio_mpol() and
> folio_check_references() to folio_inc_lru_refs_fast(), and updates the
> related comments.
>
> > diff --git a/mm/folio.c b/mm/folio.c
> > index 367627e85b31d..0316ac99e076c 100644
> > --- a/mm/folio.c
> > +++ b/mm/folio.c
> > @@ -387,7 +387,7 @@ static void __lru_cache_activate_folio(struct folio *folio)
> >   * * active,unreferenced	->	active,referenced
> >   *
> >   * When a newly allocated folio is not yet visible, so safe for non-atomic ops,
> > - * __folio_set_referenced() may be substituted for folio_mark_accessed().
> > + * folio_inc_lru_refs_fast() may be substituted for folio_mark_accessed().
> >   */
> >  void folio_mark_accessed(struct folio *folio)
> >  {
>
> [Severity: Low]
> Does the "so safe for non-atomic ops" phrasing still fit here?  Unlike
> __folio_set_referenced(), folio_inc_lru_refs_fast() uses an atomic
> try_cmpxchg() loop.

Good catch.  v3 will change that line to:

 * When a newly allocated folio is not yet visible, its refs are 0 and
 * folio_inc_lru_refs_fast() may be substituted for folio_mark_accessed().

>
> > diff --git a/mm/vmscan.c b/mm/vmscan.c
> > index ca2b39ccb1f35..57bbaf7297749 100644
> > --- a/mm/vmscan.c
> > +++ b/mm/vmscan.c
> > @@ -1162,7 +1162,7 @@ static enum folio_references folio_check_references(struct folio *folio,
> >  		 * so that recently deactivated but used folios are
> >  		 * quickly recovered.
> >  		 */
> > -		folio_set_referenced(folio);
> > +		folio_inc_lru_refs_fast(folio);
> >  
> >  		if (referenced_folio || referenced_ptes > 1)
> >  			return FOLIOREF_ACTIVATE;
>
> [Severity: Medium]
> Can folio_inc_lru_refs_fast() skip setting PG_referenced here while MGLRU
> is being enabled?
>
> During lru_gen_change_state(true), both lru_gen_enabled() and
> lru_gen_switching() are true while lruvecs are migrated.  Because
> folio_check_references() gates its MGLRU path on lru_gen_enabled() &&
> !lru_gen_switching(), reclaim falls through to folio_test_clear_referenced()
> and then calls folio_inc_lru_refs_fast().
>
> folio_test_clear_referenced() clears only PG_referenced and leaves
> PG_workingset and LRU_REFS_MASK intact, so refs is not always 0 as the
> commit message states.  With lru_gen_enabled() true,
> folio_inc_lru_refs_fast() returns early when LRU_REFS_FLAGS is non-zero:
>
> include/linux/mm_inline.h:folio_inc_lru_refs_fast() {
>     ...
> 		if (lru_get_gen_flags(old_flags) >= 0 || lru_gen_enabled()) {
> 			if (old_flags & LRU_REFS_FLAGS)
> 				break;
> 		}
> 		new_flags = old_flags | BIT(PG_referenced);
>     ...
> }
>
> A folio with PG_workingset and PG_referenced set (refs == 3) drops to
> refs == 2 and is never restored.  Although folio_check_references()
> returns FOLIOREF_ACTIVATE, lru_gen_add_folio() clears PG_active and checks
> lru_refs_is_active(refs), placing the folio on LRU_INACTIVE instead.

Agreed that the commit message is imprecise here: refs at this caller
are not always 0 during lru_gen_switching(). Will reword it in v3.
But no code change is needed, here is the reason.

On the behavior itself: steady-state CLRU and MGLRU are completely
unaffected. The difference only occurs during the brief seconds-long
switching window when a pte-referenced folio already carries
PG_workingset or high refs bits, and is harmless. The access state
recovers on subsequent page table walks or file accesses.

For completeness, what the folio ends up with in the switching window;
"before" is with the raw setter, "after" with folio_inc_lru_refs_fast().

CLRU -> MGLRU, LRU_REFS_MASK is always empty coming from classical LRU,
so the outcome reads naturally in refs:

  PG_workingset  PG_referenced  before after
  0              0              1      1
  0              1              1      1
  1              0              3      2
  1              1              3      2

MGLRU -> CLRU, only the two bits matter on the classical side, and
PG_workingset never changes.  A non-empty LRU_REFS_MASK counts as
PG_workingset here: (refs: 2/3)

  PG_workingset  PG_referenced  PG_referenced afterwards (before / after)
  0              0              1 / 1
  0              1              1 / 1
  1              0              1 / 0
  1              1              1 / 0

So I don't think any code change is needed here; I'll just clarify this
in the v3 commit message.

>
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261217133700.659986-1-wangzicheng@honor.com?part=2

Thanks,
Zicheng

