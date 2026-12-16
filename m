Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9424A606A33B
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 17:05:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=flkTZqO3
Received: by kanga.kvack.org (Postfix)
	id B6CD76B05B1; Wed, 16 Dec 2026 12:05:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AF6FE6B05B2; Wed, 16 Dec 2026 12:05:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9C0086B05B8; Wed, 16 Dec 2026 12:05:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 7A26D6B05B1
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 12:05:36 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 763D3C0E2C
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 17:05:35 +0000 (UTC)
X-FDA: 85550472630.01.2E00F5E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id 80FA340014
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 17:05:33 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=flkTZqO3;
	spf=pass (imf11.hostedemail.com: domain of yosry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797440733;
	b=14Rk47W4R66lGmU6K0bPGBTjdEFZjTqpZZbFLdr9pvKrMNQJQTM7wRfQbB0s1Xwsu2CA06
	EBNWxVUUMxKQgmZO4uHFKNNfPkui1fVATfoBsk/FUYlEFPY5Jzy/SMxik0PYW0oC99kYPM
	15eBMRxTu3NdWRNrrLvkfnrpiSE+Bmo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797440733;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qHbIpCx/+QlFrZ/L4Qxnxbsg9IMxVHHh0px16/YD9b8=;
	b=6337yHmY2sJ6eVs4ztluNULBcrQMp4SWTrbdNvCUF1jqv5GCElgG0AVqth+IDhgPeFO6uc
	GWd27Xj+P8R5oqKtx260vyfqN80HPzGLsMHp6RFLjYVUd/UzMb7wEqpLSwuD2qRAh30hWS
	gYuB11dR5Zc3wtu7dpDSkHq/hyQn/P0=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=flkTZqO3;
	spf=pass (imf11.hostedemail.com: domain of yosry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=yosry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E609B62E72
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 17:05:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98F191F01569
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 17:05:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797440732;
	bh=qHbIpCx/+QlFrZ/L4Qxnxbsg9IMxVHHh0px16/YD9b8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=flkTZqO3LlBIkAWbchrQLskKzXerWT56b9EAHPesU0dt2HteMJaKaBlhNzhQg7xsL
	 dXsI6sSDRofrr1VSIkmMCVa+Vie6J1ijDTgPGtt14UjnTTxoLs+LE9eXCJYTeB7KOt
	 qxBxKR4mbjBMnKhT5SZ/sL3oe4H8dzGjx5obttSw3gyOhGkLF7xHJhzaCKqjymz7/I
	 nI/p/37SDNLmmQbRzrCC5YiUclf1znq2fkFDjmdH20/wsQFY2WuNPWl/UGrHdZUfgh
	 b6Qkeetu3lG69dPPqVWGZ4xmRLqEtj1lZB6EY5VYpmPnwwYQTi42LMoySvdj0us3zN
	 ww7yUXiHZ6x3g==
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c560b2eaa55so345408466b.2
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 09:05:32 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGyQ3gQfM3+f1i6RjHNBcRdY/rYzCCfXbQ7+dPXQAT7PnieKIAoAz+biZQq0DmfDVWsCprqnK+8WA==@kvack.org
X-Gm-Message-State: AB4q+uHWAc4lKs9xIa0lpHONqFNfLPcuUaFjcA2k3JXmZ2kFTPqc6XJv
	RpnpDsJQqPot014cY5juxlS9BUPTyS3kwnSweYEoX5DZUcBCT5P42/7eJztbBC1IWWFvAXAn6i2
	X/uKYXQMLP1fvhXk/S1sg1WygDkF9lps=
X-Received: by 2002:a17:907:7290:b0:c55:6b54:d327 with SMTP id
 a640c23a62f3a-c5675187cc7mr237574566b.24.1797440731570; Wed, 16 Dec 2026
 09:05:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216154455.2928575-1-shakeel.butt@linux.dev>
 <CAO9r8zM2iA0x8yHbpW+3=6bO0=E0QQ_Ka2n+uDUU-w68db1hhw@mail.gmail.com> <ayLEDoS37zHr3qJ6@linux.dev>
In-Reply-To: <ayLEDoS37zHr3qJ6@linux.dev>
From: Yosry Ahmed <yosry@kernel.org>
Date: Wed, 16 Dec 2026 09:05:17 -0800
X-Gmail-Original-Message-ID: <CAO9r8zN22nUSBYKdtPmpp44CJ8Wx2KLDPCRNyet9SM4=wW=5bQ@mail.gmail.com>
X-Gm-Features: Aa3M54pOEGUYt-StE43ej6zdA4Gvrwm1RF2QxrkZwOWi2pcKSIl3JpjhTXyNv_E
Message-ID: <CAO9r8zN22nUSBYKdtPmpp44CJ8Wx2KLDPCRNyet9SM4=wW=5bQ@mail.gmail.com>
Subject: Re: [PATCH] mm: don't disable IRQs for swap cache removal in __remove_mapping()
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Vlastimil Babka <vbabka@kernel.org>, Kairui Song <kasong@tencent.com>, Nhat Pham <nphamcs@gmail.com>, 
	cgroups@vger.kernel.org, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Meta kernel team <kernel-team@meta.com>, 
	syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com, 
	Masaharu Noguchi <nogunix@gmail.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 80FA340014
X-Rspam-User:
X-Stat-Signature: gkerhwac31zgafhwwjkksae1x4mg954p
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797440733-129254
X-HE-Meta: U2FsdGVkX18gV3OrXNRMDcV27z3hHPCTqHRRxXQlR8jovzh+g+Ga02uueMSUYYPsjbKfeXkOdC+YDvBYGhcRwTo7DOZ8RN/rIPN1f/HJt53st8eGemvyLXAPzfoGYJ/rVoFDWgMYEbR2bWvYvMJu6yyze8hBPwVp+ubqmK0AjW5sCDnUptCS+ulwrk2n5d5O+DZzW7MlxKnZQEOaGN5x8DmHMBfaCiKsOl7m4opZC4bwHE0PSGaaDHQBvdAhAghQO7NvDKA7G7rFqkdNbY8AU78sdSviRzavnfrVU0ht8iGj5BIddst5KVRyaWC/GkK5dyByPogalVhX4so80scSBifmKI/BdIpp5oYPpKuYtWwDwnZR1pNij+lQxg/DT3TJ3acY/BvVreCJ3XObFQcPAOYnx0S7nBg+YpjDWqd2mkIifzVZoCHeM8D2nlKpCniR3P5BVQIksV9jEUD+CuDjpt/b45F40oaDMmN+0GfQ5By4HR7I48YXDo2oeiLlGdGt2HlGr7S5RY9ie2vpcdJR8UM14p8BLF/1rN3x6YEP6mA0RHruzHfyOByWVbu2Rt4B5Y9FuNxt1ngNPAeLmDjPlL3L8OvisVUYysBnZEdDprg7dwWh3ErdHF2z+noPCaWs4+qrveOjSxE9gnbrXut1e5qovlOPX0eXOaeYqWXeXGcuFs84IRyp3d4McTOd+sGVqLj2NmSoWN+liPu7jykGHkHZZgOYRZ7SJFgv9ag/z4DyIPe+IVrvhKCAaoQ8EcNImGtyFhz9gCxG/mBSE9khqK3Qn12Pi24Mjf3nAAOQz30TkuFbpxMJUw2aIRa//EIcEbpEXOdy4+C0XhRZWUVuSoJ3vxHZLB/wseou0XNjTENG9yW15yWwejcwUVjWwBX4pJCcQ0x5ekjNuMV4PhZxT8AK+BD7ubtY0UX7o3yHM+1JAGuuTuSZzDBIRdbyDC+b67h7tGZKAbDKv+XOBS/
 gZocuG/p
 ty7kmg82bm9iAH6n8hjJToF8Mpml05VDyuinzQbOALxvXICulN/VzO4SiGVUtiRMFqJwd2EwgSM+4Aih1NQr29egZshYaeR+5D2KYAahmps3dMJ1K5ZC0dH9WK9mSiyeha6h5CueVdTxHpx2z5fDDw3SpMThhNq4fa0tx9BuVM1HB+HtcvGTzpoaT45nRBrLBWMIyEFCn8s3ZA3jkHEbfGpo5GOvO6JHHnjtnZbUdjj6wZgD0kXHyvmvdJSxCijUdJZpPyjbh+O/cz2m5knqzCIJAp/tMEeUS6ASl1+muxJH4Jr7pnSY8ueXhDVU8C3scPrMUFspzId98wzJFxtjM+fjHdLa38C2rosP7FZNcP/iwlm9T+ovHSeQqd8NUXSvdH7Phi+ftqE9EaBN6nBlY3dbARj1Ma35Duhr5OgzsUuFJuf2TeOpMBjhu/sIx2I0m0R0vGaRS7o0gRyU19mETJg79tSjuMczrpYAeYgwA6C9v2sKPBip906I4dovaTg249dzAYa3nSRL/5FtqM/cCdp1g+mpH4h+7EZzDgTB6mE6V3eXhQebQDXQG5SPHSOF7/jdnUnbyONnlvMVtHGW2WlSSGIp4tPnT51EFg4wK+xo9c1xj+cmVImAlEuf0kqYfVHJ4yC9EFAROYdekqKEFIelThc4XhZcx5hgFeLcCY2e24BwG5Ml9vUOne92WeUD6XjK9fyNwZjyrU4Q90u0L+PslLg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> > Aside: I also wonder if shmem_replace_folio() should be disabling IRQs
> > while locking the swap cluster.
>
> Yes, shmem_replace_folio don't need IRQ disabling and even
> __folio_migrate_mapping can be converted to not need IRQ disabling. Let's do
> this cleanup after 7.5-rc1.

Thanks for checking. I agree this should be done after 7.5-rc1.

