Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2FBF6606A331
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 00:56:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PDRWc7mJ
Received: by kanga.kvack.org (Postfix)
	id 1DE536B05B1; Wed,  9 Dec 2026 19:56:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1B6376B05B3; Wed,  9 Dec 2026 19:56:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0CCA76B05B5; Wed,  9 Dec 2026 19:56:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 80C866B05B1
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 19:56:24 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id EF3ADC0625
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 00:56:23 +0000 (UTC)
X-FDA: 85526257446.13.62A91A2
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf07.hostedemail.com (Postfix) with ESMTP id 2B57740012
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 00:56:22 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PDRWc7mJ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796864182;
	b=ydVX3ejGX/c8wk8dz7wTSoI5kQBBCOgrqtY4AzOvSZtS2s3VmCVLWQ08hreNw7J+8NObkD
	hJIybyU1LjsU80gyYYovhUH3VBPkBMy/wk5Q1esIa0hseDz4bJps6x3pwULdmG4RMyYTl3
	BIq8t5K23AGC46kJh6NQZB4t+Y+TZCc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796864182;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tnifXuMO34YlTM68UJNEIlbZcXEiVxwD3F82oUx+szw=;
	b=2JwTV9vURQijhXomiDtzFajsgoeIYDALT1Ct7us5rW+txs7vVnEg+VScp4ZOQFE+BK1DjM
	rqpWyLhAxKPE+hV91i2SwNrwB+ItooiFANaD2h2C4olUoIJ6zOFhUTtANWttdbVRm2BmxE
	2/+J7A+JAJYrqBWzd6MfwwdMP9Kwtcc=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PDRWc7mJ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A5FB16206B
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 00:56:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5ECDF1F00A14
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 00:56:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796864181;
	bh=tnifXuMO34YlTM68UJNEIlbZcXEiVxwD3F82oUx+szw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=PDRWc7mJP+aOUAEgiYgO+q+v6ZnXrP2LXGTDwCOng782u9MfPyuPkXDDrSnT2TJrS
	 6IsgS/wkEmNPCYXlO7MH0rEO3uuTiRCJbb+2/R6og55ZlVEk0p23zXrDsZLXydtelT
	 cUuDzvdz01u8PzWrIcNHkQXFYdT2P/4zjiZJJhQnqJt6KLnHF1MDdKSLgUO1YbEpPc
	 jEOG+GvDFC3iNa5JX60e43uFgtBo3LVAbC0BE8Aiizu0sGdxqmmHPbDgW7Ne85K3Mh
	 nsmET1hwgHv/72stpKY4mbvildS3Ijb6MQATcy014UuUDTnyvIufdx81Gx00/MoDO3
	 1vmcq4ir6jNcg==
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94961b68685so153961485a.3
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 16:56:21 -0800 (PST)
X-Gm-Message-State: APuU4Z/IqbePS4UOBkJTQifHxVCqKE5/XdLIW0jhorGdtLgh0wvM6BmD
	QGsTIdc6W75fJhQXBRiX9okbqQlAAWHY658BR1YLRYhhgnyxa+ZeeLSyXOk1GwDs9l/qhi3almk
	t3lhMxasrhtOjxe10erOV7OA9HBgotag=
X-Received: by 2002:a05:620a:1b8c:b0:93c:5c60:c3bb with SMTP id
 af79cd13be357-94ac2e9c678mr786307685a.62.1796864180715; Wed, 09 Dec 2026
 16:56:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261127061630.11290-1-baoquan.he@linux.dev> <20261127061630.11290-2-baoquan.he@linux.dev>
In-Reply-To: <20261127061630.11290-2-baoquan.he@linux.dev>
From: Barry Song <baohua@kernel.org>
Date: Thu, 10 Dec 2026 08:56:09 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4yokTDkw4zB9z+ezvqPADB2egRyZ6FYj8VEs5Ruh+h0Dg@mail.gmail.com>
X-Gm-Features: Aa3M54omePutn5C75rUjU1UAzQ1kMitmIJv4guHguPCNbtbHYYUqILQWZq_vDFM
Message-ID: <CAGsJ_4yokTDkw4zB9z+ezvqPADB2egRyZ6FYj8VEs5Ruh+h0Dg@mail.gmail.com>
Subject: Re: [PATCH v6 1/4] mm/mglru: add MM_WALK_EMPTY stats and tracepoint
To: Baoquan He <baoquan.he@linux.dev>
Cc: linux-mm@kvack.org, akpm@linux-foundation.org, david@kernel.org, 
	kasong@tencent.com, ljs@kernel.org, qi.zheng@linux.dev, 
	shakeel.butt@linux.dev, axelrasmussen@google.com, yuanchu@google.com, 
	weixugc@google.com, baolin.wang@linux.alibaba.com, liam@infradead.org, 
	vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com, riel@surriel.com, 
	harry@kernel.org, jannh@google.com, lance.yang@linux.dev, hannes@cmpxchg.org, 
	Baoquan He <hebaoquan@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: airfr4a9qg8go3on5gsioqwoandkjbx9
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 2B57740012
X-HE-Tag: 1796864182-497902
X-HE-Meta: U2FsdGVkX19bLPh/13nUdmWaLHyG+ZEGgD1Lxy3hglMFasQJPQq+FgeU2DTLgqsGcIv1eWu03fWsGTr2F273GiYrRibzattcMgOKZ3PvSVeJjhaW3UikDVXyxuotOh8uiIAIRPAEmAvTRnqdwFkdGjIwkJ96LurrlaGA4qW7Su3sLElKXawLtXYBfvs5dpk9jUgVhXVhoY4d8g8O2L2XFf4xdJgkGGsRquh68Pqgo37or3qrgmR9GTwxZBqdr7xf3GWUnglFpdzkg44TAoG3uLju/JsgkSdqW+IF4pA6x9sYlh5L1DGY0dIMu4L8UzLHV2ZL+9TnYSVBg2/C09NJpkhL/Efg/0oNWm2PlN+E2cGzyu1D/iYt1jTaTsA6l/boc6rWmEn8JVutb0mz8P5ScQVjenS/A/565SlIp5dfmq7oUhPpOpRFpN6AEQdD9b8YIzDnGL0jsY7u73wioEkq8X0CvH5c+7Axol2MQWZWbVKxfExOKYSBaBPXgifMoIEzPwFoLy74tf0ufR/F8l5rpNvOJ91M/jZTKWmnKG35albARhY6sn4YuaClDfvxQjHDricSGUinuKTOXEDUeHZfsParOzB57MmQHiBiZfW/US5Owz9zFsZV1acsHXVS6AwALE7cQwwJWPvglROiDLj+GJCMXEB9xGt15s6pPla4FKxdsauyLHWgP8z0L7NVgfomroSEo9RAWWbDZSlQbY/KjaFv+EYnIzmvQ9W3nvQ2UhmFOXPMSU1bkyFku4yW9gU3gOFAv+e4FcI9+QLfWsngp4gfvQUSb6jkIz+v7aibvRloH5WuBCdXYeq4ebEGPXO9NJZ9OIouIM+t4QJfDW2ZhG76mOUMJnc/8WHqd1mEArVIklQ9vQ+16u+++Wl92RMwszD+q54A5Dk9DbpHEkSPmZenD+vjlbjBK5W6VIOiXkCO7XRlPzEZM98cPUDYQFnEvsHxBWzii9Py1FXMG/d
 u2sd6txs
 nnQieJtXErvO1M953OtiezT/bJCmPxzDow/xTjMHQ6nVSRDZrDh/ucca6Sf8CvqNI5hCEzVhQRtbetRA6iaurxDlze4WjoFi/dGpl9mP+7LYaKUcjH5ppqNnbnABwoFeZhVwakkXKOX+B0r2c3E3H8uCX8g3enlCWclug4hXuzontndEzigiWMmkZ4rEM5dlwj/Jtd1COId/eDyZ07FQ2PC4F6XUopR0PS3IKfUu6WHsvb2yfkZzt7tDp9FrZvOzegJNMtykpgqtprtDfCy3bvVqL/gjXuj3X8jq8shWgW2ihnA/TUv3Pgde4Xd7a2DNHm6hn76WR1134wo3U6/BS87rXJ07QzIIVCfDsPH1ZJZfyoBap/17YBoHTPU5ydny/anBI1eqPIiydCGsqp/ye443UR40fcuCxfL1lVS3fyKcyO6zG9DN9UBHO4hS9x+J9fioDvHKCo44KkUiasEuBqCwFHOFrfe+UCLjWIkwepuIoFEFv8dVLsm+Yk4cXyUCh0wWdjJa/HkNb/0xN3fvn8EuEvwsnu0tMHQ4XT6gvlzoMKEEVjWB01wAC3Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 2:16=E2=80=AFPM Baoquan He <baoquan.he@linux.dev> w=
rote:
>
> From: Baoquan He <hebaoquan@kylinos.cn>
>
> Add per-walk counters to measure empty aging walks, which traverse an mm'=
s
> page tables but find no young leaf for the current lruvec (node+memcg).
> These are common on multi-NUMA node systems because lru_gen_use_mm() mark=
s
> an mm for all nodes at every context switch.
>
> New counters (accumulated in mm_state->stats[]):
>
>   MM_WALK_TOTAL        - page-table walks completed
>   MM_WALK_EMPTY        - walks that found no young leaf for this lruvec
>   MM_LEAF_EMPTY_WALKS  - leaf entries scanned during empty walks
>
> A walk is empty when MM_LEAF_TOTAL > 0 and MM_LEAF_YOUNG =3D=3D 0.
> MM_LEAF_YOUNG already counts only the young leaves whose folio is in this
> lruvec, which is the condition the PUD-level filter of the following
> patches uses.
>
> The new tracepoint mm_vmscan_lru_gen_walk() fires after each walk, and th=
e
> debugfs lru_gen output ("TYFAWEE") exposes the counters.
>
> Signed-off-by: Baoquan He <hebaoquan@kylinos.cn>
> ---
>  include/linux/mmzone.h |  3 +++
>  mm/trace_vmscan.h      | 28 ++++++++++++++++++++++++++++
>  mm/vmscan.c            | 32 ++++++++++++++++++++++++++++----
>  3 files changed, 59 insertions(+), 4 deletions(-)
>
> diff --git a/include/linux/mmzone.h b/include/linux/mmzone.h
> index 14c58bbd1606..12cba15a02fa 100644
> --- a/include/linux/mmzone.h
> +++ b/include/linux/mmzone.h
> @@ -631,6 +631,9 @@ enum {
>         MM_LEAF_YOUNG,          /* young leaf entries */
>         MM_NONLEAF_FOUND,       /* non-leaf entries found in Bloom filter=
s */
>         MM_NONLEAF_ADDED,       /* non-leaf entries added to Bloom filter=
s */
> +       MM_WALK_TOTAL,          /* page-table walks completed */
> +       MM_WALK_EMPTY,          /* walks that found no young leaf for thi=
s lruvec */
> +       MM_LEAF_EMPTY_WALKS,    /* leaf entries scanned during empty walk=
s */
>         NR_MM_STATS
>  };
>
> diff --git a/mm/trace_vmscan.h b/mm/trace_vmscan.h
> index 9dafdb5bd3ce..b0c2af65c1ea 100644
> --- a/mm/trace_vmscan.h
> +++ b/mm/trace_vmscan.h
> @@ -508,6 +508,34 @@ TRACE_EVENT(mm_mglru_aging,
>                 __print_array(__entry->nr_anon, MAX_NR_GENS, sizeof(unsig=
ned long)),
>                 __print_array(__entry->nr_file, MAX_NR_GENS, sizeof(unsig=
ned long)))
>  );
> +TRACE_EVENT(mm_vmscan_lru_gen_walk,
> +
> +       TP_PROTO(int nid, unsigned long seq, int leaf_total,
> +                int leaf_young, bool empty),

Could we include the memcg ID here as well? Otherwise, there's
no way to tell which memcg is being scanned.

> +
> +       TP_ARGS(nid, seq, leaf_total, leaf_young, empty),
> +
> +       TP_STRUCT__entry(
> +               __field(int, nid)
> +               __field(unsigned long, seq)
> +               __field(int, leaf_total)
> +               __field(int, leaf_young)
> +               __field(bool, empty)
> +       ),
> +
> +       TP_fast_assign(
> +               __entry->nid =3D nid;
> +               __entry->seq =3D seq;
> +               __entry->leaf_total =3D leaf_total;
> +               __entry->leaf_young =3D leaf_young;
> +               __entry->empty =3D empty;
> +       ),
> +
> +       TP_printk("nid=3D%d seq=3D%lu leaf_total=3D%d leaf_young=3D%d emp=
ty=3D%d",
> +               __entry->nid, __entry->seq, __entry->leaf_total,
> +               __entry->leaf_young, __entry->empty)
> +);
> +
>  #endif /* CONFIG_LRU_GEN */
>
>  TRACE_EVENT(mm_vmscan_write_folio,
> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index 81797b71228f..c755d4914d76 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -4375,8 +4375,32 @@ static bool try_to_inc_max_seq(struct lruvec *lruv=
ec, unsigned long seq,
>
>         do {
>                 success =3D iterate_mm_list(walk, &mm);
> -               if (mm)
> +               if (mm) {
> +                       bool empty =3D false;
> +
>                         walk_mm(mm, walk);
> +                       /*
> +                        * A walk that traversed page tables but found no=
 young
> +                        * leaf for this lruvec (node+memcg) is pure wast=
e: the
> +                        * PUD-level filter will skip it next generation.
> +                        * MM_LEAF_YOUNG only counts leaves whose folio b=
elongs
> +                        * to this lruvec, so it is the condition the fil=
ter
> +                        * uses as well.
> +                        */
> +                       if (walk->mm_stats[MM_LEAF_TOTAL]) {
> +                               walk->mm_stats[MM_WALK_TOTAL]++;
> +                               if (walk->mm_stats[MM_LEAF_YOUNG] =3D=3D =
0) {
> +                                       walk->mm_stats[MM_WALK_EMPTY]++;
> +                                       walk->mm_stats[MM_LEAF_EMPTY_WALK=
S] +=3D
> +                                               walk->mm_stats[MM_LEAF_TO=
TAL];
> +                                       empty =3D true;
> +                               }
> +                       }
> +                       trace_mm_vmscan_lru_gen_walk(
> +                                       lruvec_pgdat(lruvec)->node_id, wa=
lk->seq,
> +                                       walk->mm_stats[MM_LEAF_TOTAL],
> +                                       walk->mm_stats[MM_LEAF_YOUNG], em=
pty);
> +               }

Since we're tracing each individual mm walk here, we might want
to include some information to identify the mm as well. Also,
as mentioned above, we're missing the memcg ID.

If we don't need to identify individual mms (which seems somewhat
tricky anyway, given that mm_struct has no unique ID), could we
instead accumulate the stats in local variables and emit a single
trace event after the do-while loop?

>         } while (mm);
>  done:
>         if (success) {
> @@ -6010,14 +6034,14 @@ static void lru_gen_seq_show_full(struct seq_file=
 *m, struct lruvec *lruvec,
>
>         seq_puts(m, "                      ");
>         for (i =3D 0; i < NR_MM_STATS; i++) {
> -               const char *s =3D "xxxx";
> +               const char *s =3D "xxxxxxxx";
>                 unsigned long n =3D 0;
>
>                 if (seq =3D=3D max_seq && NR_HIST_GENS =3D=3D 1) {
> -                       s =3D "TYFA";
> +                       s =3D "TYFAWEE";
>                         n =3D READ_ONCE(mm_state->stats[hist][i]);
>                 } else if (seq !=3D max_seq && NR_HIST_GENS > 1) {
> -                       s =3D "tyfa";
> +                       s =3D "tyfawee";


This is definitely not your fault, of course.

These magic letters have been driving me crazy for quite some
time. I'm dying here. :-)

Now that we're touching this code, could we make the output
a bit more human-readable?

Anyway, it's up to you. We can always address this in a
follow-up patch. Or perhaps we don't need to expose these
stats through debugfs at all, given that you've already
added the tracepoint above. That would also save us some
memory in mm_state.

@@ -6121,6 +6122,13 @@ static void *lru_gen_seq_next(struct seq_file
*m, void *v, loff_t *pos)
        return mem_cgroup_lruvec(memcg, NODE_DATA(nid));
 }

+static const char * const mm_stat_names[NR_MM_STATS] =3D {
+       [MM_LEAF_TOTAL]         =3D "leaf_total",
+       [MM_LEAF_YOUNG]         =3D "leaf_young",
+       [MM_NONLEAF_FOUND]      =3D "nonleaf_found",
+       [MM_NONLEAF_ADDED]      =3D "nonleaf_added",
+};
+
 static void lru_gen_seq_show_full(struct seq_file *m, struct lruvec *lruve=
c,
                                  unsigned long max_seq, unsigned long *min=
_seq,
                                  unsigned long seq)
@@ -6158,20 +6166,16 @@ static void lru_gen_seq_show_full(struct
seq_file *m, struct lruvec *lruvec,
                return;

        seq_puts(m, "                      ");
-       for (i =3D 0; i < NR_MM_STATS; i++) {
-               const char *s =3D "xxxx";
-               unsigned long n =3D 0;
-
-               if (seq =3D=3D max_seq && NR_HIST_GENS =3D=3D 1) {
-                       s =3D "TYFA";
-                       n =3D READ_ONCE(mm_state->stats[hist][i]);
-               } else if (seq !=3D max_seq && NR_HIST_GENS > 1) {
-                       s =3D "tyfa";
-                       n =3D READ_ONCE(mm_state->stats[hist][i]);
-               }
+       if (seq =3D=3D max_seq && NR_HIST_GENS =3D=3D 1)
+               seq_puts(m, "    mm_walk (current):\n");
+       else if (seq !=3D max_seq && NR_HIST_GENS > 1)
+               seq_puts(m, "    mm_walk (historical):\n");
+       else
+               return;

-               seq_printf(m, " %10lu%c", n, s[i]);
-       }
+       for (i =3D 0; i < NR_MM_STATS; i++)
+               seq_printf(m, "      %-20s %lu\n", mm_stat_names[i],
+                               READ_ONCE(mm_state->stats[hist][i]));
        seq_putc(m, '\n');

 }

>                         n =3D READ_ONCE(mm_state->stats[hist][i]);
>                 }
>

Thanks,
Barry

