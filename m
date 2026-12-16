Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 85EA7606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 16:45:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R0OytHE9
Received: by kanga.kvack.org (Postfix)
	id A2AB46B05B3; Wed, 16 Dec 2026 11:45:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A08286B05B5; Wed, 16 Dec 2026 11:45:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 93F226B05B6; Wed, 16 Dec 2026 11:45:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 74BF06B05B3
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 11:45:13 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 1C95440AB1
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:45:13 +0000 (UTC)
X-FDA: 85550421306.28.381CE0C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id 2AAA9100014
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:45:10 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=R0OytHE9;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797439511;
	b=21OgXLthUglIOGqNuEmpn4/JCPJkosqLX+Wa4c01g6reyPMNtPbFQQb5HDS/cWM28D3Xsm
	C4d13fNNvOMFJO/bKbuV2tKHYgw7gZktW9Nx3xD+n8FrFOiA2V55DcueLsNSeq1AoWEjZR
	5y87+LrREJjS4StZMWlObwAHAPEFFos=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797439511;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5he5HdJ3l8r4vfFve7ncP+Yh6GRz4tU8jKq0aN2MuRs=;
	b=gkCEXncFDib3BQcSUVQoHeo/Vg3cO+w99bvjc5FqfwDLYVTgaPkfvvRI3Gweuf+/vdfgw0
	Z0h8LgnN6++ctHy6QFZNr/OilZ+eUcDlkvq6Cf8lnzvRGRIc1+NeBB1WmT4DkPOktySzzu
	KjCa/QowQ77sHP6JvXWsmcOH8CCdgHU=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=R0OytHE9;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 558A0459B6
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:45:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 295CD1F0156A
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:45:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797439510;
	bh=5he5HdJ3l8r4vfFve7ncP+Yh6GRz4tU8jKq0aN2MuRs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=R0OytHE9XMBIjSmtB9ys+ffb7w2r5DlyaS1sSnYO4A1ZgrAFac19v0Kz+m5uWo4io
	 mqQuLcZNwqW09Y+xsDpMZlulmFYD5JURB6DRU5xSXBE3NEiw7ppdyRsj9+lCYNQGEL
	 SecI82Kx3BVTUPJuhIzEw5DDAvY2Wopj6eZ+hfjft2fnjAUFWMMWwYJMR0pFUPMKMa
	 bpqlN4nZ+cznpgdVcHuYIt77UipwrDtuFIXKiSV1dLguLNYvzlbDggKA/t6wyHRwQm
	 raqN5wBDNjo19sc6i91VAhZFkICtcfxhqQQRkAKUBtt+rtacOPX9D4YLs6NC1l+au7
	 cmHMvsUgK4EtQ==
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c566b9e2899so222127666b.0
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 08:45:10 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG2uxXt94Wzj7Tl+IH0aflWf3K4FSuQECg/b4E34guhLji4w2bMV4KnOIGO+Uip43aqWlodujTOXA==@kvack.org
X-Gm-Message-State: AB4q+uG17h0qT+Q5iwx5b4Tl/xXRa1K9VdsRtOhK7KjuavB4kFp5XBpX
	qzPL6eAFUC9IyZx2ewbJWIeK50YVouu+8rxMqCotcEM77yxWVtwsypF4Ug+xaDLl65KCKSMrJLN
	Y0vzHCqD/E9MO159QBsJxpS8ETtR5ka0=
X-Received: by 2002:a17:907:9620:b0:c46:7645:861 with SMTP id
 a640c23a62f3a-c566e264edbmr308122566b.7.1797439509065; Wed, 16 Dec 2026
 08:45:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211163954.2782889-1-yosry@kernel.org> <20261211163954.2782889-10-yosry@kernel.org>
 <ayIjmOQFqxfKdU8x@google.com>
In-Reply-To: <ayIjmOQFqxfKdU8x@google.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Wed, 16 Dec 2026 08:44:56 -0800
X-Gmail-Original-Message-ID: <CAO9r8zMOJBNzSiPiitebqAFU0_DqNpciGFdszmBA+7jPGcZO3g@mail.gmail.com>
X-Gm-Features: Aa3M54o9jFQJIhISb2hkbaM-MbzVmDfNy35Wd_3_fTELRFjXtiXqCXNoru-MdcU
Message-ID: <CAO9r8zMOJBNzSiPiitebqAFU0_DqNpciGFdszmBA+7jPGcZO3g@mail.gmail.com>
Subject: Re: [RFC PATCH 09/10] mm: zsmalloc: batch size class locking when freeing
To: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Nhat Pham <nphamcs@gmail.com>, Minchan Kim <minchan@kernel.org>, 
	Hongfeng Chen <hongfengchen@xiaomi.com>, Hongfeng Chen <chenhongfeng0212@gmail.com>, 
	Barry Song <baohua@kernel.org>, Chengming Zhou <chengming.zhou@linux.dev>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Queue-Id: 2AAA9100014
X-Stat-Signature: swaqxramped7wj6w7fsze6eq64gtt1yh
X-Rspam-User:
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797439510-705900
X-HE-Meta: U2FsdGVkX19RUsAI8FvzevmxDvZW67AttoTaOLzJdDdtQn+j35Sp/jTUvk7UDnBtHguU8a7d9duVF0hl/MOC53fHyduoulEc9SX75FfAFH748HB7ZjwCpNaZIx/DzDDPWqLcZstAS8tpd2qd+R0LNLM3VfQDsT/HGqRLoovbaerjJWWi9I2FYfQqss38+vbGfyXxS6m/l0yqjNZyNgWL9jIr9Y95p77AfjD1f9OqykRsRhcQke8mtWauAdY3LjBV+PCKqGfyZwinKnP5Q832kmWfA81DVJjOwtogYozr2kU+kWw19Rbyf75G0pqC6sTmB7S3ByZZrwCftEFUSiZU0uSDAHjJgZ4QonNvu1N6H3qhFH7ksiotehdeFCd/ltDoDRqTWKcTEYk1NMZ6gxp1ZQZUI+29u1mVOv5y82Jlaf96TAqRJjqCZJO0cTyN/qWfxJ6EivSRvvzOdglMPsiTywlQbbmxpYy20BZxx8/FvhQlNBBSWvSCOILBggNcAZYkIr8gk5UJHSPxN3zdeCSDlRkLXvGiUyML+OEoPP0Hrqom068qsZ04psSlIBj+wQFE65xewtxo6IGf5NBga4ufU7jKXrReB+zFaSGFM3rVemiffGc2vAjGw//v3yeQrPfQcfauxgd17XllqIyL9bE7RuypvE2ST0d9ci4VPnWND7OQFLyeqaQMT42zp5v30xNAdtH1zyMSM2rBOX9EBPo5uDxH16ikc7sOiLQNbaDT4iYy5WxYl3ayB96yDGRoGwzyTEwsgZyR5Nflx6IpC/anlFMq9nXDI4eWl2j2hdoOJYJOCUkA7inX1tpC2qde089Qxyd3kDyplCluOseKX5OXJ7TRxZr0+TZi97nA1cMjXo5xLHxDM68aurIEBBYTbrId5hobeb3az2u+ghZIIPdbd2XmibhNW1kNgR0gwzaJsXo4TFq6oLCAVU7yCXe9jTL1Ri4kA9zXKUqPmRh52gA
 mfZGX3B/
 b+h8FsUqG2j9+FENvA/6uQ+41tFWgdl2mCO67yJHR4SQaslb05LkAP/jk/D/xmFANvMdxFLc1ZOxzPgMVDq2Sh7ve7IPEnjyVEGc5kKmYJWKj5gtBIS/fnYngwEoL3RCOTKqM57aG/slKQbUf0Iq1vsaqNmse4Ff4cLXU48UVHfJP2/cbYP0WqdM5rH63M0cUIvUdX/FnyxoikMZit73djpDkVcMoW8KOAi9lHv23Hf6ydVKgkhTuts45wwp3vHdqwJ14MJKV1tYRmsoFWmFIijTG2r1tc6x39S1y5buR2evNDean/86d9BuT8tG1UzUliPWt9yTsQudDoawvbfh41gZg9J1w5oGe1NULru5xpypUIOJpzgvg7AKCQShgiMA3JtqjGu75sqXvQ3Cr5nSDJrsOAT6qjdA8Cme1ZxZ86fawV9ty2FztoS0enoDf2ltjsfmxbJx+lTM7TsndtHl5/NaeywIq01HS6houtqKsSPd6Tlop/QeaEcYbHb4nc/CepwGQ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Folks, I'm traveling next few weeks so don't expect much from me
> in 2026.

No worries, I expect people to be busy around this time.

> [..]
> > On an uncontended single process with 16 interleaved size classes,
> > sorting adds +8.5% overhead, trading part of the single-process batched
> > zspage freeing gain for the multi-process contention wins above.
>
> That's painful :)

The previous patch adds a 25-29% improvement for the single-process
case, and this one takes away 8.5% of that to improve the
multi-process case further. I don't think it's a big deal. Anyway,
Hongfeng is trying to collect more data about this.

