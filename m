Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 89A97606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 14:04:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kE5Vzx6b
Received: by kanga.kvack.org (Postfix)
	id D2CED6B05B5; Tue, 15 Dec 2026 09:04:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D05B26B05B6; Tue, 15 Dec 2026 09:04:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C428C6B05B7; Tue, 15 Dec 2026 09:04:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 90A546B05B5
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 09:04:03 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 2F261A7E52
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:04:03 +0000 (UTC)
X-FDA: 85546386366.14.C6079B6
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf14.hostedemail.com (Postfix) with ESMTP id 8C1E210001A
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:04:01 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kE5Vzx6b;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797343441;
	b=lhNzitaATNbGcHwGoEUY8LQ5XhqNlKUixL3sZQaCOpNim2pS9OfYVHBUWDLpZtASDurk/j
	C/QXUOKjwBgspayFOmizt9Nqp1ghLo9DK3MR9oQkG7+VgdzoyMiq/Bi9KaHku/NO3UPk/v
	vDpP0XpxEIcVLy9HmBvaw94SWezZN8E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797343441;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GcWxUBaPpbkvoZ66hX5U9tHouhkqrSQV82m0E8MTQT0=;
	b=pB5nK62DzG4Hf7OOMQ1/Sk1HGoMSUTT4+pg/yVy1IUC/SC42U6WCVSmSAsCLu0TF7drawW
	Ezr2BrDC5qYmb+sSQP4RhJj8SrYYcPPETP9xKTsspSJrWC6dHdlbMJpMtW0/Q4psrTb+54
	65SpbvwXD1nX2R3GXK7WRc/rlcjAnGo=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kE5Vzx6b;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1C44A61DA6;
	Tue, 15 Dec 2026 14:04:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A01E1F00936;
	Tue, 15 Dec 2026 14:03:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797343440;
	bh=GcWxUBaPpbkvoZ66hX5U9tHouhkqrSQV82m0E8MTQT0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kE5Vzx6bOhJVmqqHQTh541DR4VRNCsYdFTK334EA0+2hC06fZfn760qR3Cz2ve9la
	 ONYov/GKq1u3yCxrNOOzIXUqYaXNLfq3A5VzOLm+CjtNumav25uZBi3Yv/ckhfj54W
	 K/qh7Mw9bcedYHwHpfP5ySE7SOA99tJa+xY81SZPlCysFgEsKkKfEB5mjMU7iOMFWj
	 E2s3fHlslfR8CP2/SrKEu/D77Bk8AdjKms0ombLIvJ09TJTPOuGgYkCDFZtcKlbaJ5
	 ay1Kb/3Y7g1pzM9oRozuJxdj9VrouPw5U6hJqWPN8regUZ+LyhodQIItoLs3MiPtR/
	 lDdF7Qy2hlpQw==
Message-ID: <sashiko-outbox-270753@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 05/11] hibernation: clear zeroed free pages before
 saving the image
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "David Hildenbrand" <david@kernel.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Brendan Jackman" <jackmanb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Suren Baghdasaryan" <surenb@google.com>, "Jason
 Wang" <jasowang@redhat.com>, "Andrea Arcangeli" <aarcange@redhat.com>, "Dev
 Jain" <dev.jain@arm.com>, "Geert Uytterhoeven" <geert@linux-m68k.org>, "Greg
 Ungerer" <gerg@linux-m68k.org>, "Gregory Price" <gourry@gourry.net>,
 =?utf-8?b?SHVhbmcsIFlpbmc=?= <ying.huang@linux.alibaba.com>, "Lance Yang" <lance.yang@linux.dev>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Magnus Lindholm" <linmag7@gmail.com>, "Matthew
 Wilcox" <willy@infradead.org>, "Miaohe Lin" <linmiaohe@huawei.com>, "Zi Yan" <ziy@nvidia.com>, linux-mm@kvack.org, virtualization@lists.linux.dev, "Rafael
 J. Wysocki" <rafael@kernel.org>, "Len Brown" <lenb@kernel.org>, "Pavel
 Machek" <pavel@kernel.org>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <ab55971b5287e9714ae928b53f488f65882919f7.1797256779.git.mst@redhat.com>
References: <3865fc6f563e6cab30e216b472be00003630fe9a.1797256779.git.mst@redhat.com>
 <ab55971b5287e9714ae928b53f488f65882919f7.1797256779.git.mst@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 14:03:56 +0000
X-Stat-Signature: w3f8x5hgixaetz1eoo11rf8myqcfka1d
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 8C1E210001A
X-Rspamd-Server: rspam07
X-HE-Tag: 1797343441-988516
X-HE-Meta: U2FsdGVkX1/d4tHyuHZ844xg6+8KIgYhI/RfVuelchtz5p81uSBCp8EojP3P+6IE7O9uzdUfgMY3TBWvqQ2I/XmCL6dtGPsU86AaIH1HzkZM5BdToMIzlFCgrEGBAbyiT9nQKBHkWhhv2CrVwGXoxEU/9ROebfxYxX1YfABdUgfPYie8d/RfuuRoFaWUFt8aNgOos7B7/XfcetNI4yRtBsO5njqPI6wy5ohzM5s4otzEL4eQ6IIdN0xB+y0QfEsGxku/Zc0RpTcIzo+20XNbtl44F2K/kBeN6zvf69lYZAwKRtJ4x3aKypUia9baUaA8dHYrDDpZdSHD0g8qv91kqr/MXe7O1OoYnfAo7AmRGRdiS1joDKAZSWpZYinOPaluZI96lzRJ2uWbth0FXlie2zNY/JT2Bsywl6b2vzsclkbLrdYlm6LNXmCP850qdaVPmiJCK0uwTkJvhvHELZE0RALvlPgXCkXR6y3qAPYC7Kr8BF+M7jtgZHy/BXlD3VVzRd2BKiMN9PRF5jGfmWTDOOWKEyaoBJSj1mJigvvtPVWgB3+PPbj/aQ4vaZ73OMFj+o8ghWF47CAHwpbgpmxRsBcT7s8Ezria+Ajq1UWA5JG8EVXGKxfpNGjh8gm2CZO4+VmP0iucWXG2u0eB+UQvMcWERIu5ryyeTPmGQ1w1EOPqwj2+tZbG9O7c03WwdPKmDL2Uq60W9BooxXP/gEabNlEkzLNbQodGMBzwFbBjUqxmbUF6JP8hwj1MBLhc9Ee7me/DOlEk72Slb1QHlgC0nwytBNvPwC8AMJkP7b13zrkvKXTguJ0FHYji5FpF/mpVMxNCeQXzwElr8il5HhWRhDeMrNsXh4j+5Gqp5UtVYPYtlpQO/UBuFyXU2UryL62eDLLaNN6lgSU7Al9R0pUj4SaFw/adgqz+WubRuDfE99xyH2CnlFeI+MguOX1+GUfL6xJJbNTSXI4NBdTicBY
 yD/hhEbF
 F6FnkD3EJ5cPXiVqm+bpEyrAd9Ml2MmyiKr/IUWFeZ9DgwjwRoDA8PvP45HgmMlnMBBmPtJqYyen7mdld7ohoMKFkb7S+9ITbuzasFrsYVDT9U/Kjto3uqADsyqfFRvkXEF9sfVB0KFF9+cB1ygZ2LOTtIeCs5kRGiUt1XZWkuK1me5liTKkZuntvr4by+x1Ja1to7NcOa3UirGAAz4DePcffMrsZcFU9BE/SU1jo482FqwJxaH9rEh4US686ANuYDVI4jIxuV4uN3vGrOkRx5NATlu5yNJWj1xh+IP+RDVl9E8qtb0DAf6W4KteHhmS1CrfQS/4A28SEsarE9+e5WPYdVjm0e7jiJmQUbVqr3FU+MuT0i0JVoM2KyWSHMDfU9YOb5+f3ud5nHFsu0dg1yGJmqJas2ndTP8wjsrzaOgdvMWNuikOND+w8A/wFQMr+IYoJHAtHXQ2u87teut2eCJnQudfCoH4MHVxxM9a4OOsSEBL/P4nl6e2u2l0iRXhDPWME6hF6m0ug2DOa3n/+HBp8sI/idE8HVIGnWKfNH1auXan4U4Kz3b9/xihw8bjYn+Yb04Kc8JbzoqOE8RplsiPetKfClia+H9xcZjxLik1G3zip6UXo69ligcLCoFz0hBiQAZyXAHqJvm5T9dAC+zF1jNRpIcqaMwgF8CazZSFb+6BmyH0HJyepOiJQRZ6MmKSFc4M6A3qHR7S+smyUU7QNtAQoW2vDblg4ObV75qnmMt03BqKoi2gJ4HvGAnkuDX4OHJEFWTVoRdpUz4LKy9bTw/2rNf0ZEOEy53oyE7Sj8jg4rUZ5IiUPdQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] hibernation: undefined ClearPageReported() in mark_free_pages()
  breaks build
--

commit 65a6d424d04e7e6d0d703991f749e2a42e33fde3
Author: Michael S. Tsirkin <mst@redhat.com>

hibernation: clear zeroed free pages before saving the image

This commit clears PG_zeroed on free buddy pages in mark_free_pages() before
saving the hibernation image.

> diff --git a/kernel/power/snapshot.c b/kernel/power/snapshot.c
> index 2b32d882da5c4..15e308cd3e9af 100644
> --- a/kernel/power/snapshot.c
> +++ b/kernel/power/snapshot.c
> @@ -1278,6 +1278,7 @@ static void mark_free_pages(struct zone *zone)
>  			 * Free page contents are not preserved across hibernation.
>  			 */
>  			ClearPageReported(page);
> +			ClearPageZeroed(page);

[Severity: High]
Does ClearPageReported(page) break the build when CONFIG_HIBERNATION is
enabled?

In include/linux/page-flags.h, PG_reported is declared with
__PAGEFLAG(Reported, reported, PF_NO_COMPOUND), which defines
__ClearPageReported() but not ClearPageReported().

The call was introduced earlier in this series by commit "hibernation: clear
PG_reported before saving image".  Since mark_free_pages() already holds
zone->lock, should it use __ClearPageReported(page) (and optionally
__ClearPageZeroed(page)) instead?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796055726.gi=
t.mst@redhat.com?part=3D5

