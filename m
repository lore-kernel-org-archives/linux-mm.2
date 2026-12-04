Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CDF1F606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 10:14:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mrk8baYk
Received: by kanga.kvack.org (Postfix)
	id ED0CD6B05B1; Fri,  4 Dec 2026 05:14:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E816C6B05B6; Fri,  4 Dec 2026 05:14:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D96806B05B8; Fri,  4 Dec 2026 05:14:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B509A6B05B1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 05:14:42 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 41BE21A030C
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:14:42 +0000 (UTC)
X-FDA: 85505891604.05.81EAF53
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id A2D22100007
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:14:40 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Mrk8baYk;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796379280;
	b=KO/N4Rdywp+3hQLVNGYNLDUe8eVpEKf/Ed7i+voMBq2bmYztOH12i2iDVDNqCrhXwUrJcW
	XuciDvZJuFhKYQqmq8VEMLhJZgWiWVUzcZJYMT1JYJHwhlFgDeYa5Rz+w91rPzfg98JDTG
	FAMlbvtT2qNQhvCCwGiLdbgPeWAwCEE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796379280;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YmW4ZDpdxXtJ4fFSy6jG5570SDNKkJvwPYHkco1+m+Q=;
	b=nc+VY6SWN4bs3gvUbqONcj6nomKxzc/JbsKe82QsQpxAESmAKgAy1Zx8y8ePKkMC44aII+
	NNrnjpmO8i6m15+iprgL1EgZqWmaoP4XP3mISZu4nJGUqh9+Ef7VqiUqyGvS1uX/t6DzZg
	x5mBuNphxL17/Tpf9Cmg8qejEP+b/Sg=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Mrk8baYk;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EA5CA4454F;
	Fri,  4 Dec 2026 10:14:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D0671F000C2;
	Fri,  4 Dec 2026 10:14:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796379279;
	bh=YmW4ZDpdxXtJ4fFSy6jG5570SDNKkJvwPYHkco1+m+Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Mrk8baYkfzXAuxMS/k8tWZ+HFC/QDwwtPiI2pvE4v/pd/SGIuBPHGTqZLOxolY+VO
	 W+7ZTutgyIUg691ijGXFxyoQ3EFdl9U3kpua2kIU8MFfkvXQhMOnEcj94F/RzaX6s7
	 iCJfwl7NJvIXt7XgY/CQD6SDElIlUB+fthdIVwkpze7xWVvXjcuvPN6KnC01682eKe
	 g/DmvU2hj2K2C97cOcPCRyUnbQ4wC9sYvM5twbnPNZRPlLWANMd45ek4Mkz2Tm9cxu
	 bYm/AJenmy3Mk7G/sfNKuWBW6KI2N89znASwcNaKyw8XKW5lKczWp2C0sCdrsoAgdJ
	 qRIdcRCCWzScA==
Message-ID: <sashiko-outbox-249582@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 4/4] zram: add compact_threshold sysfs attribute
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sergey Senozhatsky" <senozhatsky@chromium.org>, "Andrew Morton" <akpm@linux-foundation.org>, "Yosry
 Ahmed" <yosry@kernel.org>, "Nhat Pham" <nphamcs@gmail.com>, "Barry Song" <baohua@kernel.org>
Cc: "Brian Geffon" <bgeffon@google.com>, "Minchan Kim" <minchan@kernel.org>, "Richard
 Chang" <richardycc@google.com>, "Johannes Weiner" <hannes@cmpxchg.org>, "Chengming
 Zhou" <chengming.zhou@linux.dev>, "Xueyuan Chen" <xueyuan.chen21@gmail.com>, "Xueyuan
 Chen" <xueyuan.chen@vivo.com>, "Nanzhe Zhao" <nzzhao@126.com>, linux-mm@kvack.org
In-Reply-To: <20261203101411.3609533-5-senozhatsky@chromium.org>
References: <20261203101411.3609533-1-senozhatsky@chromium.org>
 <20261203101411.3609533-5-senozhatsky@chromium.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 10:14:38 +0000
X-Stat-Signature: 4aayha31qdx5kp95d4bxa8y58zbtrz3o
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: A2D22100007
X-HE-Tag: 1796379280-802255
X-HE-Meta: U2FsdGVkX18Iw6IPVGHsdFYWb3JYAgD2onEd8Nb0wIwm2RJbZTsxiownqr9nYGYwYpzy3VDiZmoLizQ15w482v0X/hvukX6dSMvt7G6PmaiTCJEH5GJy1RU9KSWuqot1dFTKkxr6zXgV/gEFzDtbznmmb+29QuilCbxJxGe8NYuBts3qarUVgd/l0nEHgG5BFHHXRG/MDsxTKcL3jb1cvWzfpVPcV3611BWj/Q3T0BI5TVEeWc0N8BWDTxwvCirGcTeJedysBiuoO1KOOYNm7uRGX6xlL9xcUw4L+ggp0zHexrs67jq0DjQA8aWMuwWSEqurfve7C21i8c6OEM4VDEFRoTYpSZxhcq92BuRfgJDX7noW7PWVH1XCYD9wz8K1nJ8ErADrb0YxmPtwTW4BaYv23eTFPSegdWqXsZs+uZO4wg5SWozoj1tL1rpreHyit/T1tuzixp/pq8+doj8kH5C8v1TtOofrcpWnwAesIiWdpw44IZNeVCdGnINNMqhGtrVZeOQNyios1MXBngYhpM/TQSzpmcT1L3Qe9Smaq5NN+oHOa+xTC0Od21H+guso1Mrx1TdRNDq3TdPZQy4XPUG/J3BY34NEKg7p2IFTwAHC353qx8U+UC4Lq9WIO6VfwHdIIP4FosfKa0AE6TCTQPiWiCavJiKk6o+xMHfj/lC44chsVFXg0rY1T0jI0O1QqLyWvF96i79o+JCRf5zjor/vA0FXjOr6todBSTUstpRggzsIcjNnj0ELgv7Lx72yop7zS/lFiBEkTacBDJA10KJVf5ASV48QC9dX6ge7J+nyilwQooFiLl9JwZSTeARRnYzFAvnVcPTKRaAs7Or+u+c0D4i/Z5x2xmXMmcFhF72baWN2j8zZKEINWD+410zMPNblUDt0w4c+cFAHJQUZztzD58HOd9HtbcU+03WvC0tc/mL200LFL3miOm2G9y5NuMo4zoHy4ToUckb6mFi
 PPgfAHC4
 MO8ItUQCQmiSbiTelBj8I4eao+VFLl3VevGL+uLdlMHko/onr8qnA9pmwEbI7kXzk9ur1ngiyO16IfxLjrkfj61jV9Gr/FHI11/1YvKesIfjO5fL53GjBSJ2Fu7AkvjLHR9waUOoW09zj4xFZxQl1sYCoTF134ZIcAw6cZs18L+rXkGHo2Gma7Ctyc6S50IQz2coikaluE30BPZIzht7whSma0A2dtkDEgMomu9GLRJQtglQGF3EVPDq3nYKrU3v3fRhHs0yVrhzb4rdRjPdW4AgFZ4pZDdkl8iqFy7y9dLayfPXUCzSmEmT1l3S61m1AfhRpde0TvYOb3aB2/3GaUMNaCq8NKriNdvU8tFCSX9t2Z43dFFyFV7i5gyiQnxfYICzfRRfCA6B+YfCdp34729Dk6AjP33z/XXcXV+uVBsNytQAZ30wlWDlBL0U1TxQse9a1SKqHVOZGqtlwIwdjM5fFE/wgj28fQz+yldJjFV2kZ6AFF+2wcGS5BiESqcTMlAo639dP6F9uFXoUk3nTZyyyud02EGBcy5d1Bte1ndHF774mpM0fpt6y/4fUrrGXze4NfV4nAuHLjZcM2xQj5Jm+HBOy0qpoepswiFWNmWcYctE3qvEE9EKDK728YeyBC2MOafyXQZXnCao9Y+iuvXET+c9M78eU/WZyLSSPjYVsd8xPkDbLJEzh9s7h6r3IZJhf82mhZVQFwfKNfId0CfbWgbOTQPidcRKXYUjoosczsIwVJD+wuQGflzReW4p6KIHgiK+VV5Z4UtGOdbNAmqqHeVny4XAh75Kdl3IzocA6huPAIV7jdSpPJ8+YCdt+LE3H4s8nsrfQnQ9ZWcamvizivm+feNJVgHXzbGyEBkJ2bV4jjzPvjHJbDWa2r+CIds71G6duYTA+hVFsLjDocMuAQICo5U/UMDFrqC08dsw90Rj0LW0XlDrjaA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] zram: compact_threshold ABI doc uses internal macro and omits
  valid range
--

commit 45192552c92b313d87a6a0c3bbe74b27e88a52d9
Author: Sergey Senozhatsky <senozhatsky@chromium.org>

zram: add compact_threshold sysfs attribute

This commit adds a compact_threshold sysfs attribute for zram devices to
configure zsmalloc's deferred compaction threshold at runtime.

> diff --git a/Documentation/ABI/testing/sysfs-block-zram b/Documentation/A=
BI/testing/sysfs-block-zram
> index 1ea9018a627f2..84a924f4e8d28 100644
> --- a/Documentation/ABI/testing/sysfs-block-zram
> +++ b/Documentation/ABI/testing/sysfs-block-zram
> @@ -57,6 +57,15 @@ Description:
>  		allocator zrm uses. The allocator moves some objects so that
>  		it could free fragment space.
> =20
> +What:		/sys/block/zram<id>/compact_threshold
> +Date:		December 2026
> +Contact:	Sergey Senozhatsky <senozhatsky@chromium.org>
> +Description:
> +		The compact_threshold file is read-write and specifies the
> +		zsmalloc pool fragmentation percentage threshold for deferred
> +		background compaction. Default is ZS_DEFAULT_COMPACT_THRESHOLD;
> +		"0" disables deferred compaction. Can be changed at runtime.

[Severity: Low]
Should this ABI documentation state the numeric default (5) instead of
the kernel-internal macro ZS_DEFAULT_COMPACT_THRESHOLD, and document the
valid 0-99 input range?

ZS_DEFAULT_COMPACT_THRESHOLD is defined in include/linux/zsmalloc.h and
is not exposed to userspace.  In addition, compact_threshold_store()
rejects values >=3D 100 with -EINVAL, so users reading "percentage
threshold" without an upper bound will get an unexpected error if they
write 100.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203101411.3609=
533-1-senozhatsky@chromium.org?part=3D4

