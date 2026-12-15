Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4FCA3606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 22:43:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kMR+DKjS
Received: by kanga.kvack.org (Postfix)
	id 3B0266B00EF; Tue, 15 Dec 2026 17:43:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 387696B05B1; Tue, 15 Dec 2026 17:43:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2C7146B05B2; Tue, 15 Dec 2026 17:43:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 032896B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 17:43:52 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 52B87160765
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 22:43:52 +0000 (UTC)
X-FDA: 85547696304.16.C21FC6E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id 59FEB4000B
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 22:43:50 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kMR+DKjS;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797374630;
	b=pfqSCJvDDuCcn3Z5JJE3Vqz4nvFrL8Fhdqpq7rk0Jo0nrVpl0jTqtOugODHYsKMmJSzxq2
	jZEhWEgP0rcDTEuO7SVvwrPYHWItY4R2R5pQEIgeSAglHNKoArJ3xKeeEy4F0EFTStCEYD
	+YS299UyR9BTU5YBhfyBuNFYq6ZuFlI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797374630;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JepvrY00dfR4Iu1TJZ6IC3NWDW+0sVaONF2uNnKeaVI=;
	b=imefE93d0OlpM3snYmCsQ/nU8eiEqf/fIwcpKmSkFAGYY8ipVX3WrU6MPJsHK0j6/i7G3H
	sWdGHpoxUAovt4FLRYkNOYeD2UoJ6kMEeeVyembzg3WJ8J1/vcXslYxkfBljLyoro9ETvH
	fjbM9/Ud/HF0YMiAE6NNWD6BKrA4O50=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kMR+DKjS;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 60CD3458E7
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 22:43:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 482281F01572
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 22:43:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797374629;
	bh=JepvrY00dfR4Iu1TJZ6IC3NWDW+0sVaONF2uNnKeaVI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=kMR+DKjScPpRSmRJ6aFfLkYWUirYoW1nBEC7yL6ddfoH2DPsHrbsX6X7ulSjp6Ohr
	 X9v7rcPx17dBXRqlklmWptCeeP0NVNrGD8UL+957GMJRgYeMyvh9442zaki4t/rOMH
	 lciBG5+e+Lwqz3ECapHenpPCYK3nYzkh0P1j1JgvVkCSznbrjNEHSSF5LTLSiDZdIr
	 SZhfVhpQEwP41GaesVf+JkI8dobSXEMcupsxv3FbM7n5AMb3NCx/1iB5sBFt9vEPlf
	 o4cWGNMos1uSKeX3ZLu3mxJKKRNiXs4cZdf2wb8/459lcQsgEzAGxwG7uNE55CNEXo
	 TOjhbZDSuN/Wg==
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-93f2f2edb19so119589985a.0
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:43:49 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFlThEPcyc3rvFDqlQIU+xxMdsL47CNb0qK7pkUK043xRx8V8BAipp9csUvPNjsJMSIqlwClQ4Dig==@kvack.org
X-Gm-Message-State: AB4q+uH/QPLsf5y8b3n+QQAmisHH08768lLd0sKxgEjx7GidLuJBbKqs
	H3o515QP1DOTUtCfDcEYO66xAT5x0qrxkLTViqKfYJaxJ7plGwSJNiZFuhQKlnRXTvOYeqTDtgq
	qPEs62eW1HrYdEGiAews5JcB42sWqwJg=
X-Received: by 2002:a05:620a:a913:b0:93f:2d10:ea49 with SMTP id
 af79cd13be357-94d49245636mr100001885a.45.1797374628564; Tue, 15 Dec 2026
 14:43:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215-thp-split-unused-v1-1-f5e33a802162@kernel.org>
In-Reply-To: <20261215-thp-split-unused-v1-1-f5e33a802162@kernel.org>
From: Barry Song <baohua@kernel.org>
Date: Wed, 16 Dec 2026 06:43:37 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4ypsKustVSTM2HLAN3dstT+P9gMRqr00oh232=FFdmVyA@mail.gmail.com>
X-Gm-Features: Aa3M54pB7bkXmlrEnhlDxJl5OSnG9cI7oPah3hMg7uXxrqRyhZziNASfXbTHBBI
Message-ID: <CAGsJ_4ypsKustVSTM2HLAN3dstT+P9gMRqr00oh232=FFdmVyA@mail.gmail.com>
Subject: Re: [PATCH] mm/huge_memory: fix oops when splitting folio while
 migration frees it
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Kiryl Shutsemau <kas@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Kairui Song <kasong@tencent.com>, Yeoreum Yun <yeoreum.yun@arm.com>, linux-mm@kvack.org, 
	Linus Torvalds <torvalds@linux-foundation.org>, Chris Mason <mason@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: 59FEB4000B
X-Stat-Signature: 7myq5a4875iy8ena3dex54ighupytbuy
X-Rspam-User:
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797374630-388123
X-HE-Meta: U2FsdGVkX1/VcMQEEeIqW4kBcG7hUDsGfExv/g7QzULbIhZ9FnmiO3coaKj0Y2iEB1znZR48JczQlm+R8YLQXCuva9BdJA5J9SwqDOwLoLGNic1i+idhvJgFawEnGKLIddYFsb8qMa2/N9LgfdPHLltMlZTQlhlfXXPlLFg6z9IMVW8o/y1uvLPYlfwsrlOGJr84CR6+a/PoFvJQE6Ku2SCBg3DuN4A0J0Uh+9H6bhfBnyZXL6xw3bn6f+XjhKV6bbBVB4YtE8t9Qr3kG5WBEnnc94iYq3q1DMDyQ7U9niL0zFPH7o+0hD0N+Dg8Dp5HtnPZkz8HnNSVjRQpMOyAtCOjPfUg3hJunHdQjWglQrUTEkGhwgQGs5ClaaVMD70vM9dGiNrcuDKzNciQQBA2T8aM+YQ8wgKcG8s0Z5y8D8LmUtCMewVD5zW2QjhUSoEDutvDqIgpD+2LmJKPr6+4oUE58hommehKOtbOZjJ8CgshgZHmzX8OOVPl3cy8+GFgjiIBNViW1tqNZVzr91tdtbWf2p+u0/z6Iftfnghn9JsJT0kgMbFh/ywsrlb1NOvgPGzD31DXiV+7TSTzbpjngoAQafXrb3borlJyrcFMvMZdYxMFcKuhPDTLKP6Gg2CjHhOrxHeZ5xRRvd3zUgjIN8vqJGXT/1dLckt0nXstR/VwEjcP37ms2RNx3ZU8YVf+kUfCKnXbaTVjuHEA45ZsyrTDeeGL+Enae6NNnxUVl8oKSg5GFM9nmnxFtyOYKfZiRPTU5FP1FlK09Blzx0FHot/5Y0qsizGSuwMITsqXkc6r63ipjqrtf8bEmhlfosYeIIf6cELQl/LzsT+iRGsRNHPuEFA0t7cmNbX1Oo3RiawunhfR1yAlOyKanADdvmJim8y+o2vFj40eq6reswlS8u0Mg3ex3iwEpw52j6TCOvNUDMpnBzsUQ2jNPcKell7TLKA548/tq2KZ4fcpVwJ
 7/EawU3k
 FUJR6a+zpdH0m/X9V4IGILOZZTZ6iyW7dX/QVRbdEz7EOAa5iwhbeVXpNaFiPowAk2I6Dm9RC52RYLg7bbrciCBieKG9tDApQZR3Zo9AacjN27xRz7tnMC/eeua/b9OWbnOZehi2E312C2T2hHZpEE9+73QTyJ17dxA64sQx67K8XDvWfcypVGk34k/RdsTJTqqwH0UnIZBPy1XH0EZjwA7pcyex993BUUo3Gkn4mqJQIv3OyOTrpA901kDyRim2wWOaLswnpezJ57Qq9+aybH7t1VFBYw+HNCGerYPkF0EQdUmWFGOzX5qa8KBuA//T+ar4h6X8OC/7G7/V3+zuU+AptB5o2uoFtT9SsHiMttc5iilDVOYkFZ/CDbxx1lOit7rrHXLTq9NCRjq/UiNgjpjw0T/P+7mtMqeCWhd0grdjkfo+aiv9lj/KRDI/07eDoykIHtNKviv+MH/JlJluZvMRl9kJiu8JeBu1nZn6jubNNp4T5TwfR/TJCfk7SfXdX40Dn7GjrAicXjz8fu+DP47G6vndLZ5MR44YpVV5T8TMkAu8cKfvJQNJSQoB8EF+eYaU4ZXHVVxXc/sw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 6:04=E2=80=AFAM David Hildenbrand (Arm)
<david@kernel.org> wrote:
>
> The deferred split shrinker can race with migration of an unmapped
> anonymous THP that is about to be freed and trigger an oops.
>
> Migration will skip anon folios with a refcount of 1: when they just
> got unmapped by their user and are about to get freed.
>
> However, a THP stays on the deferred split queue when it's isolated for
> migration, unless migration manages to split it. If migration races with
> concurrent unmap (e.g., MADV_DONTNEED) that would free the folio, migrati=
on
> sees a refcount of 1, and drops the THP without putting it back on the LR=
U.
>
> If the shrinker grabs the THP at the wrong time, it can end up splitting
> the THP that is no longer on the LRU:
>
>   migrate_pages_batch()         deferred_split_scan()
>     folio_ref_count() =3D=3D 1
>                                   folio_try_get()
>     list_del(&folio->lru)
>     migrate_folio_done()
>       folio_put() // 2 -> 1
>                                   split_folio()
>                                     folio_ref_freeze() // succeeds
>                                     lru_add_split_folio()
>                                       // oops on poisoned folio->lru
>
> This race was possible before commit fea0f0ed65e8 ("mm/huge_memory: move
> anon_vma handling into the anon split helper"), but harmless, as we didn'=
t
> allow splitting unmapped anonymous THPs before that.
>
> Let's fix it by refusing to split folios that are about to get freed,
> which doesn't make sense in any case.
>
> Fixes: fea0f0ed65e8 ("mm/huge_memory: move anon_vma handling into the ano=
n split helper")
> Reported-by: Chris Mason <mason@kernel.org>
> Closes: https://lore.kernel.org/r/20261215141331.35341-1-mason@kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
> Hi,
>
> this is a hotfix for 7.4. I expect Linus to pick this directly.
>
> Zi gave it a quick review (no tag) and Chris gave it a quick test
> (no tag). I ran some THP selftests without surprises.
> ---

Makes sense to me.

Reviewed-by: Barry Song <baohua@kernel.org>

