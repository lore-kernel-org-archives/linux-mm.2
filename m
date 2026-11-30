Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B3D8E606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 21:17:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=THpNl2lb
Received: by kanga.kvack.org (Postfix)
	id DA19B6B05B2; Mon, 30 Nov 2026 16:17:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D77EA6B05B3; Mon, 30 Nov 2026 16:17:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C8DC66B05B4; Mon, 30 Nov 2026 16:17:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 5BA146B05B2
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:17:20 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id E1AD6120CA5
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 21:17:19 +0000 (UTC)
X-FDA: 85493046198.05.A5FF59D
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	by imf05.hostedemail.com (Postfix) with ESMTP id E30A1100002
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 21:17:17 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=THpNl2lb;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf05.hostedemail.com: domain of jthoughton@google.com designates 209.85.218.41 as permitted sender) smtp.mailfrom=jthoughton@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796073438;
	b=OuVFtarW63AIKK/OS6LmHCEr58uzxIQZCrw18s9KwqEFDOaGGGbUbYQI66NAig2WDhsm/j
	fGt5Seslslh+DXD8x17BJxGRsSUw77h5yJtrolrqGZh9dLPAQDHvt9P1AAIDl6GVU7BvcZ
	CBjtEGSuBEmgqaF5oJ/S4CcNBC9HHEk=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796073438;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SkPZIyCps4wCu7bxeGawrHXuP5RJZR41kEB8Zfw/wEw=;
	b=aF3SNR9hgBs/8Gv7lva7VVR+dOFkVMeeWCaAqKv7KqomO8w+BbGTV55EJduVylD+gamkZo
	IazrVL2ZfWL7r236q6OYNFGBEtZeDhb1YBXv9Epz9/b+tc7WnI50b/PGb7dO+1nEelXCXC
	rz27mrcHthJUwhVmLiXFWNvglzdLngs=
ARC-Authentication-Results: i=2;
	imf05.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=THpNl2lb;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf05.hostedemail.com: domain of jthoughton@google.com designates 209.85.218.41 as permitted sender) smtp.mailfrom=jthoughton@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5118deebcfso1651742766b.1
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:17:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796073436; cv=none;
        d=google.com; s=arc-20260327;
        b=HeWIJe1BmrczsrffXaleoJfMztPR+Jlye3xyIfRPYO1An1ZpeyvHw6qCyA9SihJXeI
         4WyNHuuPAypFrziFzhGEmjIae9EHncDRHXLd2KjpdgPOT4UutF5K9Bk1NE3o5TMW4+on
         uFJmPFtBkU7dRk3J4w7kDC/uEMQtqh+SfMjFhf3n8YGZiOJ1ckfVewiKQRhfVk8ef5Y7
         DFiOdmArn3uXaRHLG27ADBQXA7SSXEEiBQ185wCDc1ELHlOL9LBKSBwxSnsEZLC6zjzS
         Z9yABC0uL7jeTb3wpwwBzwPtX+MsctRCEfME7t/wloHLWJmUo2iksD09Kd2iRZx29P9u
         bXCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SkPZIyCps4wCu7bxeGawrHXuP5RJZR41kEB8Zfw/wEw=;
        fh=A4PiJTanxloAOvtkqpv3YYSZkkJBoc7i+EUHFNIdkiI=;
        b=eyZLxJnhKN3QD+n5RB7zcZGPY5H3hy3wFTj3OtnOvYaqFOqN9UI61oVgZ8SToxKMpf
         xiYa8dqAN/hSBxEA9hctOZMhhrSvq2CIRqJ7MiFPJkcaVonTSsTZGyw+rv4Qd2DS4yp6
         p4CB5lEEAqXi9NbxmUDFfWcS69ujpzDKfH1MIRiyqnvt0cuEDUuN4VeGVk/y7himmGpg
         CEgLEy9bjwhP/lF7daOIaF0cWAxXwmK/4VuDz+TcqMb+AuHfXMSvKcBBEaGQ5ytBH0Cx
         za7qCC/mhK1WZ25vnMKU9MOBAwbrVO72epwA4rWEpMtn1va/BeHBYaZbFrUiKnPzj+Hm
         Exgw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796073436; x=1796678236; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SkPZIyCps4wCu7bxeGawrHXuP5RJZR41kEB8Zfw/wEw=;
        b=THpNl2lbOiUs0usshb3lzDJMvBl1fFqVXXxbXYToqcNy7Ps66k48JrlPAbU4hBiBvI
         pl5MZJVfugPrixn6Nk3JO4X4PGJICHXh/4SJnueJIuIZRlSJ1Xmr3A9lnMZMZ7BnqPEP
         A7QexSVtSRoLBNp0HQIIDOJxHPC7gtkwdzKe2uXrgBN+y8bYD31CZwdB1vbvrUEc8Lj5
         h74KsX2kx342z0WDE8Feoa1fpXCFP7eGJi8jiyz6wXs5s+LiDYOUdNhdWEJbforxEgMd
         /NfVmMBCSiyn1NF3OdmIEIbZpjr6FOYlO/8rpn1FezG7qwWBJGbXjKFpczsOJOJPrPMT
         VntA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073436; x=1796678236;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SkPZIyCps4wCu7bxeGawrHXuP5RJZR41kEB8Zfw/wEw=;
        b=Vvg3qS6EeicWVAMuGwf9EXXTdgn2qaOgXBmSc6LkFkefN79HT6fPoMER4Q/JKrIZpj
         M4mI32gWjwd7l6xgpeX1G69TIwkOWmDHalH7Av1YrFazOVIcfREMoWSHPgA7qrI5fV1Y
         jktTt6c1forD65kE4vlE9ew1cZc51ncq+FJwZpEuE3GjSh0lTVlma47vH3aH/8qQAGbx
         COXi7Zs2usHAhaWkBohup2SuhmK29HPbI6gUygkk4e8rjjRiLsnsR6LStP4QrlDV45fj
         qISHP2fV9j12+wPkoNhu/HQrnyhhNFS8Jv6ipOXp5qxzV6/iGmDmzGsN2YWVxPN98cgP
         DKgA==
X-Forwarded-Encrypted: i=1; AL+hErF2tPR8wkCPNVv/cYWbi/k0yV+ZS6rjd3VnICSd7U77L24xEhaQocsMrRQPZItiO6vfFKtILwGRwA==@kvack.org
X-Gm-Message-State: APuU4Z9tYToP3hQ9GNMrv8BfC1vKcAOzrRbwv83hoigBivUapcVVUc1U
	4RMzvqu6BiRAyJWvAHbSV4ey0ghAZKhKh44AJ5HaQarqg4oCZCHZZbDRbEcJQYaIRh9AVzpiURd
	6kzHmOe4yzeEc9Is8y676XLBNu25clZXz/DlZnVSW
X-Gm-Gg: AZFdTZdfGxsMoR4KwzC10s8ZsOHV1/LCYRAMYBkrvRgvcpvNdaIdoIJnSckYO5IeEVL
	KFX240/mbouWlI6lNC6awIf21Mohs2gJPdmZcoi7RaVjTKl8kccFkqIy1edG7VUrPqtep7mSIi8
	6bQtg9KR9K/xqwhSH6gHXde2ea8pp0YJGOrt8VAT84rZyEMHvOVDdHo30xnWLOL44oGj6C1w0Lv
	0XX23Lqj3eNIdejDg6bRggg+RsnNI6kKg13SYAr1P057BcTFK5qE9GCFwAKpGucChu2XQwgrBYC
	kbOuYuDkJPWxlurbj39DXs1o05fEc82JbJBpUSIFo19uNu5aZE2ahp3aaeO+XkQnyrx4rThZRHd
	f1c69orfaxemXoQGZJ6ieGRzLHYf51EzwE1Q//73xXK1PTTxDoAruA9CjP8qbj7mLIDpd9GtldG
	XXRs04Hlrpa5bqJa7rJr0pln7SBRkyEXBiBmBP4w4XpDEeAvSiSxnBEnqgc1oDZiUZ4Gvtu5m7Y
	gG1cJiX6w==
X-Received: by 2002:a17:906:4194:20b0:c4d:31ad:f641 with SMTP id
 a640c23a62f3a-c513a47d3e3mr2185539766b.3.1796073436149; Mon, 30 Nov 2026
 13:17:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261122184453.2668189-1-jthoughton@google.com>
 <20261122184453.2668189-17-jthoughton@google.com> <sashiko-outbox-228645@kernel.org>
 <CADrL8HWNAByKifcNgre_YAX3M+bwAW0BgMrfPmWHubOEs+AfDQ@mail.gmail.com>
 <5028917F-EFF3-488C-903E-9E19E5DDA3D1@linux.dev> <CADrL8HXtwnZ4P7E4OhMKs03b2zgzfxnmAHMw4mknjivAk+FVKQ@mail.gmail.com>
 <F29037A6-A177-4DFD-9864-285E9566D7B8@linux.dev>
In-Reply-To: <F29037A6-A177-4DFD-9864-285E9566D7B8@linux.dev>
From: James Houghton <jthoughton@google.com>
Date: Mon, 30 Nov 2026 16:16:38 -0500
X-Gm-Features: Aa3M54qYHLKX2u97097iO6paH5pB2nFXyT7pnbt194sSF0CGttUL-nZlU7qIXvY
Message-ID: <CADrL8HUcU-mY_d=5Rdp7D5_3AAKScUBkd2+6kGN9UJ8txt_=jg@mail.gmail.com>
Subject: Re: [PATCH v3 16/19 DO-NOT-MERGE] arm64: Implement
 try_populate_vmemmap_pmd using AF trick
To: Muchun Song <muchun.song@linux.dev>
Cc: sashiko-reviews@lists.linux.dev, Will Deacon <will@kernel.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Oscar Salvador <osalvador@suse.de>, 
	Andrew Morton <akpm@linux-foundation.org>, Kefeng Wang <wangkefeng.wang@huawei.com>, 
	Nikos Nikoleris <nikos.nikoleris@arm.com>, Linu Cherian <linu.cherian@arm.com>, 
	Mark Rutland <mark.rutland@arm.com>, David Hildenbrand <david@kernel.org>, 
	Ryan Roberts <ryan.roberts@arm.com>, Nanyong Sun <sunnanyong@huawei.com>, 
	Yu Zhao <yuzhao@google.com>, Frank van der Linden <fvdl@google.com>, 
	David Rientjes <rientjes@google.com>, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Queue-Id: E30A1100002
X-Stat-Signature: 68r69xn7zpge5twid94b4y44hbq8ehp9
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796073437-328323
X-HE-Meta: U2FsdGVkX1/Z0+i2V4BGon7fCjl68uE9gOS8ynu9obfFbfr0Rmu1rQY+qLvHuQp+5Nw+ooU1mxKF7pgUCafIeLkHnKLULFYKbAFQ434edh59X96WVc9apMmqKQeCkEWyAaiVBsBz2ZxA3E1qDErNcAf9OLye3fUqt6x+27/2f/qoyr1OFR4SrAzj1cyVxfQcehYDa9qvuUvBvxIKOurBj+Nq7QSW5TGeJG9SagZ62voISjHC2ZUPA7BH30FTwCutvuY5LW/6AOSbm1begdbqJZLVBSFoYj2SSHuUBYmC2E1uvTmzA8hBlQRMxgnCpdSNJcRDuzFGUZcKREhxvnFgi6v7wOMQPF0GFe2C47yG0XxhXLCW01sBf5t30IjTXMNctsCk95wfBwtgAdtz8fv9zy47x1opctCTr1PAG2fo2JW4lu+cxeJdjM5wwaVWG7o3hy+p40c/p1RrlKI0Rb5iTukhoPB4kvfx8UIUVB01OA45F7LDJPxlaHdBmqWerU7CIH/7JQImJvNCYWSDeq0nTjIOJg7hMSD1sPHBlwZp66tPkP5s/+Ajg8RxUQVcQPgMgw8FLh4WYbfv2myTwuYJ3OGsbJyVNgatbWZMadL6CRxupnlqIb4BkFLTWSAAQobGPfltdI91sAYU88Wbv8ZTPAGECsWL4hlvyM28ZXtNHpHdz9Ic5MD12MAKnmKbY5BCmbDPLCbi7YJvMqeWM9bGG4LzIE/5eI3QMg5l9QjWJoQBl227x/PGZni6PS6oKSg8l00o/XzTCkMXsufpPy+V6xt5BdJMb5DRH5LuWZO4fXfRYONswV1J6bh96lvX84HLL9CjgcODxwhEGguuMCJxbcV6AkG4U2uz0d7XqQaehOuBPxi9vwzCcQ7wcRUlkhepsEo0cDpMf5/z8U/3RmA2ijv5IevIJ9W1Mgi+lqPR6nbRFx0MvqjtA0JHCaShRxIXwzDQ1GkZmHdfM2hcKn+
 w6sLaoSE
 r4zATJ60CTeD8HnyCooROwyffv1KA+NXGwI5bjYxaX833BS+A39gBxYPVXUz1efypiEksqb/xBzB9H6WuebectyHaOR6MM74oQFITezOLjL5kyGR1YOOaydtCqQMx0f3/j4Sr0YDmkGH/EknBe2pUvDz/XIvUHIlr0sIINCZ3xWfl/rEVbuntAD5QnC7oXW4eNhz4S4uv4jATUYMH4m+JiM296zoOkAn9Q/Z5JpRtWzBhvZNwpktj4L0c/X3w5WSOfL5apdCD5hSmCnd+Hk+WMYJHn6jlynvnyhQegIsUYBv50P8+0xRa9ItfOEV3utDzLwkeOXOmYGHJYGCy1KsJiDkkpjAitYwYYilnL2zRQlpreHMGmU8hfWaKxy3s0g5L+D4DY2xBVgRUDVbSq9tcUYEphCyUkzp2+bWMXXJ3W0q/vcke9kVocERFQiVt3dhaMH/UL1MWhbwoAjKe8/yMmkSDhHawril05K0Ciq9IjngWx0/V0v4NqSPieG64zcUVgGi6
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 25, 2026 at 8:47=E2=80=AFPM Muchun Song <muchun.song@linux.dev>=
 wrote:
> I'm just wondering: once we merge the deterministic patches, would it be
> better to submit the second half separately as an RFC series?

Yes, and I'll probably need to do that. For v4, I'll still post them
together, but I'll switch out the "DO-NOT-MERGE" tag with "RFC",
that's more appropriate I think.

I want to include the last 5 patches because I don't have any BBML3
hardware, so I kind of need those patches to properly test the series.
I could always just drop the BBML3 requirement locally and hope
nothing breaks; I did that before, and it seemed to work. But I'd
rather just include the patches.

>
> I'm not an ARM expert, so until I'm certain this behavior is correct, I
> won't review this part of the series.

That's fine, thanks Muchun. :)

