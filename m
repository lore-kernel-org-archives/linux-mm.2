Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 50EE2606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 21:37:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fzb2WnUT
Received: by kanga.kvack.org (Postfix)
	id 58D1A6B05BD; Wed,  2 Dec 2026 16:36:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5648A6B05BE; Wed,  2 Dec 2026 16:36:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 47A936B05BF; Wed,  2 Dec 2026 16:36:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id CC8A96B05BD
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:36:53 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 57898804C9
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:36:53 +0000 (UTC)
X-FDA: 85500353106.26.80010E4
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id 64DF5180006
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:36:51 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Fzb2WnUT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796247411;
	b=gdBVS8wxoes4OKD1Wo2KxGRgmTTYftRrLPoTAr6lEWWVEHRNyDbNUch4Relr+qND/e7rG+
	c+iU3lL6CVcWid0hFvPhGA+UIZsNEya6sLEHj7EWP+CRVFQt3x56vstVpGxYCQVuA15hhT
	ZmIE7X5kPZNqLc8y/ygVkOwIwjEF4as=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796247411;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+QkhLwkG3TN21ZGWwTaKXVbHecnZ/8Ed++wVVf01FNI=;
	b=iMvqRGAst/ftsO/argGc/3pz9pxUU6D11xoENzZNw4/EYHPxWjMV8pL+KxXUVu0DrluRON
	/f9I3ak7JexRfdqYUHkeFGbX0tI7jgZozlDRLetHWLQmc3gzWNRvcPQlpjBQKL/WBeRQRN
	Sos7Or/557he3smOO4UBXv8ybPsfp3g=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Fzb2WnUT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8F6A1457CB
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:36:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69E701F00927
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:36:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796247410;
	bh=+QkhLwkG3TN21ZGWwTaKXVbHecnZ/8Ed++wVVf01FNI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Fzb2WnUTzbIxQPiEvZchFjGBmY0fbaLsVNFm2omAcMQJpHDhFUcXLt3doF5Xlt5UR
	 AmfDUvzClezaHWOjUDTFzuFphst8dOEUBs/GL/pP6fOim8ONHVpeubslsMVinPnuXj
	 SrpttesvUe90ZWw0niLCaW8JjPfL4N3nDbi0vik1kGLXG47NmEsFhREFXVsjW8/oW8
	 +4MA9NQj2hCh1OFfdw8LGW0dfsWlTHSy6cAH58t0n44BdDnTKiRMzRFhLtNsvezUTk
	 j6MZBGaUyncTFeb6ZadU0Vvu1SYA73qeI+N+c7T0LiuoakNfX1E2tGlAMMLBLqrmTh
	 EhtdbmKb61r8A==
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-9210f2622ccso144096336d6.3
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 13:36:50 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFy5yDLcNDlHK9NyqZgI1z3+sStpaF1ak6rpNQ8oLWgbRe6q7BXAv5eK/kyiOOhjGiAYFAApBgMow==@kvack.org
X-Gm-Message-State: APuU4Z94MMo2qyQA8SqbTbKO3SiUa9e5tjjgJ4JeLjmfah2kOfd76k8r
	ng+wBlS3S4L8rTOHSMi45LxtF8Fi8Yfj9mW0ni3HZ/E8CqP7/Ggq5Lia74Jgm3wnuzCGlCXnZU6
	u1gcptiFmNa5vBfN1bP2WW6DXn/SXVAY=
X-Received: by 2002:a05:6214:8616:b0:91f:2374:d001 with SMTP id
 6a1803df08f44-92134aef4e6mr799548816d6.25.1796247409773; Wed, 02 Dec 2026
 13:36:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202121419.4026587-1-hanchuanhua@xiaomi.com>
In-Reply-To: <20261202121419.4026587-1-hanchuanhua@xiaomi.com>
From: Barry Song <baohua@kernel.org>
Date: Thu, 3 Dec 2026 05:36:38 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4yayU6ukCS1gp-_dA847KxgpUnw_6BVq2rrgWSgXy9XWg@mail.gmail.com>
X-Gm-Features: Aa3M54pd17rwDyYm56_ef5yWyVCYeOg9si6BKkJ8PRdQPItvUS6t_PJOVarOGhc
Message-ID: <CAGsJ_4yayU6ukCS1gp-_dA847KxgpUnw_6BVq2rrgWSgXy9XWg@mail.gmail.com>
Subject: Re: [PATCH] mm/mglru: document swappiness for the aging command
To: Chuanhua Han <hanchuanhua802@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Kairui Song <kasong@tencent.com>, 
	Axel Rasmussen <axelrasmussen@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Baoquan He <baoquan.he@linux.dev>, "Liam R. Howlett" <liam@infradead.org>, linux-doc@vger.kernel.org, 
	linux-mm@kvack.org, Michal Hocko <mhocko@suse.com>, Mike Rapoport <rppt@kernel.org>, 
	Qi Zheng <qi.zheng@linux.dev>, Randy Dunlap <rdunlap@infradead.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Shuah Khan <skhan@linuxfoundation.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Chuanhua Han <hanchuanhua@xiaomi.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: swcj9m9o1edibcgms4jggjim4yd6dyip
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 64DF5180006
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796247411-764548
X-HE-Meta: U2FsdGVkX19IwBDMyYTPcQGejry63RUw20JwUIfR6bIjQdeBOQblJ6SrdG2jpJdWiVBunNgBTequ80t+M+8OltDmknCnstQjZj9wbeT42UW3QXPiHrN0a7BL3Ea7OSAeeFoi6mSRe7U/LKQWXsgiYqglR+pWgGFJC/OR5C4pbh+sR38pDtW3nPJCE6tF5mwCX6cslXHhf49MfoO2k9zPlTQKIPJ1WQv+dU3ifpfjcSo4stVOI8MQxAMZ8kh3Stj5HdryftsMfjNue01nxj48pjhRDlTFcQ4yCOpDEngL9H/0VE0c2Zz8gtnCUx0pVB8EZdYNxGJpnteZU3vXlKENgKSK4s7X0tajOFQyGb3yEIKBYOH4IzLg9iuElw8vI/v/4Dj7Ev6FgSOGlmxkXauTKDPSSa3HoVjLLr0HHhf1Ra3WUKGetLX/KD1oK3WhZp8ReEiz7ICpugFQCQBiFa8DJUoLzkbcnYu3oI6Q+/OvVAYNWciU6W+K291vy3KoGYG22F0m1ZYRdpKr3LZMMKkKW/xc6+cJOCp7NQNutXfq8+dXS6/Qr7QKW4tigqJpAFKHBET2lQGRZTvZUKR/5Q2xI7V0fvkbdCyE0S/04W2q/b6B+KGcIQ17sG8ySScszS0QAnDoMP9YnlFtcnmICTOCWy1oYkgBYQSVjl0FCWfS5IRQWfHjkJrUDBE/XbKWNINw93x0pmoKZ+9mIHwOGM2TTdK+j4QL1dqDYheqdNI7QhOiCdFmksBa+NtxGAvX/saPZz3179C/lUIpsPfiMHnNaGdXap0PwH1u+CB012F/Ur9PZecxtjm+YPoz0FU+ZWp65nyFzKG8W8AqkW9O3//+zRD8czbuW6BUUxcM92l/OD2XV5VMLeiSHluu29Lj94QldrGs5LT+NPywObDX9N+EDmUJkTZmrI3aTKoUpVIGybw7d84/3EqMb1xWpge+NpLxGplB+K95G2YMEWB+is0
 cwESPPqi
 U9eiepBxjXWDmKQBuvxFFv6Lqv8w/1rsPXDAba94d6q90F61Hvef0hmLjs0OFb3Jx/CtPDwKMhp0VkxN3FUn3Tb5c8jQk5uzvi33k557dBvUvoMB/C4tnsjqU4t3EmNVTG9d+yK0TZLz+rKGLDLN1svRSTSggFZthQYfcN69TRESGcAz/BswvAurP7tD+onlEWp3nktDHtK7SKmqj23IyHHRqpZ4zeMRgOUn/QSVaYA0191JckqRvme5hTwpya7S+r+1oIIAqurRW0JF2QrQrbxInZklJGTXwPymPQndGZjNVZxlF1ZRNFS4IC5cgXOvpkDWGrBL+n9LqwM282y6xMlclrc3FaWXkfklqO6KBDxFxJaHPsOo+xtdbcdRuobdW/At9NnFdkAg9iRDkyc4lnb8pmhm3kPWeN2n6HSGBhAUISVf+SGVo/5GwAi6zJvZATN/XF8dEwBgDHC5kiqETX5TL5Exb/fPlJPGyGGCdsuLO9MMUuq6j4ZpUJOz1tdKxpsKefAREqML8cOF5CHx6InpFmmndQebS4A9NmM0JUfvb3eu7o8AYaO62rA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 8:14=E2=80=AFPM Chuanhua Han <hanchuanhua802@gmail.c=
om> wrote:
>
> The fourth field of the aging command in /sys/kernel/debug/lru_gen is
> documented as can_swap, but lru_gen_seq_write() parses it as a
> swappiness value, the same as for the eviction command.
> Commit b40599930f00 ("mm: add max swappiness arg to lru_gen for
> anonymous memory only") added "max" to this field, but documented it
> only for eviction.
>
> For aging, the value decides which pages the page table walk scans: 0
> skips anon pages, "max" skips file pages, and any value in [1, 200]
> scans both. Document the field as swappiness.

The description is correct, but the subject is misleading. You're
fixing the documentation, not documenting swappiness for the aging
command.

Also, please fix your Git configuration so that the From and
Signed-off-by email addresses match.

>
> Signed-off-by: Chuanhua Han <hanchuanhua@xiaomi.com>
> ---
> Tested under QEMU x86_64 without swap. A task in a new memcg touched
> 64 MB of anon memory and 64 MB of a mapped ext2 file, leaving the anon
> pages in generation 2 and the file pages in generation 1. After
> "+ memcg_id 0 3 swappiness", lru_gen showed (seq age_in_ms
> nr_anon_pages nr_file_pages):
>
>   swappiness 0, only file pages scanned:
>             1       1013          0          82
>             2       1013      16394           0
>             3       1013          5       16448
>   file pages moved from gen 1 to gen 3, anon pages stayed in gen 2.
>
>   swappiness 1, both scanned (200 gave the same):
>             1       1017          0          82
>             2       1017          1           0
>             3       1017      16398       16448
>   anon pages moved from gen 2 and file pages from gen 1, both to gen 3.
>
>   swappiness max, only anon pages scanned:
>             1       1028          0       16530
>             2       1028          6           0
>             3       1028      16391           0
>   anon pages moved from gen 2 to gen 3, file pages stayed in gen 1.

These words don't seem relevant at all. Please drop them in v2.

>
>  Documentation/admin-guide/mm/multigen_lru.rst | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>
> diff --git a/Documentation/admin-guide/mm/multigen_lru.rst b/Documentatio=
n/admin-guide/mm/multigen_lru.rst
> index 9cb54b4ff5d9..431013f098de 100644
> --- a/Documentation/admin-guide/mm/multigen_lru.rst
> +++ b/Documentation/admin-guide/mm/multigen_lru.rst
> @@ -122,10 +122,12 @@ the former is the largest and that of the latter is=
 the smallest.
>  Users can write the following command to ``lru_gen`` to create a new
>  generation ``max_gen_nr+1``:
>
> -    ``+ memcg_id node_id max_gen_nr [can_swap [force_scan]]``
> +    ``+ memcg_id node_id max_gen_nr [swappiness [force_scan]]``
>
> -``can_swap`` defaults to the swap setting and, if it is set to ``1``,
> -it forces the scan of anon pages when swap is off, and vice versa.
> +``swappiness`` overrides the default value in ``/proc/sys/vm/swappiness`=
`
> +and the valid range is [0-200, max]. If it is set to ``0``, the page
> +table walk skips anon pages; if it is set to ``max``, it skips file
> +pages; otherwise, it scans both, even when swap is off.

I'm pretty sure we don't scan anon when swap is off, as
can_reclaim_anon_pages() returns false. So please drop the phrase
"even when swap is off."

static void lruvec_evictable_size(struct lruvec *lruvec, struct
scan_control *sc,
                                  int swappiness, unsigned long nr[],
                                  int max_zone)
{
        ...
        nr[LRU_GEN_ANON] =3D 0;
        nr[LRU_GEN_FILE] =3D 0;

        for_each_evictable_type(type, swappiness) {
                if (type =3D=3D LRU_GEN_ANON &&
!can_reclaim_anon_pages(memcg, nid, sc))
                        continue;
                ...
        }
}


>  ``force_scan`` defaults to ``1`` and, if it is set to ``0``, it
>  employs heuristics to reduce the overhead, which is likely to reduce
>  the coverage as well.

Thanks,
Barry

