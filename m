Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DEE64606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 17:34:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OyQPdcvU
Received: by kanga.kvack.org (Postfix)
	id D57716B00EF; Wed, 23 Dec 2026 12:34:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D08766B05B0; Wed, 23 Dec 2026 12:34:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BD0266B05B2; Wed, 23 Dec 2026 12:34:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 450B96B00EF
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 12:34:29 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id B764D802A1
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 17:34:27 +0000 (UTC)
X-FDA: 85575946974.15.4A15AAD
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id BE035140015
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 17:34:25 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OyQPdcvU;
	spf=pass (imf23.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798047265;
	b=DFj5DzxP4smikVL5zeX0Z+gEKmHMSmqETnfKhMKpoTtRia7ogo+5B3dfEm8ZV9TDCaiuMv
	5SRnDUHdzPPZp5TAebUkHOpITZxlHKJO2pMAUcjPrOJbIq8far5tey4T33uIPTGT6UpdK7
	QFZHkCt83vJFOFoinRp1WNljhXyaw+c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798047265;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ja2JXIY/ZSmBWwzf2SUBf3PFlq5Uovz6slwpxJfJXmY=;
	b=3ffsqpVqS+8dB61vHN1yvuKxvZSMpF1oO2E7wgKVh2ZEMTVbCJPHza4nQea6TXa5K2kD8X
	TJnWLD5YNimRmPMEBDQKKtke1n08fA4rTbhQQdCObQSiPW3+04lNmh2HJcW9K6v+Ol/o57
	1wVzCW9fmciKVjuvaXgGI2p011r+eNY=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OyQPdcvU;
	spf=pass (imf23.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EB9AB44FA8
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 17:34:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3C891F000D9
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 17:34:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798047264;
	bh=Ja2JXIY/ZSmBWwzf2SUBf3PFlq5Uovz6slwpxJfJXmY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=OyQPdcvUWj3sM4jP8/mfPLWw3o90BNMxh5NkMpNBFrHnFqXM0xJlRnD8Cy2zSS6Xm
	 nBmoySUGoFnVYSgjXRoP1+7b/RRe82ZmT4ZaG4ssPLhsve+DQt3345ryFGmudRsJ+M
	 KGXQ0SGyBgaqYviv1FgzJj3uhpfw/AuVcZ1JytXzDAV3sku0HGCSX9Qs3r1nlcQP1S
	 zsKLj9aMKLQFSaRJiiM4HYvKhfCmVE21dgyXkAG8UvZL+TmApmjcR6jDXuVo5W5BT6
	 JQvMHQBuHfaPIi+rqhUg+wg+iyO3Ht16jqCIc0VJUi8YooR+qC+/WxVl80LFSXG9pQ
	 +z9goSKqJYk6w==
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c567aacc198so331828766b.3
        for <linux-mm@kvack.org>; Wed, 23 Dec 2026 09:34:24 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFtt8TGfWWo01rx10LmkzW5cUsZfuaVB4F3T4+AuxfEMDir+1x3lAAVZDX2rjIO8BcO+NhZJKh4Gg==@kvack.org
X-Gm-Message-State: AB4q+uFI/bgHcQpvHc3Fc1Kg07zUz/4Kj2z7FSV+rxJdY18Dt1zND3zP
	zJPO2W8eRz4ogFszuDrI0nrw8dDR79L3anImCHLnYz8qgoBd2nVsWUhr63MkWjfbT6sHMB+OJVy
	f4sZRJeBYzXzlF9zAfV9ita4qBND8exo=
X-Received: by 2002:a17:907:94cd:b0:c59:9aac:59e9 with SMTP id
 a640c23a62f3a-c59ea5d8262mr487284666b.2.1798047263582; Wed, 23 Dec 2026
 09:34:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261223-zswap-max-recheck-v1-0-4303ee403756@samsung.com> <20261223-zswap-max-recheck-v1-1-4303ee403756@samsung.com>
In-Reply-To: <20261223-zswap-max-recheck-v1-1-4303ee403756@samsung.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Wed, 23 Dec 2026 09:34:11 -0800
X-Gmail-Original-Message-ID: <CAO9r8zNX9XKBkMfLoL3o-wnCt_F1hdcEutauzyLXsNg88JV-kA@mail.gmail.com>
X-Gm-Features: Aa3M54qjXWt7No4z_zW3CEC4gs2kZ8Ew17mbrl3gYjwubW1__-T8sWmnfUHZsO0
Message-ID: <CAO9r8zNX9XKBkMfLoL3o-wnCt_F1hdcEutauzyLXsNg88JV-kA@mail.gmail.com>
Subject: Re: [PATCH 1/2] mm: zswap: check memory.zswap.max again after writeback
To: daejun7.park@samsung.com
Cc: Johannes Weiner <hannes@cmpxchg.org>, Nhat Pham <nphamcs@gmail.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Tejun Heo <tj@kernel.org>, 
	=?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
	Shuah Khan <shuah@kernel.org>, linux-mm@kvack.org, cgroups@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Shakeel Butt <shakeel.butt@linux.dev>, Joanne Koong <joannelkoong@gmail.com>, 
	=?UTF-8?Q?Tom=C3=A1s_Senart?= <ts@perfloop.ai>, 
	Hao Jia <jiahao.kernel@gmail.com>, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, pdaejun@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Queue-Id: BE035140015
X-Rspamd-Server: rspam03
X-Stat-Signature: 8d8p3orbyjrupmgkna41aw94kbn7f46x
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798047265-169470
X-HE-Meta: U2FsdGVkX19g7A93eR/AXGg+fqUmV/UhGlS4M/eikvoOEY/oHzQN2dpvNcXEJqzt4QNAU9PFOM0mjNwWYeLUZzVlzhP/XDMb8BPDQcPmFJXR8+P4qcMdtst1Sjbs4odtMLmr8bHVaQKRGD/P/Z/rDdnUEpXtQQlIOt/khTnJeJW/ay5ZcGoWbO8TnS4YbHkUEGFmA3wRL3q9JpXWVjT5/UYkdeQPRfBrX+SX7vyEGAXUSMdvwhoQ5fIC5agJXL7H6ORwXu0FYjEYtaqGFagMlMc6wa8i1ZYQqFja3l/wfaqIjwYBTeW5RhXiJ2Tx34zREcEgiaZuWNVIz7EXSvKFeWXqKf3kIbSjslxX3Ik9iuMZjFNwzEyAzQ4+5ptRsZaQTQyBjk7rW/dh2cmZBB8dDpLtEJBRwRoRIkb5sTTGJCfFyLRwimW09YjAQlwajX7gsNZen6kEdW/+H66GO49xu7mgXe11ezRpYwchj57NzpwuL4fJ3UMKc12kOt1yZf8ZYDCQr76Gza7W1T7+Pp+RiSkB6CajTbc+uRMgCvfxvsgte0Aa/k10zDmU4uqnUdutR3JsBQD2s3yq+/HMFpa/ljUuiHBXkXz/BiR5Md6TzUWvcTT/6Jbp9kE4djY60WvCq19DA08fnSiGshCw1HfMtNH2JCMiC5DD5wLxSLl71LltyDjDJ3JmmNp2fajev4JriDB4HlGVh2TICS71KXbDUXeXFhUGR6er3+iXGbHpMIzhmztfaHkMPCOfWi/f5Oiw0qS2L4JefzeqaHrNc0Njg/led6L9HC/gPZWHbqMNWiMnvSisBQcRNCGXs5MAqsF0nLucr23q7QWbphRRviuJE+nf0SisV83pl1bnZzxBf1qVxSJU0+M9h232e8VUWQLGhFWZsdF0/C/PfVTKBgxqFiz+NzImaSHMykaFHBsBXJmoeOivLq8ii77GMesmZf0M2zjkdKUx+cvr6t/wxnz
 8SM2Arng
 4c+jY1LdF7IVx2z3NmjNwwmISBpAVI5nkaoayiiCqg6vt00SSwfHiTEM/ir37jYgUJnX/7zG/i6z/7wAca6DGYwThWji75vZZInYrkqDjENb+esv6Hrier4TPixX5/RMM5MsPOqaNJaohopFr7BdFLKkk9tfDyOzuJQC35FGmeM89Y6er7UAcmuT3XyDeNNppml8v2/f2euQ7V/aruZPPw2J9SOQUiDbC4OC7NY+XyXn3CAJpg4/HHKX4OjbDC8e3Eq3y1HU8V8kGdeSXWYa5ZwiiwTp/Id6L2Z5O2OxyqR8b0E2j2HDK5hzICkdd6i50j2CWH8WK1CGWQAENjhdEUJmV20SmgsNHV4J16zlckJgq7cXV791bKybsX/6eCY3hHdWWhHdWCf0o0uL7Z99Yt5vdAEXU9q/kZQXmIgBFr8z9j7FcrURdSBi2eIob137/vK4wfetHOcUrb0xQY+x9Hd3YwlyhNuCifi3YidNhk9hRHP2v3Dxah/CAeG61mzYv0zCTD6qFBdrN44RJiLPub11zWrxUsAgfkpPs6sm42vA+wn4HIAiAgixVqJD1BzFnj6NkXEhnZTSyDcvoiPH6YTqzLwv8QwWDYsc/ccMFSFg7qAyLZqDbtyQfgyrwV/rpsC15zmN7RW/ui5RwWQD6ouMs6w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 6:36=E2=80=AFAM Daejun Park via B4 Relay
<devnull+daejun7.park.samsung.com@kernel.org> wrote:
>
> From: Daejun Park <daejun7.park@samsung.com>
>
> memory.zswap.max is documented as a hard limit. But when a cgroup is at
> the limit, zswap_store() stores the folio if shrink_memcg() wrote back
> at least one entry. With single pages the number of entries then does
> not grow. A large folio adds one entry per page, so usage can keep
> growing: with a limit of 16M, reclaiming 2G of 2M folios took it to
> 260M.
>
> Check the limit again after the writeback. Do it for all sizes, because
> single pages can exceed the limit too, when they compress worse than the
> entries they replace. That case is older than large folio support.
>
> More folios now skip zswap at the limit: 96% of those 2M folios instead
> of 75%, and single pages while a 2M folio keeps usage above the limit.
>
> Fixes: b7c0ccdfbafd ("mm: zswap: support large folios in zswap_store()")
> Suggested-by: Yosry Ahmed <yosry@kernel.org>
> Signed-off-by: Daejun Park <daejun7.park@samsung.com>
> ---
> Limit 16M, one node, lzo, zswap shrinker off. In all rows but the third,
> half of each page is random and 2G are reclaimed.
>
>                                                     base   patched
>   2M folios, peak usage                             260M     17.1M
>   128K folios, peak usage                           186M     16.1M
>   4K pages, later ones compress worse, peak          34M     16.0M
>   2M folios stored in zswap                          25%        4%
>   256K folios stored in zswap                        46%       26%
>   4K pages stored, 32 next to each 2M folio          66%       34%
>   4K pages stored, 8 next to each 2M folio           40%        8%
>
> In the thread about a zero limit, Nhat expected the excess to be bounded
> and self-correcting, because the number of entries does not grow. That
> does not hold for large folios. It does for 4K pages: in the third row
> the base is back at the limit within the next 64M of swapout. There this
> patch is stricter than what Nhat described. Checking only large folios
> again would leave that peak as it is and give 66% and 52% in the last
> two rows. I can send that instead.
>
> Yosry named this second check as the simple way in that thread, but was
> not sure it is worth fixing there.
> https://lore.kernel.org/CAO9r8zOeR-t6PC2DutwuciVn5S4DYppEEo4Vquqt8gR4SaJ=
=3Dxg@mail.gmail.com
>
> At the limit, the second check flushes the stats again for 3 to 7% of
> the 4K stores and for about half of the 128K, 256K and 2M stores. With
> one reclaimer, swapping out 1.5G of 4K pages took no longer (5 runs per
> kernel). I have not measured many CPUs. For the flush that is already
> there, Joanne saw 0.6 ms of CPU time per store with 20 processes on 80
> CPUs.
>
> Scanning one entry per page of the folio instead of 32 would keep half
> of the 2M folios in zswap. But with a limit of 64M, swapping out 1.5G of
> them then takes 504 ms instead of 121 ms. That can be a separate patch.
>
> Not changed: each concurrent store can still exceed the limit by one
> folio. And after lowering the limit from 256M to 64M, usage was still
> 256M when another 484M of 2M folios had been swapped out.
>
> No Cc: stable. Before commit 6f34b4126b8b ("mm/zswap: support batch
> writeback in shrink_memcg()") in v7.3, one call wrote back a single
> entry per node, so this check would reject most large folios at the
> limit there.
> ---
>  mm/zswap.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/mm/zswap.c b/mm/zswap.c
> index cbaf928f869a..033f72840879 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c
> @@ -1636,7 +1636,7 @@ bool zswap_store(struct folio *folio)
>         objcg =3D get_obj_cgroup_from_folio(folio);
>         if (objcg && !obj_cgroup_may_zswap(objcg)) {
>                 memcg =3D get_mem_cgroup_from_objcg(objcg);
> -               if (shrink_memcg(memcg)) {
> +               if (shrink_memcg(memcg) || !obj_cgroup_may_zswap(objcg)) =
{

What if shrink_memcg() just returned the number of freed entries? We
can compare that to the number of pages in the folio to that, and only
proceed if shrink_memcg() >=3D nr_pages. This should be much cheaper
than checking the limit again. WDYT?

It is possible that the written back pages were more compressible than
the incoming folio, but that was also the case with order-0 folios
before. We can revisit if large folios exacerbate that problem. We can
also try to shrink more than what shrink_memcg() does by default, but
that would add synchronous work to this path which I am also skeptical
about. So let's just do the simple thing for now.

>                         mem_cgroup_put(memcg);
>                         goto put_objcg;
>                 }
>
> --
> 2.43.0
>
>

