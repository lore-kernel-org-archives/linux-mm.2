Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 90847606A69C
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 16:29:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QFP8ublX
Received: by kanga.kvack.org (Postfix)
	id 8F6336B05B2; Wed, 16 Dec 2026 11:29:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8CCF76B05C0; Wed, 16 Dec 2026 11:29:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7BD116B05C1; Wed, 16 Dec 2026 11:29:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 4F80C6B05B2
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 11:29:49 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id CED77A0AA0
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:29:48 +0000 (UTC)
X-FDA: 85550382456.02.46F5A19
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	by imf13.hostedemail.com (Postfix) with ESMTP id 078F12000E
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:29:46 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=QFP8ublX;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.216.49 as permitted sender) smtp.mailfrom=ryncsn@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797438587;
	b=2b/yCFjQpyKf/LXeWRWXFGOCDbX3OgSUwABBC0S3ET5HQWPvzXGUreoSftdoEzEPblsX8t
	YsneXBe9l240CcRAs9kcV04yZL1ERaYq8i5VlFrnFv0DVNf4dObKzJaDcbIfLwAzJu+/4L
	Nehqd79FsM6WD9HAG+/M9bIehOI2/FQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797438587;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nBcBiU0kpHjyLKkkOlBfbmBwFl4Mxz4e4Ic5xisp3G4=;
	b=pyKrq1KkxdUC/HJNmi6s9Ab8nY1iVAVOjtnrqdd4o2+nTCd0rQOn2VUvad4WvXxmCq7T1I
	GWiX/abbnD+oY9OlPkwRVrOeEZq08dXUOx4LgJ94qEctbUhNdYTyfA9cZdgi6QGvaz47kU
	rlVxL+Ct5RltqB9+t/7MTu9eEQ3bAOI=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=QFP8ublX;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.216.49 as permitted sender) smtp.mailfrom=ryncsn@gmail.com
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b9070d53a7so1166772a91.2
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 08:29:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797438586; x=1798043386; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nBcBiU0kpHjyLKkkOlBfbmBwFl4Mxz4e4Ic5xisp3G4=;
        b=QFP8ublXZAV7grV4YDf5+qkS/wEO/ova/xcqrSQtPzwd10DgkXCo2ys2lCKxbEedsk
         ZKheq9hm5lX1g1trb2jcDS3bOrru11m4B5ueZBuUMRLHeEZnR108S6BISs4NRW2b+RVn
         A/ZahgsC4aXXYnyIPCqBq52BCQrv9Z6RDSefhVolQYl/58uchMWdWd1N7UJBVHJIIH3D
         DOniS3wpKHPyfXBdA0fSwPav3XHQD+OIW9d7u2oIR9zdQn5+DQ46UPootVBFfewuq+Gr
         0NaOcWgBn4XCHAqd3EgLIeztlKIRnBbuv/MiWBG5I0hABvL+Y/bkBxFJJxzw/06XvYWm
         n/kQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438586; x=1798043386;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nBcBiU0kpHjyLKkkOlBfbmBwFl4Mxz4e4Ic5xisp3G4=;
        b=DTK7djbnQY8HDMv98n05PVLnJ19a34SXst9IKzfSqUx2Q9jezwAlA0Z8bEIgpIVRbo
         Jcu7sRn841h6OO1o/MThjZo3Pm8Jo3aV2gVTjVV/dC+DVz9S2WpqIu0Sd9DGqaEKlTHb
         LX5MFsfMjAMvOoQaHFRt63XPqWqlUbWxTRMzTxVzKO2TR4GRIXQNHPCN46cT2+3i+QzU
         5sFI3BkLwI9MJY0eTbs2zA1DtA9HopDFGPVdiaAieYmTJKwWFkNYOWN4hKmr1trRbhbp
         lmfB2B1CR74wISXwSvl5g1sO07OzFdL3KZ2cI/10gUWNP59cjgC8vc8z1jgWSfOWgYLA
         xTLg==
X-Forwarded-Encrypted: i=1; AL+hErH+SUvyl5xp23ZNtdX8yLkzXoezRNbNM0D1DrEfp6iRogchiqpeGjadRSFT5Dtcqnp4HLykX8Dkxg==@kvack.org
X-Gm-Message-State: AB4q+uEJ/81fhosUBPXtoKQPeOxdgtRuEVosF77br00IwivOlXNaBRah
	WRZJI8q3moHXfAFduAwCrFKK1LcQD6ZuZleQunVuY4+p4H2yZzIYlK0I
X-Gm-Gg: AZFdTZc9Zi1R36kf8Z0wyOjNA8HLNqP+0n4FFY7gqy8Yfko8tZq/JxBj5v7EV7XneXb
	HyH+kONNaS6TXS7VENoBvcziaqKySUkDtB8z6og1JV9aFuuL2q2R+x6vhZDir1Er/Fuc6U2RyWT
	DCkq2dJfIuIZLHaMF3tabCoHkIBBtlaQtsJRJAL8NmozxEksbLqnI0LkZbDA6EX25wsnfUg9FJE
	X0lhYbm4u1frCIF7CnabOFvfkoMxioE1uS1EcTLrSWq2dyD9roE1i0yYw2Gjc7hHFtWUJncvfCt
	/shNQGNg+wc8di86GAOQl/1E2t2ExPk5eA5pdhlEyrOypPKBlezNMNtlafxJaDJ7S14CPMw2MYJ
	3pukOvEZtXkRL/s845DAgH9j4jEIvWa1DI8mxu1NnrwGM5chH3EZ/eVOo5R49V2fGteXiiGH8S9
	4g/1LFjstehO4AisFizfhqEAfR7BZCYF6aLIyAyOpZz3vYKfSHCe+AjjPwdOE8Ae2pXC4fF0UKG
	Wt6F7iQVMH2bdFpVgxBX8IoghbbEndfaeSXPJz/Z59/P2YOAaTTNNqOXt1t0YSq0g5ggN0l1NFt
	wqrxCSCYo8M3Ct7J/ql/DhenaWfjMeh2CsKQmxxQ88qX3eGcz2FpD69cuKIfJhFnUBkC85Twj8F
	H6E1HdGQT22KZAjJe
X-Received: by 2002:a17:90b:398f:b0:3b1:832b:bb3d with SMTP id 98e67ed59e1d1-3b94c9e408cmr2471941a91.57.1797438585639;
        Wed, 16 Dec 2026 08:29:45 -0800 (PST)
Received: from KASONG-MC4 ([101.32.222.185])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93531d3d9sm10900704a91.17.2026.12.16.08.29.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:29:44 -0800 (PST)
Date: Thu, 17 Dec 2026 00:29:38 +0800
From: Kairui Song <ryncsn@gmail.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Kiryl Shutsemau <kas@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Kairui Song <kasong@tencent.com>, Yeoreum Yun <yeoreum.yun@arm.com>, linux-mm@kvack.org, 
	Linus Torvalds <torvalds@linux-foundation.org>, Chris Mason <mason@kernel.org>
Subject: Re: [PATCH] mm/huge_memory: fix oops when splitting folio while
 migration frees it
Message-ID: <ayJIeaIlT7X0dZmo@KASONG-MC4>
References: <20261215-thp-split-unused-v1-1-f5e33a802162@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215-thp-split-unused-v1-1-f5e33a802162@kernel.org>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: ziz386rhnt4hmwoit7jrush4bg31z3dr
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 078F12000E
X-HE-Tag: 1797438586-750182
X-HE-Meta: U2FsdGVkX1+T6Rm0Jg7xmd7/KXMSoLLZZLLvdYiSRNXNR6kPfXezjAReE+tQAmjYUuSkMFiSp8b64cC+QnpZCpTcxUdYltkcrkVF3vA8RFiU9dcrmMrp2GjNdi/0snq9ah3p0Yei2MNjKNDjmQt8GK0jGvUZmP838zDPxxRTbVq03Nejm/q7yNkynVtMxUqZWodhggrGetdmxBfE5et9UJ2oMEw813luzpa0eKLxQRDJnMLUmsVbeku/fEkQvOyFWED+zfU+z1ixhLOGmsKmTrrdFDybNhq521jwDS0dsx61M2wFPfBtugu4T04r2kNuPOMVCZ47lyqJLf352OKPWiZqe3LNSgO0/aa73iN4UdCGuR5MhBNbdNo1D/yFYSiAJumuGV7Wrkn4DRfy76ksn9duXgSm07C6cX96/xUDxrsmTA7wxh4ImfjIFZY/RNzGCYCfij/LoiUj4KH+NGmIeLMu1+Phi45JzW80IJt6OCeDYhj7zWQkQbp/TD72b5iA2BRKBRMx8aRey42WdaRyiaErCR7/uM+wQwY42SznDVC0WgERCuiOv4sFoH11MKwROqg9nMEdxmNmkbXa62Q0GupD69XDc7SOQflmV5r4fGlTYVD9TSENiFQ+c/CCRkc1iV6hfQeEMSZgUX6gtei9Poj5o+90tFbaeJiPlD+gMysziQkGT8Obj5cSlW3AuZah51mZsR033T+VQaxMIYJ1nq6c00V22On5gNlaGzE2S3Tfa5LASzIB9aU81M9ieoIlu1oXSFN7iRn7DaxDIYFj93VR086UStOnQMqJ1TcDIuJxz5bVGcXS6Zl7POnC0rnTc0zzVAQc4vfJR8ZW8VgbmHi7wKqQ/p5OWJoeVH9aHJCSlwrHA4g8G5mDu7FgGeCbK9coaHqRM+zdSfxLL9HlDrCWeSZplcReKsF7z4QaLQkDhn7CS9at8GOKpZMbMwlXnJ4fMYngWf8oEfurXEq
 1N7MCJin
 rbMj1pkd8s/GXjo0j2bld6mvgJojxHhlMpJ/47sNzbnjHOmpuDJ78mWjhw5ZWe+3ELKWFDTvzmah2evDw/jv8lS1tmCIGSQBdmJ7BLNtbHypQDLvrrQw88Qp3UPePYeiHxCpgUGHbA/OD7kvBjDaQfNUdYcOBNqJJ6ET6VrSr2tUrLpeRuOY3EDSj3ZI1AIjpjM7SY1Jy6ofBernEkvcKLQeNRkLMXDjBQHsqpQF8n0UCBY1HnHMDI3Z4YylNZE6DfrG3e4qIEi6IaSZcOwsrknKikEqXbcU2rC2elVuffYwsmkY6xGKejQN93IERL9YU/KJkM3EhVd3qKgT/x9UMl78zFVf9KJruCMl7RBjSb6bZsi9NSrTZcXSRkEctuvUoNqCIey/7KplOenNZezoV4tqyXpS58LjiWyTuvRQEBewBU8ZeggcjWhLOg6yShWqcfk0jMernQStln3r9sjKwKNrlXN89GuXud8m46OlP5DjXIZUKIdJF6Ag8JWyLOq/NuoqGTjlhmjgpNjXBxnM/qyVZ/ZWoH3YPISElHLho+R0O+PpkwN9r0nqBsgSCqtqpUbwhtttGQJoWJ2qwRLuh78pBE5PNxGgNNLGNUrQdufW/04rQvsfczp0i3hoI5+aJsRs60ueAcSK/8QPzmFLK41zbyUfKWkclUth4h4cCUseycK8piafLUgVqvdqzfdOkrEB+Yr52ZL/PpPACMxWqqzz3onDeZybjHKdBP9E0YJPgAD/ht30XHj1uJA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 11:04:19PM +0800, David Hildenbrand (Arm) wrote:
> The deferred split shrinker can race with migration of an unmapped
> anonymous THP that is about to be freed and trigger an oops.
> 
> Migration will skip anon folios with a refcount of 1: when they just
> got unmapped by their user and are about to get freed.
> 
> However, a THP stays on the deferred split queue when it's isolated for
> migration, unless migration manages to split it. If migration races with
> concurrent unmap (e.g., MADV_DONTNEED) that would free the folio, migration
> sees a refcount of 1, and drops the THP without putting it back on the LRU.
> 
> If the shrinker grabs the THP at the wrong time, it can end up splitting
> the THP that is no longer on the LRU:
> 
>   migrate_pages_batch()         deferred_split_scan()
>     folio_ref_count() == 1
>                                   folio_try_get()
>     list_del(&folio->lru)
>     migrate_folio_done()
>       folio_put() // 2 -> 1
>                                   split_folio()
>                                     folio_ref_freeze() // succeeds
>                                     lru_add_split_folio()
>                                       // oops on poisoned folio->lru
> 
> This race was possible before commit fea0f0ed65e8 ("mm/huge_memory: move
> anon_vma handling into the anon split helper"), but harmless, as we didn't
> allow splitting unmapped anonymous THPs before that.
> 
> Let's fix it by refusing to split folios that are about to get freed,
> which doesn't make sense in any case.
> 
> Fixes: fea0f0ed65e8 ("mm/huge_memory: move anon_vma handling into the anon split helper")
> Reported-by: Chris Mason <mason@kernel.org>
> Closes: https://lore.kernel.org/r/20261215141331.35341-1-mason@kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
> Hi,
> 
> this is a hotfix for 7.4. I expect Linus to pick this directly.
> 
> Zi gave it a quick review (no tag) and Chris gave it a quick test
> (no tag). I ran some THP selftests without surprises.
> ---
>  mm/huge_memory.c | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
> index d065b26a94dfa..1f104c351f613 100644
> --- a/mm/huge_memory.c
> +++ b/mm/huge_memory.c
> @@ -4166,6 +4166,12 @@ static int __folio_freeze_split_anon(struct folio *folio,
>  		ret = unmap_folio(folio);
>  		if (ret)
>  			goto out_unlock;
> +	} else if (do_lru && !folio_test_swapcache(folio)) {

This check feels a bit indirect for avoiding a stale folio->lru (since
that can only happen here when !folio_test_swapcache()). Refusing to
split unused folios makes perfect sense though.

> +		/*
> +		 * Splitting an unused folio is pointless, and after isolation
> +		 * it might not be back on the LRU.
> +		 */
> +		return -EBUSY;
>  	}
>  
>  	local_irq_disable();

Looks good to me, seems the most clean fix now so:

Reviewed-by: Kairui Song <kasong@tencent.com>

