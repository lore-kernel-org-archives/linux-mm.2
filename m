Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ABABD606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 16:16:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KvpP699p
Received: by kanga.kvack.org (Postfix)
	id 9E8076B05B0; Mon, 30 Nov 2026 11:15:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9C01D6B05B4; Mon, 30 Nov 2026 11:15:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8B07F6B05B7; Mon, 30 Nov 2026 11:15:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 5EC866B05B0
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 11:15:55 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id DCD26409C4
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:15:54 +0000 (UTC)
X-FDA: 85492286628.08.FAD7641
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id D4BDD4000A
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:15:52 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KvpP699p;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of chrisl@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=chrisl@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796055353;
	b=p7qzrTO0ZXy1Tf5txSHrdsNzLFGKtvBm4TitgUos2MAg9tR+7uXO2BECmMq9zUn01/5pjq
	1PCBbU6pWGCCRaoxkF4UCqZftbkTYw+4kUB65S5oKBDLXtycpgK2X7x3nmO/mJn6HL2YzG
	R7uk1D+fG1nr0lWJV8BVFMU/UdXHTQs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796055353;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AH89oo5cI1RclbtBTjnKu/NYeJ2Nb6ZvSemQKppNlv0=;
	b=pgD72hHPycDDcPMamdzXwQ/37UiIgfw2QeTvNpLP5Fp3vXeeEunxk06VmodZjkKkTzPaiZ
	T8mrt/GeQU1TT3lgCKhSk9Uutv104PTYay4fI9A/lCFFGWlWnNjlVs3u/ykEgv9xf+QLFa
	knLyRiKP3kG5pIQ+Vgu+6nA1hEugsm0=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KvpP699p;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of chrisl@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=chrisl@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0D2374177F
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:15:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF6321F00932
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:15:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796055351;
	bh=AH89oo5cI1RclbtBTjnKu/NYeJ2Nb6ZvSemQKppNlv0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=KvpP699pb478bmhHLMD+LeCzztt+5nPGUOgGgZtH1uPXjF1LnA2PkY/+0uhTXsl4x
	 +Z9t+ZuKhKXWgbMo2gknIGsjvlpA+3DQvZewQkV9B0I9G0II9sMPSDGjCFQkRNUicb
	 aBr+UtfXQmGRH4OOpuNg3xPIM80fh7lhu70vSkQX3HFFXFg4B+gTl4JeZIBuTMUwC4
	 D9xOQxEKmj+wEyN12VJrYYPmrrMAx4ula2XMow4PNelMlSYkh3kyO3+qxQ8NrcH6pQ
	 h2yrezFSXOKgdha+GiqcEuT+gThLNNU6x1ddWd6/y7Bst/JdcT1CaSIrFOCltrdoqC
	 VGohmp/VFSAWQ==
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c50aaad19fbso1150231566b.0
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 08:15:51 -0800 (PST)
X-Gm-Message-State: APuU4Z+X9eh+kZzCA/lzs4lk0fmD+E3AubSiIKlm2zKJAlwplfFyjFHe
	FQsW62s4vgGjk7wzfHDI7Nb8Jgxf5iA3QtJ/otpGLt+jE/TtC7cG/3A5xPvooWXVmeNUGRJytKr
	QsNdtMpAOfrDvg/sZsarDDchQppgady22kJrCwmP7gw==
X-Received: by 2002:a17:906:cb83:b0:c46:645f:cedc with SMTP id
 a640c23a62f3a-c513aada3bcmr2146930266b.46.1796055350646; Mon, 30 Nov 2026
 08:15:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1795439990.git.lianux.mm@gmail.com> <227a1e9b7213652ee5eca947d2f1c3da88462dde.1795439990.git.lianux.mm@gmail.com>
In-Reply-To: <227a1e9b7213652ee5eca947d2f1c3da88462dde.1795439990.git.lianux.mm@gmail.com>
From: Chris Li <chrisl@kernel.org>
Date: Mon, 30 Nov 2026 08:15:38 -0800
X-Gmail-Original-Message-ID: <CACePvbU+rUmogkPu0VXihaS_7dovftuto8wGYad8RvPXCDCo=g@mail.gmail.com>
X-Gm-Features: Aa3M54olEE8-c7mW1si96jVBgzN32bXsF8TAE6WhxAOUbmfkK5535YfoIg8loxc
Message-ID: <CACePvbU+rUmogkPu0VXihaS_7dovftuto8wGYad8RvPXCDCo=g@mail.gmail.com>
Subject: Re: [PATCH v5 16/19] mm/swap: reuse per-CPU queue readers across
 priority changes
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
X-Stat-Signature: ds8cr97e7manikik4qwsc8taspn65fer
X-Rspamd-Queue-Id: D4BDD4000A
X-Rspamd-Server: rspam06
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796055352-776989
X-HE-Meta: U2FsdGVkX18hAcFDmYEdOCi+WY0fz7OOmkpR07UtgJEBRSOyZjBpPzgL95XOZRopt5d2HfTMtZurlH8R6trpL9WmIyqpamOXB0khIvwFxV4PJAPk3z9GGax7d6U+Cs2laLLEVSx6PDBtE1esqxlbCRYhsxwh9+8zHsZOVLm3A63CJViPNl7viPo33Oci0soFaNlFJg+8adzIBIgXxFumVuhvHRY8vT7b6esO25c1QVIq+AXMmg7vzXJfoPgmqbxkZalKiOfB3QCdMcI1TwRMsM9PaGupUSB2/1JszHjAUtnmPY/dlvQJH9L1C+Zk7+/+jjkU95BmxG/+V6uYT2/zoHDzIxpUezD6JJ5j09ndUAXZrTqzNRnh1xxihU3rYh6AnvAHYI/twEvb/6v+cHgRZSEV0ECM5AwgbD5u9soRuCRSGCSKWUU6qcDMvpXVl1xdFYnzMkA2iw7CZLH8CcTvp+ojWypBrP6hQyUHSlBboEbQCAN3+75j27t9sEBhJlLNjPBF7aDskKhGQRYAYeIRmKjEf3dsNFCRqwI+QEtgcKSlqBdKrrwjZ2OhJ1sqBnzzcYNwYMeOR4DaqrlC38qsrcGzfLKH8ZXKlRwu9ZW/2a9ouL+PAhSEFJhHvKCkdtixOedXKDQtZy07Axej27Mki7cN45gR0LZW3LM6hpkRwMM7JFca8DnfPVM1jNt5Cc6L2S1BAcVUFq1Co8mkXnG5ufeu+2CdvNrL2vBvkkqBo422cvUdTSEtnj0VVZU6/aa/3iY/zT2sghmG/vOaFilDgp8T+2hR2sZ07BzGk7D3ffz+plBmoRdb4auHhFsW3im1YfauVk4lj9Cbfr4To/4rTfLAN3Umpl6OqdCPu+KM/GuvzThJIYGKSnXRnykM0RDyXuwE9tzqjwf3M4Wlqpz3bS1FrLXfZ31EYXs7u0IO34+Sqkj6ilOmMslneBtYeNvLH9KhXDaa8OO6dz4nJO+
 be9wEgaD
 Ql8kjlAp4cQePR4kzH+7rv6cONJZWHMhRUl4XxicPrFhFyzhJZ6jTCuKNY1z+xPDG258h3YXhKC4kNXwyMEZkU6ENizOn5QD1jKJBGCkRc+36E++mTT7RqDWYVS2j4M6yJTtXUi9zvgdr2e+CArJH5EK7aWehQcAxRTzSXXpmMADoYxgn66Pl+7QMDK0E2JU0zrvM6LBZ8f2OERCGsid6ZgIAMmVce8AhTfHDpx1AHUjtqAIpnv+wf5dQigzCONDSHPvTFaeLNBP0Yvb5c9EcLdV0F2ui0AjbA8FG82BByR0YW/VmgJ1sfytZYKqFK+xUFTnwFAjqqGCfEt5bU1zCjbVf+IE+9ZlSm4JLoFHN+TaSVwBrIvLN9fNqjQSP0aT8zz8jfreITzk83Spq56P+dfFhofFXeRqyPl8F+2k+e6WxvBqEsRPWeQOm16Q28zfSsF5H83xzB84rMP1GuCBu4gnIkooS4x2LcgYpJXUfBaL7WXQ+5GxV5MNAUgg61LId0ZgcVXdHkK0Bswt7n2v7zeSevSCFyYcAGghrZc28i0xmZ+hMOWyP0O1cgpTM930F0276Jm6xngvs0XsgPV/xkFelv5Ya3YC2a4x17w2lUlgFagX00QVOGv6FpXbgJDLh8dDJXbECvn7vreI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 23, 2026 at 6:20=E2=80=AFAM Lian Wang <lianux.mm@gmail.com> wro=
te:
>
> Inserting a new priority allocates a replacement per-CPU reader array
> even when earlier ring removal left enough storage. An unnecessary
> allocation can add swapon work or fail despite sufficient capacity.

Yes I noticed that problem as well. I am not a big fan of the always
allocate when change topology.

>
> Track the installed reader capacity and retain its high-water mark
> until the queue becomes empty. Reuse existing storage when the new ring
> fits, initializing every valid ring index for the new topology. Prepare
> larger storage outside the writer only when growth is required and
> recheck capacity under the writer before publishing.
>
> Preserve the existing prepare/install ownership and failure rollback
> protocol. Device removal continues to avoid per-CPU shrinking allocation
> under the writer.

I did not review this patch very deeply mostly due to considering an
alternative approach to simplify the current swap queue that does not
involve dynamic allocation of swap queue structures.

I will discuss that idea later. If that works, this patch will most
likely change a lot.

Chris

>
> Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
> Signed-off-by: Lian Wang <lianux.mm@gmail.com>
> ---
>  mm/swapfile.c | 28 ++++++++++++++++++----------
>  1 file changed, 18 insertions(+), 10 deletions(-)
>
> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index 7d932035c961..0c4452fa53ae 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -201,6 +201,8 @@ struct swap_queue_cursor {
>  };
>
>  static __percpu struct swap_queue_reader *swap_queue_readers;
> +/* Keep the high-water capacity until the last priority ring is removed.=
 */
> +static unsigned int swap_queue_readers_capacity;
>
>  static inline bool swap_device_masked(struct swap_info_struct *si)
>  {
> @@ -240,7 +242,7 @@ static bool swap_queue_needs_readers(int prio)
>                         return false;
>         }
>
> -       return true;
> +       return swap_queue_len >=3D swap_queue_readers_capacity;
>  }
>
>  /*
> @@ -288,13 +290,15 @@ static void swap_queue_reset_readers(void)
>         }
>  }
>
> -static void swap_queue_install_readers(struct swap_queue_reader __percpu=
 *readers)
> +static void swap_queue_install_readers(struct swap_queue_reader __percpu=
 *readers,
> +                                      unsigned int capacity)
>  {
>         int cpu;
>
>         lockdep_assert_held_write(&swapon_rwsem);
>         free_percpu(swap_queue_readers);
>         swap_queue_readers =3D readers;
> +       swap_queue_readers_capacity =3D capacity;
>         if (!readers)
>                 return;
>
> @@ -430,7 +434,8 @@ static int swap_queue_add(struct swap_info_struct *si=
,
>         }
>
>         /* No ring at this priority: insert a new one at pos. */
> -       if (!*readers || nr_readers <=3D swap_queue_len)
> +       if (swap_queue_len >=3D swap_queue_readers_capacity &&
> +           (!*readers || nr_readers <=3D swap_queue_len))
>                 goto failed;
>         new_queue =3D kmalloc_array(swap_queue_len + 1, sizeof(*swap_queu=
e), gfp);
>         if (!new_queue)
> @@ -458,8 +463,12 @@ static int swap_queue_add(struct swap_info_struct *s=
i,
>         memalloc_noreclaim_restore(noreclaim_flag);
>         kfree(old_queue);
>
> -       swap_queue_install_readers(*readers);
> -       *readers =3D NULL;
> +       if (swap_queue_len > swap_queue_readers_capacity) {
> +               swap_queue_install_readers(*readers, nr_readers);
> +               *readers =3D NULL;
> +       } else {
> +               swap_queue_reset_readers();
> +       }
>         return 0;
>
>  add_to_ring:
> @@ -502,10 +511,9 @@ static void swap_queue_del(struct swap_info_struct *=
si)
>         }
>
>         /*
> -        * Shrinking the small topology arrays is optional. Keep reader s=
torage
> -        * until a new priority is inserted or the queue is empty: per-CP=
U
> -        * allocation must not run under this writer's noreclaim scope, w=
hich
> -        * can grant backing pages reserve access.
> +        * Shrinking the small topology arrays is optional. Keep reader c=
apacity
> +        * until the queue is empty: per-CPU allocation must not run unde=
r this
> +        * writer's noreclaim scope, which can grant backing pages reserv=
e access.
>          */
>         gfp =3D GFP_NOIO | __GFP_HIGH | __GFP_NOMEMALLOC;
>         noreclaim_flag =3D memalloc_noreclaim_save();
> @@ -548,7 +556,7 @@ static void swap_queue_del(struct swap_info_struct *s=
i)
>                         swap_queue =3D NULL;
>                 }
>                 if (!swap_queue_len)
> -                       swap_queue_install_readers(NULL);
> +                       swap_queue_install_readers(NULL, 0);
>         }
>         spin_unlock(&swap_queue_update_lock);
>

