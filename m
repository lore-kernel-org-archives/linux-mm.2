Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 30757606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 04:46:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UED60Kbk
Received: by kanga.kvack.org (Postfix)
	id 804CC6B06CC; Wed,  9 Dec 2026 23:46:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7B57C6B06CD; Wed,  9 Dec 2026 23:46:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6CAF46B06CE; Wed,  9 Dec 2026 23:46:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4580B6B06CC
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 23:46:36 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id C34E21C3F34
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:46:35 +0000 (UTC)
X-FDA: 85526837550.22.8BDC631
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id 255741A000C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:46:34 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UED60Kbk;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796877994;
	b=hp/8r+MeIUDO7CiolbLRKq3c/dQc6o9t1v6YcFWm5OPNzK88+/c71EiV4ilzugszrnenOv
	0KBQ3ccS8c7fQAqjAuIY3Bj7QObkrQVA/InDoi49S3GU9h9Amp+MYpOdSiTGyAg4upnlni
	LTuLC4fBORjygDGs3hlFvTuLQb/vx6Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796877994;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ATReHjCOB3Cpt/HmFp+uStrtXR6VIDBNeZsQud6zAKs=;
	b=Dk8d/yhgCL+98+2Tgt5TKuFQeDnKP/e8rqVn/3Ps8Gp6Absp9SSTp6xGheEcfGBcgHfD2R
	okQ97MWv75vcegJNI+GUbuBEbIvuWpdPgtVrgDrgitjKMUCCJBBP1HNUmJ/0+5JeCAE+Qq
	/9agoS7vv9T93iWGX7sPhgCllSVUybk=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UED60Kbk;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6FC3F4428B;
	Thu, 10 Dec 2026 04:46:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 625D81F0092B;
	Thu, 10 Dec 2026 04:46:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796877993;
	bh=ATReHjCOB3Cpt/HmFp+uStrtXR6VIDBNeZsQud6zAKs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UED60Kbk3dr9lYKHRPS4hZZzwxmD1umD9wTDpWWwwr0ZtQTwWNPo/z4i26LryFZLu
	 m/xqdeeg8rPPxxGgR5Lk3ZuIcHVuJKx0Wv3+HcdYwsNq0Xp392zzabLgLunl9SvF0/
	 GiO1DKSNLXiNPglu2efo5ISPxUD30KsG2jgCqy2XDMtCbOyIGk+pxFE4oEQJ3OoteV
	 jWihFID0tEfCBhGXiivCaXU8akjiEmKKqy7b+OueUpd9xwfFkTv23PhuxSySbGDxOx
	 Xl8gEsDJlyapxiMefYcjl1vyBusIK0yRGi5pwRUqP4f/kfB+uKAIFr8F6+TBIbCx6m
	 Z5AFBe8xnlIDQ==
Message-ID: <sashiko-outbox-260194@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] mm: always clear kswapd hopeless when above wmark
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Stevens" <stevensd@google.com>, "Andrew Morton" <akpm@linux-foundation.org>, linux-mm@kvack.org
Cc: "Kairui Song" <kasong@tencent.com>, "Barry Song" <baohua@kernel.org>, "Qi
 Zheng" <qi.zheng@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Axel
 Rasmussen" <axelrasmussen@google.com>, "Yuanchu Xie" <yuanchu@google.com>, "Wei
 Xu" <weixugc@google.com>, "Baoquan He" <baoquan.he@linux.dev>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "David Hildenbrand" <david@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, "Brendan
 Jackman" <brendan.jackman@linux.dev>, "Zi Yan" <ziy@nvidia.com>, "Michal
 Hocko" <mhocko@kernel.org>, "Harry Yoo" <harry@kernel.org>, "Gregory Price" <gourry@gourry.net>, "Jiayuan
 Chen" <jiayuan.chen@linux.dev>
In-Reply-To: <20261208-fix-kswapd-v1-3-21028518d649@google.com>
References: <20261208-fix-kswapd-v1-0-21028518d649@google.com>
 <20261208-fix-kswapd-v1-3-21028518d649@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 04:46:32 +0000
X-Stat-Signature: ubjphf3sjjaqkqffzzmw7mk7kbyhaxnr
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 255741A000C
X-Rspamd-Server: rspam07
X-HE-Tag: 1796877994-342669
X-HE-Meta: U2FsdGVkX1+7oFoGDKrPB3oLNbnsSXfz8dPEzvYgoAvYOspcUrG5O0LCwSsbi523zIQZw5AAZOO2wE/NhESA7KdAGq4d7lPzYXH8EDSyOUIb6nBkGjerqcZyzVWGiM/ECqG/OiWqQldFFRwiw8k9yTLjIVsg3A42Gjr/L7kwPyKLaZFfrDgaS5o/eBgBra1HoegoBQzEn5AARnhUB71f1swzyP38wvITrw0nQBCd40vzJCQqfNf15GZ8Mq3up8rwSPEamxcSGR3jaNvW+ONbupY9K8IU7qIjDsVEvvjvvGTQ2mW1TR8PU1304fuoRyVFY50chiD7EWcKL/mgcC6cuAD1Yyx1YZQw9lop24G17kXiniBq15deGBNxkD00jYyDzkTA3GlstRJ1X5Irl4MK03ZyzISt6FDPitOiVuHah2TiVjWMZ4dAMrqKmNbVPZWr/2DRUiaSR67Dk6P7QpGHzSyxKbTEYe2t6rYV3+ZuWB8SF6jsgUryrbcoongs51K4btU45nQ/xDaLxNBvuq/jX0cG9Ylx52xibJvOWRcReNBRnlOmH6ml9DDM8lc33v5r2BnzkJaE8vfEbMcrgaf9jg9+7YcuH/fQf9jaX/OKfhVyOIge2RRJqt4swi4wxUzfDAX0fkPLGDK10K9HSvl6V0Q4bbLlw86y53dTUPUFPl6fHnltjMIjfC8j8lPyhWNkBUmbU9LSKCpqmuUQSai4f47x9Fhqs8/ruFREnvU0c70987exPK6Bom6vYiCCTYtQvgotUUgsw7sDmXUYMn2tY7yaVecXX1XJS9ekH1TAdCFs71SIemq2f4R1vmZBedrtUbaTMkCii4Qw9IrfCOakHkddsj4zkoy7xP9/4YPtzG4H/0pKBGqTA7cGOE39Gas9Bam86jxb9JTMBY2I42IqXN9xkLpyOa3Igoz8U82Vqiq7pcbUVCgtJgkkJAzdf4CdD4vYt4aT454ofn+7xYu
 6KuE7Pz/
 5qrbTYI1wJrCi8Qvh+u5lT3/oQbRjqDJvPZT6cjfy7wiA1c52QlwAN+FPc6kdTlLaVgljKR8DQN4KEXKohriDOhQjg9pzB5GeJX6JuMh9NwSjZr9fY/8NA0qeg++c3umxlkvz3nbJBN5D2QEQdL3dd9/11wk/B1yxb5AYQLtgZlOAtqvSEzDtc2+eIzoLyPt79sneLQInmeBeZrvSDCtGv6j2aM5SZHY8wEe0X57JOW9hG1cDNfaRfZJZj7QjJZGbi+iBKygo+DEhmeiYN/2Y4RYZIDgwyX1uG2CDDT8mdR/3pP8LRFTadp8GbZmZqDL/sMUjI3FdS0Oc3vnDKyqInYMzZEsqqjI2wYCis1+UHjIqtaGmI9uThfcnhHVipZbq1FqllSRyyxLk3nRPh0z2HCrUVwmi0Q0mE7me/5gYM6Hum504Sk8fVg5l1mhHJDBu/Elf7nK+vmBg7WBx8DZfloKID57lFl5Ay30/n3AMMEcCTai/3laRjIAla6yRT0bXvM7dbqCEWpDcOhdcnBy2DhEMSW2FApFfJMin/GHuff479aLq5bior0AV+/OWJQhWd0/LAdBfavhwRVIH9G1B5DdWdtv2kEZ/RsUKwGZoDe70O5kt2nRYGXtjVw3x9umKjIFXXO9A3Kyz337ryBelNqNcPS+1qfGsCAEvCZu9Ol5ZhS3slfo/bnvPpEqKKjCFMzEB9Swx9rNiE7tLHyFQP8017TL1XYaXVA/7P9jeOJspEJkOkgbr1gEvf4wkkOvKc27dN1mT95zd+m94+Hqa/SOWXA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mm: order mismatch in free_frozen_page_commit() defeats
  kswapd backoff
- [Medium] mm: higher zone recovery clears node-wide kswapd hopeless
  state
- [Low] mm: free_one_page() never clears kswapd hopeless state on
  CONFIG_SMP=3Dn
--

commit 5b5a3ad034d1d029ede1f6b3b386a5cf727b9171
Author: David Stevens <stevensd@google.com>

mm: always clear kswapd hopeless when above wmark

This commit removes the num_node_state(N_MEMORY) > 1 check in
free_frozen_page_commit() so that clearing ZONE_BELOW_HIGH resets
kswapd_failures on single-node systems as well as multi-node systems.

> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index aa1ed599c7c6b..f4f6658d4e67a 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -2938,14 +2938,11 @@ static bool free_frozen_page_commit(struct zone *=
zone,
>  		clear_bit(ZONE_BELOW_HIGH, &zone->flags);
> =20
>  		/*
> -		 * Assume that memory pressure on this node is gone and may be
> -		 * in a reclaimable state. If a memory fallback node exists,
> -		 * direct reclaim may not have been triggered, causing a
> -		 * 'hopeless node' to stay in that state for a while.  Let
> -		 * kswapd work again by resetting kswapd_failures.
> +		 * Assume that memory pressure is gone and this node may be in
> +		 * a reclaimable state. Let kswapd start the next time we fall
> +		 * below the low wmark by resetting kswapd_failures.
>  		 */
> -		if (kswapd_test_hopeless(pgdat) &&
> -		    num_node_state(N_MEMORY) > 1)
> +		if (kswapd_test_hopeless(pgdat))
>  			kswapd_clear_hopeless(pgdat, KSWAPD_CLEAR_HOPELESS_PCP);
>  	}
>  	return ret;

[Severity: Medium]
Can clearing kswapd_failures here defeat kswapd backoff on fragmented,
unreclaimable single-node systems?

get_page_from_freelist() sets ZONE_BELOW_HIGH when a high-order
allocation fails due to fragmentation, even with order-0 free pages
above high_wmark_pages(zone).  The next order-0 PCP drain then satisfies
the order-0 watermark check here and resets kswapd_failures.

If this happens during kswapd_try_to_sleep()'s short sleep, kswapd never
enters full sleep; otherwise the next high-order allocation wakes it
again for repeated futile reclaim sweeps and sustained CPU burn.

[Severity: Medium]
Should a single zone recovering above its high watermark clear the
node-wide kswapd_failures counter?

On a single-node system with multiple zones (such as ZONE_NORMAL and
ZONE_MOVABLE), normal churn in a higher zone can clear ZONE_BELOW_HIGH
and reset pgdat->kswapd_failures while a lower zone remains exhausted
and unreclaimable.

Lower-zone allocations then wake kswapd in wakeup_kswapd() for another
MAX_RECLAIM_RETRIES futile cycles, and allow_direct_reclaim() loses its
hopeless-node bypass when ZONE_MOVABLE clears kswapd_failures,
re-throttling direct reclaimers.

[Severity: Low]
Will kswapd_clear_hopeless() ever run here on CONFIG_SMP=3Dn kernels?

On CONFIG_SMP=3Dn, pcp_spin_trylock() always evaluates to NULL, so
__free_frozen_pages() and free_unref_folios() bypass
free_frozen_page_commit() and fall back to free_one_page().

Because free_one_page() never clears ZONE_BELOW_HIGH or kswapd_failures,
kswapd stays disabled on uniprocessor systems until free pages drop to
the min watermark and direct reclaim succeeds.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-fix-kswapd=
-v1-0-21028518d649@google.com?part=3D3

