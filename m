Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E7404606A31F
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 22:29:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UxO6NNmd
Received: by kanga.kvack.org (Postfix)
	id EE1DA6B05B2; Mon, 14 Dec 2026 17:29:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EBF0E6B05B4; Mon, 14 Dec 2026 17:29:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DCF906B05B5; Mon, 14 Dec 2026 17:29:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 89C936B05B2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 17:29:25 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 9DD671402B4
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:29:24 +0000 (UTC)
X-FDA: 85544031048.14.972A309
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id BC199180010
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:29:22 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UxO6NNmd;
	spf=pass (imf24.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797287362;
	b=13qsh74bRa7FbWOFFj9yfgB+B9ioPN0P/9PLkYIZ0R3O71WGslGmkvSKgiCAEagSHo15kq
	YmykxZTWo15sdhJ2FgdTSNblwap2DiJpBfVzU5aqy+3MZgA+28yGHa9SJCgrr9IY/5kOfQ
	ghJAqBYV+7Y0aOU4YGfK/UshfOYhO9w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797287362;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jZI80+xjycIrkt2fTq7YcibMt/LuGgregSItjza9+p4=;
	b=mWF/aWMcYLJ5MqV2NA3JiKKEJGvtap4n9sEINNn9hA1C8kzCsZNfrnStL1vQAFIg9qPomf
	9DaMhQbfMlWb3Cf8PhI9zTnitEkS4OHtFTKFVfmvEF9YE25Pvzi51WrFZW+xZzVYgNmxuY
	vgqtgSz7ZVskBzRiR+UXnYZxCNOIH8Y=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UxO6NNmd;
	spf=pass (imf24.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 78C4D61DFF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:29:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 288C41F01564
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:29:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797287361;
	bh=jZI80+xjycIrkt2fTq7YcibMt/LuGgregSItjza9+p4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=UxO6NNmdka79On4Kty0FaMuxgukQV7v440T73I/qMqObQFz3MsnaWR3VqHrr3z9/4
	 Hm8RsO+v6WYQr9EHJe0JWCAibOx2ewIZXuq+NXWtmkc9VY/+AWHFsGeGQPVnB9JElF
	 MWOw6pOMMCsZQie36ulXRSoIK4LUmah2tbB3oswRWj8CmKkPlvAoIs7UEHlIXJeb+W
	 AwJBnZ1is4jhjEpJt4zOE7UwzK6VupNCdO2I4BZ5YeBJO6cfcFteAj/CCeQcba/1H0
	 Wxrr/Wpc8WL7l/ttK95B5F6f3LasdhqpWEGj7FLCbpjxsIkOrs0enh11YLXt7cqd53
	 Ll7z+zy74QQDw==
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-93f20c3aaa5so11405385a.2
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:29:21 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFs603hfez4Rg5Et9SQBdk+BVzHrUFg4Jf7ivX5Pabtr/D+ffVRNAyoWmT8smlitNNSger6qs5a1g==@kvack.org
X-Gm-Message-State: APuU4Z8d1hyX+RsWHKy8uL/1eCO+eOb1VXVfCYIYZQ7ZjUQHPn/SM7IL
	jTYaZJwejscDisXp8Ysklkf4hPWHdr3MoY1xJ/HKX82PLoFlWXRkQyYVbFg0T1I2YktD2NKpYSn
	c570NIkpRclO6iEt9/QPCO81ZB+wFMmE=
X-Received: by 2002:a05:620a:2313:20b0:93c:c96c:a5a8 with SMTP id
 af79cd13be357-94caea1ffc9mr29725885a.53.1797287360474; Mon, 14 Dec 2026
 14:29:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211072047.1868714-1-chenhongfeng0212@gmail.com> <20261211072047.1868714-2-chenhongfeng0212@gmail.com>
In-Reply-To: <20261211072047.1868714-2-chenhongfeng0212@gmail.com>
From: Barry Song <baohua@kernel.org>
Date: Tue, 15 Dec 2026 06:29:07 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4wZFARtw3rNtqCbN7dzt=vPUeM3sWeLfLz-hGTg4+Q18Q@mail.gmail.com>
X-Gm-Features: Aa3M54q7TRsB9ybuDw9p-NpfLrOiI2oE0FV4XE7ssExUSJrxN4Pbh0CoQD2Zr8k
Message-ID: <CAGsJ_4wZFARtw3rNtqCbN7dzt=vPUeM3sWeLfLz-hGTg4+Q18Q@mail.gmail.com>
Subject: Re: [RFC PATCH 1/4] mm/zsmalloc: add zs_free_batch()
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
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: BC199180010
X-Stat-Signature: wjewsqtaiugg3wtm1z548h55x4cd8s3x
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797287362-597123
X-HE-Meta: U2FsdGVkX1+0Tx60A8/Vc4JtxE2qHdj6HJEL9c3KDXmp6ad1DFtO2h8VLFVm1Bt+ePlPQCn4DLrxsHuizBHkQFuRk6bJvjS5k8lUM40RNWTPd3NbL33Qv8wUHbMv8K9m9ylMQrMHdckV2x7emc7CH2gu9Wu4qzPE7da1c8z47wFwz7mHHv5GX4WPWO2VV18If8XQ19Wcv1g49BtyhVkCtz8xOxGxlg+UXbU20yCN0qGoloXG1IbK4XW9EcOfhuvekZSLVcthCJ1iYfIobSctQKne2WOR8V4zW1+ng8Y5LCIBXS0LqENesqlaYd1h3dJNxLwvQwZZR2T6ettUsMYTQD5hkD4CBjGjhH9bSYJrrhq3tIDeLpMUm+MYUp6270o/0x2fxNmQna++g9b7ygVQzcv7mYZYWyvtG/P4Veq5y5Zm01UAXM3cCekWdcFW7m4dBoV1/O/dui47E+KBdVZlEWsO6t3M9E/zI9QntqbEJr9gf8RNc63xyoRbNbzlurx2LivnQVOIw6tsx0nSdtKV+0hEVYAl7f/tVqJtpT+s45mlQIx6BCJEtBXvAnEfy4Nz7759E1Eq//Yz7q+tvquyRVf7wwNHwVLRFQyEERUgdbgJEUOIaEYagUwpFziqTtnvTIfZvtQr455C/o4snnoCOF4tqfkmHkh7kpRfRiMwvesMEMdFr0VPW5os7FewzDOfSJlRuKlYT35SmYP96WxV9qWFobT10D7q+m144tj3/jGUYAioCwiG5pL/WQkTphb/9haGNAZ0FGEJMf0JH1ckVMCovUiLuxi4WbFAfKapGyIE7AXSXWyothaIuNAEG/AgfFjFcD6hKpCvrY8QHKz2e3N7pfJqRWa42qun9wZTVkW/aNergUG4t93olsApn5fRYfAwIVXDLPcGjFphQBhj74MdvKkKLsMqAcqKMv8snt1wcVqPjP1Wi96PP0R09fMZvfczD7seOpSChY5xjYi
 mfrYjfZO
 M3M0xYhu7e2bAfpGeS7p7Cw13QmQ/XTlOHo2cDhcRc5Ua82LuAwIJa0bQj4bQuJZ/aOKBHl5MatPaZ68KIKJZSIsp2hOC2ki1Z+kzclYbYsFDdP3PZD3Vc2Qkky3f2KZIP8Ax64ZkotGgQzeRCpRhlYt1EhbvjeSaJvw+NbKqn3hg+95T35i3+9H9TyyRuTcViSVDej6rzrs992B1RnpWI/JoaOse4NvzBJ98zjQHykV7Xs/cLQxZbcuInzZAvTTkxVRkxZ5nZsRJ0SqG0+al/pWbZRk66Sd+3nXtvq/dw2tGKdP9Y8aIsAOTaOGTLQtlM9bcBSbMSByGcTs0EdIPr1xkY5auSxV/CvuhBD0XveM96+O02xxdJZbbZp+TYTSg+qHPAZx75Qq0lAw5soNp/AX7uRqGNGAjnbwAsojWbZ2Zs/mCST/BxDhgIyJXXQL14e6sXVeuH0p93Ui9f/VWw9sqEanbwDsTctY71vu/tBVmX3oETCEne8wTnCHqm7GnW1ycHLSOsvnjVeNsbXlGyWgnNSWx7/0AltZzmPdab9EvrQkVwSW4GlkXHplIEfYp+e1rDxfH4sSCnyR1XF+LnWkMBnNJhCKdJe1c1AgeMZlikIgXqosLjfuQcA==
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
> When munmap() unmaps the swapped-out pages, their swap slots are freed
> as contiguous ranges:
>
>   zap_nonpresent_ptes()                /* contiguous swap PTEs */
>     swap_put_entries_direct()          /* contiguous slots */
>       swap_put_entries_cluster()       /* contiguous slots, one cluster *=
/
>         __swap_cluster_free_entries()  /* contiguous freeable slots */
>           swap_range_free()            /* (offset, nr) */
>
> swap_range_free() then notifies zram one slot at a time, and zram
> calls zs_free() for each slot.  Each zs_free() that empties a zspage
> frees it and updates pool->pages_allocated on its own.
>
> Add zs_free_batch() to free up to ZS_FREE_BATCH_MAX (64) handles in one
> call.  Empty zspages are freed together after the last class lock is
> dropped, with one pool->pages_allocated update.
>
> Move freeing one object into __zs_free_one(), shared by zs_free() and
> zs_free_batch().
>
> Signed-off-by: Hongfeng Chen <hongfengchen@xiaomi.com>
[...]

> +#if ZS_OBJ_CLASS_BITS > 0
> +static __always_inline void zs_prefetch_obj(struct zs_pool *pool,
> +                                           const struct zs_handle *handl=
e)
> +{
> +       unsigned long obj =3D handle_to_obj(handle);
> +       struct size_class *class =3D pool->size_class[obj_to_class_idx(ob=
j)];
> +       struct zpdesc *zpdesc;
> +       unsigned int idx;
> +
> +       obj_to_location(obj, &zpdesc, &idx);
> +       prefetch(zpdesc);
> +       prefetchw(page_address(zpdesc_page(zpdesc)) +
> +                 offset_in_page(class->size * idx));
> +}
> +#else
> +static inline void zs_prefetch_obj(struct zs_pool *pool,
> +                                  const struct zs_handle *handle) { }
> +#endif

Please avoid this kind of microarchitectural optimization unless you
have separate performance data to justify it. If it does provide a
measurable benefit, it should be a separate patch.

If we drop the prefetch optimization from this patch, does Yosry's
patchset [1] already cover all the remaining optimizations?

[1] https://lore.kernel.org/all/20261211163954.2782889-1-yosry@kernel.org/

Thanks,
Barry

