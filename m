Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 98E0F606A330
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 08:28:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mZGaBj3P
Received: by kanga.kvack.org (Postfix)
	id B07F16B05B2; Mon, 14 Dec 2026 03:28:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AE07F6B05B3; Mon, 14 Dec 2026 03:28:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A1DC66B05B4; Mon, 14 Dec 2026 03:28:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 745766B05B2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:28:56 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 0EB9CA86D3
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:28:56 +0000 (UTC)
X-FDA: 85541913072.13.A832CEC
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id 1AA911C000F
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:28:53 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mZGaBj3P;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797236934;
	b=sRn99tFAsh8Mxkc5RenNtreWDT9kaV3YdMoLyNP7PsN7KLUjrx9BpPmtYlz0D0KhUJEGS9
	2U3MBjOXB+0NmuE4kEJWDII7hYgUeDesUSCHbWx8hY6lQTiSHUfVNRW4AY/joxBSKIH2KT
	JKYjam2LGQxZLk2rv0ox76LUgN55+1Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797236934;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+J+QX8IZ4oStfaGSfWpAu22M2pPXhRwJiTxE0hxeLJ4=;
	b=LipwRBxRG7St6gGjfFWpUoQrhY87boAtBOGv+RX2jVSZ9a5n1NIdg6V2IR5U2JZQCpjIY4
	UVhAbntmR3yhq41GygRXeMaTXMhiy75B+rVFGM26i2tMUag9FNOMds0upjA/bDYXD36Z9+
	hcBh3B1jeFbBQlkntLbXnnZ9oR12xZY=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mZGaBj3P;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8E28661E97
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:28:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DE991F01579
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:28:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797236933;
	bh=+J+QX8IZ4oStfaGSfWpAu22M2pPXhRwJiTxE0hxeLJ4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=mZGaBj3PylT+0/fdQoIUuAB8wssUTUW2jiTBDhsKG95q5a9myZ0Gf7zkbbxpONHZG
	 bg2CDgtbQwhOGjmY/AM/3aRM7+Vdc8sjlldVtvSXNWnhoJSa57mutCClQxtaR6NLOb
	 RXhsK2IPqNBDlqElU6WiVck2yMpy52MT7ZABfWETNPEaLPUpaTeTqckOg9MugNMgtk
	 GmQhu4beVHfDqLwlrrJ8dZPhGhPyzzNkEbdcbj3Gg3E6AWx5UPdI5gNLI54B4WfQw1
	 31RC+5MVu6bX87MBnMfctEaz9zw2kiUsSq7GHurMvPyUM3wgIdvXApVGjsbjzNgQ1F
	 A+vXF7YrY0O+w==
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-945e6d9ceeaso261397185a.0
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 00:28:53 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHBC2eqS2bhstpcFEvjsN4aJYnrsCLNIMGLnWXf8LUb4CAOJdrxsMRLUVuf4fQ6mJQMonmgjdA9IA==@kvack.org
X-Gm-Message-State: APuU4Z9YQg9WU1l3ln69nt41/qBjW5eEFEfPzET/eZcEK1MvEqhPosPs
	1eKJp60ToTitIVz6wwdvmmJWRYtLgwXEZ7nN3JJpXZ08qfORbC9Aok7Y8HZ1EzSTRhCAYLkTf3A
	Wb8+GRdFOU8c1xSYDOa7+D0ry/QFCtTo=
X-Received: by 2002:a05:620a:1492:b0:94b:989:bde2 with SMTP id
 af79cd13be357-94b0989d009mr736019385a.31.1797236932473; Mon, 14 Dec 2026
 00:28:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211072047.1868714-1-chenhongfeng0212@gmail.com> <20261211072047.1868714-5-chenhongfeng0212@gmail.com>
In-Reply-To: <20261211072047.1868714-5-chenhongfeng0212@gmail.com>
From: Barry Song <baohua@kernel.org>
Date: Mon, 14 Dec 2026 16:28:41 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4xkDibJciQpSkkwhQ=FGj=rRdZKWjzWz_O_0bcSMFEP6g@mail.gmail.com>
X-Gm-Features: Aa3M54pdJzHu51iBcs4Bw03HTdTXDJPElXjY1NmGKzPHnZJIGag05MIBZFqC1D4
Message-ID: <CAGsJ_4xkDibJciQpSkkwhQ=FGj=rRdZKWjzWz_O_0bcSMFEP6g@mail.gmail.com>
Subject: Re: [RFC PATCH 4/4] mm/swap, arm64/mte: add arch_swap_invalidate_range()
To: Hongfeng Chen <chenhongfeng0212@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Jens Axboe <axboe@kernel.dk>, Johannes Weiner <hannes@cmpxchg.org>, Minchan Kim <minchan@kernel.org>, 
	Nhat Pham <nphamcs@gmail.com>, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Yosry Ahmed <yosry@kernel.org>, Wenchao Hao <haowenchao@xiaomi.com>, 
	Wenchao Hao <haowenchao22@gmail.com>, Hongfeng Chen <hongfengchen@xiaomi.com>, 
	Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Baoquan He <baoquan.he@linux.dev>, 
	Youngjun Park <youngjun.park@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-block@vger.kernel.org, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: daacwn6j4ekwr1u8gdjdkq9kfupryf8f
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 1AA911C000F
X-HE-Tag: 1797236933-520369
X-HE-Meta: U2FsdGVkX19PeMcg3Wp0oOj0pN4u389MU/p4J2BjApMbWycl7tcYCLr9QvcOkKnUt38k8RZe8FgC0MlxqO10ex7s+yhW5VcBEHxC70Kw+kLbjOWxh9unqVuaa8W8y2+nF9RcAUM4x6kTQIh0bPHB/P6W88VRai9NgSOWjhLbKkhhiVIY82O1/tO2E3fZDulikpwF2XNuz5ol42hDc0n+FRx/kwRCD8VPBCZ9HE5MlBGdRNyvAHng0jiFS07uIWjfNwTGEDq7dfyjdRug1Wy9+Ltk8bQBfEVjTQkquBx11rv57bIhpT9TvFhBf1E8sYy8q73VU60nDEUnJy+B9Cj2NQWhiJ/iUU24rg0UAcNOzpOOJCYdZousd4W2QA0qKeiB0Kls035NvvEPn0sRDe0798yCMz4UteIsFj0bmHLoV44sfnRZ0BGmZhcjbOkCfF7lrXiwL4lnUW2Mqs+6VzoJylInxWZLBnqQrJEws+XKqFrP0rnTouXBpMAKs0tUN7THhyVlSOE3zR4OqZUeq5E+mO0DJbx/gnwry4LCMPe0ZoEYVu6Wd+GNae1lWiAGaA58hRTw01q4c4VUE0JFcDF2KpUTXe3EmcQZEMB2VmR/vPF+5NqzZhHNJksYQEZezl+IFwet3LDRFqFT3X+QFgg4R6eqfDQYzu4HmHtyZx0cvllLjoJMHgO0ZmikA+FRVDW0GoMT2c6pcqd+JCjOLjMoqFg5LECi3Yk4SDvHvE+21t4xP/M87gbmSPuN8oKE5uyA1ZG2YKPBjvUbpbniPzRyTMPI95P2SGwR/pdhNuVFy+KZfobtI37PeR4UGbW3uchiX25Kz4wSJkfgQX1XPXl7xU6p2mkd2Bb+PfcdyaMSDYCTkEOTEdaQmLX4tZNWm1si3elv7vHCCZ3iUPhHnGagGWhxsmLhWdT9VrQzoCdFYhnBtxepJvzDGuJ+Wav/JUe+NqfEplCQgkGURlLEfLq
 f4mAaFyk
 GPukzFi5HmIVeY08KQdsDmsMZuf9JbgnwSrOAFeAiEH5rpY+i12/7Dvi0bb/eph62iFzsqYsdkffd2HI6ZU+8Ex7VZe1nE/8YByCI7dOdjwKzyRKI5fkSi3YxF3f/eXG1LeTPshKBAkY2hn3H0FJyCkotdDQjwouElcWgqoYsUXQ2ivS4i4eQx2ZiFf+qUJ9tseITXvZ0hrcf/ScGZVbvGAsxynoLsoS7l2auRQt2vM9gVNvVE8s00w31h1sYUqi+MXsHVGWJOrNLd5jjot/A8ZYY9e57BE15NVW4300tky23WoyPUlj1dZJ4N3sWDme+y2P/xA6gWt8nY6/tIe8rGBRnhJA8y1EevIexA7Sv3Wse4cSD/FEN9tdReCCIBfikDr5SJ/w0XmsNsQ0nbUuGZlAxADEjBtnE66kAZ5WkAtr10CzEanGynY3C8JnwgK1GS026rbOcJ19FNOt4thV4nxCG/EMHNECCZlzZyqP8C4vomQPPA3HStiNyOxsdEL+h+GWoRVTUJatzGU3htvB7e3B8IBtpM7jYg9FyO7Kc31IYMldGolYXIouQCzoup3scGQeWba20xYJVDWsMcb0Ui2DE7ADlKgV51Ht1
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 3:21=E2=80=AFPM Hongfeng Chen
<chenhongfeng0212@gmail.com> wrote:
>
> From: Hongfeng Chen <hongfengchen@xiaomi.com>
>
> swap_range_free() calls arch_swap_invalidate_page() for each slot.  On
> arm64 with MTE, each call takes xa_lock and walks mte_pages from the
> root.
>
> Replace it with arch_swap_invalidate_range(), called once per range.
> arm64 erases the tags of the range in one walk under one xa_lock hold.
> A single slot keeps using mte_invalidate_tags().
>
> Signed-off-by: Hongfeng Chen <hongfengchen@xiaomi.com>
> ---
>  arch/arm64/include/asm/mte.h     |  1 +
>  arch/arm64/include/asm/pgtable.h |  9 +++++++--
>  arch/arm64/mm/mteswap.c          | 15 +++++++++++++++
>  include/linux/pgtable.h          |  3 ++-
>  mm/swapfile.c                    |  6 +-----
>  5 files changed, 26 insertions(+), 8 deletions(-)

This patch is fairly self-contained. I'd strongly suggest moving it to
the beginning of the series to avoid unnecessary churn when revising
the preceding patches.

>
> diff --git a/arch/arm64/include/asm/mte.h b/arch/arm64/include/asm/mte.h
> index ff3d78329be0..7bfd248ca100 100644
> --- a/arch/arm64/include/asm/mte.h
> +++ b/arch/arm64/include/asm/mte.h
> @@ -26,6 +26,7 @@ unsigned long mte_copy_tags_to_user(void __user *to, vo=
id *from,
>  void mte_save_page_tags(const void *page_addr, void *tag_storage);
>  void mte_restore_page_tags(void *page_addr, const void *tag_storage);
>  void mte_invalidate_tags(int type, pgoff_t offset);
> +void mte_invalidate_tags_range(int type, pgoff_t offset, unsigned int nr=
);
>  void mte_invalidate_tags_area(int type);
>  void *mte_allocate_tag_storage(void);
>  void mte_free_tag_storage(char *storage);
> diff --git a/arch/arm64/include/asm/pgtable.h b/arch/arm64/include/asm/pg=
table.h
> index ce51c1b9be22..34a940e96287 100644
> --- a/arch/arm64/include/asm/pgtable.h
> +++ b/arch/arm64/include/asm/pgtable.h
> @@ -1498,10 +1498,15 @@ static inline pmd_t pmdp_establish(struct vm_area=
_struct *vma,
>  extern int arch_prepare_to_swap(struct folio *folio);
>
>  #define __HAVE_ARCH_SWAP_INVALIDATE
> -static inline void arch_swap_invalidate_page(int type, pgoff_t offset)
> +static inline void arch_swap_invalidate_range(int type, pgoff_t offset,
> +                                             unsigned int nr)
>  {
> -       if (system_supports_mte())
> +       if (!system_supports_mte())
> +               return;
> +       if (nr =3D=3D 1)
>                 mte_invalidate_tags(type, offset);
> +       else
> +               mte_invalidate_tags_range(type, offset, nr);
>  }

Could we drop this if/else and treat nr =3D=3D 1 just like any other
value of nr? I don't see a compelling reason to special-case it.

I'd also suggest simply renaming arch_swap_invalidate_page() to
arch_swap_invalidate_pages() and adding an nr argument.

>
>  static inline void arch_swap_invalidate_area(int type)
> diff --git a/arch/arm64/mm/mteswap.c b/arch/arm64/mm/mteswap.c
> index f64202b69309..3a7294d17cd2 100644
> --- a/arch/arm64/mm/mteswap.c
> +++ b/arch/arm64/mm/mteswap.c
> @@ -63,6 +63,21 @@ void mte_invalidate_tags(int type, pgoff_t offset)
>         mte_free_tag_storage(tags);
>  }
>
> +void mte_invalidate_tags_range(int type, pgoff_t offset, unsigned int nr=
)
> +{
> +       swp_entry_t entry =3D swp_entry(type, offset);
> +       void *tags;
> +
> +       XA_STATE(xa_state, &mte_pages, entry.val);
> +
> +       xa_lock(&mte_pages);
> +       xas_for_each(&xa_state, tags, entry.val + nr - 1) {
> +               xas_store(&xa_state, NULL);
> +               mte_free_tag_storage(tags);

The original implementation frees the tag storage outside xa_lock.

Could we batch the removals under xa_lock and defer freeing the tag
storage until after dropping the lock?

> +       }
> +       xa_unlock(&mte_pages);
> +}

Rather than introducing mte_invalidate_tags_range(), I'd suggest
extending the existing mte_invalidate_tags() with an nr argument.
The name is already plural, so it naturally accommodates multiple
entries.

We have plenty of similar APIs in MM, for example:

    void __swap_cluster_free_entries(struct swap_info_struct *si,
                                     struct swap_cluster_info *ci,
                                     unsigned int ci_start,
                                     unsigned int nr_pages);

    static __always_inline void __folio_add_rmap(struct folio *folio,
                    struct page *page, int nr_pages,
                    struct vm_area_struct *vma,
                    enum pgtable_level level);

We don't maintain separate implementations for nr =3D=3D 1 and nr > 1
in these cases. Unless there is a measurable performance benefit
from special-casing nr =3D=3D 1, I'd prefer a single implementation
that handles both cases.

Even if a fast path for nr =3D=3D 1 is justified, we could simply
handle it within mte_invalidate_tags() rather than introducing
a separate function.

Thanks,
Barry

