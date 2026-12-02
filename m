Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B5DC8606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 20:08:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AyEOM7D5
Received: by kanga.kvack.org (Postfix)
	id CB1856B05B9; Wed,  2 Dec 2026 15:08:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C3AD06B05D6; Wed,  2 Dec 2026 15:08:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ADC376B0602; Wed,  2 Dec 2026 15:08:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 3B32A6B05B9
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:08:44 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id D29C71204A0
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:08:43 +0000 (UTC)
X-FDA: 85500130926.20.47870EA
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	by imf22.hostedemail.com (Postfix) with ESMTP id CD90AC000C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:08:41 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=AyEOM7D5;
	spf=pass (imf22.hostedemail.com: domain of surenb@google.com designates 209.85.208.53 as permitted sender) smtp.mailfrom=surenb@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796242122;
	b=7DcabPdGU/Kjx4OPeTOZK+rNjEGz2SOQkKWPYX4ynrIfAXx3KDtXGQuIWfQ2AKApbjwG01
	A3s3kZJZc4MYLt4/bjrEuG8w+/eUEOoAYlH2RbURyP4BC+yUzLVa0rvp+mtKPeI+U81L8Y
	LY8ILDCjrQNAcCZYwW9JEmBKqYuYcGo=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796242122;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BA8XcIV78p+x7ccg8y5V9fM2dg29E03a/D5K5ZOGem4=;
	b=OZ+eSAcIHhCr3J3q8WFkvq9yqjQfwUai4cHv+HVO0lQC6pixjjOc01MUO7C5LxcM3xaINJ
	IZcnNZSvLLjfxmMPo+PWgStM6EXsihJA+UWTAT99xcHAuavpDLdfKf9K1KhNegN44oX8Ke
	5wzpjuTT1vAUBJUHT9O/bFZEsECEDGo=
ARC-Authentication-Results: i=2;
	imf22.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=AyEOM7D5;
	spf=pass (imf22.hostedemail.com: domain of surenb@google.com designates 209.85.208.53 as permitted sender) smtp.mailfrom=surenb@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b869ea8224so2468a12.0
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 12:08:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796242120; cv=none;
        d=google.com; s=arc-20260327;
        b=nc8vMQ2738bc+zrefH4Ofpht0xXXEH63Ohz7hayeddhhyMfXMBiO1gQNUnuSbmrMZ8
         wzJeBGeFu51ajAg3zSLq+qEJBiEccCA3/JevyHRNWzt/92x5sk71JeLPP29qlwBRezid
         a7eX6MjskD76RplZYJhbg4aF286vP9oJkApY+xWqknZoE8xGBb7iHG9PALH0NUSPSns0
         4pQ82DiWjI98OYLpwVuEV0JNQANBks70kgOnFjgWAHyjjxR/usEx68ndsHAw5piHcKqE
         W/J+xGew5at2JerhiQipxf8/oCVEvzmMo0RYbrvTnvfgy0w3odZrmQ4O6lcXoCGx/0gE
         /npA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BA8XcIV78p+x7ccg8y5V9fM2dg29E03a/D5K5ZOGem4=;
        fh=Fse46IxkyuSCj2dzOUK+P+WF0qgXl9cIYSE3eyWP3mg=;
        b=mSViLL00sQPp7FDLKcSkhxRVxkVI5hgVg5xTvE5gpQ+St31s/fCly05/oG5EzgrPkN
         QwLZpWnYvj4Dg+jj+sIktuVFDAQgmtUmLhfbqBOHoINcatfiIwsPZ002fyoOUJBKVPt6
         T0JAfePI1SfL6qUTuxo03PvUHvQdeUJUTr987JmYPAjVUuDiBOI1IC/1pVWAE/wafPME
         ZcjXeJzxnGJyfjtsntXffQhTz8P9JpiMCboLEdbH00qXl23roAJvZddvzF1JYAVAOJ7k
         MuKKN+EAQA3OjAI4VhHOG2AFhY91eMTHQKAOkGb5lA0UQMhZvy4Hwoxkf2uY4R/FStMw
         eIrw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796242120; x=1796846920; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BA8XcIV78p+x7ccg8y5V9fM2dg29E03a/D5K5ZOGem4=;
        b=AyEOM7D5hIqQVklkPedFOwSu21Y+8BYUR28MEN5TfCIlHINKPUp0+D64YBPJ0pjzqH
         6s9SyuqDgVoREqmKl7fdqRm/MkxmOoQ61GtLYf5LUOce2Fk3/TdMwd4GJUcbhpud44Tr
         TlE4dooRwWDGd4Bl1U3xDaFo8kyptoGUgJb7wA17FOWu3chCXh5pl3TTomcrMs++Mue6
         qGLPa0Alk3yV7DSL1stuEX9Heuju/kX02ANaCnCLaSGyK/82PAS3E7htvj0gzq4gPIfR
         JEUIl+L7pbKuFaugH3uEyM69paFfNOgagWis/KeqDqIMlolMRidGwkXEawWZ8qiZGzLY
         OaCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796242120; x=1796846920;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BA8XcIV78p+x7ccg8y5V9fM2dg29E03a/D5K5ZOGem4=;
        b=0z8QLtslfWqq9aGR7ciNk0GqQ6xjj2QFDe6leR71HLD/TC8c3GSCPCSImAtr463mc1
         /srp5A111wbPQ9hVcg4e8yVAThblN7XfY/ZAkLTtwPUmsxfDUdn8WC+oN3Ec8Pg4TvBo
         4/bLDzGVOBbmhE/f6w3Y1FIMgfNZe7Ho/3dOc892eJPncoLyXaAKFsHaEDKAwlLHXp1T
         dNE6onn2iDAxxCMbC++o3o1ZBmpa4CD88Ei0MmT5k5xE4kRCWovSrt4tHjDiqfZMyT+L
         /qp2EUdDuIAAXOUk1BdEuQFxegu4gN48RKVMIwVoytw06AxUsJp+S70ssoHBXg+Rkv5k
         smAA==
X-Forwarded-Encrypted: i=1; AL+hErFSu5zWnNG772ssAZBz2Kz3u0yTCvmMX2wmm7AQBcXgMGqx/qhrrsEOzRMu+roQlW3XVaUV4vCKTg==@kvack.org
X-Gm-Message-State: APuU4Z9ZZbEnWyk8F5YKtQoc3035eDtgFGgfKzy/Fcm/oxqGFLHk8kPI
	m9MbYikARdy5ZMfY8RP2aARWulocv4XovULMv+vgAsaIF6BOdfsVj8MSrzhBTDllIoAQ4Ki5Fy9
	ayJXT3L5ZXEBkxQmTqGDEqHP7gDxNDHfdT/rGzESQ
X-Gm-Gg: AZFdTZdNByXrm3Cnoh6ZBdjqOoynZGg8keM6JrUNlvXFEORya65kGS7kvayZNIqjLEi
	+rkozasOCFWlApWktAK/rzgULJyOq8pwYBVQYANsFYi1ShGC47uxRu5LQMMVbMg5kPpl/C2Lp0Y
	NEv1v7mdAqpQto/O7ifEdDcCRWfTfqIO1BwnVqtH3e6j+8LFiAChxonaxef2slBPubdNSDFw/uC
	TJVqwo19NYiWqxOtQJE5ZqlNUamgLDMETqOyXNkiuvpHhM09N4QDcEpiUbOvIuxbjPkrwLFqism
	k3WGK2PemnI0KmBGThE1KIgzxHd7CoYSjSXz+xvlMuaFyA+1YhnWcc3wgy7NMRHbtOvZVz0OC9e
	IBl0I5mca0SYgNmL9+iig7r2bJKQOGZFJq24iqlM9gtQ6GwLSh1YvW5khUbH0zyxzUlgNEIDNyd
	ltE/cXcniIPeQg0lOOteRpirQxjx4=
X-Received: by 2002:aa7:c4d0:0:b0:6a6:7dff:61ab with SMTP id
 4fb4d7f45d1cf-6bc919790e3mr14700a12.15.1796242119747; Wed, 02 Dec 2026
 12:08:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202-fixes-uffd-sashiko-v1-0-a6f5a874334a@kernel.org> <20261202-fixes-uffd-sashiko-v1-1-a6f5a874334a@kernel.org>
In-Reply-To: <20261202-fixes-uffd-sashiko-v1-1-a6f5a874334a@kernel.org>
From: Suren Baghdasaryan <surenb@google.com>
Date: Wed, 2 Dec 2026 12:08:24 -0800
X-Gm-Features: Aa3M54pfFGe0RxYy1lFXPbjSEk3dE7FiCFFjnvW8Kuap0L9__PlBSC4VLqp8tsw
Message-ID: <CAJuCfpHOSTrFAmmpk=PmbmXMQMBmsu7ufHn5GNyy6CKTYfDL7g@mail.gmail.com>
Subject: Re: [PATCH 1/4] userfaultfd: write-lock the VMA before clearing its
 uffd state
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Peter Xu <peterx@redhat.com>, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
	Sashiko <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam08
X-Rspam-User:
X-Spam-Status: No, score=-23.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Stat-Signature: kaeu353kopnxs6eanhk94c1whab349dm
X-Rspamd-Queue-Id: CD90AC000C
X-HE-Tag: 1796242121-830018
X-HE-Meta: U2FsdGVkX18qxPrXaR/4E4oU1+aAJajEgFKsPHY7L/STWNfFZzjuSso7xgVHvK2LhAyhF85apAf6SGxPyPRWbrft37wfBYTMjaO7+De49g6agjroYHuA2XnIUvPhBuJhxCUC8HnDNP6wDjgFcrj5cWB3WQ6llJMh1y/UgWmQkyM9b85OlPSzhXmhezADYiVsQn3Qiv0928FZPCDg59gBWuoNQ/OIYaRjt2XQNMxPCxYOqe8NWHK9lzdYLHA1FNkQ5EWGY+qL3nuAIVuH6hANbBGm3HZyfRq9gk59x5Vtt6iSTNvKoq4oqEmya6Ajlycmtt64qdrVEVcMy8LmtzXB4OTeA5m3HHLbfuRWTr/3lSf8Q7gB3pzuGDgEk6XHuNp4vg0WX93ryH1CSlYwQcOL1IGGDnpjyMObwROxm8Y065VEaisqk75Femp4h19AS5yZl3ilVYAJ+/qW7qg88wDv33ml5EaeUNs4oLGzB3eDTgn9lLvN/neSSK6DS5PYEJ7aUIy4iAay5ylrht6FtbFj4aJ0LlJcAtqEXRYRgEKLHwYijQe0Dy4T56ZGYqQ1FMlxgGbkfwkfuIu4F5qacQ9v6PNL5k0BacBQ2unbBDFVJrWPUv3yBkVURGciarE4NmdWWIaAL+xLEPPCHkAROHc0YoDevuRaRUp38DDJg49cbQ0M+H238b0Iu1+fbrbtkAkwtOGKY8H3RymF29FWYjfYPw7PJ6JYDVkBGTZISU7pGRWnjgf8riVJx3VDCJC/oyfQvgbK7Jk8dcB1v7uDie3NpxjgtHArsYqSjho5X1uKNuHN8SSf2T16dDc2d2FHidhWM1R0Kd6XmFgS8GZwa1hEVVUiQSTh4x3qGpZ1aBDqdfaP9pizDcTDoHjnZjLRjJxQeBN5zxd74wXaYicSOTipTOXxJyWLCRlfDLtnlSXOuKBEdGEmRfgCB4cxh3xLjRfBn788MAghlTgHCz6baPc
 /pRk3YrL
 iWO1UU0LJLNwzeVDHJCYkVqP3uzSsHsi5iLLsT/BR6xiDHcEju4CW6SgQ0ZU2wY4ZE5cm8y7MZCchfOhBIBMh4aIx25pNBuezpRj4ALj1kES2H8AoB5YdkCPSdkftvOjPPBsvZg2i/2gFZdjWhigN+s2d6+2MYn5PBFyjItwNocFsIs2NmCD7TzTTo96IaTGf+MKHLq4PVtVMB4GFG+pN8Z1EF/7/12c9XEmLMoO46yzmVLz236LK092DInkYClBdLxBajAsONG4+WU5lmMrVdjdxodru2cOEyHPIjY6y3cwT3TubZb2SUrEiYnD36VXmySmf2wnQO5v7dHnUr3fX6+PjG5HkaAtm9HSFD4FrvS+gJ43zMPKkXdxMJReEIYq44BGuqOci2XC2xOJ2/0YTX03TxmpWZoZcnn5eaFeUKp5KQsdLmkKwpp3e9MaKBGEQ3jiim0Gj3Yqado5MOD/mn22zLRtZG5IN3ohohtsUT462mG+ioNkkWBQd7J1CJSgUbmpxXEs1HDvzi8kEJYlchifXu5JTLfjXNtpPubsRFzjsVf/uhTnbZewZ9w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 10:20=E2=80=AFAM Mike Rapoport (Microsoft)
<rppt@kernel.org> wrote:
>
> UFFDIO_COPY and other uffd operations run under the per-VMA lock. They
> check that the VMA is registered with a userfaultfd, but not that it is
> registered with the userfaultfd that issued the operation.
>
> When a userfaultfd is closed, userfaultfd_release_all() clears the uffd
> state of its VMAs without write-locking them. Another userfaultfd of the
> same mm can then install a write-protected PTE in a part of the VMA that
> userfaultfd_clear_ptes() has already walked. The PTE keeps its uffd bit
> after the VMA is unregistered, and a later write fault makes it writable
> with the uffd bit still set.
>
>   close(uffd1)                        UFFDIO_COPY(uffd2, MODE_WP)
>
>   userfaultfd_release_all()
>     mmap_write_lock()
>     userfaultfd_clear_vma()
>       userfaultfd_clear_ptes()
>         change_protection()
>           // walks past addr
>                                       lock_vma_under_rcu()
>                                       validate_dst_vma()
>                                       // installs PTE with the uffd bit
>                                       // at addr
>                                       vma_end_read()
>       userfaultfd_reset_ctx()
>         vma_start_write()
>     mmap_write_unlock()
>
>   write fault at addr
>     do_wp_page()
>       // the PTE becomes writable with the uffd bit set
>
> UFFDIO_UNREGISTER is not affected since
> commit 35f7ecd55ce7 ("mm/userfaultfd: write-lock the VMA before waking
> waiters when unregistering").
>
> Write-lock the VMA in userfaultfd_clear_ptes() before walking it.
>
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/bug/linux-5cddfd13-146a-47fc-97f8-feca4b2339b=
4
> Fixes: c88033efe9a3 ("mm/userfaultfd: reset ptes when close() for wr-prot=
ected ones")
> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

Reviewed-by: Suren Baghdasaryan <surenb@google.com>

> ---
>  mm/userfaultfd.c | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/mm/userfaultfd.c b/mm/userfaultfd.c
> index 65f7399e79b65..772adff8883d3 100644
> --- a/mm/userfaultfd.c
> +++ b/mm/userfaultfd.c
> @@ -2216,6 +2216,9 @@ static void userfaultfd_clear_ptes(struct vm_area_s=
truct *vma,
>         if (!userfaultfd_protected(vma))
>                 return;
>
> +       /* keep uffd operations under the per-VMA lock away from the walk=
 */
> +       vma_start_write(vma);
> +
>         if (userfaultfd_wp(vma))
>                 mm_cp_flags |=3D MM_CP_UFFD_WP_RESOLVE;
>         if (userfaultfd_rwp(vma))
>
> --
> 2.53.0
>

