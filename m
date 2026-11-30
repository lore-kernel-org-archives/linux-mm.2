Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E3A62606A320
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 16:10:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A+HL8c1d
Received: by kanga.kvack.org (Postfix)
	id E6F9F6B05C2; Mon, 30 Nov 2026 11:10:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E1F886B05C3; Mon, 30 Nov 2026 11:10:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CE89A6B05C4; Mon, 30 Nov 2026 11:10:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 5DE8D6B05C2
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 11:10:50 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id ECEDA1A0A62
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:10:49 +0000 (UTC)
X-FDA: 85492273818.04.9A8BBB2
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id E930240004
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:10:46 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=A+HL8c1d;
	spf=pass (imf27.hostedemail.com: domain of chrisl@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=chrisl@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796055047;
	b=BImfG/kqZy69RS/RnwGf1mnatzx+mMuGBtpjQ8zlKA+gSKz+9ddcf8ARBFPV8Anf7OFFW8
	zwh6OUYZtYorl2w4/p28ojkvP+3bQF8sJVUf5MLefbfFuuQCktkN+QSrN8RL3lpjvBnLez
	A1d7iHcDXQVPO+hWxtlLd4YkDLYCF9M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796055047;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BgGc00PAYQ1DB09Ha2WfTebYYTt6oGnU7wIGDEjinlk=;
	b=QjyRZjDXBOxzWhti3ddl8nELnljWIZ8EOLRLKOJVf2D3T+ULsq3DeH1esEOfWrAs3hk7lL
	lbVy6pBbgqoaHgJ+qmP/Yr4LgfXX+0p1HOvwF7u3uV+HzctgWZsZXZUvITiGGL10np+geS
	SdmKMwKaLSuvPDPpTwYXiuuXZVglkzw=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=A+HL8c1d;
	spf=pass (imf27.hostedemail.com: domain of chrisl@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=chrisl@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 200AA44180
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:10:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D7F01F00929
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:10:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796055045;
	bh=BgGc00PAYQ1DB09Ha2WfTebYYTt6oGnU7wIGDEjinlk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=A+HL8c1dy4ZYK2p3PmWGyGyC8FPJmP9MmE1vEFMUc6BbF2Yf7kZhBU9koFG0uSpb0
	 kpN2cW33HkwHevxG0kuqpZsPn/x1ov8/HIfThZgV2wyxO3uoMQBj8hkcUD97yOjgl7
	 Coj4W0DHkuoN2cfPGwmb/Kc77lpF36CDt0E0xS6XjKoI0RIxK7KeBWieCB5K4gSYno
	 3/oKpu8njT9GPMhMp6WpeMS9888qZKchp9kpUqziUTWL392O2cBU0VnxlY3hCNM8S1
	 MhBqHSo3iirLlFajP8UIPUxbo46tk0JfyoUdZH5KCPuaf49O2+cH8xMGVMCdzVLNUV
	 +o6GwnH51U4Xw==
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c506a231b88so1409252166b.3
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 08:10:45 -0800 (PST)
X-Gm-Message-State: APuU4Z+fmLbZ0qbYNhrDcZW29MCzfzj4RqZdEmdUXEF1qE4SoEqFhP4C
	VP8ONj2Cm7JgvDvoUYCh5QQcpR+kAFgICAgAuwePey1irEirtl75kPr2KUMbEC4koARpet3ZmSs
	O7uNGa4nnH7xrJBqo5FmCDWU/synPu2bR2nLdtkLDNQ==
X-Received: by 2002:a17:907:d48c:b0:c51:bcdc:15ba with SMTP id
 a640c23a62f3a-c51bcdc16d2mr1248876766b.43.1796055044475; Mon, 30 Nov 2026
 08:10:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1795439990.git.lianux.mm@gmail.com> <939710bc5e908b4e30d86aecacfca0524ef11d6e.1795439990.git.lianux.mm@gmail.com>
In-Reply-To: <939710bc5e908b4e30d86aecacfca0524ef11d6e.1795439990.git.lianux.mm@gmail.com>
From: Chris Li <chrisl@kernel.org>
Date: Mon, 30 Nov 2026 08:10:32 -0800
X-Gmail-Original-Message-ID: <CACePvbWPEbNZFJiph670Vqr7ZfEqFitg5O=9ZcRk+=2yz9jm9g@mail.gmail.com>
X-Gm-Features: Aa3M54qSU8JY7kd9PpgNqAZKJpgli6l0atzp5sfjHZWesBoJoW7m67H-Ivngrm4
Message-ID: <CACePvbWPEbNZFJiph670Vqr7ZfEqFitg5O=9ZcRk+=2yz9jm9g@mail.gmail.com>
Subject: Re: [PATCH v5 15/19] lib/plist.c: remove requeue function
To: Lian Wang <lianux.mm@gmail.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	Andrew Morton <akpm@linux-foundation.org>, Nhat Pham <nphamcs@gmail.com>, 
	Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
	Youngjun Park <youngjun.park@lge.com>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Kairui Song <kasong@tencent.com>, Jihan LIN <linjh22s@gmail.com>, 
	Kunwu Chan <kunwu.chan@linux.dev>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, Thomas Gleixner <tglx@kernel.org>, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Queue-Id: E930240004
X-Stat-Signature: 8xsfd657txcgqymoyjmxyoftqw1mhb5m
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796055046-271704
X-HE-Meta: U2FsdGVkX19GhEO0v8Nsvc/f8tBmk6ehAHi04q7AuGivYXY3S0Ho7Ksa4rQPOLqiEvm/volanCOdRnGmLFU1RgoWb6+K3ACm4ZT1eUXxZuLGmynQTO1sCfU3faAWwx9L25ismgfhGwmawZunyznyvcOqkebHD8HcH8rrdUU7+JAD/qv5PB/4MAYHr6HNWLm5ij+X03mG0SRtcVThqtuekGfwJCbefUg0OMGGahnY7ImiTKf+NxFaW70ijWGvoQKuPpBoGWjd7Sqn+e/5W26deF10bdtbnyi2vVkb7zVGg1iDgAxZrbM+obGr6uXw4VFDrgnjdQ6vV3COK+pGW4kUyWFf0IABSuvU/yhqrjit61XGkUdHspnDaUJ0EX2wxstiARkjaKc/aH0zcdqt5rcuYn75ooTrnXgrfQTrqGHDytriqov5qCOVtwO5WeIZ7pWBT4624LIjkbo/y0f9QMqU+Gg93ovc36K29bgPMt7ifaX82fDmiYyw1dDBfgPIi4sJgwqRvNcHv5WHxSJyU3A54lMP5sm5JSrq/xWfOc3T25IoEkqs1BLoYfwd7QxAORU2rpqDif42iHmcBSVNWjOczMli7lQHfo7eO79nyGzqjorK2NgoIIjQ8n6AGMQ46hyLyr/anORJecRRdRHslcoXRYkPJqB+o9Oget3sF3T66HIblAUoD8NwFitYoA3UWxJemLKNZSIWbWXDtj2QEzMSSYfKH1NYIB4e6jiOyrU4m9bgYkamhIVbGYUqZHrczdfHluXbZCoTFmw3GtgWrfJfvS8PpBnIV+ZULSbIFhJ7bXY0deVY3IzXiD21UdkDBwxe0sL2jfy7YJf+yKrNDPBdSYVK0XzI4/0BP7DE9DkVli/gnGoKBi9krRbCQ+1uGpFETeUa+3OIhw3uE0UeHXKjiNlYbz3mLV27zPOYQzpRtAugyDVbM/BTNo2UgzhxQf+hGblijrIeXfcRtZCQgO7
 vPx8onKd
 tQTcSlmHwcWkbfMhmLx0UqGXkHy7W79OSKfVq1CEFxHbczNalAG1YBJORRSRt0cl7LllSjDXQNijEiJI2kn/ILkZ32cj6/5LlAoKgYpXYM6JwK+rF3reD/PgukEGh4GKdLdpFBdFbahvtgSLGQK28bicLHz9JLKAkvUx6ozOgPUYrxalcLr90BQKtVKjj6na3NEUobzANCpP8PKZiGP0X1tCEeKTVetwl3GqxJdfIKXUKjxkkaatkE+4SKoYSxOGnxwS7TM2iLfAMdaYvahtdzTNujqbIjvw3jDjY1GlvgisaJ+POw9jgkIJ0cBEr30ZJ3/nEVpKL4SrbZFGkEgPoADQXcmVsHrYyS/5CAoATBfrg3aW9ZmH4mpGFykNFMbghAqCg/F1N+1N0zfzDFt2p2w8LXTqCkNdKXqGa/6v+veoFRhBfzAsaQICsaRZsI6mhOKWatpnOxehoCjIoC792JLu4nhCdrM7TNiX5fKSqv6hR9ZTRBsUlL/9TQHiCL+kltpkzK9xCfYkmW+eSrjALfBFGO2flCM+BijYoXODCCqLhV2H/vX4ipvPcBMgIXqoWQTh5EUjuZMGXH9IhXBzQOt42juL8j/KrlDwsAnk8K5L3WvIY5dOYLthfun2nQl3m0KImibC8kB6naKsGhF4m56vqhA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 23, 2026 at 6:19=E2=80=AFAM Lian Wang <lianux.mm@gmail.com> wro=
te:
>
> From: Kairui Song <kasong@tencent.com>
>
> Now the last user of plist requeue is gone, this function can be
> removed.
>
> Signed-off-by: Kairui Song <kasong@tencent.com>
> Signed-off-by: Lian Wang <lianux.mm@gmail.com>

Acked-by: Chris Li <chrisl@kernel.org>

Chris

> ---
>  include/linux/plist.h |  2 --
>  lib/plist.c           | 71 -------------------------------------------
>  2 files changed, 73 deletions(-)
>
> diff --git a/include/linux/plist.h b/include/linux/plist.h
> index 16cf4355b5c1..73d359c1a053 100644
> --- a/include/linux/plist.h
> +++ b/include/linux/plist.h
> @@ -132,8 +132,6 @@ static inline void plist_node_init(struct plist_node =
*node, int prio)
>  extern void plist_add(struct plist_node *node, struct plist_head *head);
>  extern void plist_del(struct plist_node *node, struct plist_head *head);
>
> -extern void plist_requeue(struct plist_node *node, struct plist_head *he=
ad);
> -
>  /**
>   * plist_for_each - iterate over the plist
>   * @pos:       the type * to use as a loop counter
> diff --git a/lib/plist.c b/lib/plist.c
> index b0273533c04d..b05ae7ffea87 100644
> --- a/lib/plist.c
> +++ b/lib/plist.c
> @@ -142,65 +142,6 @@ void plist_del(struct plist_node *node, struct plist=
_head *head)
>         plist_check_head(head);
>  }
>
> -/**
> - * plist_requeue - Requeue @node at end of same-prio entries.
> - *
> - * This is essentially an optimized plist_del() followed by
> - * plist_add().  It moves an entry already in the plist to
> - * after any other same-priority entries.
> - *
> - * @node:      &struct plist_node pointer - entry to be moved
> - * @head:      &struct plist_head pointer - list head
> - */
> -void plist_requeue(struct plist_node *node, struct plist_head *head)
> -{
> -       struct plist_node *iter;
> -       struct list_head *node_next =3D &head->node_list;
> -
> -       plist_check_head(head);
> -       BUG_ON(plist_head_empty(head));
> -       BUG_ON(plist_node_empty(node));
> -
> -       if (node =3D=3D plist_last(head))
> -               return;
> -
> -       iter =3D plist_next(node);
> -
> -       if (node->prio !=3D iter->prio)
> -               return;
> -
> -       plist_del(node, head);
> -
> -       /*
> -        * After plist_del(), iter is the replacement of the node.  If th=
e node
> -        * was on prio_list, take shortcut to find node_next instead of l=
ooping.
> -        *
> -        * prio_list is a headless ring, so from the LAST bucket ->next w=
raps
> -        * round to the first one; in that case node_next is the list hea=
d.
> -        */
> -       if (!list_empty(&iter->prio_list)) {
> -               struct plist_node *first =3D plist_first(head);
> -
> -               if (iter->prio_list.next =3D=3D &first->prio_list)
> -                       goto queue;
> -               iter =3D list_entry(iter->prio_list.next, struct plist_no=
de,
> -                                 prio_list);
> -               node_next =3D &iter->node_list;
> -               goto queue;
> -       }
> -
> -       plist_for_each_continue(iter, head) {
> -               if (node->prio !=3D iter->prio) {
> -                       node_next =3D &iter->node_list;
> -                       break;
> -               }
> -       }
> -queue:
> -       list_add_tail(&node->node_list, node_next);
> -
> -       plist_check_head(head);
> -}
> -
>  #ifdef CONFIG_DEBUG_PLIST
>  #include <linux/sched.h>
>  #include <linux/sched/clock.h>
> @@ -238,14 +179,6 @@ static void __init plist_test_check(int nr_expect)
>         BUG_ON(prio_pos->prio_list.next !=3D &first->prio_list);
>  }
>
> -static void __init plist_test_requeue(struct plist_node *node)
> -{
> -       plist_requeue(node, &test_head);
> -
> -       if (node !=3D plist_last(&test_head))
> -               BUG_ON(node->prio =3D=3D plist_next(node)->prio);
> -}
> -
>  static int  __init plist_test(void)
>  {
>         int nr_expect =3D 0, i, loop;
> @@ -269,10 +202,6 @@ static int  __init plist_test(void)
>                         nr_expect--;
>                 }
>                 plist_test_check(nr_expect);
> -               if (!plist_node_empty(test_node + i)) {
> -                       plist_test_requeue(test_node + i);
> -                       plist_test_check(nr_expect);
> -               }
>         }
>
>         for (i =3D 0; i < ARRAY_SIZE(test_node); i++) {

