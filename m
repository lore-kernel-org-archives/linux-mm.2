Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8D95B606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 16:19:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FX6NoRjC
Received: by kanga.kvack.org (Postfix)
	id 1FF156B05B7; Mon, 30 Nov 2026 11:19:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1B02C6B05B8; Mon, 30 Nov 2026 11:19:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0C6866B05B9; Mon, 30 Nov 2026 11:19:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 987956B05B7
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 11:19:24 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 54816C0B36
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:19:22 +0000 (UTC)
X-FDA: 85492295364.12.0F5E4CE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id 748EA140007
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:19:20 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FX6NoRjC;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of chrisl@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=chrisl@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796055560;
	b=Huvm6Y0LdqouGCpTqdffUz1HECuXCtezPk/Vrg2X6Dji30vWDrodJjby/4fR1+tyoMLkZQ
	v7v5hY1/tkuPgxsTRQdgvB0lSk1UcEDr4ckDl8cU8p21K5XQD1U6WdOj4JN9O7xFEti0TW
	JZTdYCYdhfJxE+VGSm7utzERgduv3+g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796055560;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gWRXUw3iQDLXFNbwSFcAO6V2Q+4+T1xRGgorURdmF/s=;
	b=U89J8+87EX7kGB9bQ0FaT6py+YqT9qZGdFyK+6TblBO5mfrptu5Dyi+5tnhcqKnHqo2+6G
	ag/DIrHYQWS+xCFjlVtZOqYl76pBsqqCHW8WHkDBtZ7UxAQBqqlgs9kRKhnhKAHUy9+Xg+
	wK4BGGDAQe5q784+V4NV1Z4tGC+Dcec=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FX6NoRjC;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of chrisl@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=chrisl@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AE93E43DB7
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:19:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F073C1F0089C
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:19:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796055559;
	bh=gWRXUw3iQDLXFNbwSFcAO6V2Q+4+T1xRGgorURdmF/s=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=FX6NoRjCu8knfkEPUFvnuRAYlwswNOWt9lefRzNTmXIFycJUgI4oScoRBysl6EB43
	 ELMivDrtXQCbDXW0YZrIVkl+GfrqfMiQRrRU6ghRMOG13tOeyEEQeqjLblCNI/VmIv
	 AcxvYNffAcsgJmePsW+qT8wxWW831bmiIVWq/4VmYasfaECPHpZeXpshHUnEV1z1e3
	 rgRzkE4cG2kVemUq9+08GwSofFdGLCFe6kjxTmdKjY0MYpPnsAUcB58f3Y4EYLAk9c
	 b36inOKRQQtup7dksZRiD9RVnGBXh03x7zmgmAmcVhqUQrRfSssFI88mZEgSjYKDnx
	 E/TnLnO5iZ29w==
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c4cb6834eaaso861627666b.2
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 08:19:18 -0800 (PST)
X-Gm-Message-State: APuU4Z/nZJ26Pi7Ec+cAJc/7wgpEam4MBzQO9kfWd923/nD5VxxFlpuv
	Any0HxkHgzbxpRwwQpAKesClGFRRPWfJDE4SyuvX+sR18rfdLxEWFOouhBJYFVMO9aBVMc0LbyD
	jdHiw3e8G+JCcQnpLSLQP8MH33rUCF9woww6wUxjogQ==
X-Received: by 2002:a17:907:3ccb:b0:c3f:84aa:af0d with SMTP id
 a640c23a62f3a-c513a811d6amr2716967166b.18.1796055557860; Mon, 30 Nov 2026
 08:19:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1795439990.git.lianux.mm@gmail.com> <7d2e42d489849716d6a4a3b906673959e6d9a28d.1795439990.git.lianux.mm@gmail.com>
In-Reply-To: <7d2e42d489849716d6a4a3b906673959e6d9a28d.1795439990.git.lianux.mm@gmail.com>
From: Chris Li <chrisl@kernel.org>
Date: Mon, 30 Nov 2026 08:19:06 -0800
X-Gmail-Original-Message-ID: <CACePvbV1RR7Y+PQaLkZW+b5VQ8f2=8He-j8101SZHnioP6BFXQ@mail.gmail.com>
X-Gm-Features: Aa3M54oFTd2cRGihV-t9MqGfphLEIdV6YNn267Oy7IdoCD-vd6ROJtHbbzh0FGg
Message-ID: <CACePvbV1RR7Y+PQaLkZW+b5VQ8f2=8He-j8101SZHnioP6BFXQ@mail.gmail.com>
Subject: Re: [PATCH v5 17/19] mm/swap: advance the global queue cursor
 directly between priority rings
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
X-Stat-Signature: 4c4qa7kkbo71uiz48q76mkj67qzcpsmq
X-Rspamd-Queue-Id: 748EA140007
X-Rspam-User:
X-Rspamd-Server: rspam03
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796055560-791616
X-HE-Meta: U2FsdGVkX1/Tccf/fxgO1CLg8voVJYLuF14fSX8zwX5wyC4Wzlqqxd5czqOUi2uFpp1INolGl91dhmnGRPyMIUvlatA3xrnLP7ileYKXRhncTiej7ZRp3L1AavTgLTYilHhbh4+YAaf7KugMZ596XzTPoIUf+CWn88rZme5QSIuAHa856bIjcwwzGABdliFNAzbHqkX+nPElMDL+7TG8CXFIfbTOmJ9u2kWLMuOzUG5uVkkBFj8P1jUTWVh3rELASE1+q/dl6n6xcoYvMwFl5NgDWvnEgbHzwgQ85EfiZ3IUHvEaDKMwnDryPlmIb1/vFI4FJFx9oAhxNZ+2qcGVdQq1WuA3cgmqpmraB39b3hMqUAXn9ZseLPLffl2voyBhFqfSM41YXsWaThU5oY/9cRexU0DLYRE+tx8/wyRtqnw4mDq+W9c1c+XEUJs5wsONYCT+OmkFpobaikmYBhgsqJvlsgqxZzcYPXwsW/1dTYEpcFNqzaTaFt5aA3/o596/Up1Rxq7LwQVnNaM0+fuqtSpuHdettk2NW1l8ghvmX8uWsXckJdUGvEt3xTWf9LjZl9JAvD8O/0eGbyYJc27OKoLJ5qhgI08uz715MwFYhVSLOxiTxRYyTIl4ro5ZbfhgsWEMv8FIWRz3dbFsgL6PQGB9Tt8Yf4ADuTFwUJy+cqxm62f/GBImDaDu/ty25KOwPSh6uG9efrvCtSDy44hn2o9JG1IE8a/ffOrzO/jzc27MjxZXY+cYt/zIm+JMWrvgqLKqg08diK8Gy27rB9i6O39dvKQ25gQN4fI087Si69AYZi+p8XHxGd3YL+LrddJcteuYAHND/1bfRe23GkSr9PfwM/TfTfqWEe946Gj6xK2xFovWGPpAy0pIh5tsDWkQR0kFPb9in2WODs9TH9tpapp4qD1q/NZhNakb7ul29fgTS8kRH4KaRm/l9a3HDoS4CKCvx7LbPtRpPaR4QHQ
 GdXn9XZF
 3hT2DzpAtPaCBQObIPqik2uiJ15uNzSTvxV9wAqnMhRrp0srAVBxCsR8EeobT+Uiz6O9NJZiwgn11dA+M85qXXQTBJWzTZvP5tJ3078Je0hoLSzvW7JNbgThvHxvouG15SLXFBfvFXIHPPnHT37xNiFQhyl4mSMAie5kay7OBZAAZdpLxXn+pBYMIQ7nmPnhzUPwR/lZqLOmYfnGjZUAibWoPnMGgqS4vPjF/ICZhnVQsgqFFj+otK706JWLak4gtaRrtzSFOaUBF20gRwybx7k+xg24nixEo8fWAwkhLFZniE7JPWUNMRt6BZ897Aj0XW++0eZgXcPZlbz162PIAzCHNwnRXRk/3qTtOpGVjPLuSLvYIRm6me79u8BJYHRaqwiabG4UAHQzBcIh1oyYIf7uf98hamNAxRwl29LkwHSVgXI7N2wbo8vqzd5ui5KnRO/s+ndUrW8j4zvY1ODn2IEl0c3wc0Xk/IYJjUgS032lWaH4SnnY+K4UqVCVKNwHdZ5kQHZzGwjsdXmzVcAxEghujGNP0bF08DA/jNZaN+5JEV9z8+lbf/XQI0SCRB34YZjiZWKs4Xle0t+o8oolylWXmHutIU0YI1+l0AgDcIDZ/+uk=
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
> The allocation walk previously passed a total retry index to the selector=
.
> Each retry translated it back to a priority ring by scanning from the
> beginning of swap_queue. Keep the ring index and the number of attempted
> peers in the task-local cursor instead.
>
> Snapshot the starting device only on the first visit to each ring and
> advance each peer exactly once, including masked entries. Preserve the
> large-folio same-ring boundary and the stale reader-offset correction.
> The selector's complete walk is linear in the devices and priority groups=
;
> device cluster scanning and availability updates have their own costs.
>
> Keep the topology read lock and CPU migration protection across the walk.
> The global selector uses only existing priorities and adds no per-memcg
> device-selection state or ABI. Existing swap charging and limits remain
> in folio_alloc_swap(), whose failure path classifies allocation errors.
>
> The walk no longer returns an ignored internal error to that caller.

Again I did not review much of the rest of the change considering the
alternative idea might impact it.

I will comment on the idea in reply to the cover letter.

Chris
>
> Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
> Signed-off-by: Lian Wang <lianux.mm@gmail.com>
> ---
>  mm/swapfile.c | 51 ++++++++++++++++++++++++---------------------------
>  1 file changed, 24 insertions(+), 27 deletions(-)
>
> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index 0c4452fa53ae..5a8663e9f954 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -194,10 +194,10 @@ struct swap_queue_reader {
>  };
>
>  struct swap_queue_cursor {
> -       bool valid;
>         bool no_fallback; /* Do not descend to a lower priority ring. */
>         unsigned int ring_idx;
>         unsigned int offset;
> +       unsigned int nr_iter;
>  };
>
>  static __percpu struct swap_queue_reader *swap_queue_readers;
> @@ -307,37 +307,39 @@ static void swap_queue_install_readers(struct swap_=
queue_reader __percpu *reader
>         swap_queue_reset_readers();
>  }
>
> -static struct swap_info_struct *swap_queue_get_device(long nr_alloc, int=
 nr_iter,
> -                                                     struct swap_queue_c=
ursor *cursor)
> +static struct swap_info_struct *
> +swap_queue_get_device(long nr_alloc, struct swap_queue_cursor *cursor)
>  {
>         bool rotate =3D false;
>         struct swap_info_struct *si;
>         struct swap_queue_reader_head *head;
>         struct swap_prio_ring *ring;
> -       unsigned int dev_idx, queue_idx;
> +       unsigned int dev_idx, queue_idx, nr_iter;
>
> -       if (!swap_queue_len)
> +       queue_idx =3D cursor->ring_idx;
> +       if (queue_idx >=3D swap_queue_len)
>                 return ERR_PTR(-ENOENT);
>
> -       queue_idx =3D 0;
> -       while (nr_iter >=3D swap_queue[queue_idx]->size) {
> -               nr_iter -=3D swap_queue[queue_idx]->size;
> -               if (++queue_idx >=3D swap_queue_len)
> -                       return ERR_PTR(cursor->no_fallback ? -E2BIG : -EN=
OENT);
> -       }
> -       if (cursor->no_fallback && cursor->ring_idx !=3D queue_idx)
> -               return ERR_PTR(-E2BIG);
> -
>         ring =3D swap_queue[queue_idx];
> +       if (cursor->nr_iter >=3D ring->size) {
> +               if (cursor->no_fallback)
> +                       return ERR_PTR(-E2BIG);
> +               queue_idx =3D ++cursor->ring_idx;
> +               if (queue_idx >=3D swap_queue_len)
> +                       return ERR_PTR(-ENOENT);
> +               cursor->nr_iter =3D 0;
> +               ring =3D swap_queue[queue_idx];
> +       }
> +
> +       /* Consume masked peers too, so every walk remains bounded. */
> +       nr_iter =3D cursor->nr_iter++;
>         local_lock(&swap_queue_readers->lock);
>         head =3D this_cpu_ptr(&swap_queue_readers->heads[queue_idx]);
>         /*
>          * Snapshot the starting offset for this walk. Other allocations =
on
>          * this CPU can move the shared head between retries.
>          */
> -       if (!cursor->valid || cursor->ring_idx !=3D queue_idx) {
> -               cursor->valid =3D true;
> -               cursor->ring_idx =3D queue_idx;
> +       if (!nr_iter) {
>                 if (head->rr_counter < nr_alloc)
>                         rotate =3D true;
>                 else if (head->offset >=3D ring->size)
> @@ -1845,29 +1847,25 @@ static bool get_swap_device_info(struct swap_info=
_struct *si)
>         return true;
>  }
>
> -static int swap_alloc_entry(struct folio *folio)
> +static void swap_alloc_entry(struct folio *folio)
>  {
>         struct swap_queue_cursor cursor =3D {};
>         long nr_pages =3D folio_nr_pages(folio);
>         struct swap_info_struct *si;
> -       int nr_iter, ret;
>
>         percpu_down_read(&swapon_rwsem);
>         migrate_disable();
> -       for (nr_iter =3D 0;; nr_iter++) {
> -               si =3D swap_queue_get_device(nr_pages, nr_iter, &cursor);
> +       for (;;) {
> +               si =3D swap_queue_get_device(nr_pages, &cursor);
>                 if (IS_ERR(si)) {
> -                       ret =3D PTR_ERR(si);
> -                       if (ret =3D=3D -EBUSY)
> +                       if (PTR_ERR(si) =3D=3D -EBUSY)
>                                 continue;
>                         break;
>                 }
>                 cluster_alloc_swap_entry(si, folio);
>
> -               if (folio_test_swapcache(folio)) {
> -                       ret =3D 0;
> +               if (folio_test_swapcache(folio))
>                         break;
> -               }
>
>                 /*
>                  * For large allocations, try every device at the same pr=
iority,
> @@ -1882,7 +1880,6 @@ static int swap_alloc_entry(struct folio *folio)
>
>         migrate_enable();
>         percpu_up_read(&swapon_rwsem);
> -       return ret;
>  }
>
>  /*

