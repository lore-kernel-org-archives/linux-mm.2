Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2FD83606A33A
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 19:54:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oBF/vmOB
Received: by kanga.kvack.org (Postfix)
	id 4157B6B05B6; Mon, 14 Dec 2026 14:54:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3EAD36B05B7; Mon, 14 Dec 2026 14:54:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 301CC6B05B8; Mon, 14 Dec 2026 14:54:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id E9E4B6B05B6
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:54:23 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 7112A120365
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 19:54:23 +0000 (UTC)
X-FDA: 85543640406.21.E77255C
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	by imf18.hostedemail.com (Postfix) with ESMTP id 776911C0013
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 19:54:21 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="oBF/vmOB";
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf18.hostedemail.com: domain of pankaj.gupta.linux@gmail.com designates 209.85.160.54 as permitted sender) smtp.mailfrom=pankaj.gupta.linux@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797278061;
	b=IJNUmVczaDyczNdL02ZleZ/hqIlFkloLNjLPl2wa3aV/X7vxuzeIBm1gyaw73o69qRCLxP
	yCSHzffJT99sTSS7hRdWBFu2SPsTtTq7PHcEmVWj6v2dtMgIYeFtr9CH8xfoj/Vm/KY6Hf
	AgdL6VQAdJswZrcHFNR+na8EYyK4xs4=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797278061;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hiMbe0dgQghv+fbolMPLE8i701qvGBzVn3bFZuCx0xo=;
	b=uz4fz9U+n2OFs3WzE2iaTsS1Zc2S1VqtaBIMcyjRU6abuHbuS63AG9c9CkkrO9ytoiTQf3
	p3TCcvkaf0RXcs3hd/X2P4AS54CZCeYdcCwSFHwmvd8vbMbEZHUvDE1a88wQUOtNkNN4Ub
	5j9mUi+dsYKCfHgAIfkAIH8XIOGwdaE=
ARC-Authentication-Results: i=2;
	imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="oBF/vmOB";
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf18.hostedemail.com: domain of pankaj.gupta.linux@gmail.com designates 209.85.160.54 as permitted sender) smtp.mailfrom=pankaj.gupta.linux@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-4d113bb814eso387568fac.0
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 11:54:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797278060; cv=none;
        d=google.com; s=arc-20260327;
        b=ImWafbhmS6zHzej2IGPlBLXcOMNX0vWtzQyqoEEMovizEqBQccnypiCXqgYu2T3YSB
         lBcUgbf3SykCMEtMVoEAQSm2Jxzq3K4jvjwmcM2V5gmXBdU507R/7Cdu2dV9n8L/6hB5
         hpxIA0mNQZsHRHgfQ1daT0rmfTdbehtk62g+UX8UB2/K9PAHeW724OK+pq1nP+FKdM6P
         Y/qXYtwyV5MaxmRifOMTyJ/vBwIzvPKciiI2hT56yqLPwFqCF9tCbGoCeixkZDfF52Cf
         jNZCdubYAHSEEKarrhuETCwEiShWcxWBamswQ8FCV/0cp5JhtlP13GOUz8OMagluWA7Y
         ZfoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=hiMbe0dgQghv+fbolMPLE8i701qvGBzVn3bFZuCx0xo=;
        fh=387B6pI7WNMNKLJW4Dg0rTuBl3p2vTA8vbrn4F5Naug=;
        b=ixNNzJWGwv/IuFpMYPOt8yaDFk1ziyOretXJZ2RkSf2KUQty/h0B6B65TBeG5St//I
         +qlKGGmPwbK2p/qhNVYjh46uNShwzbiVBgHVpII0c88mjSw72XBUHXD0hIJcuD1WvUOl
         4BKtukFernEegYS/a7QxYoO3tqXw9AQ1d1FwIqNTqy6qEGGva/qykuM1wbYmne0CALlp
         S4xyLgTwFsVf7ult4UI4nk6T2frmA8UXppshv4/O6jQuTzRtYuxHf2G5yHX+x+OVBrrz
         lSwToDBI/BTy11xXooUcSdr1I7zD1btC2ki7eo9pdx1Pp2je7NZIJA2i4jekp9LTK3AU
         RpBQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797278060; x=1797882860; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hiMbe0dgQghv+fbolMPLE8i701qvGBzVn3bFZuCx0xo=;
        b=oBF/vmOB5kOwJJ0r59v5MnPfUcEAzihTcfjTgtlrtZZjlO74Lt/X8mxLEpv+CGCMsP
         Z5BDd3pM0H/8Bj0Xu3vbVP7VupzWNaq5gq7PpSLq7hKK745CO9tJdHvQmW3LK8zKRsP4
         l4UUxgBz5aAW9nh2UwajPeF+3d+4uP24zaeRH3XMpu73eUtg1dcMta/FiqjSj5kUiv/Q
         4ycC83gMXDN+zvb+DHwVNPaqhUOomul4laBRfebCO5YmbYltyQeoKYaJlW3URZ5Zpwm7
         g9GVYWqnFwfXJ/WAQBudvXKWzu98d8lTou/6LfHE1LEdtfLFIZqe2uwrTFV5cD+louTo
         JIIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797278060; x=1797882860;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hiMbe0dgQghv+fbolMPLE8i701qvGBzVn3bFZuCx0xo=;
        b=WOMpCOk6uaFQLz/iZ6EpjRFdDRrdlJhKvkEdqVjS9MsSwgVFVxMXGfDjZFWKRLatGp
         eNV1xJipFcvs5E3u/d5nkKCab2Lb8eVkR1F2GUMoebTCsqXU1cFNj+re56EOI5YGZm7g
         UX/bYSNgbZ2Qvt5kLmvunheE0KhxYnUzTnHSpZTk0uG8qpjb4DUMbNe5/mRXkfeIlS6H
         6gC1I/BNfh1oElnfP0XvatGWESv9RXhv8lMkPb5C7o+KcLq3028D24vs9MLo1fINpzM7
         cM5rZcrjYGn/rKRP6JgxdnbvaSbKm+ojC8mjjEe74YqstUUmulNwBy2ayvaXzK9zt5o2
         5Qpg==
X-Forwarded-Encrypted: i=1; AL+hErG4vgnxTAX1RvOMAYwoTbAydjBNf5fZ1MXwfbugm+yMtxJgqGjVl0S5Lgko4sKU/rbf6kcDGZeNmg==@kvack.org
X-Gm-Message-State: AB4q+uFamKdnpiUqAMDf5Iu7E8+/mYOtIAt7pdRikKmmcs/sgKK06/Av
	cxEC678fkMmgkRrwIr3RdfvC8pKjUu54BX8vgJw6km8tQa4I8X+QEw2AsQbN3DMT0u2AAS+u6L4
	mWAZLzLFgdI0KcaahKmmx/N8KRYkeQ04=
X-Gm-Gg: AZFdTZdqZfSmPZRl8QzlGUf8/571mPZKlLbZp4UruRuSzxjQ8Zd5H0S6FeWg0wTPoR5
	U2xiH6YWtMF7TZj2qXSL0d0Cu3/i84jM28FJSVqGCWKUtxuiGq3GeWlyZccNMZwJ7tTpa3IToiv
	hCovaAL/FfcvWyRGrEEnGc94ZyygbR2kx6VZcyuovgao+H/ePZTyMHgRTegYv3cioNtIsoGcK07
	uGfvO6ebeF9OCe/+Y2JtSYyueXLuI4DGNs2DtUAM50Wgl3KyCpx3VSXZhbQE/q53T6E05rh+jqm
	+Bhlhqqs/AUZ0mMrCZDbevqEeBLjrkLToE5xv28pGy3g+7Yj4r1YNfoo6FCSo8ZxOIH5Bj6SRGZ
	6tY4+KOkBCKSDqo7Qd6BaqIDHihzhjizC5jx+PxXQ
X-Received: by 2002:a05:6870:610a:b0:4a7:1eed:e440 with SMTP id
 586e51a60fabf-5064d71934bmr13216fac.42.1797278060406; Mon, 14 Dec 2026
 11:54:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214030448.2826328-1-souravpanda@google.com>
In-Reply-To: <20261214030448.2826328-1-souravpanda@google.com>
From: Pankaj Gupta <pankaj.gupta.linux@gmail.com>
Date: Mon, 14 Dec 2026 20:54:08 +0100
X-Gm-Features: Aa3M54q96tM2bYagFaWSFPwtIA8JkImyBarIzKcm17Wo_qKB19kEuUnbEOx4u6E
Message-ID: <CAM9Jb+hB97Z6Rr2seusZKAw1it-MnqW0Jg_8VaHX7oOonaYWHg@mail.gmail.com>
Subject: Re: [PATCH 0/7] virtio-pmem & device-dax: host-backed range discard
 via fallocate() / MADV_REMOVE
To: Sourav Panda <souravpanda@google.com>
Cc: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, mst@redhat.com, jasowangio@gmail.com, 
	eperezma@redhat.com, viro@zeniv.linux.org.uk, brauner@kernel.org, 
	iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, shuah@kernel.org, 
	david@kernel.org, nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-api@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: g38gw6j3oksjebdutue8kjx14jw4oid1
X-Rspam-User:
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 776911C0013
X-Rspamd-Server: rspam01
X-HE-Tag: 1797278061-879541
X-HE-Meta: U2FsdGVkX1/7D8wPTsM5p/g/NWs5WK6hQz8EAZNUiFUSrNYPZ5zS86MdKPNJHRLrDdEAmNoUzbv8z+OHJyu5Cb2MMIqpLcJ7AwYVRnUdha8Tt3aRfpt3daHQXs95Rgr2tzNJHFg73LOoy2dtHAz1UkmGJafQZkci5o0ABwEuKg2qVnAxtTnUks6oZsi4DyOBKlCsFvDMxhsofck7bZR7vYYj2KfSUXo3K6xNC3zdFe2HG5k7XXpdCCrqJa8LLysGpOzbgpw35qzRugp0brNCNqzMYXUbwGssGx/z4QZ6u8IVZ18zgt2x6cej5+8pPLQ87+dH9eZegxVVf41CXtaP/wmNbJoLwUXDGHOHuD4kwTz/w2MzhetlbJE8kNiRwXETXR7Zn26ObMyfPwKcZlr0LDcIKQtOJ1SfZUhzETPA7ezs/i/hrSkE/NwWenvZKhGJBNjvFc0MxahVBgKzS/ACIqc6PfwirLCZi7yYFov4nMadOCmIzQ/9TuEtml+5xJGm4/2eCUjn667stXRqEMCka6fAWd2Y/Jlug2gqnh3NuwsR+/eZ/OumcPwTsOsldUDzWS1bOfH47aFRUdgn53NkFcKNUyA2ojNZjZK6epbzi4sn2qyWr4A1ZSHzCu8FLfoKLeNngJT5bXV8IerwUqQMJtrAJZvuYGL9PtJLAVhHMHLQcPg+/+zVQQS47JLvU33B0sFSpGjZv63LaLkF8+8hwQRdTXvj5GU5+GWSpBLBq8L06xwTV2LCA87d9CCVZIWbpxu87Rz+TDPvq3Nmns1B17Rq1OF582VDXSWadjz31q94V0soyNf2ZLO/Q9ne1+OG2sX2X/P/FrNl0ql1ub0XC26rk+7cr6XB0rLiuLgPOogRdaw8DjjIT9xMoFb2Vl0LQ8nwYLarHjNZKZvQgwq2fB9Vii+7q0xfa98wEPsCB6zLm7fb+QtMgs5KKaYvdZSTIXSLNg4ZnyLXBHU4wze
 HAT+vq4L
 +WFogV/S5U55sCtF3JIPE8245yQF0V40Z0AsExqmExL7N5nuncWbhy/CuxkPVtDKKG/OcHylvPiZOWoDinHrBg/ue2a9k5Ks1bRkBzi0r2L1a+BrGGiz+gvpUzE9/tIIGiNn13c1tgxkM4K33VwH4X0xHOCQDpdaNijj82mHXVdene3ff+qFCXNbfC3SixmphtNkDvV2j+4ntBwSBKrvdo3IYI3X5xsnb6dYY2pCsFNTgyBoNz++i6uybkYW7Oyk6ygd9DLpytwuqRhh5s8kpKtGZmUGTKEq/zz3tUxgyysxeJDKr/QjOHnSCODJgr2dq+s/yU1V/AQENnyA9nxLxRdXEL6sZm0A+CKpJ+JsKCEi4uEoJDu6QM2ZJBdMiVOdR/ykO31szwcnr5X3LPZFoqJK1ns/ogwvRj8oMq7w/Y5DbQS01nP5ade93PNUXpL93uK1Q4IW58TvRPhQkVBCcxu1KeHXnGKHj+2R71SrGmR4igqoT7iNBIEWTkZssybKwm3o+FKUVMdzZYVHqJXJVxoLC4rZfOCIM8FPoJxeW5b55gqWHgqg+GgLiBiEzlMzmUxrJzzD1vpgiUFethgbW2AooBkTc5BgI55sGcI2rJ0jOBdWFLXq0LX4TBzQDQ5BTxJ6qit5otyUWLQOfR0aHh4Q/0mBOx0Vvkz6oNS8fax3LWORE8fHEv0T8G7xfcpz+qVaiBsHoE8aNxKzLBTXDrMUVESLFmS8bHFHZu3YvPzSrUdMXeHNx2NI2MA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Device-dax on top of virtio-pmem is a cheap way to give an application
> in a guest a large heap.  With 1G alignment the guest spends about 4K
> of struct page per GiB instead of 16M, the mappings are PUD entries, and

This is interesting use case.

Is there host side code (QEMU or another VMM) to try this with?

The RFC said the virtio side needs a spec change that would be sent
separately. Has that been posted somewhere?

Thanks,
Pankaj

> the guest physical layout never changes.  What it cannot do is give
> memory back: fallocate() on /dev/daxX.Y fails with -ENODEV, so once the
> application has touched a page the host backs it until the device goes
> away.
>
> This series lets userspace punch holes in a device-dax instance, with
> fallocate(FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE) or
> madvise(MADV_REMOVE), and passes them to the host through a new
> virtio-pmem discard request.  The host frees the backing, for example by
> punching a hole in the backing file, and the range reads back as zeroes.
>
>   Guest
>   userspace     fallocate(PUNCH_HOLE) / madvise(MADV_REMOVE)
>        |
>        v
>   vfs           vfs_fallocate()                              [patch 5]
>        |
>        v
>   device-dax    dax_fallocate()                              [patch 6]
>        |          1. block page faults on the device
>        |          2. zap the align-sized mappings covering the range
>        |          3. -EBUSY if any page is still referenced
>        v
>   libnvdimm     nvdimm_discard() -> nd_region->discard()     [patch 2]
>        |
>        v
>   virtio-pmem   VIRTIO_PMEM_REQ_TYPE_DISCARD {offset, len}   [patch 4]
>   =====|==============================================================
>        v
>   Host VMM      punch a hole in the backing file
>
> The granularity of a discard is whatever the host can free, 2M for a
> hugetlbfs-backed region say, and has nothing to do with the size of the
> guest mappings.  Device-dax only has mappings of dev_dax->align, so a
> discard zaps the entries that cover it and lets them fault back in at
> full size.  Guest mappings are never split:
>
>   guest mapping   |<------------------ 1 GiB ----------------->|
>   host backing    | 2M | 2M | 2M | .. | 2M | 2M | .. | 2M | 2M |
>                                         ^^
>                     released to the host; zero-filled on next touch
>
> Patch 1 fixes an existing bug in the mmap() offset check.  Patches 2
> to 4 add a ->discard() hook to the nd_region and the virtio-pmem request
> behind it, patch 5 lets a character device implement ->fallocate(),
> patch 6 is the device-dax side and patch 7 a selftest.
>
> Changes since the RFC:
>
>  - Patch 5: let every character device through instead of only those
>    that implement ->fallocate().  One without it now gets -EOPNOTSUPP
>    instead of -ENODEV.  (Jan Kara)
>
>  - Patch 7: the selftest no longer defaults to /dev/dax0.0.  It
>    overwrites device data, so it now skips unless DAXDEV names the
>    device.  (Sashiko)
>
>  - Patches 2 to 4 were one patch.  It is now split into the nd_region
>    hook, a refactor of the request path and the new feature.  The
>    ranges are checked in one place, nvdimm_discard(), which also
>    refuses a read-only region.
>
>  - Patch 6: reject misaligned requests before taking the per-device
>    lock for write, clear the device_dax binding flag before waiting
>    for readers on unbind, and fail a request that the ranges of the
>    device do not cover contiguously.
>
>  - Patch 7: use 64-bit file offsets on 32-bit builds, and skip on a
>    device that is too small.
>
>  - Rebased on current mainline.
>
> RFC: https://lore.kernel.org/linux-mm/20261130012354.1894611-1-souravpanda@google.com/
>
> Sourav Panda (7):
>   dax/device: validate mmap offset alignment against dev_dax->align
>   libnvdimm: add a discard operation to nd_region
>   virtio_pmem: factor request submission out of virtio_pmem_flush()
>   virtio_pmem: add VIRTIO_PMEM_F_DISCARD
>   vfs: allow fallocate() on character devices
>   dax/device: add fallocate() discard support
>   selftests/dax: add devdax_discard tests
>
>  Documentation/ABI/testing/sysfs-bus-dax      |  10 +
>  drivers/dax/bus.c                            |  42 +++
>  drivers/dax/bus.h                            |   5 +
>  drivers/dax/dax-private.h                    |  17 ++
>  drivers/dax/device.c                         | 195 +++++++++++++-
>  drivers/dax/pmem.c                           |  15 ++
>  drivers/nvdimm/nd.h                          |   3 +
>  drivers/nvdimm/nd_virtio.c                   | 153 +++++++++--
>  drivers/nvdimm/region_devs.c                 |  45 ++++
>  drivers/nvdimm/virtio_pmem.c                 |  31 +++
>  drivers/nvdimm/virtio_pmem.h                 |   7 +-
>  fs/open.c                                    |   3 +-
>  include/linux/libnvdimm.h                    |  19 ++
>  include/uapi/linux/virtio_pmem.h             |  49 +++-
>  tools/testing/selftests/dax/.gitignore       |   2 +
>  tools/testing/selftests/dax/Makefile         |   3 +-
>  tools/testing/selftests/dax/devdax_discard.c | 259 +++++++++++++++++++
>  17 files changed, 818 insertions(+), 40 deletions(-)
>  create mode 100644 tools/testing/selftests/dax/.gitignore
>  create mode 100644 tools/testing/selftests/dax/devdax_discard.c
>
>
> base-commit: 368c8aaaef5e76664339c54d364cd65e0a1970b0
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>

