Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A5DEC606A323
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:45:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gc5X5HGM
Received: by kanga.kvack.org (Postfix)
	id B81096B05CB; Wed,  2 Dec 2026 04:45:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B57856B0650; Wed,  2 Dec 2026 04:45:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A94E86B064F; Wed,  2 Dec 2026 04:45:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4FE916B05C8
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:45:54 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id D20561C290B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:45:53 +0000 (UTC)
X-FDA: 85498561386.05.CE2ED33
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id E8527C0014
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:45:51 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gc5X5HGM;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796204752;
	b=KwGAOh3Zi9msfHoVPeXV7ulARJr5Y0Tms/oNaNAJR0NKT4MJTFvdgW5gEtuyxAH2IIHc72
	LAWkZuf/tw+EspwU3kHcC7kybTv6I5eMbjGmS6EZF1IqlFxzOUS7EDO2uPRVifEp55TlGu
	mOkj2sgBFS9cgX6LwTOyEfVZalhw+sE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796204752;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8/uFexDqFyy6jZmFtl+iLLFgVaXQmfgpVj0Zml6b7OI=;
	b=B0puR2K53ypeCX0JT46/lsWB32q7TFKaM//5T54Qrym8XBTSeaYqcPEIpcg62Ro6r7x6su
	G80j6li8+21Vz3QEyXSjyW0Tgx0IEFFhjH+Wm8pofvhlc5N7/ZCBhQT3HHUbnbFQbQeqbK
	m2ZbhWaSeFbRrxOE1xlKPo3HXcF5euw=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gc5X5HGM;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1B7FF44D6D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:45:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 003FF1F00893
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:45:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796204751;
	bh=8/uFexDqFyy6jZmFtl+iLLFgVaXQmfgpVj0Zml6b7OI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=gc5X5HGMTooOjVfPDkLN8TrsY4i/nhdhit2fsNJr+lEx3nomNSjkON75KtO1lECkQ
	 Vxdrurhw+13t/uR7BuSnaiuQ3o6z1w4EWTB0/55Tht+BchPkrRtYAvVU/zW5rDrV22
	 jI3WHd5yrpXm93vfKnF6ZsElE84CqYt3SEo4K/DEJmhMw3XIfTwPfOduJf/WLCy/k7
	 QtNRXGfB95cat4p/2igRKtbVxB9Yt+gCR2k8DoJ6nggUsZ6bQHR5fc30544dAudsPW
	 VBzxHXGZ+SMUlY7ifKQWOmHQ+caEFu1JJ6rsYnlpsUxAbTaC9fOWg+Fz6GKCQooCTN
	 u4Pf56+eoJB/Q==
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55d30c054dfso122980681cf.0
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 01:45:50 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGWh1f1479kOYxjcVpdH86oZHS61W+jbsLDZX0iRlU5nzm/SEzAx3O57ekPnUrR2OQ2TlZZ1xmtBA==@kvack.org
X-Gm-Message-State: APuU4Z9DTx1Q0Onep2hSROVnzpYGumf4errXvcjD/+zHPbVbbE7chrUG
	zuX8IMkL4V4DaYMDGR4YW6FLMVo7PFUGtfxtOc6yvz/gSw51Kju6poZxZSnrYQIZrQFZVTBZqXy
	vA4TtB+DEVOnzyTLioxqZThjW27TqvGI=
X-Received: by 2002:a05:620a:46a8:b0:949:6476:91da with SMTP id
 af79cd13be357-949ba99481amr7406336185a.31.1796204750388; Wed, 02 Dec 2026
 01:45:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261107134953.748622-1-jiangwenxiaomi@gmail.com>
 <20261107134953.748622-10-jiangwenxiaomi@gmail.com> <949c3260-6740-4dfd-9ab7-b50c3f471497@kernel.org>
 <CAHKocdEU6x7UKuQ7aSLLyFWAc=M65uDGYextPuRHwKYfk+VbyQ@mail.gmail.com> <cc385674-f679-44ff-9ade-de6f4d8094b5@kernel.org>
In-Reply-To: <cc385674-f679-44ff-9ade-de6f4d8094b5@kernel.org>
From: Barry Song <baohua@kernel.org>
Date: Wed, 2 Dec 2026 17:45:38 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4wuVMASQ=Ns2tsCj4O_Nq487+-MqV7b6AgEyxmxsUM9RA@mail.gmail.com>
X-Gm-Features: Aa3M54pMkx5kpWHVjteZdGggumNKDeNAA3gOZAGZD89G_XaFvvxx6Gab1aSkpvE
Message-ID: <CAGsJ_4wuVMASQ=Ns2tsCj4O_Nq487+-MqV7b6AgEyxmxsUM9RA@mail.gmail.com>
Subject: Re: [PATCH v12 09/10] mm/vmalloc: map contiguous pages in batches for
 vmap() if possible
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Wen Jiang <jiangwenxiaomi@gmail.com>, akpm@linux-foundation.org, 
	catalin.marinas@arm.com, will@kernel.org, urezki@gmail.com, 
	linux-mm@kvack.org, dev.jain@arm.com, ryan.roberts@arm.com, 
	anshuman.khandual@arm.com, rppt@kernel.org, leo.yan@arm.com, 
	xueyuan.chen21@gmail.com, chleroy@kernel.org, maddy@linux.ibm.com, 
	mpe@ellerman.id.au, npiggin@gmail.com, ajd@linux.ibm.com, 
	jiangwen6@xiaomi.com, linux-arm-kernel@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: E8527C0014
X-Stat-Signature: cffhibmikq1ymsq1zyausc47hyi99uqp
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796204751-799772
X-HE-Meta: U2FsdGVkX19uqrmWagnKfIbdl+8zk9CzCmS6GmqJGhSlgNv6XQbxysrwRZHztFdIXdQBecPk0zSm9B+CdYYyA04K1Nd+HKhjoKf37M9L3Ln8RESlv3Eif7OFgem2Xho7b1f2XhVzJPfKewUANHhDCEwm1i8i62iMuUKXF8UQS+Rq7/IdBlnhLffTDZc9aoasnXpGIw5vGr3+EQuvYdi80BatYjRORMaC7A2AyfezPD/216s1LbqFAXVgS4LyHOxsqdoquqOu/K4BTuTB0RDI+F2nrEuw7SNZpVpQlJIFMEGEo0DI2diZxyMdy+QPcbPkmdrQnlcSZetx++dWO0fWUMJ8FFbLnkjmFphmRmwSHOhmaVO/ovDHMmuwqBkwaJNg3qHF4ji8jpWzuUXw3rwpZ8x/K/UoKFttFR53ZT9gm11CFs8nT6Kstv7JyfdpR1nPNcRup+KDuic2IrysiZG3cqajnUygpyj9Uj/Fxbu8Q4B//CRZ2AAP7sRBcr2sdG5XEtcFh+GxGq3CSIXFxpTwd7jrqduCYbnUAc0iG6ZhrSLkpmOE8G/uBs0P98tK80VriSPfqbyd7ZXPf5/XKIIvFuM7EfNga6kkuAfABdKABmhzb2s2laSXAuYdupfAfMgqdieXWeSCKer1ghgm8l2FiEkhgJPwG2N9Jgm/Duxn7lYtWv2cIXBdxrijo2HIIQsrBk/i1qm1GOjIZaeU1iNcK9QwPC6UV1tJh6FQOZ9sLHMxybpQdhF/vZM2ud/Ve1BsZgh+U6GKtRkqo8QnGuT9kR81lIoWxUlevbk9oFqYbF+CWqKQ7oQxpZ73z92HaB8X86Fm3L0clV3YSlksXG1p/4Zzac9wiElZlOUCjbHW7j9gmCyzXsjMBu1936yBAFbonMT8/J/pDh1xNj3lz1Yl3wtEaJGRsqUJ+CgNwe9JvmoiBiCL9CzuBz+mitPXpzABAGdy58xdvT9LnCuA8ZM
 1vUWVJi8
 50dAcBPhEXSbIV5z/2FvU6A6LdL46ha14jWtZqJwuNkv9IAYiqrlBVRt/oHr5OExs935g7CPQLNFvBpt0Q0V7DRhKudAXBMXXzRzbJrQdVCL9pR+pZV+bm1IPcAnS++f09VdYvUfYowqVlVyObbAdjJLoeBg4ZhFcsxhkQRyz4S8rALJtfNjw7q1vDI2/5/ozSKEUJoMe/ZkjiHG9a/QQeK1kj/lUUV6rKYSEs15IpCApDl+3K8aoIde5PG1e+byml+m3vWv3+GGpAkIDhSLQCgKAxlesNWQdEIs4X5sqT3jE18k0JrgjSTOxbYcaIZDWvz3ybHkB2DxpD2NPWOvqbib0dwQGuhquxjpLQErFM+zSwZz0qLqEcJik+5yZuyNrCcPVdDqQ64CBr1qmkvl5CFCHQzJCEqsYAUFCqbYaL+/8OdsoNnNF+L+NN+sdeJONrlJ+hJcmbllIGy3qW8Sf2c4H/iVWI3LBPrSjfLkutJPItY3JUuhhNxYZmIDyn3AZAQNaNWBzs4if1MeUbrdP334g7pdcJQEU9bW0Ss2wMm89Y5PGL5ub/4GxUgTb4LLG3xaLQCkGX7SFONhkO4bvIabjcoICwPxgVlHf/Koo7TbRGcM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026 at 5:36=E2=80=AFPM David Hildenbrand (Arm) <david@kerne=
l.org> wrote:
[...]

> >
> > Hi David,
> >
> > Thanks, the analysis is right. This patch sets VM_UNINITIALIZED on the
> > area until the mapping is complete, so show_busy_info() skips it the
> > same way vread_iter() does, and clear_vm_uninitialized_flag() orders
> > the stores to area->pages and area->nr_pages before the flag is
> > cleared. So this race is covered as well.
>
> Is this patch already upstream or could we still add Fixes and decide on =
stable?

It's still in mm-new/mm-unstable, so I think it's perfectly fine to
add a Fixes tag?

