Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B2B67606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 03:23:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ET169WzR
Received: by kanga.kvack.org (Postfix)
	id 4C3E16B05B9; Tue, 22 Dec 2026 22:22:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 44DCD6B05BA; Tue, 22 Dec 2026 22:22:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 365986B05BB; Tue, 22 Dec 2026 22:22:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BAB046B05B9
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 22:22:02 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 2137A140557
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:22:02 +0000 (UTC)
X-FDA: 85573798884.23.7EA949C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id 35AF9140008
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:22:00 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ET169WzR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797996120;
	b=Zqc3YlW14MmJdQY22I2jFOe6BvJpMKB+j0dhrwzvQZXYTjCIC4WOLhEvfFQljIZyXWSOxV
	OOHLnZFqXWslfuB+P+CkHXJgwTSDC5tR/liMD/vdl2n9g1I5jKRwdw+Vg7ZSrPjAeKnf2U
	1V6G5NjenYPSJ12/8riZaEx2gFOBPYw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797996120;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6CICFjZ91fzBgr0d7LK4A23DxTQVNmi2DY0LkknwZAU=;
	b=LxWqOyu/eoNVG4ZD4KPk5cVg1mEzwhlK/dYg8pouUCtdRbT/z+gRzQ7rVGiW6hSrjrVvc6
	VgaIud1jp/Kp9EJd5tPnrsFH6R43AdewviSl9YvquJt224bUpSXLNKuHjCqU5/enX/jCGW
	ejwM+YFC3TDVR6h3UlkdUrOkZEB2o5w=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ET169WzR;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 783AA40EB1;
	Wed, 23 Dec 2026 03:21:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FC251F000D9;
	Wed, 23 Dec 2026 03:21:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797996119;
	bh=6CICFjZ91fzBgr0d7LK4A23DxTQVNmi2DY0LkknwZAU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ET169WzRB9vbfwEBs43IXcM8lKjLMaxzn1ikAo87175ziLuPXOhYOa0CLo0x8yNSx
	 aq/Mgbf/8lkVgs5aDD4uhs3ASgo4CmA0gaGVqTAgmLmjxIl59yzJ0VPxqGtDUXh0vg
	 112NMI/q8ypmuYi6QXv9pHyvrIp5eGccLSKmx42bm+Ldqr/u7uo+MNRds1lIvlLeqa
	 0lOATBmzjBqkeOLR+FWur1u38bZfS7a9s2WABB47FCqQBveW+huXYqLbkzO6VfxDGI
	 2fsbn4xbOpdxPV1TtiUQxJV1jnGuh0hZlLaDseovvFEAZSPP9LyzbCQ23b3k5t87Ku
	 1ytr4PNq3mQnw==
Message-ID: <sashiko-outbox-285353@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 15/45] maple_tree: clear stale write heights when
 starting a write walk
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TGlhbSBSLiBIb3dsZXR0IChHb29nbGUp?= <liam@infradead.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, "Alice Ryhl" <aliceryhl@google.com>, "Andrew
 Ballance" <andrewjballance@gmail.com>, "Sidhartha Kumar" <sidhartha.kumar@oracle.com>
In-Reply-To: <20261222031645.121343-16-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
 <20261222031645.121343-16-liam@infradead.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 03:21:58 +0000
X-Rspamd-Queue-Id: 35AF9140008
X-Stat-Signature: yiy1jswfqhpixdzfcwm84f9swyuiksmd
X-Rspam-User:
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797996120-615902
X-HE-Meta: U2FsdGVkX1+YTCQBuNgBFy8TjScKwZ/xcWFglrxyGlYjycluLD44L4hflOtVZZ88YOVivU8H5NnxoSCx+ExONPNEqU8xO9wBX5aHpPKzxjGXJ9kLV4OxOjI8NC1TaQN73ZRmtQT05cVu0OJHK05Ih5q9k+gkr6/2ptds52JXYPrNQzgnJTvvh9Emmh3OaZIQT7WS1XcPCUiirST2Tk3Iex4FDFifkAk6Zu9nuqD3Ng5/uJhHhqjrN654491/ZuTJljowj+YJ+5AHO4WJS7voN1Yph2R9yNWJLiv0qhKGMI/e7YpgI3UGoPxmW+Z+Dw+Hssx8Ns+yR/VxvbU8NZQfyb10USEtbuZTG/fjxxYXu5Ph7a+mpZwWWaKrqolKAqX6v8/hiNoagQbjVd529gQxZQ/gO0kC8tUydEi8NTlFjBqDfL799fNEwQ90ls/48xXTJHPOd5fimfDb/sEDghNmtxyUzDy7DftEvhUMrS34u0iHubDhVXJYcIkf3zKqaRJlVsfiAJtAWhp1sPhGidT9HU//arfhIDlPYpaqxzbY9okM1/rGuV7H+c0vvOleKTHvjLIc5WGdrI7fajakJvN0CVshi4uIFk8vqxoVqIWRrtNMch4h0CmUe6ytmr3HD9h76VAc8wFDYVl1cjrxqvU5HJwxuLZCRwcpXsbzyCtMQP+mLoZXu+PxP6Zq70UK3d7NjPHBLobrTxgeEVXwbIni2olllbNCrf5ZdRfQIGRfTHvN1hLrSynLximepo7r7L2qXed/UsL2fNE7x0rZ7931+kVcZYKfjh+Uw5sw+C09X5EeOudlir9S8tQiNbXVqTRnuNC2w9WNyzuKxbD8Ty7NOWirMq0ODLWRV6Snj4opi27g9kM+p18tgWiJsuwqjjNtdJdzYryLnkOBI6LhnQX1j004XHkXfr3y/gtwQid2D1BmOIXQUuSiajs1GCt5hgJppgHSs3wkmZ3he1O1KIK
 sRMD0/Fx
 a47M9aJpVgDcEufrquXS+2uf31/jTBM4wzZtm6UK37cBFcgUVBGORje+dkLomTP1y/dDA/OV+VPzjQ6mQjtKhdL8TI9BHAPwk7u7qY9UOrAuD5QAyxdSBFgCIUmuQysvMpFxQlFZK/emryPn9I3UQN4QPMi/3ZKQoV0pgs4uCSO3MVi9wCO+Y0kVDd1g1Dnl91Ra+FO14ILzF27MD/u2EjRxe1J/CPzLh2wEeelyJGMP6PE9LldG2Rp4bdvINu7K4/OL32tEZFUPtNFlwrZ5zXKdlpgWQWtNHup1UpaMscKahf4CSeDDSwE5SW7chBNlLgxncD10R+yILLCUQsShlQS1H3euGno5pLbpg9bTn4vaCVRvt/khxCX3yGsm146ZOGVT4UBbSjViGzTE9xVZFiOG19g/ObMcwuWCN4hNH3IvPeH8wrFEq/281OY5FIDR0B7McLzw3bt92iwTmJpsBalGMrnDBlkB7+AkMF9XK8z41dnGeCL/51dfQAgDoE5oUaWttQYr+M747Ih9tGmTy7keRza5UVpoo8bot9ZcrMzWT7+ZafeU882lyask0OAzJ0n6IcmNlaaKNlJV2C/tGllCteaRvTcipbDkv7jVMSojnW8dsoKr3F9dffKQwZ/xe3PSLcAu9yvIL0IgbQDOoj3tKSg9UmUZ2dNKrf1KBa9Qaja8acshtESZbad9SdgfNdAlbSWChKLOe10WA3fsl6Hv8XPqJ5/IoHm9Hl1TCRVMYaU5VwStZjyppjLkwdKS5rVIh6BCWvZCPfZXGyWXYorWMBxv4czEHyiItEAJ5dEXYQ+Z/V7PRd6zywLWKa5MpMekoaLtsXs26o6opsDoABsqIk0YLY98eUD/y2mj+JiSEUQ5ccZF7+8lyU4vw4i05uJdQNFEzrhEktB0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] maple_tree: unused mas_wr_reset() contradicts its doc and commit
  message
--

commit cde91e7596f181ec6a18029ef6a51bee98a90441
Author: Liam R. Howlett (Google) <liam@infradead.org>

maple_tree: clear stale write heights when starting a write walk

This commit adds mas_wr_start() and mas_wr_reset() to clear
sufficient_height and vacant_height when starting a write walk, and updates
mas_wr_prealloc_setup() and mas_insert() to call mas_wr_start().

> diff --git a/lib/maple_tree.c b/lib/maple_tree.c
> index e93b974f9a9e6..91c71178f140d 100644
> --- a/lib/maple_tree.c
> +++ b/lib/maple_tree.c
> @@ -1315,6 +1315,27 @@ static inline unsigned char mas_data_end(struct ma=
_state *mas)
>  	return mt_pivots[type];
>  }
> =20
> +/*
> + * mas_wr_start() - Sanitize write state heights and start a write walk.
> + * @wr_mas: The maple write state
> + */
> +static inline void mas_wr_start(struct ma_wr_state *wr_mas)
> +{
> +	wr_mas->content =3D mas_start(wr_mas->mas);
> +	wr_mas->sufficient_height =3D 0;
> +	wr_mas->vacant_height =3D 0;
> +}
> +
> +/*
> + * mas_wr_reset() - Reset @wr_mas->mas to ma_start and sanitize @wr_mas.
> + * @wr_mas: The maple write state
> + */
> +static inline void mas_wr_reset(struct ma_wr_state *wr_mas)
> +{
> +	mas_reset(wr_mas->mas);
> +	mas_wr_start(wr_mas);
> +}

[Severity: Low]
Is mas_wr_reset() needed here?  It has no callers in this patch or the rest
of the series: mas_wr_prealloc_setup() calls mas_reset() and falls through =
to
mas_wr_start(), and mas_insert() calls mas_wr_start() directly, which also
leaves the commit message inaccurate in saying both helpers are used there.

In addition, the comment states that mas_wr_reset() resets @wr_mas->mas to
ma_start, but calling mas_wr_start() invokes mas_start(), which checks locks
and immediately transitions mas->status out of ma_start.  A future caller
expecting mas_reset() semantics would receive an already-started maple stat=
e.

Dropping the unused mas_wr_reset() helper and updating the commit message
would avoid both the dead code and the misleading contract.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222031645.1213=
43-1-liam@infradead.org?part=3D15

