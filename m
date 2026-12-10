Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B607F606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 04:46:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cs5iBMtE
Received: by kanga.kvack.org (Postfix)
	id 98C4D6B06CB; Wed,  9 Dec 2026 23:46:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 962C06B06CC; Wed,  9 Dec 2026 23:46:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8A0B46B06CD; Wed,  9 Dec 2026 23:46:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2E1156B06CB
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 23:46:35 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 9EDD91A05B1
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:46:34 +0000 (UTC)
X-FDA: 85526837508.21.97E941C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id EA748C0002
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:46:32 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cs5iBMtE;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796877993;
	b=JIr+GGgZQoUH5ry3a42IxVO3P7Yeu132P21WX3PowllRhhR0ejTf797w+88t5AmewlTihi
	dhFyK5ufYtjhwOFzBZfV6E65kjqXNrgtB/VR+49DrI4nIusXyX+Hr6yyudKL+HU8BkKj22
	nOkzlmAdaYZvsDPXZM7y1bqp0nV7kB4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796877993;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rsafshuotvs5vSTo6M8+Mkty37gamwszaV/O7u44y/U=;
	b=V4CoXXokmar/lvvUVDunqDz7asIQ/+XrCBdXGdCb8C28jqAFWEWn7SKfmpnuhQ2d6WffXt
	74HcEZFKMHWqPmWNEJkmUKSOyFsCczphagCJSWjN9Fg3le3P+I0JnBt7HLsbHsNuhEut7G
	0E8HqXGgTNfpCTtMIRzkAkY7HamQ/4U=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cs5iBMtE;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0D8244308B;
	Thu, 10 Dec 2026 04:46:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB1801F0092B;
	Thu, 10 Dec 2026 04:46:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796877991;
	bh=rsafshuotvs5vSTo6M8+Mkty37gamwszaV/O7u44y/U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cs5iBMtEY3P2k4KcJAFw0XTUHlnATlgqBE+sKKFGNbWBknhqSH5WHM2KrcXQdhMHd
	 99bQAXfQ15LO9E1fsOgapWpQH994TfhM6BKdhNdHUTmF+mrIFiAOiiU7rUiBlUegLe
	 zaJYUT7gY4hSLd8ZEXmblNieWvjKG+5TLHUF+rYFyu+3+jbSOyEvLOJfJDOssYwJXg
	 CvaIO4Xgm6D1zBQVVgTyknxWC22Trxk595YuM+gkzEstVaMgNlg52fmiEvG93QDBvm
	 sN9k3ajqdT3wn/QqlpClHS+GRpdTFMvb8VbLSEX3+UZYclyWXKI5hd4vk1voUgYQ+M
	 yBXjtbaidCKVg==
Message-ID: <sashiko-outbox-260193@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] mm/vmscan: reset kswapd hopeless in root reclaim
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
In-Reply-To: <20261208-fix-kswapd-v1-2-21028518d649@google.com>
References: <20261208-fix-kswapd-v1-0-21028518d649@google.com>
 <20261208-fix-kswapd-v1-2-21028518d649@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 04:46:30 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: EA748C0002
X-Stat-Signature: ugrpgfr7irs4mo3g6i4f1o7nsjhjhw8g
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796877992-10250
X-HE-Meta: U2FsdGVkX18W58rJEXACkmidfcpacg6X029nMn4ExoQTttSMMLECQCrNZ/XzMhsuBQDJsr1i1KJngHQzhDpv3/TRTx86j4hoLH2YpFpYOVb1dfx41cW9UxpoQDYifn045psk/lKOINezosp2zZx/bo/PPCJuHMEc1QDLEdhpxXuOBOdTPTIFuT9Mhw2fGEaBWHzqqUah9R8kxTQXEIZYnJccBHpCCdrYrrOMtcoNngxqn9NnSazlfEXWxomZTKxYI/tjVxNjYquDxwHj8s9RAnjTSdXbyN8yQoZOxYBtWc7ad3ARiOXuWa4KhE39WtkbyoouHAfhFbj2HKxTKN/LR/hEQR029AN+WDO2D9uO6HOFm7WFSTXvui4QpksuHOlBlXKZxe6rsJiqzFI8UB0DBomJbH8FFM35F004oXkn5Dal4J9p7Haosq6MFze5MOR5aS9CXhkt/5/8VXyzWMz7sAW5KWsS1VD5E7gHrplbpNNMBMuWGr6leabwMKvy90Zz2YYWKEJGQa/xAceMe6zC8TY+iKiQEg+PApncsJaZ4NNQVcINzxWYBQCGaDHnRrTROPnWK5+EcqUehtTYW69CIR7X8VGstqYvEkH/aX1tjvXSBuQdZQ6yynRfq0VG9jlRQjP1ufCgoGErPy2gwliycik8HemiPk9h7wnwzzkhRq53JwxE3VxtWEAYrV22CnRunY05QlV5WHi+b1h8fLxJhK4D1ZaKQYqd/2/fd/LkAV3Vj6JcxR5rds7Z7tTGQtueiiWnUSPjesIYqoNy0DYR5Cdu7+tpzdYC/IkWJwZsFJwAkPE6pan388CCRo6Br5TKnAQczPGsXBdsh9pjDsxioA41N1hVuni9RtgfbPwiN9aG6k0PJn9cLSF7d82dB0MzUiDL8inkw86UDEE0cxoC/Cs2g4fqHNtkkpiCJkhHjmL/U05M3qEie3zRtPj+0hETMJJczLgXubov5murDWX
 7XRe/+Mf
 udFzppWTsEIfDiK7dMJRf3Dfafe7G5EL7YXeawHkz/28y0W7BnovLcAzPZDLFPUSDZAU7Zk7Fr7k9KbKQ90g/Q8hnvvwHDL7Q1hLjRBT+4hZOJkeK3aD4YWYWSRf3oNCecPfxEr38lsEMKHr5OV472T3tbaoINFIuf8GjnrO9bdB2DkypPKGlGpTVH1Pifn1ULCXuhBZfSB5ZTStx4Oz1FFqr5CMu5KDM+XsJ4aXxD89X56EgbxeTL+7xM/NOffsQtFN2cUa9PM0TLNrdRT3LmHNJiuMMuVAbq//4+rgr66Ocrd7X/LXfVA5HLMLZgvh0uoPoEge7SQ66B9CeZtrQf3pq8cJqhzm9QPj9/GUnOBZI5JqWSUazasLY+ewSx1dfqKMMDQ4yfVst33QmqLfwHUCisQ73dWgG05YvCw4EWY69Cx9R2Y+/e0Lp+wtAyrzRUCb8l6Z/D9R/Z2LpAY6SAZiqlN677J+kAb3N/0OwrMX17g6zFXW9Yfk3BRdEUKjb6XIvmMxJtz7oC4FQV2mdrVrht11AJOkz7jEITYZcjIELxiz01lMpVYmgN1l66U/On9phSaBSnx+rpwoKogj+A0EL0knWb82haLl/X3V2NxLTNDh9txf8Li09VMs84fO4GbyVFZGNj+l561rEAQ2BMORnKvKMrzn069d0Y1H4hHNujqaq02+Il94MW2WrCW+552vHqFVQP5QO7E6RDfC5EIFw4HbEMSit9FDEDK3rhbQF22+DT9M12BjdZ4PTsiXAwvE0RGupalwk9m9xd+XQH3aRFA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm: kswapd_try_clear_hopeless() resets kswapd_failures on
  proactive reclaim
- [Medium] mm: kswapd_try_clear_hopeless() resets failures on
  memcg_low_reclaim
--

commit 8401d153e4d6b3f880847ebe037cb133f4483365
Author: David Stevens <stevensd@google.com>

mm/vmscan: reset kswapd hopeless in root reclaim

This commit makes kswapd_try_clear_hopeless() static, passes struct
scan_control to it, and resets pgdat->kswapd_failures on reclaim progress
whenever root_reclaim(sc) is true in addition to when the node is balanced.

> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index bdd34e96cf6e1..d71b673c00e8e 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c

[ ... ]

> @@ -8141,18 +8144,18 @@ void kswapd_clear_hopeless(pg_data_t *pgdat, enum=
 kswapd_clear_hopeless_reason r
>  }
> =20
>  /*
> - * Reset kswapd_failures only when the node is balanced. Without this
> - * check, successful direct reclaim (e.g., from cgroup memory.high
> - * throttling) can keep resetting kswapd_failures even when the node
> - * cannot be balanced, causing kswapd to run endlessly.
> + * Reset kswapd_failures only for root reclaim or if the node is balance=
d.
> + * Without this check, successful direct reclaim driven by cgroup
> + * memory.high throttling can keep resetting kswapd_failures even when t=
he
> + * node cannot be balanced, causing kswapd to run endlessly.
>   */
> -void kswapd_try_clear_hopeless(struct pglist_data *pgdat,
> -			       unsigned int order, int highest_zoneidx)
> +static void kswapd_try_clear_hopeless(struct pglist_data *pgdat,
> +				      struct scan_control *sc)
>  {
>  	if (likely(!atomic_read(&pgdat->kswapd_failures)))
>  		return;
> =20
> -	if (pgdat_balanced(pgdat, order, highest_zoneidx))
> +	if (root_reclaim(sc) || pgdat_balanced(pgdat, sc->order, sc->reclaim_id=
x))
>  		kswapd_clear_hopeless(pgdat, current_is_kswapd() ?
>  			KSWAPD_CLEAR_HOPELESS_KSWAPD : KSWAPD_CLEAR_HOPELESS_DIRECT);
>  }

[Severity: Medium]
Can root or per-node proactive reclaim spuriously reset
pgdat->kswapd_failures here?

root_reclaim(sc) is true for root memory.reclaim and per-node sysfs
reclaim, both with sc->proactive set.  Proactive reclaim can override
swappiness via sc_swappiness() (e.g. swappiness=3Dmax with vm.swappiness=3D=
0)
and free anonymous pages that kswapd cannot scan, without balancing.

On a hopeless node, periodic proactive reclaim will repeatedly clear
pgdat->kswapd_failures and revive kswapd into 16 futile full-node passes
that burn CPU and thrash hot file cache.  Gating the root_reclaim(sc)
branch on !sc->proactive prevents this unless the node becomes balanced.

[Severity: Medium]
Should this also avoid resetting pgdat->kswapd_failures when
sc->memcg_low_reclaim is set?

Under classic LRU, balance_pgdat() leaves sc.memcg_low_reclaim at 0, so
shrink_node_memcgs() always skips cgroups below memory.low.  Global direct
reclaim in do_try_to_free_pages() retries with sc->memcg_low_reclaim =3D 1
when sc->memcg_low_skipped is set.

If all reclaimable pages on an unbalanced node are in memory.low-protected
cgroups, direct reclaim overrides memory.low and clears
pgdat->kswapd_failures without balancing.  The next allocation wakes kswapd
to spin through 16 futile balance_pgdat() passes without sleeping.

Gating the root_reclaim(sc) check on !sc->memcg_low_reclaim avoids waking
kswapd when progress required overriding memory.low.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-fix-kswapd=
-v1-0-21028518d649@google.com?part=3D2

