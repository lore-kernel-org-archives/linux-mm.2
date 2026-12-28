Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AB08F606A31F
	for <linux-mm@archiver.kernel.org>; Mon, 28 Dec 2026 18:20:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BaHTmI/E
Received: by kanga.kvack.org (Postfix)
	id 5BD786B00EF; Mon, 28 Dec 2026 13:20:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 547BC6B05B0; Mon, 28 Dec 2026 13:20:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 40F756B05B2; Mon, 28 Dec 2026 13:20:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C83816B00EF
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 13:20:07 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 3C58A160696
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 18:20:05 +0000 (UTC)
X-FDA: 85594205970.26.5F75B53
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id 3A08080012
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 18:20:03 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="BaHTmI/E";
	spf=pass (imf02.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798482003;
	b=AE6U2DNU2gLVDr9pxxHeOS7KcH47ZiS8ekvVzz+YoyL7HZdTATj1U1VX6B1KBQMmObsLCz
	b0hGdFdB3K5vAnIUBr2Wt1enKSEgmjPCgneoMU9Sb995c3HrgMB0RkZrKoZaxGpv3PzcZ/
	iQyxQV6O+zOrxs0+xjj6kglbvjgebIw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798482003;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ay5pQs2gFmGVwLV86lph7PB0Q/SBS3G0ieqvuf2J6+c=;
	b=6SBMhmTNL1v9B9fOF4IgXcqIr27JwPXcNHP8vgYAHTXL8mvreUd6Q8HitF3QaOMTt8JLvQ
	VQexeSQgsrRVAAwODzNyhBnCQel37nQzqQ30LrtcspW3tbF2rKUa5O+u+TASYIm89RTicT
	GIQbc0Npk6F48Pn3cJrWhA8lSmnSoT0=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="BaHTmI/E";
	spf=pass (imf02.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2275840B38
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 18:20:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05F621F000DA
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 18:20:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798482002;
	bh=Ay5pQs2gFmGVwLV86lph7PB0Q/SBS3G0ieqvuf2J6+c=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=BaHTmI/ElMLGnCkd4S4kRaApG/0lxW0nVaG1x+ChYE95fG3ezfAJYaODTvKhrp7np
	 jeAbcDRM6H+ukAaJHGN620x3839tombpH2J2GznBBSVbQRAq7BzlL7jL1KQ1+8l/+g
	 9Go55hpvMUtNmmH1r6e4iiILYKJTrQgbiWdMuepEO1ULLBacfq1FUuuBryklLO1C3C
	 qZNBd55fAIgAiCzxQpchuzgsYNouBA+qsx+ax60/eCRElnL14n84sKqZxfLmJ7YIkN
	 FiQvSydmJjHmfxVtd5kHyvwd6qcYI/28GIS4ix356AFsjxAensOlsaxWtPWzqTrAgT
	 VbGla8iu2zOyw==
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c55ca0025c1so865017666b.0
        for <linux-mm@kvack.org>; Mon, 28 Dec 2026 10:20:01 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEHK2yJBbsyCgk1D96DkV9mqeOj18aKpQSUm/p+7VSahPRH0EbCBRSMcw2pD/t7/i3VP5Ns8Urzsw==@kvack.org
X-Gm-Message-State: AB4q+uF+zWnhbpEXflKS6E0vkNOaqB+rzmoDDikc7g+fNiQOyBncnEYj
	uzXEZH63PELtOre12Ecoe8FIunimvo1CyL6PjNuY97x5uYfk1bEVUbBtqV5/LUMLIjcZsxYs9us
	3CpyQrmUtH0p0TiNNJtZqcaLqhHIIqDc=
X-Received: by 2002:a17:906:c142:b0:c55:854a:55a7 with SMTP id
 a640c23a62f3a-c59ea7d3ba5mr1310924266b.10.1798482000940; Mon, 28 Dec 2026
 10:20:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261226021001.3034727-1-caixinchen1@huawei.com>
In-Reply-To: <20261226021001.3034727-1-caixinchen1@huawei.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Mon, 28 Dec 2026 10:19:48 -0800
X-Gmail-Original-Message-ID: <CAO9r8zPn+0FQHPi=judQ-gLWhfn3=mr8VLb+gr5VVn3P0FDdnw@mail.gmail.com>
X-Gm-Features: Aa3M54p8JvXEilOGJEtYM94hxWB9bVre81TDy-Gt8j4WMZ8lyEQ-d8QVng1vFgg
Message-ID: <CAO9r8zPn+0FQHPi=judQ-gLWhfn3=mr8VLb+gr5VVn3P0FDdnw@mail.gmail.com>
Subject: Re: [PATCH v1 -next] mm: zswap: stop shrinking other nodes on LRU_STOP
To: Cai Xinchen <caixinchen1@huawei.com>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, akpm@linux-foundation.org, 
	linux-mm@kvack.org, lujialin4@huawei.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: ftspythkyhjsf75mw85hhky9b8iindyo
X-Rspam-User:
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 3A08080012
X-Rspamd-Server: rspam01
X-HE-Tag: 1798482003-766925
X-HE-Meta: U2FsdGVkX19l8P8UcbF3I3WEa5julXx/Bghca9ONVjNY45bPbfq4MNAr4jQrqRMx4jAzeEOyxQWIwM0TZ9QrfkD2EvRdmcTzuiThHxzCifG6AnWajwNvHT3AnZjh07IPj53/nUE8Iz/YvvEbmhs5AZRjdh/2X/iEDZodg8M95BsYnrpAVcwbNmApz06euI2awvcLyPnt4IvbscNzkQnIkn9LadWE4YDqozKE6AeVR8y1H+RvbqdKY+5SYGH5PHa2iYp7WZr7dUKgH7/M76TjqFxeRKetcLy4j5XsicPw90raslgoCO5i3581FwIuVnA5k3i4QxcNhQjK5GXNRpHcACLBK4Sr3WULQ0vm3E/9YEB8ZheNt+Pn7IzLNaHjh401mi2/+mnL/WLkUsYB9JVaJLb/Dpg7ugKi7myToQ2yVKxF3GHSd1/epUisygX14CFD1n2Ce1NlARjjUaXvl8GFZmcpUMTR1f40amaHJ1GGDCbuWV42ouTTVDY4laf15TDER4I36goEfwM2sK4MiBVj5ZT6F4yock4RmqyHd8yhL1eSG+Qx+T/HQ4aJFBYPG5kzPMtJuBY23xcz/H7U390xud/C5CLT22GwLX4O8eKPEhJCuNqc7TWiskOgjPDmx6daChrU4sqMDQcN0o1a/gB/PUujCReZeEk4bAV3HQZg804x8Xwczw331IVYsvWYDCxk+GhLXVsIYbqQMMrrcqMcL0d5Vjg5cV0qoqHCllr46oPH68Zc35jLgVFOF1wFNdQSMS2T36bwqLm791h5o87VxxOS70AV/Cw0+hthOXbob881KXyi8UYrE79VMLKraISS2Tu+iD7GvPfQfP4v1OHVTI0F6estHXPd2+9yhV0TWoHJXTw3O83FfRjO7s01pcnI249lA6v2MgGbtqB2QidMTy33FqrOoULfQ0BQLMkfA4udakTGaHWn5su57egozk7yQjYTdARLf/QUa38k7D9
 OGpTZHtL
 qTTGmZ0Sc/zoJhszJtXJTpHHDbYilt4Au5+Rmr2MTG2LRukXCaGTFxcECTsAC75Zh017lRkHuPrtnAblxgn3EpSe6wTiw/C6sZd7EnjZgifx9C8/s6J/5FHGFGiKGuyhWei7zSJggDV6PHePCftMGAF2dvKakDJOVJgd5q8k7nr7qK+e/rYd7YYA7797YuQHAxjn2iNw20K4y39xf4sTTsZaHb7yC63oH8uZwQCgqQ8oiC07wlmxI3vK/GQf9MqAP0E2t1fNRKdwWpBerhJxVtW9kgx4gcMLxzhVW7ajA62jCHpOWsl3NTPMwJIXAGegXUcxgNu2jhD09owGkc0RdfwF34DZayRU+zJd8ynBVp25wYexB3eQ+bI2L27YsGVn0sPCICaSdx14MQmTzvPcReETEHpDHkWlcpwETfU6J86RyYlkJxC3ICcHl8QeQBszDE1dgsXxS9ydIoaGKDn0ud8BcK+YspyHoY5VZO8XYH7dVlLjGTjUErexX0dBZJP+LZNS2Vu8fbPt5lZMHm2NeCjuEpVWmAgeYdqbIRdtNSVFtrT0Urks8Jl5FUHabfV6Ij6lQje80mJYnnYc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 25, 2026 at 5:40=E2=80=AFPM Cai Xinchen <caixinchen1@huawei.com=
> wrote:
>
> shrink_memcg() walks every N_NORMAL_MEMORY node with
> list_lru_walk_one().  When zswap_writeback_entry() fails with -ENOMEM,
> for example because the memcg is at its memory.max limit,
> shrink_memcg_cb() returns LRU_STOP, but this only ends the walk of the
> current node.  The outer loop still proceeds to the remaining nodes and
> starts a fresh walk for the same memcg.
>
> Record the stop in zswap_shrink_ctl and break out of the node loop once
> the current walk stops.
>
> Signed-off-by: Cai Xinchen <caixinchen1@huawei.com>
> ---
>  mm/zswap.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
>
> diff --git a/mm/zswap.c b/mm/zswap.c
> index cbaf928f869a..76476601a3d6 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c
> @@ -1057,6 +1057,11 @@ struct zswap_shrink_ctl {
>          * the swap cache, and set it to true.
>          */
>         bool *encountered_page_in_swapcache;
> +       /*
> +        * Set when shrink_memcg_cb() returns LRU_STOP due to -ENOMEM so
> +        * callers walking multiple nodes can stop as well.
> +        */
> +       bool stopped;

Given that we don't set this to true every time we return LRU_STOP, I
would rather name this something like stop_walk? I also wonder if we
should also check this in zswap_shrinker_scan() and return SHRINK_STOP
(similar to encountered_page_in_swapcache).

An alternative would be to keep track of the error here directly
instead of 'stopped', and always set it when returning LRU_STOP, then
have the callers check that. So zswap_shrinker_scan() just checks for
any error code, while shrink_memcg() checks for -ENOMEM. The advantage
here is that we can replace ctl.encountered_page_in_swapcache with an
input-only flag (e.g. ctl.stop_on_swapcache), since the output part
would be covered by the errno.

Basically something like this, we can even split it to a
refactoring-only patch converting encountered_page_in_swapcache to
input/output fields, then the added change to shrink_memcg on top,
WDYT?

diff --git a/mm/zswap.c b/mm/zswap.c
index 556953a63daab..06cd651d867d9 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -1034,11 +1034,12 @@ struct zswap_shrink_ctl {
         * once it is done.
         */
        struct swap_io_ctx io_ctx;
-       /*
-        * If not NULL, stop the walk when writeback finds a folio already =
in
-        * the swap cache, and set it to true.
-        */
-       bool *encountered_page_in_swapcache;
+
+       /* Stop the walk when writeback finds a folio already in the
swap cache */
+       bool stop_on_swapcache;
+
+       /* The writeback error code leading to LRU walk stop (or 0 otherwis=
e) */
+       int stop_writeback_err;
 };

 /*
@@ -1251,11 +1252,10 @@ static enum lru_status shrink_memcg_cb(struct
list_head *item, struct list_lru_o
                 * Also stop hammering if the allocation is failing (e.g. h=
it
                 * memcg limit).
                 */
-               if (writeback_result =3D=3D -EEXIST &&
ctl->encountered_page_in_swapcache) {
-                       ret =3D LRU_STOP;
-                       *ctl->encountered_page_in_swapcache =3D true;
-               } else if (writeback_result =3D=3D -ENOMEM) {
+               if (writeback_result =3D=3D -ENOMEM ||
+                   (writeback_result =3D=3D -EEXIST && ctl->stop_on_swapca=
che)) {
                        ret =3D LRU_STOP;
+                       ctl->stop_writeback_err =3D writeback_result;
                }
        } else {
                zswap_written_back_pages++;
@@ -1267,9 +1267,8 @@ static enum lru_status shrink_memcg_cb(struct
list_head *item, struct list_lru_o
 static unsigned long zswap_shrinker_scan(struct shrinker *shrinker,
                struct shrink_control *sc)
 {
-       bool encountered_page_in_swapcache =3D false;
        struct zswap_shrink_ctl ctl =3D {
-               .encountered_page_in_swapcache =3D &encountered_page_in_swa=
pcache,
+               .stop_on_swapcache =3D true,
        };
        unsigned long shrink_ret;
        struct blk_plug plug;
@@ -1287,7 +1286,7 @@ static unsigned long zswap_shrinker_scan(struct
shrinker *shrinker,
        swap_write_submit(&ctl.io_ctx);
        blk_finish_plug(&plug);

-       if (encountered_page_in_swapcache)
+       if (ctl.stop_writeback_err)
                return SHRINK_STOP;

        return shrink_ret ? shrink_ret : SHRINK_STOP;
@@ -1412,6 +1411,9 @@ static int shrink_memcg(struct mem_cgroup *memcg)
                shrunk +=3D list_lru_walk_one(&zswap_list_lru, nid, memcg,
                                            &shrink_memcg_cb, &ctl,
&nr_to_walk);
                scanned +=3D SWAP_CLUSTER_MAX - nr_to_walk;
+
+               if (ctl.stop_writeback_err =3D=3D -ENOMEM)
+                       break;
        }

        swap_write_submit(&ctl.io_ctx);

