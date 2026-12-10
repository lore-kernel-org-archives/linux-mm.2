Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A3503606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 22:24:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QcQGmMZD
Received: by kanga.kvack.org (Postfix)
	id A588D6B09A5; Thu, 10 Dec 2026 17:24:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A2FDE6B09A7; Thu, 10 Dec 2026 17:24:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 96CF76B09A8; Thu, 10 Dec 2026 17:24:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 76EBC6B09A5
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:24:44 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 16AF44086F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:24:44 +0000 (UTC)
X-FDA: 85529504088.09.5F0175F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id 2606AC000B
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:24:41 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QcQGmMZD;
	spf=pass (imf28.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796941482;
	b=dRH+icu/fOziF0VkryNb9wCFECBbvCVLY91lXct7Cr1o36xRkNE4kvcqwQ11jTCr6lVv1Z
	dBYo3UZZoGQF9SmFkEXaPxyJ2k2FLLpnXHp2kRBkbLJnvNwmpsQ0GzQ/y9lNB5GQFvb+A7
	i5VufhSj+PDKJLgLqYsxvd761BrHsy8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796941482;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=p5pZWo5/XfhF5U1Kmxbt8dRK7mkNE6iCyBRbFFDmyrQ=;
	b=dDN4s6ZyUHhtZ7puNhoMnT5Hhlw0Fp70s00XX7vDynVXHuF+dv5skxQYYyWDUJqZroBTt5
	xnwdDR4ThBRfFcxRx1HF6aYe3P/o6LtDlX7VLAyK91tNJoXraQp9s/lVhxCM+oixWwAjSQ
	PfMQAD4ikoQZau+pkF0UGTgpJcmtMbY=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QcQGmMZD;
	spf=pass (imf28.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 45EF943881
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:24:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 276F71F00A1A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:24:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796941481;
	bh=p5pZWo5/XfhF5U1Kmxbt8dRK7mkNE6iCyBRbFFDmyrQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=QcQGmMZD6/3O+1O4TQCfY1+om3C0P+3i0UoHvvzsYaFeImNVXfSCLALYEUWYWrpUq
	 M7jwuCA3ZzcMW1f0kBv/J1wZuNdp82nFAIAeFLDzfrUM7ap8EWQY4aJbQCTZZ8QBxU
	 0IUHZwOihDdUCePEqx1AliCRJpmXzMyrCDXnsf1TbCMnrQQGJHChOVepYxmRV1KX/P
	 jgYEcYQwm4efdw9Ci2yGdFiUM1zWIcdgk/XF2UI9VStEclTRzPiVkjYfiHtiXwIB2r
	 JRWi816POuCPokkyrpRofDE4eZA9WMKQZCvHabSod/ijBhGUsn4izvpmS9t8R8h40d
	 F361QNv+OsaVQ==
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-921d556c05dso346166d6.0
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:24:41 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGsuAurPvjLyZkNvngTGym7lrNXSZyTBLvzyESQaShGlHnUdkhW4rNd8rvytB4ldWBz6HEljbt6CA==@kvack.org
X-Gm-Message-State: AB4q+uE5rPWzKiw1kYWzp6bMvaAmjg7TPwt4k2HZZWn4FtMjjd17Q6+D
	vDa5nA5zr4S43EA5HP9f10TtWvZYUeeNLXtFXLUFhRcnFDyoa14tKE97vC7KAGHxPiNXcz1yKdC
	cWooVOSJBquWBzeAtCdmxNAtwm8ryA18=
X-Received: by 2002:a05:6214:d0f:b0:920:fbdf:616d with SMTP id
 6a1803df08f44-923e7513b34mr3696626d6.1.1796941480431; Thu, 10 Dec 2026
 14:24:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209-mthp_orders_below_swapfile_cluster-v1-0-09af9127b2fd@igalia.com>
 <20261209-mthp_orders_below_swapfile_cluster-v1-2-09af9127b2fd@igalia.com>
 <CAGsJ_4zZhqgy8wWsGaXRmVKiMEO+SZJDvSo5uNVdvgsN8ZUfSw@mail.gmail.com> <axsWrJLJPF-GBnLZ@quatroqueijos.cascardo.eti.br>
In-Reply-To: <axsWrJLJPF-GBnLZ@quatroqueijos.cascardo.eti.br>
From: Barry Song <baohua@kernel.org>
Date: Fri, 11 Dec 2026 06:24:28 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4zFdC6GTHY7YbTadH4fMX7GimNO1-SOUwL2zPfqvvKrxg@mail.gmail.com>
X-Gm-Features: Aa3M54oO08b41evOmyPKJdB2sP1dywLlAeUNhXCgb1OpalYTvgF5zST-4v12n0E
Message-ID: <CAGsJ_4zFdC6GTHY7YbTadH4fMX7GimNO1-SOUwL2zPfqvvKrxg@mail.gmail.com>
Subject: Re: [PATCH 2/2] mm: swap: try lower orders at __swap_cache_alloc_folio
To: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>, 
	Youngjun Park <youngjun.park@lge.com>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Chuanhua Han <hanchuanhua@oppo.com>, linux-mm@kvack.org, 
	kernel-dev@igalia.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Queue-Id: 2606AC000B
X-Rspamd-Server: rspam03
X-Stat-Signature: j5ip8toss6jhptxa9tawmc1ytf7wjfai
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796941481-814166
X-HE-Meta: U2FsdGVkX185sP/aejoeYEzrkWJwHGczCKfNZbJ9VQgXyclTE4ZSwwqLCe8eZlPxZhED0vujkQHgtgOA2UO/nepuO0oQGVmeU14hAC1fjmfCCptgtPEAxokYTBsUfsryJEmLNeuqeLe1MZW03sieKje/BMbOaE6Ya8ze9le5ehcyLUo5sc3tXuu1BrfjlaIbVqg9lUdVZfB09so19rWSu5KxTMseE4fqvouvLfGIrWK8gtAxV6jsLHWH+2g8bOBMcLKa5MVsr1YqBtjo5yuPWlgrwDFsNp1ehPzYlgvarj6OyAytku20dRJTnJ5omm81yYdrk98hLzXnoCfQpDv/4kr5EtWDk4y7993U/1bJh32MlPA3h/PXwZM+WY4ol2JjAN1rKA04JK7IMhCBwvnkCR4Enr8flFIdu+krd63jXNEwTxQ5fnENu3ntDeFx639w6HaBVB/hdeV8qklVGhi6hzLAm+25duyFu3RQTRKGWtBBZ+Uth+qYPQ4GrmDK8Ta6/awoe1jpMsI7I5YVusJGteO6OdQ0bkz8PkgO2PRShAu8uPBLOfEKqPwwWr2DsaaWEtrqTCagj0NtsSxShk2rw+peGlUKh6izKcexXHfclXb+WF3KE0H/TUqB5zDq+wsaUvLNidt8VY9/qszDZjgxi1LISYDYLDTMtq9oSCwSDNiqUf63UB3NncC3zUzqkh2GvEEawmx89JuLNkTfd3YCPZWmQRVtrMUdSiruyAaWSp38pvAA+KTLYkmBKPTV1D2Nj7+ueB7XCc5BkiOewJhe2gjZG96RZEnLIK2YfA/utH48Duf8tfXqR3ZS3lLw/WZpSUm1K7gg9rS6JghkrO8KcoVC+ITVpJAoK1zdveJi5ORSt9n9Euza0NCAEp7SGNN2y1yQKBHa2OEl/k102Fm+AbFcdzMmSR6u29QkSjUOd4L3ZetJjCQfDQ5wdtBBQQ9/sm3dorKYHKlhdKkzUR+
 NhtFd2P7
 qdl61a5yykzo52ydyi9tmSgfslIspLHBd8J/zZs5BE5vpjcFLTt/obxDAO4RvC/Qh1iaKj+4e6pFVxbVxBtOvtxL2PgA8FAgGEtnjDNM5C816dwVZAsVACWLNT5WV19ZKA8bRTG4rvR71P++CjpGvaPD7qPgxH61vQqxfd+JNGPUGq1WHXfTFKTstNjfc0xgWDrkLnNF3nRKOKtPEy+AYg7htDPdsvUvhIxszLKt6FxKu9R6FOFrR1t9NgaEXxxYJ58B5VeRB3BfqRLOzSxJUgquZ4belb3Q50Vi3QgKpZfdkQgl5dT/YqfjiDnKpjXafWqV9fe7Go9RerxPKOxQ9pA7LlwctyW71d9+/r4MPgrCaoadMuV+K2BYaOuNciw743j7baJZOjRfZlab+peAMG7ns7naJNTdgoQHDlvK501t8UMdwENOU6BEpYGM/pNUI9x1a8FlJf43ij1/8AVRPyM5PKJI17u/PpeoQ0QJe8N92gMoa6WLY9wu0usnyb9y9XmJK5WNffCWx1bzaeE148XmRcFdydKwkmFfRCm+NH1Oici3YnXEyBjvASmBdIjHWwtrtpmpAesRYecx7hIh5G1QNJ/61UXlw7CqgYEszDk9xAd4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 5:16=E2=80=AFAM Thadeu Lima de Souza Cascardo
<cascardo@igalia.com> wrote:

[...]

> > >
> > >         /* orders must be non-zero, and must not exceed cluster size.=
 */
> > > -       if (WARN_ON_ONCE(!orders || (1UL << order) > SWAPFILE_CLUSTER=
))
> > > -               return ERR_PTR(-EINVAL);
> > > +       if (WARN_ON_ONCE(!orders || (1UL << order) > SWAPFILE_CLUSTER=
)) {
> > > +               orders =3D orders & SWAPFILE_CLUSTER_ORDERS_MASK;
> >
> > No, we should prevent the warning from being triggered in the first
> > place. I mean, we should never call __swap_cache_alloc_folio() with
> > an order greater than SWAPFILE_CLUSTER_ORDERS.
> >
> > Is THP_SWAP enabled or disabled in this case?
> >
>
> THP_SWAP was disabled in this case. The first patch does prevent the
> warning from being hit, so the root cause is fixed.
>
> However, since this might happen due to some other bug (hence the warning=
),
> I think we should fall back to lower order folios if those are in the mas=
k,
> instead of returning a failure that might cause userspace to livelock or
> crash.
>

Nope. We treat a WARN_ON() as an indication of a kernel bug.

If patch 1 fixes the root cause, we don't need patch 2.
If we ever hit the WARN_ON() again, we'll fix the underlying
bug rather than work around it.

And for patch 1, I guess you could CC stable when you send v2?

Thanks,
Barry

